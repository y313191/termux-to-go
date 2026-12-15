.class public Lcom/termux/app/ux/UxBrowserPage;
.super Lcom/termux/app/ux/UxBasePage;
.source "UxBrowserPage.java"

# interfaces
.implements Lcom/termux/app/ux/UxBrowserPages$Host;


# static fields
.field private static final HOME_URL:Ljava/lang/String; = "https://www.bing.com/"

.field private static final PREF_LAST_ACTIVE:Ljava/lang/String; = "last_active_tab"

.field private static final PREF_LAST_TABS:Ljava/lang/String; = "last_tabs"

.field private static final PREF_RESTORE:Ljava/lang/String; = "restore_tabs"

.field public static final SEARCH_BAIDU:Ljava/lang/String; = "https://www.baidu.com/s?wd=%s"

.field public static final SEARCH_BING:Ljava/lang/String; = "https://www.bing.com/search?q=%s"

.field public static final SEARCH_GOOGLE:Ljava/lang/String; = "https://www.google.com/search?q=%s"

.field public static final SEARCH_IDS:[Ljava/lang/String;

.field public static final SEARCH_NAMES:[Ljava/lang/String;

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

.field private findBar:Landroid/widget/LinearLayout;

.field private findBarShown:Z

.field private findCount:Landroid/widget/TextView;

.field private findInput:Landroid/widget/EditText;

.field private findSeq:I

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
.method static constructor <clinit>()V
    .locals 4

    .line 292
    const-string v0, "Google"

    const-string v1, "\u81ea\u5b9a\u4e49"

    const-string v2, "\u5fc5\u5e94"

    const-string v3, "\u767e\u5ea6"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/termux/app/ux/UxBrowserPage;->SEARCH_NAMES:[Ljava/lang/String;

    .line 293
    const-string v0, "google"

    const-string v1, "custom"

    const-string v2, "bing"

    const-string v3, "baidu"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/termux/app/ux/UxBrowserPage;->SEARCH_IDS:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/termux/app/ux/UxShellActivity;)V
    .locals 0

    .line 156
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBasePage;-><init>(Lcom/termux/app/ux/UxShellActivity;)V

    .line 99
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    .line 100
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabTitles:Ljava/util/List;

    .line 101
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabUrls:Ljava/util/List;

    .line 149
    const-string p1, ""

    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->currentTitle:Ljava/lang/String;

    .line 151
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->lastUrl:Ljava/lang/String;

    .line 157
    return-void
.end method

.method static synthetic access$000(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 74
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->closeBrowser()V

    return-void
.end method

.method static synthetic access$100(Lcom/termux/app/ux/UxBrowserPage;)Ljava/lang/String;
    .locals 0

    .line 74
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->rawUrl()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1000(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;)V
    .locals 0

    .line 74
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBrowserPage;->openInSystemBrowser(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1100(Lcom/termux/app/ux/UxBrowserPage;)Landroid/widget/FrameLayout;
    .locals 0

    .line 74
    iget-object p0, p0, Lcom/termux/app/ux/UxBrowserPage;->overlayHost:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method static synthetic access$1200(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 74
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->closeBrowserNow()V

    return-void
.end method

.method static synthetic access$1300(Lcom/termux/app/ux/UxBrowserPage;)Z
    .locals 0

    .line 74
    iget-boolean p0, p0, Lcom/termux/app/ux/UxBrowserPage;->canGoBack:Z

    return p0
.end method

.method static synthetic access$1302(Lcom/termux/app/ux/UxBrowserPage;Z)Z
    .locals 0

    .line 74
    iput-boolean p1, p0, Lcom/termux/app/ux/UxBrowserPage;->canGoBack:Z

    return p1
.end method

.method static synthetic access$1400(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 74
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->showMorePanel()V

    return-void
.end method

.method static synthetic access$1500(Lcom/termux/app/ux/UxBrowserPage;)Z
    .locals 0

    .line 74
    iget-boolean p0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheetShown:Z

    return p0
.end method

.method static synthetic access$1600(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 74
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->hideTabSheet()V

    return-void
.end method

.method static synthetic access$1700(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 74
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->showTabSheet()V

    return-void
.end method

.method static synthetic access$1800(Lcom/termux/app/ux/UxBrowserPage;)Landroid/view/View;
    .locals 0

    .line 74
    iget-object p0, p0, Lcom/termux/app/ux/UxBrowserPage;->newTabView:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$1900(Lcom/termux/app/ux/UxBrowserPage;)Ljava/lang/String;
    .locals 0

    .line 74
    iget-object p0, p0, Lcom/termux/app/ux/UxBrowserPage;->currentTitle:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1902(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 74
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->currentTitle:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$200(Lcom/termux/app/ux/UxBrowserPage;)Landroid/widget/EditText;
    .locals 0

    .line 74
    iget-object p0, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$2000(Lcom/termux/app/ux/UxBrowserPage;Z)V
    .locals 0

    .line 74
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBrowserPage;->setLoading(Z)V

    return-void
.end method

.method static synthetic access$2100(Lcom/termux/app/ux/UxBrowserPage;I)V
    .locals 0

    .line 74
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBrowserPage;->updateProgress(I)V

    return-void
.end method

.method static synthetic access$2200(Lcom/termux/app/ux/UxBrowserPage;)Ljava/util/List;
    .locals 0

    .line 74
    iget-object p0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$2300(Lcom/termux/app/ux/UxBrowserPage;)Ljava/util/List;
    .locals 0

    .line 74
    iget-object p0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabUrls:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$2400(Lcom/termux/app/ux/UxBrowserPage;)Ljava/util/List;
    .locals 0

    .line 74
    iget-object p0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabTitles:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$2500(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 74
    invoke-static {p0}, Lcom/termux/app/ux/UxBrowserPage;->hostOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2600(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 74
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->saveTabState()V

    return-void
.end method

.method static synthetic access$2700(Lcom/termux/app/ux/UxBrowserPage;)Ljava/lang/String;
    .locals 0

    .line 74
    iget-object p0, p0, Lcom/termux/app/ux/UxBrowserPage;->lastUrl:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$2702(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 74
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->lastUrl:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$2800(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 74
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->updateNewTabVisibility()V

    return-void
.end method

.method static synthetic access$2900(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 74
    invoke-direct {p0, p1, p2}, Lcom/termux/app/ux/UxBrowserPage;->recordHistory(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$300(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 74
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->refreshAddressDisplay()V

    return-void
.end method

.method static synthetic access$3000(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 74
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->refreshTabSheet()V

    return-void
.end method

.method static synthetic access$3100(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 74
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->refreshNavButtons()V

    return-void
.end method

.method static synthetic access$3200(Ljava/lang/String;)Z
    .locals 0

    .line 74
    invoke-static {p0}, Lcom/termux/app/ux/UxBrowserPage;->isDownloadUrl(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$3300(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 74
    invoke-direct {p0, p1, p2}, Lcom/termux/app/ux/UxBrowserPage;->showDownloadConfirm(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$3400(Lcom/termux/app/ux/UxBrowserPage;)Lorg/mozilla/geckoview/GeckoView;
    .locals 0

    .line 74
    iget-object p0, p0, Lcom/termux/app/ux/UxBrowserPage;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    return-object p0
.end method

.method static synthetic access$3500(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;)V
    .locals 0

    .line 74
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBrowserPage;->newTab(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$3600(Lcom/termux/app/ux/UxBrowserPage;Lorg/mozilla/geckoview/GeckoSession$ContentDelegate$ContextElement;)V
    .locals 0

    .line 74
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBrowserPage;->showContextMenu(Lorg/mozilla/geckoview/GeckoSession$ContentDelegate$ContextElement;)V

    return-void
.end method

.method static synthetic access$3700(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 74
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->verifyProxyPrefs()V

    return-void
.end method

.method static synthetic access$3800(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 74
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->toggleBookmark()V

    return-void
.end method

.method static synthetic access$3900(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 74
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->showBookmarks()V

    return-void
.end method

.method static synthetic access$400(Lcom/termux/app/ux/UxBrowserPage;)Z
    .locals 0

    .line 74
    iget-boolean p0, p0, Lcom/termux/app/ux/UxBrowserPage;->addressHadFocusOnDown:Z

    return p0
.end method

.method static synthetic access$4000(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 74
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->showDownloads()V

    return-void
.end method

.method static synthetic access$402(Lcom/termux/app/ux/UxBrowserPage;Z)Z
    .locals 0

    .line 74
    iput-boolean p1, p0, Lcom/termux/app/ux/UxBrowserPage;->addressHadFocusOnDown:Z

    return p1
.end method

.method static synthetic access$4100(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 74
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->downloadCurrentLink()V

    return-void
.end method

.method static synthetic access$4200(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 74
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->toggleUa()V

    return-void
.end method

.method static synthetic access$4300(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 74
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->copyCurrentUrl()V

    return-void
.end method

.method static synthetic access$4400(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 74
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->showDevTools()V

    return-void
.end method

.method static synthetic access$4500(Lcom/termux/app/ux/UxBrowserPage;I)V
    .locals 0

    .line 74
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBrowserPage;->runFind(I)V

    return-void
.end method

.method static synthetic access$4600(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 74
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->closeFind()V

    return-void
.end method

.method static synthetic access$4700(Lcom/termux/app/ux/UxBrowserPage;)Landroid/widget/EditText;
    .locals 0

    .line 74
    iget-object p0, p0, Lcom/termux/app/ux/UxBrowserPage;->findInput:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$4800(Lcom/termux/app/ux/UxBrowserPage;)I
    .locals 0

    .line 74
    iget p0, p0, Lcom/termux/app/ux/UxBrowserPage;->findSeq:I

    return p0
.end method

.method static synthetic access$4900(Lcom/termux/app/ux/UxBrowserPage;)Z
    .locals 0

    .line 74
    iget-boolean p0, p0, Lcom/termux/app/ux/UxBrowserPage;->findBarShown:Z

    return p0
.end method

.method static synthetic access$500(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 74
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->submitAddress()V

    return-void
.end method

.method static synthetic access$5000(Lcom/termux/app/ux/UxBrowserPage;)Landroid/widget/TextView;
    .locals 0

    .line 74
    iget-object p0, p0, Lcom/termux/app/ux/UxBrowserPage;->findCount:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$5100(Lcom/termux/app/ux/UxBrowserPage;)I
    .locals 0

    .line 74
    iget p0, p0, Lcom/termux/app/ux/UxBrowserPage;->textDim:I

    return p0
.end method

.method static synthetic access$5200(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;)V
    .locals 0

    .line 74
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBrowserPage;->openBackgroundTab(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$5300(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 74
    invoke-direct {p0, p1, p2}, Lcom/termux/app/ux/UxBrowserPage;->copyToClipboard(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$5400(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 74
    invoke-direct {p0, p1, p2}, Lcom/termux/app/ux/UxBrowserPage;->shareText(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$5500(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;)V
    .locals 0

    .line 74
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBrowserPage;->downloadImage(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$5600(Lcom/termux/app/ux/UxBrowserPage;)Landroid/widget/FrameLayout;
    .locals 0

    .line 74
    iget-object p0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheetHost:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method static synthetic access$5700(Lcom/termux/app/ux/UxBrowserPage;I)V
    .locals 0

    .line 74
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBrowserPage;->activateTab(I)V

    return-void
.end method

.method static synthetic access$5800(Lcom/termux/app/ux/UxBrowserPage;I)V
    .locals 0

    .line 74
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBrowserPage;->closeTabFromSheet(I)V

    return-void
.end method

.method static synthetic access$5900(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 74
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->showHistory()V

    return-void
.end method

.method static synthetic access$600(Lcom/termux/app/ux/UxBrowserPage;)Lorg/mozilla/geckoview/GeckoSession;
    .locals 0

    .line 74
    iget-object p0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    return-object p0
.end method

.method static synthetic access$6000(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 74
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->toggleIncognito()V

    return-void
.end method

.method static synthetic access$6100(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 74
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->shareCurrentUrl()V

    return-void
.end method

.method static synthetic access$6200(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 74
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->showBrowserSettings()V

    return-void
.end method

.method static synthetic access$6300(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 74
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->startFind()V

    return-void
.end method

.method static synthetic access$6400(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;)V
    .locals 0

    .line 74
    invoke-static {p0, p1}, Lcom/termux/app/ux/UxBrowserPage;->completePrompt(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;)V

    return-void
.end method

.method static synthetic access$6500(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 74
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBrowserPage;->promptTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$6600()Lorg/mozilla/geckoview/GeckoResult;
    .locals 1

    .line 74
    sget-object v0, Lcom/termux/app/ux/UxBrowserPage;->sFilePromptResult:Lorg/mozilla/geckoview/GeckoResult;

    return-object v0
.end method

.method static synthetic access$6602(Lorg/mozilla/geckoview/GeckoResult;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    .line 74
    sput-object p0, Lcom/termux/app/ux/UxBrowserPage;->sFilePromptResult:Lorg/mozilla/geckoview/GeckoResult;

    return-object p0
.end method

.method static synthetic access$6700()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;
    .locals 1

    .line 74
    sget-object v0, Lcom/termux/app/ux/UxBrowserPage;->sFilePrompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;

    return-object v0
.end method

.method static synthetic access$6702(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;
    .locals 0

    .line 74
    sput-object p0, Lcom/termux/app/ux/UxBrowserPage;->sFilePrompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;

    return-object p0
.end method

.method static synthetic access$6800(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;)V
    .locals 0

    .line 74
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBrowserPage;->showNotice(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$6900(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 74
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->hideDevTools()V

    return-void
.end method

.method static synthetic access$700(Lcom/termux/app/ux/UxBrowserPage;)Z
    .locals 0

    .line 74
    iget-boolean p0, p0, Lcom/termux/app/ux/UxBrowserPage;->canGoForward:Z

    return p0
.end method

.method static synthetic access$7000(Lcom/termux/app/ux/UxBrowserPage;)Landroid/widget/FrameLayout;
    .locals 0

    .line 74
    iget-object p0, p0, Lcom/termux/app/ux/UxBrowserPage;->floatHost:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method static synthetic access$702(Lcom/termux/app/ux/UxBrowserPage;Z)Z
    .locals 0

    .line 74
    iput-boolean p1, p0, Lcom/termux/app/ux/UxBrowserPage;->canGoForward:Z

    return p1
.end method

.method static synthetic access$800(Lcom/termux/app/ux/UxBrowserPage;)Z
    .locals 0

    .line 74
    iget-boolean p0, p0, Lcom/termux/app/ux/UxBrowserPage;->pageLoading:Z

    return p0
.end method

.method static synthetic access$900(Lcom/termux/app/ux/UxBrowserPage;Landroid/view/View;)V
    .locals 0

    .line 74
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBrowserPage;->showMoreMenu(Landroid/view/View;)V

    return-void
.end method

.method private activateTab(I)V
    .locals 2

    .line 2400
    if-ltz p1, :cond_3

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_3

    iget v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activeTab:I

    if-ne p1, v0, :cond_0

    goto :goto_2

    .line 2403
    :cond_0
    iput p1, p0, Lcom/termux/app/ux/UxBrowserPage;->activeTab:I

    .line 2404
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoSession;

    iput-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 2405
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

    .line 2406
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

    .line 2407
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->hideDevTools()V

    .line 2409
    :try_start_0
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoSession;->setActive(Z)V

    .line 2410
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoView;->setSession(Lorg/mozilla/geckoview/GeckoSession;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2412
    goto :goto_1

    .line 2411
    :catchall_0
    move-exception p1

    .line 2413
    :goto_1
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->animateTabSwap()V

    .line 2414
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->bindDelegates()V

    .line 2415
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->refreshAddressDisplay()V

    .line 2416
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->updateNewTabVisibility()V

    .line 2417
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->refreshNavButtons()V

    .line 2418
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->refreshTabCounter()V

    .line 2419
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->saveTabState()V

    .line 2420
    return-void

    .line 2401
    :cond_3
    :goto_2
    return-void
.end method

.method private animateTabSwap()V
    .locals 3

    .line 1120
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    if-nez v0, :cond_0

    .line 1121
    return-void

    .line 1123
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 1124
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoView;->setAlpha(F)V

    .line 1125
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1126
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1127
    const-wide/16 v1, 0xdc

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    const/high16 v2, 0x3fc00000    # 1.5f

    invoke-direct {v1, v2}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    .line 1128
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1129
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1131
    goto :goto_0

    .line 1130
    :catchall_0
    move-exception v0

    .line 1132
    :goto_0
    return-void
.end method

.method private applyProxyPrefs()V
    .locals 6

    .line 1454
    const-string v0, "127.0.0.1"

    :try_start_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1456
    const-string v2, "network.proxy.type"

    .line 1457
    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x0

    invoke-static {v2, v3, v4}, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->setIntPref(Ljava/lang/String;Ljava/lang/Integer;I)Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;

    move-result-object v2

    .line 1456
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1458
    const-string v2, "network.proxy.http"

    .line 1459
    invoke-static {v2, v0, v4}, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->setStringPref(Ljava/lang/String;Ljava/lang/String;I)Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;

    move-result-object v2

    .line 1458
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1460
    const-string v2, "network.proxy.http_port"

    .line 1461
    const/16 v3, 0x46a0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v2, v5, v4}, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->setIntPref(Ljava/lang/String;Ljava/lang/Integer;I)Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;

    move-result-object v2

    .line 1460
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1462
    const-string v2, "network.proxy.ssl"

    .line 1463
    invoke-static {v2, v0, v4}, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->setStringPref(Ljava/lang/String;Ljava/lang/String;I)Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;

    move-result-object v0

    .line 1462
    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1464
    const-string v0, "network.proxy.ssl_port"

    .line 1465
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v0, v2, v4}, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->setIntPref(Ljava/lang/String;Ljava/lang/Integer;I)Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;

    move-result-object v0

    .line 1464
    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1466
    const-string v0, "network.proxy.share_proxy_settings"

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 1467
    invoke-static {v0, v2, v4}, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->setBoolPref(Ljava/lang/String;Ljava/lang/Boolean;I)Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;

    move-result-object v0

    .line 1466
    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1468
    const-string v0, "network.proxy.no_proxies_on"

    const-string v2, ""

    .line 1469
    invoke-static {v0, v2, v4}, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->setStringPref(Ljava/lang/String;Ljava/lang/String;I)Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;

    move-result-object v0

    .line 1468
    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1471
    invoke-static {v1}, Lorg/mozilla/geckoview/GeckoPreferenceController;->setGeckoPrefs(Ljava/util/List;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$24;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxBrowserPage$24;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    .line 1472
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1481
    goto :goto_0

    .line 1479
    :catchall_0
    move-exception v0

    .line 1480
    const-string v1, "UxProxyPrefs"

    const-string v2, "apply failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1482
    :goto_0
    return-void
.end method

.method private applyUaMode()V
    .locals 2

    .line 3679
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-nez v0, :cond_0

    .line 3680
    return-void

    .line 3682
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getSettings()Lorg/mozilla/geckoview/GeckoSessionSettings;

    move-result-object v0

    .line 3683
    iget-boolean v1, p0, Lcom/termux/app/ux/UxBrowserPage;->desktopUa:Z

    if-eqz v1, :cond_1

    .line 3684
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setUserAgentMode(I)V

    .line 3685
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setViewportMode(I)V

    goto :goto_0

    .line 3687
    :cond_1
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setUserAgentMode(I)V

    .line 3688
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setViewportMode(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3691
    :goto_0
    goto :goto_1

    .line 3690
    :catchall_0
    move-exception v0

    .line 3692
    :goto_1
    return-void
.end method

.method private barGlyphLp()Landroid/widget/LinearLayout$LayoutParams;
    .locals 4

    .line 926
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    invoke-direct {v0, v3, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    return-object v0
.end method

.method private barIcon(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/ImageView;
    .locals 3

    .line 1840
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 1842
    :try_start_0
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {p1}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const-string v1, "drawable"

    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    .line 1843
    invoke-virtual {v2}, Lcom/termux/app/ux/UxShellActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 1842
    invoke-virtual {p1, p2, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 1844
    if-eqz p1, :cond_0

    .line 1845
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1848
    :cond_0
    goto :goto_0

    .line 1847
    :catchall_0
    move-exception p1

    .line 1850
    :goto_0
    :try_start_1
    iget p1, p0, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setColorFilter(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1852
    goto :goto_1

    .line 1851
    :catchall_1
    move-exception p1

    .line 1853
    :goto_1
    sget-object p1, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 1854
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->rippleCircle()Landroid/graphics/drawable/RippleDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1855
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setClickable(Z)V

    .line 1856
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setFocusable(Z)V

    .line 1857
    return-object v0
.end method

.method private barIconLp()Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    .line 1870
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x42200000    # 40.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v2

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v1

    invoke-direct {v0, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1871
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1872
    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1873
    return-object v0
.end method

.method private bindDelegates()V
    .locals 2

    .line 1261
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-nez v0, :cond_0

    .line 1262
    return-void

    .line 1264
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$20;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxBrowserPage$20;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession;->setProgressDelegate(Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate;)V

    .line 1295
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$21;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxBrowserPage$21;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession;->setNavigationDelegate(Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;)V

    .line 1393
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$22;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxBrowserPage$22;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession;->setContentDelegate(Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;)V

    .line 1438
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$23;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxBrowserPage$23;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession;->setAutofillDelegate(Lorg/mozilla/geckoview/Autofill$Delegate;)V

    .line 1444
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->bindPromptDelegate()V

    .line 1448
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-static {v0}, Lcom/termux/app/ux/UxWebDebug;->bindSession(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 1449
    return-void
.end method

.method private bindPromptDelegate()V
    .locals 2

    .line 3145
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-nez v0, :cond_0

    .line 3146
    return-void

    .line 3148
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$63;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxBrowserPage$63;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession;->setPromptDelegate(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;)V

    .line 3502
    return-void
.end method

.method private bmPrefs()Landroid/content/SharedPreferences;
    .locals 3

    .line 3714
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "ux_browser_bookmarks"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/termux/app/ux/UxShellActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private bookmarkTile(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;
    .locals 6

    .line 1022
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1023
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1024
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1025
    const/high16 v2, 0x40800000    # 4.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v2

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1026
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 1027
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 1028
    new-instance v2, Lcom/termux/app/ux/UxBrowserPage$18;

    invoke-direct {v2, p0, p2}, Lcom/termux/app/ux/UxBrowserPage$18;-><init>(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1036
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1037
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

    .line 1038
    :goto_1
    invoke-virtual {p1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1039
    const/high16 p1, 0x41880000    # 17.0f

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1040
    const/16 p1, 0x11

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 1041
    iget v3, p0, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1042
    const-string v3, "sans-serif-medium"

    invoke-static {v3, v4}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1043
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1044
    sget v4, Lcom/termux/app/ux/UxTokens;->SURFACE_2:I

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1045
    const/high16 v4, 0x41600000    # 14.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1046
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1047
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42580000    # 54.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v5

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v4

    invoke-direct {v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1049
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1050
    invoke-static {p2}, Lcom/termux/app/ux/UxBrowserPage;->hostOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1051
    const/high16 p2, 0x41200000    # 10.0f

    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1052
    iget p2, p0, Lcom/termux/app/ux/UxBrowserPage;->textDim:I

    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1053
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 1054
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1055
    sget-object p1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1056
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x1

    const/4 v1, -0x2

    invoke-direct {p1, p2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1058
    const/high16 p2, 0x40a00000    # 5.0f

    invoke-direct {p0, p2}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result p2

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1059
    invoke-virtual {v0, v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1060
    return-object v0
.end method

.method private browserSettings()Landroid/content/SharedPreferences;
    .locals 3

    .line 3076
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "ux_browser_settings"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/termux/app/ux/UxShellActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private buildBottomBar(Landroid/content/Context;)V
    .locals 5

    .line 827
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 828
    iget v1, p0, Lcom/termux/app/ux/UxBrowserPage;->stroke:I

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 829
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->rootLayout:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    .line 830
    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v3

    const/4 v4, 0x1

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    const/4 v4, -0x1

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 829
    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 832
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->bottomBar:Landroid/widget/LinearLayout;

    .line 833
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->bottomBar:Landroid/widget/LinearLayout;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 834
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->bottomBar:Landroid/widget/LinearLayout;

    const/16 v0, 0x10

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 835
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->bottomBar:Landroid/widget/LinearLayout;

    iget v0, p0, Lcom/termux/app/ux/UxBrowserPage;->barBg:I

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 836
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->rootLayout:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->bottomBar:Landroid/widget/LinearLayout;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    .line 837
    const/high16 v2, 0x42500000    # 52.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v2

    invoke-direct {v1, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 836
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 839
    new-instance p1, Lcom/termux/app/ux/UxBrowserPage$12;

    invoke-direct {p1, p0}, Lcom/termux/app/ux/UxBrowserPage$12;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    const-string v0, "ux_ic_back"

    const-string v1, "\u7f51\u9875\u540e\u9000"

    invoke-direct {p0, v0, v1, p1}, Lcom/termux/app/ux/UxBrowserPage;->navIcon(Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/ImageView;

    move-result-object p1

    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->navBack:Landroid/widget/ImageView;

    .line 846
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->bottomBar:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->navBack:Landroid/widget/ImageView;

    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->barGlyphLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 848
    new-instance p1, Lcom/termux/app/ux/UxBrowserPage$13;

    invoke-direct {p1, p0}, Lcom/termux/app/ux/UxBrowserPage$13;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    const-string v0, "ux_ic_forward"

    const-string v1, "\u7f51\u9875\u524d\u8fdb"

    invoke-direct {p0, v0, v1, p1}, Lcom/termux/app/ux/UxBrowserPage;->navIcon(Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/ImageView;

    move-result-object p1

    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->navForward:Landroid/widget/ImageView;

    .line 855
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->bottomBar:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->navForward:Landroid/widget/ImageView;

    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->barGlyphLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 857
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->bottomBar:Landroid/widget/LinearLayout;

    new-instance v0, Lcom/termux/app/ux/UxBrowserPage$14;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/UxBrowserPage$14;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    const-string v1, "ux_ic_home"

    const-string v2, "\u4e3b\u9875"

    invoke-direct {p0, v1, v2, v0}, Lcom/termux/app/ux/UxBrowserPage;->navIcon(Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/ImageView;

    move-result-object v0

    .line 863
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->barGlyphLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    .line 857
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 865
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->bottomBar:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->tabCounter()Landroid/view/View;

    move-result-object v0

    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->barGlyphLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 867
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->bottomBar:Landroid/widget/LinearLayout;

    new-instance v0, Lcom/termux/app/ux/UxBrowserPage$15;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/UxBrowserPage$15;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    const-string v1, "ux_ic_more"

    const-string v2, "\u83dc\u5355"

    invoke-direct {p0, v1, v2, v0}, Lcom/termux/app/ux/UxBrowserPage;->navIcon(Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/ImageView;

    move-result-object v0

    .line 871
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->barGlyphLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    .line 867
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 872
    return-void
.end method

.method private buildFindBar(Landroid/content/Context;)Landroid/widget/LinearLayout;
    .locals 11

    .line 2033
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2034
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2035
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2036
    iget v2, p0, Lcom/termux/app/ux/UxBrowserPage;->barBg:I

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 2037
    const/high16 v2, 0x41200000    # 10.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v2

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v4

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v5

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v6

    invoke-virtual {v0, v2, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2038
    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 2039
    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 2041
    new-instance v2, Landroid/widget/EditText;

    invoke-direct {v2, p1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->findInput:Landroid/widget/EditText;

    .line 2042
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->findInput:Landroid/widget/EditText;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 2043
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->findInput:Landroid/widget/EditText;

    const-string v4, "\u5728\u9875\u9762\u4e2d\u67e5\u627e"

    invoke-virtual {v2, v4}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 2044
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->findInput:Landroid/widget/EditText;

    iget v4, p0, Lcom/termux/app/ux/UxBrowserPage;->textDim:I

    invoke-virtual {v2, v4}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 2045
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->findInput:Landroid/widget/EditText;

    iget v4, p0, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    invoke-virtual {v2, v4}, Landroid/widget/EditText;->setTextColor(I)V

    .line 2046
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->findInput:Landroid/widget/EditText;

    const/high16 v4, 0x41580000    # 13.5f

    invoke-virtual {v2, v4}, Landroid/widget/EditText;->setTextSize(F)V

    .line 2047
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->findInput:Landroid/widget/EditText;

    const/4 v4, 0x3

    invoke-virtual {v2, v4}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 2048
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->findInput:Landroid/widget/EditText;

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setInputType(I)V

    .line 2049
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->findInput:Landroid/widget/EditText;

    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->pillBg()Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2050
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->findInput:Landroid/widget/EditText;

    const/high16 v4, 0x41400000    # 12.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v5

    const/high16 v6, 0x40e00000    # 7.0f

    invoke-direct {p0, v6}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v7

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v4

    invoke-direct {p0, v6}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v6

    invoke-virtual {v2, v5, v7, v4, v6}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 2051
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->findInput:Landroid/widget/EditText;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, -0x2

    invoke-direct {v4, v1, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2054
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->findCount:Landroid/widget/TextView;

    .line 2055
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->findCount:Landroid/widget/TextView;

    const/high16 v4, 0x41380000    # 11.5f

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2056
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->findCount:Landroid/widget/TextView;

    iget v4, p0, Lcom/termux/app/ux/UxBrowserPage;->textDim:I

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2057
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->findCount:Landroid/widget/TextView;

    const/16 v4, 0x11

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 2058
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->findCount:Landroid/widget/TextView;

    const/high16 v5, 0x42280000    # 42.0f

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setMinWidth(I)V

    .line 2059
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->findCount:Landroid/widget/TextView;

    const/high16 v5, 0x40800000    # 4.0f

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v7

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v5

    invoke-virtual {v2, v7, v1, v5, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2060
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->findCount:Landroid/widget/TextView;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2063
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2064
    const-string v5, "\u2039"

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2065
    const/high16 v5, 0x41b00000    # 22.0f

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2066
    iget v6, p0, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2067
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 2068
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setClickable(Z)V

    .line 2069
    const-string v6, "\u4e0a\u4e00\u4e2a"

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 2070
    const/high16 v6, 0x41000000    # 8.0f

    invoke-direct {p0, v6}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v7

    invoke-direct {p0, v6}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v8

    invoke-virtual {v2, v7, v1, v8, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2071
    new-instance v7, Lcom/termux/app/ux/UxBrowserPage$36;

    invoke-direct {v7, p0}, Lcom/termux/app/ux/UxBrowserPage$36;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2076
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x42100000    # 36.0f

    invoke-direct {p0, v8}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v9

    invoke-direct {p0, v8}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v10

    invoke-direct {v7, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2078
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2079
    const-string v7, "\u203a"

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2080
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2081
    iget v5, p0, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2082
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 2083
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setClickable(Z)V

    .line 2084
    const-string v5, "\u4e0b\u4e00\u4e2a"

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 2085
    invoke-direct {p0, v6}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v5

    invoke-direct {p0, v6}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v6

    invoke-virtual {v2, v5, v1, v6, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2086
    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$37;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxBrowserPage$37;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2091
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v8}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v5

    invoke-direct {p0, v8}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v6

    invoke-direct {v1, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2093
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2094
    const-string p1, "\u00d7"

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2095
    const/high16 p1, 0x41a00000    # 20.0f

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2096
    iget p1, p0, Lcom/termux/app/ux/UxBrowserPage;->textDim:I

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2097
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 2098
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setClickable(Z)V

    .line 2099
    const-string p1, "\u5173\u95ed\u67e5\u627e"

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 2100
    new-instance p1, Lcom/termux/app/ux/UxBrowserPage$38;

    invoke-direct {p1, p0}, Lcom/termux/app/ux/UxBrowserPage$38;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2105
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x42080000    # 34.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v2

    invoke-direct {p0, v8}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v3

    invoke-direct {p1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2107
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->findInput:Landroid/widget/EditText;

    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$39;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxBrowserPage$39;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {p1, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 2118
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->findInput:Landroid/widget/EditText;

    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$40;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxBrowserPage$40;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {p1, v1}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 2128
    return-object v0
.end method

.method private buildNewTabPage(Landroid/content/Context;)Landroid/view/View;
    .locals 14

    .line 931
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 932
    iget v1, p0, Lcom/termux/app/ux/UxBrowserPage;->pageBg:I

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 933
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 935
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 936
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 937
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

    .line 938
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 941
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 942
    const-string v7, "\u6d4f\u89c8"

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 943
    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 944
    const-string v7, "sans-serif-medium"

    const/4 v8, 0x0

    invoke-static {v7, v8}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v7

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 945
    iget v7, p0, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 946
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 948
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 949
    const-string v7, "\u641c\u7d22\u6216\u8f93\u5165\u7f51\u5740\uff0c\u6216\u4ece\u4e0b\u65b9\u4e66\u7b7e\u5f00\u59cb"

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 950
    const/high16 v7, 0x41400000    # 12.0f

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 951
    iget v9, p0, Lcom/termux/app/ux/UxBrowserPage;->textDim:I

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 952
    const/high16 v9, 0x40800000    # 4.0f

    invoke-direct {p0, v9}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v9

    invoke-virtual {v3, v8, v9, v8, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 953
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 955
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 956
    const-string v9, "\u641c\u7d22\u6216\u8f93\u5165\u7f51\u5740"

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 957
    const/high16 v9, 0x41580000    # 13.5f

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 958
    iget v9, p0, Lcom/termux/app/ux/UxBrowserPage;->textDim:I

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 959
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

    .line 960
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->pillBg()Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 961
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 962
    new-instance v9, Lcom/termux/app/ux/UxBrowserPage$17;

    invoke-direct {v9, p0}, Lcom/termux/app/ux/UxBrowserPage$17;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 969
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 971
    const/high16 v10, 0x41a00000    # 20.0f

    invoke-direct {p0, v10}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v10

    iput v10, v9, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 972
    invoke-virtual {v2, v3, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 974
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->loadBookmarks()[Ljava/lang/String;

    move-result-object v3

    .line 975
    array-length v9, v3

    if-lez v9, :cond_5

    .line 976
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 977
    const-string v10, "\u4e66\u7b7e"

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 978
    invoke-virtual {v9, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 979
    iget v7, p0, Lcom/termux/app/ux/UxBrowserPage;->textDim:I

    invoke-virtual {v9, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 980
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 982
    invoke-direct {p0, v6}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v6

    iput v6, v7, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 983
    invoke-virtual {v2, v9, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 985
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 986
    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 987
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 989
    const/high16 v9, 0x41200000    # 10.0f

    invoke-direct {p0, v9}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v9

    iput v9, v7, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 990
    invoke-virtual {v2, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 992
    nop

    .line 993
    array-length v2, v3

    const/16 v7, 0x8

    invoke-static {v2, v7}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 994
    const/4 v7, 0x0

    move v9, v8

    :goto_0
    const/high16 v10, 0x3f800000    # 1.0f

    if-ge v9, v2, :cond_4

    .line 995
    rem-int/lit8 v11, v9, 0x4

    if-nez v11, :cond_1

    .line 996
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 997
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 998
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1000
    if-nez v9, :cond_0

    move v12, v8

    goto :goto_1

    :cond_0
    const/high16 v12, 0x41600000    # 14.0f

    invoke-direct {p0, v12}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v12

    :goto_1
    iput v12, v11, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1001
    invoke-virtual {v6, v7, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1003
    :cond_1
    aget-object v11, v3, v9

    .line 1004
    const/16 v12, 0x9

    invoke-virtual {v11, v12}, Ljava/lang/String;->indexOf(I)I

    move-result v12

    .line 1005
    if-ltz v12, :cond_2

    invoke-virtual {v11, v8, v12}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v13

    goto :goto_2

    :cond_2
    move-object v13, v11

    .line 1006
    :goto_2
    if-ltz v12, :cond_3

    add-int/lit8 v12, v12, 0x1

    invoke-virtual {v11, v12}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v11

    .line 1007
    :cond_3
    invoke-direct {p0, v13, v11}, Lcom/termux/app/ux/UxBrowserPage;->bookmarkTile(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v11

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v12, v8, v5, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v11, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 994
    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    .line 1011
    :cond_4
    const/4 v3, 0x4

    rem-int/2addr v2, v3

    .line 1012
    if-eqz v2, :cond_5

    .line 1013
    nop

    :goto_3
    if-ge v2, v3, :cond_5

    .line 1014
    new-instance v4, Landroid/view/View;

    invoke-direct {v4, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v8, v1, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1013
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 1018
    :cond_5
    return-object v0
.end method

.method private buildTabSheet(Landroid/content/Context;)Landroid/widget/FrameLayout;
    .locals 7

    .line 2466
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 2467
    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 2469
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabScrim:Landroid/view/View;

    .line 2470
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabScrim:Landroid/view/View;

    const/high16 v3, 0x73000000

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundColor(I)V

    .line 2471
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabScrim:Landroid/view/View;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/view/View;->setClickable(Z)V

    .line 2472
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabScrim:Landroid/view/View;

    new-instance v4, Lcom/termux/app/ux/UxBrowserPage$44;

    invoke-direct {v4, p0}, Lcom/termux/app/ux/UxBrowserPage$44;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v2, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2477
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabScrim:Landroid/view/View;

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v4, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2480
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheet:Landroid/widget/LinearLayout;

    .line 2481
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheet:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2482
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 2483
    iget v4, p0, Lcom/termux/app/ux/UxBrowserPage;->barBg:I

    invoke-virtual {v2, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 2484
    const/high16 v4, 0x41a00000    # 20.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v4

    int-to-float v4, v4

    .line 2485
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

    .line 2486
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheet:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2487
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheet:Landroid/widget/LinearLayout;

    const/high16 v2, 0x41600000    # 14.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 2489
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabScroll:Landroid/widget/ScrollView;

    .line 2490
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabScroll:Landroid/widget/ScrollView;

    invoke-virtual {v1, v3}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 2491
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabRows:Landroid/widget/LinearLayout;

    .line 2492
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabRows:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2493
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabScroll:Landroid/widget/ScrollView;

    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabRows:Landroid/widget/LinearLayout;

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v4, v5, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2495
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheet:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabScroll:Landroid/widget/ScrollView;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2498
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2499
    const-string p1, "+"

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2500
    const/high16 p1, 0x41d00000    # 26.0f

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2501
    const/16 p1, 0x11

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 2502
    iget p1, p0, Lcom/termux/app/ux/UxBrowserPage;->textDim:I

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2503
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setClickable(Z)V

    .line 2504
    const-string p1, "\u65b0\u5efa\u6807\u7b7e"

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 2505
    new-instance p1, Lcom/termux/app/ux/UxBrowserPage$45;

    invoke-direct {p1, p0}, Lcom/termux/app/ux/UxBrowserPage$45;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2511
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheet:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    .line 2512
    const/high16 v3, 0x42580000    # 54.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v3

    invoke-direct {v2, v5, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2511
    invoke-virtual {p1, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2514
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p1, v5, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 2516
    const/16 v1, 0x50

    iput v1, p1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 2517
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheet:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2518
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheet:Landroid/widget/LinearLayout;

    invoke-static {p1}, Lcom/termux/app/ux/UxPageAnim;->installClickFeedback(Landroid/view/View;)V

    .line 2519
    return-object v0
.end method

.method private closeBrowser()V
    .locals 6

    .line 737
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 738
    const/4 v1, 0x0

    const/4 v2, 0x1

    if-le v0, v2, :cond_0

    move v3, v2

    goto :goto_0

    :cond_0
    move v3, v1

    .line 739
    :goto_0
    nop

    :goto_1
    iget-object v4, p0, Lcom/termux/app/ux/UxBrowserPage;->tabUrls:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-ge v1, v4, :cond_2

    if-nez v3, :cond_2

    .line 740
    iget-object v4, p0, Lcom/termux/app/ux/UxBrowserPage;->tabUrls:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 741
    if-eqz v4, :cond_1

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_1

    const-string v5, "about:blank"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 742
    move v3, v2

    .line 739
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 745
    :cond_2
    if-eqz v3, :cond_3

    .line 746
    new-instance v1, Lcom/termux/app/ux/UxDialog$Opts;

    invoke-direct {v1}, Lcom/termux/app/ux/UxDialog$Opts;-><init>()V

    .line 747
    const-string v3, "\u5173\u95ed"

    iput-object v3, v1, Lcom/termux/app/ux/UxDialog$Opts;->positive:Ljava/lang/String;

    .line 748
    const-string v3, "\u53d6\u6d88"

    iput-object v3, v1, Lcom/termux/app/ux/UxDialog$Opts;->negative:Ljava/lang/String;

    .line 749
    new-instance v3, Lcom/termux/app/ux/UxBrowserPage$11;

    invoke-direct {v3, p0}, Lcom/termux/app/ux/UxBrowserPage$11;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    iput-object v3, v1, Lcom/termux/app/ux/UxDialog$Opts;->onPositive:Landroid/content/DialogInterface$OnClickListener;

    .line 754
    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u5c06\u5173\u95ed "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 755
    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u4e2a\u6807\u7b7e\u9875\u5e76\u505c\u6b62\u52a0\u8f7d\u3002"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 754
    const-string v2, "\u5173\u95ed\u6d4f\u89c8\u5668"

    invoke-static {v3, v2, v0, v1}, Lcom/termux/app/ux/UxDialog;->message(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lcom/termux/app/ux/UxDialog$Opts;)Landroid/app/Dialog;

    .line 756
    return-void

    .line 758
    :cond_3
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->closeBrowserNow()V

    .line 759
    return-void
.end method

.method private closeBrowserNow()V
    .locals 3

    .line 763
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->hideDevTools()V

    .line 764
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->dismissTabSheetNow()V

    .line 765
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->closeFind()V

    .line 766
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->hideKeyboard()V

    .line 767
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->overlayHost:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->overlayHost:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    .line 768
    invoke-virtual {p0}, Lcom/termux/app/ux/UxBrowserPage;->hideOverlay()V

    .line 771
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    if-eqz v0, :cond_1

    .line 772
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoView;->releaseSession()Lorg/mozilla/geckoview/GeckoSession;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 775
    :cond_1
    goto :goto_0

    .line 774
    :catchall_0
    move-exception v0

    .line 776
    :goto_0
    const/4 v0, 0x0

    move v1, v0

    :goto_1
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 778
    :try_start_1
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSession;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 780
    goto :goto_2

    .line 779
    :catchall_1
    move-exception v2

    .line 776
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 782
    :cond_2
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 783
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabTitles:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 784
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabUrls:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 785
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 786
    iput-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->sessionReady:Z

    .line 787
    iput v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activeTab:I

    .line 788
    const-string v1, ""

    iput-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->lastUrl:Ljava/lang/String;

    .line 789
    iput-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->currentTitle:Ljava/lang/String;

    .line 790
    iput-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->pageLoading:Z

    .line 791
    iput-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->canGoBack:Z

    .line 792
    iput-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->canGoForward:Z

    .line 793
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->setReloadIcon()V

    .line 795
    :try_start_2
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->progress:Landroid/widget/ProgressBar;

    const/16 v2, 0x8

    if-eqz v0, :cond_3

    .line 796
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->progress:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 798
    :cond_3
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->newTabView:Landroid/view/View;

    if-eqz v0, :cond_4

    .line 799
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->newTabView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 800
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->newTabView:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 801
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->newTabView:Landroid/view/View;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2}, Landroid/view/View;->setAlpha(F)V

    .line 803
    :cond_4
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    if-eqz v0, :cond_5

    .line 804
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 807
    :cond_5
    goto :goto_3

    .line 806
    :catchall_2
    move-exception v0

    .line 810
    :goto_3
    :try_start_3
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->browserSettings()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "last_tabs"

    .line 811
    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "last_active_tab"

    .line 812
    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 813
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 815
    goto :goto_4

    .line 814
    :catchall_3
    move-exception v0

    .line 816
    :goto_4
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->refreshNavButtons()V

    .line 817
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->refreshTabCounter()V

    .line 818
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const/4 v1, 0x7

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxShellActivity;->switchTo(I)V

    .line 819
    return-void
.end method

.method private closeFind()V
    .locals 4

    .line 2161
    const-string v0, ""

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->findBar:Landroid/widget/LinearLayout;

    if-nez v1, :cond_0

    .line 2162
    return-void

    .line 2164
    :cond_0
    iget-boolean v1, p0, Lcom/termux/app/ux/UxBrowserPage;->findBarShown:Z

    .line 2165
    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/termux/app/ux/UxBrowserPage;->findBarShown:Z

    .line 2166
    iget v2, p0, Lcom/termux/app/ux/UxBrowserPage;->findSeq:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/termux/app/ux/UxBrowserPage;->findSeq:I

    .line 2167
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->findBar:Landroid/widget/LinearLayout;

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 2169
    :try_start_0
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->findInput:Landroid/widget/EditText;

    invoke-virtual {v2, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 2170
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->findCount:Landroid/widget/TextView;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2171
    if-eqz v1, :cond_1

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v0, :cond_1

    .line 2172
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getFinder()Lorg/mozilla/geckoview/SessionFinder;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/geckoview/SessionFinder;->clear()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2175
    :cond_1
    goto :goto_0

    .line 2174
    :catchall_0
    move-exception v0

    .line 2176
    :goto_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->hideKeyboard()V

    .line 2177
    return-void
.end method

.method private closeTab(I)V
    .locals 4

    .line 2423
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-gt v0, v2, :cond_0

    .line 2424
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v0, "\u81f3\u5c11\u4fdd\u7559\u4e00\u4e2a\u6807\u7b7e"

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 2425
    return-void

    .line 2428
    :cond_0
    :try_start_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->hideDevTools()V

    .line 2429
    iget v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activeTab:I

    if-ne p1, v0, :cond_1

    move v1, v2

    .line 2430
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoSession;

    .line 2431
    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->tabTitles:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge p1, v3, :cond_2

    .line 2432
    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->tabTitles:Ljava/util/List;

    invoke-interface {v3, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 2434
    :cond_2
    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->tabUrls:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge p1, v3, :cond_3

    .line 2435
    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->tabUrls:Ljava/util/List;

    invoke-interface {v3, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 2438
    :cond_3
    :try_start_1
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2440
    goto :goto_0

    .line 2439
    :catchall_0
    move-exception v0

    .line 2441
    :goto_0
    :try_start_2
    iget v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activeTab:I

    if-ge p1, v0, :cond_4

    .line 2442
    iget p1, p0, Lcom/termux/app/ux/UxBrowserPage;->activeTab:I

    sub-int/2addr p1, v2

    iput p1, p0, Lcom/termux/app/ux/UxBrowserPage;->activeTab:I

    goto :goto_1

    .line 2443
    :cond_4
    iget p1, p0, Lcom/termux/app/ux/UxBrowserPage;->activeTab:I

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_5

    .line 2444
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    sub-int/2addr p1, v2

    iput p1, p0, Lcom/termux/app/ux/UxBrowserPage;->activeTab:I

    .line 2446
    :cond_5
    :goto_1
    if-eqz v1, :cond_8

    .line 2447
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    iget v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activeTab:I

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/geckoview/GeckoSession;

    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 2448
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

    .line 2449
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

    .line 2450
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoView;->setSession(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 2451
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->animateTabSwap()V

    .line 2452
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->bindDelegates()V

    .line 2453
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->refreshAddressDisplay()V

    .line 2454
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->updateNewTabVisibility()V

    .line 2455
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->refreshNavButtons()V

    .line 2457
    :cond_8
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->refreshTabCounter()V

    .line 2458
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->saveTabState()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 2460
    goto :goto_3

    .line 2459
    :catchall_1
    move-exception p1

    .line 2461
    :goto_3
    return-void
.end method

.method private closeTabFromSheet(I)V
    .locals 2

    .line 2693
    if-ltz p1, :cond_2

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_0

    goto :goto_0

    .line 2696
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-gt v0, v1, :cond_1

    .line 2697
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->hideTabSheet()V

    .line 2698
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->resetToFreshTab()V

    .line 2699
    return-void

    .line 2701
    :cond_1
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBrowserPage;->closeTab(I)V

    .line 2702
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->refreshTabSheet()V

    .line 2703
    return-void

    .line 2694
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

    .line 3118
    if-nez p0, :cond_0

    .line 3119
    return-void

    .line 3122
    :cond_0
    :try_start_0
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3124
    goto :goto_0

    .line 3123
    :catchall_0
    move-exception p0

    .line 3125
    :goto_0
    return-void
.end method

.method private consumePendingUrl()V
    .locals 3

    .line 713
    sget-object v0, Lcom/termux/app/ux/UxBrowserPage;->sPendingUrl:Ljava/lang/String;

    .line 714
    const/4 v1, 0x0

    sput-object v1, Lcom/termux/app/ux/UxBrowserPage;->sPendingUrl:Ljava/lang/String;

    .line 715
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-nez v1, :cond_0

    goto :goto_1

    .line 719
    :cond_0
    :try_start_0
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->newTabView:Landroid/view/View;

    if-eqz v1, :cond_1

    .line 720
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->newTabView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 721
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->newTabView:Landroid/view/View;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 722
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->newTabView:Landroid/view/View;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2}, Landroid/view/View;->setAlpha(F)V

    .line 724
    :cond_1
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->hideKeyboard()V

    .line 725
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v1, v0}, Lorg/mozilla/geckoview/GeckoSession;->loadUri(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 727
    goto :goto_0

    .line 726
    :catchall_0
    move-exception v0

    .line 728
    :goto_0
    return-void

    .line 716
    :cond_2
    :goto_1
    return-void
.end method

.method private copyCurrentUrl()V
    .locals 3

    .line 3837
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "clipboard"

    .line 3838
    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxShellActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    .line 3839
    if-eqz v0, :cond_0

    .line 3840
    const-string v1, "url"

    invoke-virtual {p0}, Lcom/termux/app/ux/UxBrowserPage;->currentUrl()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 3841
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "\u5df2\u590d\u5236\u7f51\u5740"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3844
    :cond_0
    goto :goto_0

    .line 3843
    :catchall_0
    move-exception v0

    .line 3845
    :goto_0
    return-void
.end method

.method private copyToClipboard(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 2301
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v2, "clipboard"

    .line 2302
    invoke-virtual {v1, v2}, Lcom/termux/app/ux/UxShellActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/ClipboardManager;

    .line 2303
    if-eqz v1, :cond_0

    if-eqz p2, :cond_0

    .line 2304
    invoke-static {p1, p2}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p2

    invoke-virtual {v1, p2}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 2305
    iget-object p2, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5df2\u590d\u5236"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2309
    :cond_0
    goto :goto_0

    .line 2307
    :catchall_0
    move-exception p1

    .line 2308
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string p2, "\u590d\u5236\u5931\u8d25"

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 2310
    :goto_0
    return-void
.end method

.method private static describeTaskState(Lcom/termux/app/ux/UxDownloader$Task;)Ljava/lang/String;
    .locals 3

    .line 3811
    iget v0, p0, Lcom/termux/app/ux/UxDownloader$Task;->state:I

    packed-switch v0, :pswitch_data_0

    .line 3821
    const-string p0, "\u6392\u961f\u4e2d"

    return-object p0

    .line 3817
    :pswitch_0
    const-string p0, "\u5df2\u53d6\u6d88"

    return-object p0

    .line 3815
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

    .line 3813
    :pswitch_2
    const-string p0, "\u5b8c\u6210"

    return-object p0

    .line 3819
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

    .line 2569
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheetShown:Z

    .line 2570
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheetHost:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    .line 2571
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabScrim:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 2572
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheet:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 2573
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheetHost:Landroid/widget/FrameLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 2575
    :cond_0
    return-void
.end method

.method private downloadCurrentLink()V
    .locals 4

    .line 3794
    invoke-virtual {p0}, Lcom/termux/app/ux/UxBrowserPage;->currentUrl()Ljava/lang/String;

    move-result-object v0

    .line 3795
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

    .line 3799
    :cond_0
    invoke-static {v0}, Lcom/termux/app/ux/UxDownloader;->nameFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 3800
    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v3}, Lcom/termux/app/ux/UxShellActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v0, v2, v1}, Lcom/termux/app/ux/UxDownloader;->enqueue(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Lcom/termux/app/ux/UxDownloader$Task;

    move-result-object v0

    .line 3801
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

    .line 3802
    return-void

    .line 3796
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v2, "\u5f53\u524d\u9875\u9762\u65e0\u6cd5\u4e0b\u8f7d"

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 3797
    return-void
.end method

.method private downloadImage(Ljava/lang/String;)V
    .locals 3

    .line 2325
    const/4 v0, 0x0

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 2326
    invoke-virtual {p1, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "data:"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 2331
    :cond_0
    :try_start_0
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v1}, Lcom/termux/app/ux/UxShellActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 2332
    invoke-static {p1}, Lcom/termux/app/ux/UxDownloader;->nameFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 2331
    invoke-static {v1, p1, v2, v0}, Lcom/termux/app/ux/UxDownloader;->enqueue(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Lcom/termux/app/ux/UxDownloader$Task;

    .line 2333
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "\u5f00\u59cb\u4e0b\u8f7d\u56fe\u7247"

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2336
    goto :goto_0

    .line 2334
    :catchall_0
    move-exception p1

    .line 2335
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "\u4e0b\u8f7d\u56fe\u7247\u5931\u8d25"

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 2337
    :goto_0
    return-void

    .line 2327
    :cond_1
    :goto_1
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "\u6b64\u56fe\u7247\u4e0d\u652f\u6301\u4e0b\u8f7d"

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 2328
    return-void
.end method

.method private dp(F)I
    .locals 1

    .line 3883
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

    .line 3511
    const-class v0, Lcom/termux/app/ux/UxBrowserPage;

    monitor-enter v0

    .line 3512
    :try_start_0
    sget-object v1, Lcom/termux/app/ux/UxBrowserPage;->sFilePromptResult:Lorg/mozilla/geckoview/GeckoResult;

    .line 3513
    sget-object v2, Lcom/termux/app/ux/UxBrowserPage;->sFilePrompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;

    .line 3514
    const/4 v3, 0x0

    sput-object v3, Lcom/termux/app/ux/UxBrowserPage;->sFilePromptResult:Lorg/mozilla/geckoview/GeckoResult;

    .line 3515
    sput-object v3, Lcom/termux/app/ux/UxBrowserPage;->sFilePrompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;

    .line 3516
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 3517
    const/4 v0, 0x0

    if-eqz v1, :cond_a

    if-nez v2, :cond_0

    goto/16 :goto_6

    .line 3521
    :cond_0
    const/4 v4, 0x1

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    .line 3522
    :goto_0
    if-eqz p1, :cond_9

    if-nez v3, :cond_2

    goto/16 :goto_4

    .line 3526
    :cond_2
    invoke-virtual {p1}, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;

    move-result-object p0

    .line 3527
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    .line 3528
    if-eqz p0, :cond_6

    invoke-virtual {p0}, Landroid/content/ClipData;->getItemCount()I

    move-result v5

    if-le v5, v4, :cond_6

    .line 3529
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 3530
    move v5, v0

    :goto_1
    invoke-virtual {p0}, Landroid/content/ClipData;->getItemCount()I

    move-result v6

    if-ge v5, v6, :cond_4

    .line 3531
    invoke-virtual {p0, v5}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/ClipData$Item;->getUri()Landroid/net/Uri;

    move-result-object v6

    .line 3532
    if-eqz v6, :cond_3

    .line 3533
    invoke-virtual {p1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 3530
    :cond_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 3536
    :cond_4
    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_5

    .line 3537
    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;->dismiss()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/termux/app/ux/UxBrowserPage;->completePrompt(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;)V

    goto :goto_2

    .line 3539
    :cond_5
    new-array p0, v0, [Landroid/net/Uri;

    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Landroid/net/Uri;

    invoke-virtual {v2, v3, p0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;->confirm(Landroid/content/Context;[Landroid/net/Uri;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/termux/app/ux/UxBrowserPage;->completePrompt(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;)V

    .line 3541
    :goto_2
    goto :goto_3

    :cond_6
    if-eqz p1, :cond_7

    .line 3542
    invoke-virtual {v2, v3, p1}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;->confirm(Landroid/content/Context;Landroid/net/Uri;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/termux/app/ux/UxBrowserPage;->completePrompt(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;)V

    goto :goto_3

    .line 3543
    :cond_7
    if-eqz p0, :cond_8

    invoke-virtual {p0}, Landroid/content/ClipData;->getItemCount()I

    move-result p1

    if-ne p1, v4, :cond_8

    .line 3544
    invoke-virtual {p0, v0}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/ClipData$Item;->getUri()Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_8

    .line 3545
    invoke-virtual {p0, v0}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/ClipData$Item;->getUri()Landroid/net/Uri;

    move-result-object p0

    invoke-virtual {v2, v3, p0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;->confirm(Landroid/content/Context;Landroid/net/Uri;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/termux/app/ux/UxBrowserPage;->completePrompt(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;)V

    goto :goto_3

    .line 3547
    :cond_8
    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;->dismiss()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/termux/app/ux/UxBrowserPage;->completePrompt(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;)V

    .line 3551
    :goto_3
    goto :goto_5

    .line 3523
    :cond_9
    :goto_4
    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;->dismiss()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/termux/app/ux/UxBrowserPage;->completePrompt(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 3524
    return v4

    .line 3549
    :catchall_0
    move-exception p0

    .line 3550
    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;->dismiss()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/termux/app/ux/UxBrowserPage;->completePrompt(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;)V

    .line 3552
    :goto_5
    return v4

    .line 3518
    :cond_a
    :goto_6
    return v0

    .line 3516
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

    .line 3636
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->devPanel:Landroid/view/View;

    if-nez v0, :cond_0

    .line 3637
    return-void

    .line 3639
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->devPanel:Landroid/view/View;

    .line 3640
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->devPanel:Landroid/view/View;

    .line 3642
    :try_start_0
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 3643
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    .line 3644
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    .line 3645
    const v2, 0x3f75c28f    # 0.96f

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    .line 3646
    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    .line 3647
    const-wide/16 v2, 0x96

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    new-instance v2, Landroid/view/animation/AccelerateInterpolator;

    const v3, 0x3fb33333    # 1.4f

    invoke-direct {v2, v3}, Landroid/view/animation/AccelerateInterpolator;-><init>(F)V

    .line 3648
    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    new-instance v2, Lcom/termux/app/ux/UxBrowserPage$67;

    invoke-direct {v2, p0, v0}, Lcom/termux/app/ux/UxBrowserPage$67;-><init>(Lcom/termux/app/ux/UxBrowserPage;Landroid/view/View;)V

    .line 3649
    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    .line 3659
    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3667
    goto :goto_0

    .line 3660
    :catchall_0
    move-exception v1

    .line 3662
    :try_start_1
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->floatHost:Landroid/widget/FrameLayout;

    if-eqz v1, :cond_1

    .line 3663
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->floatHost:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 3666
    :cond_1
    goto :goto_0

    .line 3665
    :catchall_1
    move-exception v0

    .line 3668
    :goto_0
    return-void
.end method

.method private hideKeyboard()V
    .locals 3

    .line 1828
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "input_method"

    .line 1829
    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxShellActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 1830
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    if-eqz v1, :cond_0

    .line 1831
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1834
    :cond_0
    goto :goto_0

    .line 1833
    :catchall_0
    move-exception v0

    .line 1835
    :goto_0
    return-void
.end method

.method private hideNotice()V
    .locals 2

    .line 1819
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    .line 1820
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1823
    :cond_0
    goto :goto_0

    .line 1822
    :catchall_0
    move-exception v0

    .line 1824
    :goto_0
    return-void
.end method

.method private hideTabSheet()V
    .locals 4

    .line 2546
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheetHost:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheetShown:Z

    if-nez v0, :cond_0

    goto :goto_0

    .line 2549
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheetShown:Z

    .line 2550
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabScrim:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 2551
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheet:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 2552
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

    .line 2553
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheet:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 2554
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 2555
    const/high16 v1, 0x41d00000    # 26.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 2556
    const-wide/16 v1, 0xa0

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Landroid/view/animation/AccelerateInterpolator;

    const v2, 0x3fb33333    # 1.4f

    invoke-direct {v1, v2}, Landroid/view/animation/AccelerateInterpolator;-><init>(F)V

    .line 2557
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$46;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxBrowserPage$46;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    .line 2558
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 2564
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 2565
    return-void

    .line 2547
    :cond_1
    :goto_0
    return-void
.end method

.method private historyPrefs()Landroid/content/SharedPreferences;
    .locals 3

    .line 2998
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "ux_browser_history"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/termux/app/ux/UxShellActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private static hostOf(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 1065
    nop

    .line 1066
    :try_start_0
    const-string v0, "://"

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    .line 1067
    if-ltz v0, :cond_0

    .line 1068
    add-int/lit8 v0, v0, 0x3

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 1067
    :cond_0
    move-object v0, p0

    .line 1070
    :goto_0
    const/16 v1, 0x2f

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 1071
    if-ltz v1, :cond_1

    .line 1072
    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 1074
    :cond_1
    const-string v1, "www."

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1075
    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1077
    :cond_2
    return-object v0

    .line 1078
    :catchall_0
    move-exception v0

    .line 1079
    return-object p0
.end method

.method private static humanSize(J)Ljava/lang/String;
    .locals 4

    .line 3826
    const-wide/16 v0, 0x400

    cmp-long v2, p0, v0

    if-gez v2, :cond_0

    .line 3827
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

    .line 3829
    :cond_0
    const-wide/32 v2, 0x100000

    cmp-long v2, p0, v2

    if-gez v2, :cond_1

    .line 3830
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

    .line 3832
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

    .line 1153
    const-string v0, ""

    const/4 v1, 0x1

    :try_start_0
    sget-object v2, Lcom/termux/app/ux/UxBrowserPage;->sRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    const/4 v3, 0x0

    if-nez v2, :cond_0

    .line 1158
    invoke-static {}, Lcom/termux/app/ux/UxLocalProxy;->get()Lcom/termux/app/ux/UxLocalProxy;

    move-result-object v2

    iget-object v4, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v4}, Lcom/termux/app/ux/UxShellActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/termux/app/ux/UxLocalProxy;->start(Landroid/content/Context;)Z

    move-result v2

    .line 1165
    new-instance v4, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    invoke-direct {v4}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;-><init>()V

    .line 1166
    invoke-virtual {v4, v1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->javaScriptEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v4

    .line 1167
    invoke-virtual {v4, v3}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->remoteDebuggingEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v4

    .line 1168
    invoke-virtual {v4, v3}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->loginAutofillEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v4

    .line 1169
    invoke-virtual {v4, v3}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->creditCardSecurityCodeEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v4

    .line 1170
    invoke-virtual {v4, v3}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->isolatedProcessEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v4

    .line 1171
    invoke-virtual {v4, v3}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->appZygoteProcessEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v4

    .line 1172
    invoke-virtual {v4, v3}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->extensionsProcessEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v4

    .line 1190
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

    .line 1191
    invoke-virtual {v4, v5}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->arguments([Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v4

    .line 1197
    invoke-virtual {v4}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->build()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v4

    check-cast v4, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 1198
    iget-object v5, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v5}, Lcom/termux/app/ux/UxShellActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5, v4}, Lorg/mozilla/geckoview/GeckoRuntime;->create(Landroid/content/Context;Lorg/mozilla/geckoview/GeckoRuntimeSettings;)Lorg/mozilla/geckoview/GeckoRuntime;

    move-result-object v4

    sput-object v4, Lcom/termux/app/ux/UxBrowserPage;->sRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    .line 1199
    sget-object v4, Lcom/termux/app/ux/UxBrowserPage;->sRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    invoke-static {v4}, Lcom/termux/app/ux/UxWebDebug;->install(Lorg/mozilla/geckoview/GeckoRuntime;)V

    .line 1203
    if-eqz v2, :cond_0

    .line 1204
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->applyProxyPrefs()V

    .line 1207
    :cond_0
    new-instance v2, Lorg/mozilla/geckoview/GeckoSession;

    invoke-direct {v2}, Lorg/mozilla/geckoview/GeckoSession;-><init>()V

    iput-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 1208
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    sget-object v4, Lcom/termux/app/ux/UxBrowserPage;->sRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    invoke-virtual {v2, v4}, Lorg/mozilla/geckoview/GeckoSession;->open(Lorg/mozilla/geckoview/GeckoRuntime;)V

    .line 1209
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v2, v1}, Lorg/mozilla/geckoview/GeckoSession;->setActive(Z)V

    .line 1210
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 1211
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabTitles:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 1212
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabUrls:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 1213
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    iget-object v4, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1214
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabTitles:Ljava/util/List;

    const-string v4, "\u65b0\u6807\u7b7e"

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1215
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabUrls:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1216
    iput v3, p0, Lcom/termux/app/ux/UxBrowserPage;->activeTab:I

    .line 1217
    iput-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->lastUrl:Ljava/lang/String;

    .line 1218
    iput-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->currentTitle:Ljava/lang/String;

    .line 1221
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->uaPrefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "desktop"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->desktopUa:Z

    .line 1222
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->applyUaMode()V

    .line 1224
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->bindDelegates()V

    .line 1226
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0, v2}, Lorg/mozilla/geckoview/GeckoView;->setSession(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 1227
    iput-boolean v1, p0, Lcom/termux/app/ux/UxBrowserPage;->sessionReady:Z

    .line 1231
    invoke-static {}, Lcom/termux/app/ux/UxLocalProxy;->get()Lcom/termux/app/ux/UxLocalProxy;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/termux/app/ux/UxLocalProxy;->reload(Landroid/content/Context;)V

    .line 1233
    iget-boolean p1, p0, Lcom/termux/app/ux/UxBrowserPage;->loadRequested:Z

    if-nez p1, :cond_1

    .line 1234
    iput-boolean v1, p0, Lcom/termux/app/ux/UxBrowserPage;->loadRequested:Z

    .line 1235
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->restoreLastTabs()Z

    move-result p1

    if-nez p1, :cond_1

    .line 1236
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    const-string v0, "https://www.bing.com/"

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoSession;->loadUri(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1246
    :cond_1
    goto :goto_0

    .line 1239
    :catchall_0
    move-exception v0

    move-object p1, v0

    .line 1241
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

    .line 1242
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 1243
    const-string v0, "UxBrowser"

    const-string v1, "GeckoView init failed"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1245
    goto :goto_0

    .line 1244
    :catchall_1
    move-exception v0

    .line 1247
    :goto_0
    return-void
.end method

.method private isBookmarked(Ljava/lang/String;)Z
    .locals 6

    .line 3747
    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 3748
    return v0

    .line 3750
    :cond_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->loadBookmarks()[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    move v3, v0

    :goto_0
    if-ge v3, v2, :cond_3

    aget-object v4, v1, v3

    .line 3751
    const/16 v5, 0x9

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    .line 3752
    if-ltz v5, :cond_1

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    .line 3753
    :cond_1
    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 3754
    const/4 p1, 0x1

    return p1

    .line 3750
    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 3757
    :cond_3
    return v0
.end method

.method private static isDownloadUrl(Ljava/lang/String;)Z
    .locals 32

    .line 1716
    move-object/from16 v0, p0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 1717
    return v1

    .line 1719
    :cond_0
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 1720
    const/16 v2, 0x3f

    invoke-virtual {v0, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    .line 1721
    if-lez v2, :cond_1

    .line 1722
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 1724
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

    .line 1730
    move v3, v1

    :goto_0
    const/16 v4, 0x1e

    if-ge v3, v4, :cond_3

    aget-object v4, v2, v3

    .line 1731
    invoke-virtual {v0, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 1732
    const/4 v0, 0x1

    return v0

    .line 1730
    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1735
    :cond_3
    return v1
.end method

.method private loadBookmarks()[Ljava/lang/String;
    .locals 4

    .line 3720
    const/4 v0, 0x0

    :try_start_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->bmPrefs()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "items"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 3721
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 3724
    :cond_0
    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 3722
    :cond_1
    :goto_0
    new-array v0, v0, [Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 3725
    :catchall_0
    move-exception v1

    .line 3726
    new-array v0, v0, [Ljava/lang/String;

    return-object v0
.end method

.method private loadHistory()[Ljava/lang/String;
    .locals 7

    .line 3047
    const/4 v0, 0x0

    :try_start_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->historyPrefs()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "items"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 3048
    if-eqz v1, :cond_3

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_1

    .line 3051
    :cond_0
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 3052
    const-string v3, "\n"

    invoke-virtual {v1, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v3, v1

    move v4, v0

    :goto_0
    if-ge v4, v3, :cond_2

    aget-object v5, v1, v4

    .line 3053
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_1

    .line 3054
    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 3052
    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 3057
    :cond_2
    new-array v1, v0, [Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    return-object v1

    .line 3049
    :cond_3
    :goto_1
    new-array v0, v0, [Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 3058
    :catchall_0
    move-exception v1

    .line 3059
    new-array v0, v0, [Ljava/lang/String;

    return-object v0
.end method

.method private menuDivider(Landroid/widget/LinearLayout;)V
    .locals 4

    .line 2013
    new-instance v0, Landroid/view/View;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 2014
    sget v1, Lcom/termux/app/ux/UxTokens;->BORDER:I

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 2015
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    .line 2016
    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v2

    const/4 v3, 0x1

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    const/4 v3, -0x1

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2017
    const/high16 v2, 0x40a00000    # 5.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 2018
    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 2019
    const/high16 v2, 0x41600000    # 14.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 2020
    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 2021
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2022
    return-void
.end method

.method private menuRow(Landroid/widget/LinearLayout;Landroid/widget/PopupWindow;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 4

    .line 1987
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1988
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1989
    const/high16 p3, 0x41600000    # 14.0f

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1990
    sget p3, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1991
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

    .line 1992
    const/4 p3, 0x1

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setClickable(Z)V

    .line 1993
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->selectableBg()Landroid/graphics/drawable/Drawable;

    move-result-object p3

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1994
    new-instance p3, Lcom/termux/app/ux/UxBrowserPage$35;

    invoke-direct {p3, p0, p2, p4}, Lcom/termux/app/ux/UxBrowserPage$35;-><init>(Lcom/termux/app/ux/UxBrowserPage;Landroid/widget/PopupWindow;Ljava/lang/Runnable;)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2008
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x1

    const/4 p4, -0x2

    invoke-direct {p2, p3, p4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2010
    return-void
.end method

.method private navIcon(Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/ImageView;
    .locals 4

    .line 875
    new-instance v0, Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 876
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBrowserPage;->resDrawable(Ljava/lang/String;)I

    move-result p1

    .line 877
    if-eqz p1, :cond_0

    .line 878
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 880
    :cond_0
    iget p1, p0, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 881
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

    .line 882
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setClickable(Z)V

    .line 883
    invoke-virtual {v0, p2}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 884
    invoke-virtual {v0, p3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 885
    return-object v0
.end method

.method private newTab(Ljava/lang/String;)V
    .locals 5

    .line 2371
    :try_start_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->hideDevTools()V

    .line 2372
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoSession;-><init>()V

    .line 2373
    sget-object v1, Lcom/termux/app/ux/UxBrowserPage;->sRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession;->open(Lorg/mozilla/geckoview/GeckoRuntime;)V

    .line 2374
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession;->setActive(Z)V

    .line 2375
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2376
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabTitles:Ljava/util/List;

    const-string v3, "\u65b0\u6807\u7b7e"

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2377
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

    .line 2378
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    sub-int/2addr v2, v1

    iput v2, p0, Lcom/termux/app/ux/UxBrowserPage;->activeTab:I

    .line 2379
    iput-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 2380
    if-eqz p1, :cond_1

    move-object v1, p1

    goto :goto_1

    :cond_1
    move-object v1, v3

    :goto_1
    iput-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->lastUrl:Ljava/lang/String;

    .line 2381
    iput-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->currentTitle:Ljava/lang/String;

    .line 2382
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->bindDelegates()V

    .line 2383
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    invoke-virtual {v1, v0}, Lorg/mozilla/geckoview/GeckoView;->setSession(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 2384
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->animateTabSwap()V

    .line 2385
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->refreshAddressDisplay()V

    .line 2386
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    .line 2387
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoSession;->loadUri(Ljava/lang/String;)V

    goto :goto_2

    .line 2389
    :cond_2
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->showNewTabPage()V

    .line 2391
    :goto_2
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->refreshTabCounter()V

    .line 2392
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->refreshNavButtons()V

    .line 2393
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->saveTabState()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2396
    goto :goto_3

    .line 2394
    :catchall_0
    move-exception p1

    .line 2395
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v0, "\u65b0\u5efa\u6807\u7b7e\u5931\u8d25"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 2397
    :goto_3
    return-void
.end method

.method private normalize(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 1699
    const-string v0, "http://"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "https://"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 1700
    const-string v1, "file://"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "about:"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 1703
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

    .line 1704
    :goto_0
    if-eqz v1, :cond_2

    .line 1705
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1708
    :cond_2
    :try_start_0
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v1, p1}, Lcom/termux/app/ux/UxBrowserPage;->searchUrl(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    .line 1709
    :catchall_0
    move-exception v1

    .line 1710
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1701
    :cond_3
    :goto_1
    return-object p1
.end method

.method public static normalizeSearchTemplate(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 339
    const-string v0, ""

    if-nez p0, :cond_0

    move-object p0, v0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 340
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 341
    const-string p0, "https://www.bing.com/search?q=%s"

    return-object p0

    .line 343
    :cond_1
    const-string v1, "%s"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 344
    return-object p0

    .line 346
    :cond_2
    const-string v2, "{query}"

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 347
    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 349
    :cond_3
    const-string v2, "{q}"

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 350
    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 352
    :cond_4
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "?"

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-virtual {p0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_5

    const-string v2, "&"

    invoke-virtual {p0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_6

    :cond_5
    goto :goto_1

    :cond_6
    move-object v0, v2

    :goto_1
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "q=%s"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private openBackgroundTab(Ljava/lang/String;)V
    .locals 5

    .line 2341
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lcom/termux/app/ux/UxBrowserPage;->sRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    if-nez v0, :cond_0

    goto :goto_1

    .line 2345
    :cond_0
    const/4 v0, 0x0

    :try_start_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->hideDevTools()V

    .line 2346
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 2347
    new-instance v2, Lorg/mozilla/geckoview/GeckoSession;

    invoke-direct {v2}, Lorg/mozilla/geckoview/GeckoSession;-><init>()V

    .line 2348
    sget-object v3, Lcom/termux/app/ux/UxBrowserPage;->sRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    invoke-virtual {v2, v3}, Lorg/mozilla/geckoview/GeckoSession;->open(Lorg/mozilla/geckoview/GeckoRuntime;)V

    .line 2349
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lorg/mozilla/geckoview/GeckoSession;->setActive(Z)V

    .line 2350
    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2351
    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->tabTitles:Ljava/util/List;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->hostOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2352
    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->tabUrls:Ljava/util/List;

    invoke-interface {v3, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2356
    iput-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 2357
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->bindDelegates()V

    .line 2358
    iput-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 2359
    invoke-virtual {v2, p1}, Lorg/mozilla/geckoview/GeckoSession;->loadUri(Ljava/lang/String;)V

    .line 2360
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->refreshTabCounter()V

    .line 2361
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->saveTabState()V

    .line 2362
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "\u5df2\u5728\u540e\u53f0\u6253\u5f00\u6807\u7b7e"

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2365
    goto :goto_0

    .line 2363
    :catchall_0
    move-exception p1

    .line 2364
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "\u540e\u53f0\u6253\u5f00\u5931\u8d25"

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 2366
    :goto_0
    return-void

    .line 2342
    :cond_1
    :goto_1
    return-void
.end method

.method private openInSystemBrowser(Ljava/lang/String;)V
    .locals 2

    .line 1796
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 1797
    const/high16 p1, 0x10000000

    invoke-virtual {v0, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1798
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {p1, v0}, Lcom/termux/app/ux/UxShellActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1801
    goto :goto_0

    .line 1799
    :catchall_0
    move-exception p1

    .line 1800
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v0, "\u6ca1\u6709\u53ef\u7528\u7684\u7cfb\u7edf\u6d4f\u89c8\u5668"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1802
    :goto_0
    return-void
.end method

.method private panelItem(Landroid/app/Dialog;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Runnable;)Landroid/view/View;
    .locals 6

    .line 2951
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2952
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2953
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2954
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

    .line 2955
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 2956
    invoke-virtual {v0, p3}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 2957
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->selectableBg()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2958
    new-instance v2, Lcom/termux/app/ux/UxBrowserPage$62;

    invoke-direct {v2, p0, p1, p5}, Lcom/termux/app/ux/UxBrowserPage$62;-><init>(Lcom/termux/app/ux/UxBrowserPage;Landroid/app/Dialog;Ljava/lang/Runnable;)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2971
    new-instance p1, Landroid/widget/ImageView;

    iget-object p5, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {p1, p5}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 2972
    invoke-direct {p0, p2}, Lcom/termux/app/ux/UxBrowserPage;->resDrawable(Ljava/lang/String;)I

    move-result p2

    .line 2973
    if-eqz p2, :cond_0

    .line 2974
    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 2976
    :cond_0
    invoke-virtual {p1, p4}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 2977
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p4, 0x41b80000    # 23.0f

    invoke-direct {p0, p4}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result p5

    invoke-direct {p0, p4}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result p4

    invoke-direct {p2, p5, p4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2979
    new-instance p1, Landroid/widget/TextView;

    iget-object p2, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {p1, p2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2980
    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2981
    const/high16 p2, 0x41300000    # 11.0f

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2982
    iget p2, p0, Lcom/termux/app/ux/UxBrowserPage;->textDim:I

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2983
    const/16 p2, 0x11

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setGravity(I)V

    .line 2984
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 2985
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x1

    const/4 p4, -0x2

    invoke-direct {p2, p3, p4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2987
    const/high16 p3, 0x40c00000    # 6.0f

    invoke-direct {p0, p3}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result p3

    iput p3, p2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 2988
    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2990
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, 0x0

    const/high16 p3, 0x3f800000    # 1.0f

    invoke-direct {p1, p2, p4, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2992
    return-object v0
.end method

.method private panelItem(Landroid/app/Dialog;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;
    .locals 6

    .line 2946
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

    .line 2931
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2932
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2933
    const/16 v1, 0x30

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2934
    return-object v0
.end method

.method private pillBg()Landroid/graphics/drawable/GradientDrawable;
    .locals 3

    .line 1885
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1886
    iget v1, p0, Lcom/termux/app/ux/UxBrowserPage;->pageBg:I

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1887
    const/high16 v1, 0x41a00000    # 20.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1888
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v1

    iget v2, p0, Lcom/termux/app/ux/UxBrowserPage;->stroke:I

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1889
    return-object v0
.end method

.method private promptTitle(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 3129
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 3130
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 3132
    :cond_0
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->currentTitle:Ljava/lang/String;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->currentTitle:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_1

    .line 3133
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->currentTitle:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 3135
    :cond_1
    invoke-virtual {p0}, Lcom/termux/app/ux/UxBrowserPage;->currentUrl()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->hostOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 3136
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

    .line 1740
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

    .line 3002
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

    .line 3003
    const-string v0, "http"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_9

    .line 3007
    :cond_0
    if-nez p2, :cond_1

    :try_start_0
    const-string p2, ""

    goto :goto_0

    :cond_1
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    .line 3008
    :goto_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->loadHistory()[Ljava/lang/String;

    move-result-object v0

    .line 3010
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const/16 v2, 0x9

    const/4 v3, 0x0

    if-eqz v1, :cond_4

    .line 3011
    array-length v1, v0

    move v4, v3

    :goto_1
    if-ge v4, v1, :cond_4

    aget-object v5, v0, v4

    .line 3012
    if-nez v5, :cond_2

    .line 3013
    goto :goto_2

    .line 3015
    :cond_2
    invoke-virtual {v5, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    .line 3016
    if-ltz v6, :cond_3

    add-int/lit8 v7, v6, 0x1

    invoke-virtual {v5, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 3017
    invoke-virtual {v5, v3, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    .line 3018
    goto :goto_3

    .line 3011
    :cond_3
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 3022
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

    .line 3023
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 p2, 0xa

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 3024
    nop

    .line 3025
    array-length v4, v0

    move v5, v3

    :goto_4
    if-ge v3, v4, :cond_b

    aget-object v6, v0, v3

    .line 3026
    if-eqz v6, :cond_a

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_6

    .line 3027
    goto :goto_6

    .line 3029
    :cond_6
    invoke-virtual {v6, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    .line 3030
    if-ltz v7, :cond_7

    add-int/lit8 v7, v7, 0x1

    invoke-virtual {v6, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    goto :goto_5

    :cond_7
    move-object v7, v6

    .line 3031
    :goto_5
    invoke-virtual {v7, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_8

    .line 3032
    goto :goto_6

    .line 3034
    :cond_8
    const/16 v7, 0xc7

    if-lt v5, v7, :cond_9

    .line 3035
    goto :goto_7

    .line 3037
    :cond_9
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 3038
    add-int/lit8 v5, v5, 0x1

    .line 3025
    :cond_a
    :goto_6
    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    .line 3040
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

    .line 3042
    goto :goto_8

    .line 3041
    :catchall_0
    move-exception p1

    .line 3043
    :goto_8
    return-void

    .line 3004
    :cond_c
    :goto_9
    return-void
.end method

.method private refreshAddressDisplay()V
    .locals 2

    .line 1139
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->hasFocus()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    .line 1142
    :cond_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->rawUrl()Ljava/lang/String;

    move-result-object v0

    .line 1143
    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "about:blank"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_1

    .line 1147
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

    .line 1148
    :cond_3
    :goto_0
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1149
    return-void

    .line 1144
    :cond_4
    :goto_1
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1145
    return-void

    .line 1140
    :cond_5
    :goto_2
    return-void
.end method

.method private refreshNavButtons()V
    .locals 4

    .line 1648
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->back:Landroid/widget/ImageView;

    const/high16 v1, 0x3f800000    # 1.0f

    const v2, 0x3eb33333    # 0.35f

    if-eqz v0, :cond_1

    .line 1649
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->back:Landroid/widget/ImageView;

    iget-boolean v3, p0, Lcom/termux/app/ux/UxBrowserPage;->canGoBack:Z

    if-eqz v3, :cond_0

    move v3, v1

    goto :goto_0

    :cond_0
    move v3, v2

    :goto_0
    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 1651
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->forward:Landroid/widget/ImageView;

    if-eqz v0, :cond_3

    .line 1652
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

    .line 1655
    :cond_3
    goto :goto_2

    .line 1654
    :catchall_0
    move-exception v0

    .line 1656
    :goto_2
    return-void
.end method

.method private refreshTabCounter()V
    .locals 3

    .line 920
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabCounterView:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 921
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabCounterView:Landroid/widget/TextView;

    const/4 v1, 0x1

    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->tabCount()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 923
    :cond_0
    return-void
.end method

.method private refreshTabSheet()V
    .locals 16

    .line 2579
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/termux/app/ux/UxBrowserPage;->tabRows:Landroid/widget/LinearLayout;

    if-nez v1, :cond_0

    .line 2580
    return-void

    .line 2582
    :cond_0
    iget-object v1, v0, Lcom/termux/app/ux/UxBrowserPage;->tabRows:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 2583
    iget-object v1, v0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    .line 2584
    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_e

    .line 2585
    nop

    .line 2586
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

    .line 2587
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

    .line 2588
    :goto_2
    if-eqz v7, :cond_3

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_4

    .line 2589
    :cond_3
    const-string v7, "\u65b0\u6807\u7b7e"

    .line 2591
    :cond_4
    iget v8, v0, Lcom/termux/app/ux/UxBrowserPage;->activeTab:I

    const/4 v9, 0x1

    if-ne v3, v8, :cond_5

    move v8, v9

    goto :goto_3

    :cond_5
    move v8, v2

    .line 2593
    :goto_3
    new-instance v10, Landroid/widget/LinearLayout;

    iget-object v11, v0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v10, v11}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2594
    invoke-virtual {v10, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2595
    const/16 v11, 0x10

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2596
    const/high16 v11, 0x41900000    # 18.0f

    invoke-direct {v0, v11}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v11

    const/high16 v12, 0x40c00000    # 6.0f

    invoke-direct {v0, v12}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v12

    invoke-virtual {v10, v11, v2, v12, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2597
    invoke-virtual {v10, v9}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 2598
    invoke-direct {v0}, Lcom/termux/app/ux/UxBrowserPage;->selectableBg()Landroid/graphics/drawable/Drawable;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2599
    const/high16 v11, 0x41400000    # 12.0f

    if-eqz v8, :cond_6

    .line 2601
    new-instance v12, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v12}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 2602
    iget v13, v0, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    const v14, 0xffffff

    and-int/2addr v13, v14

    const/high16 v14, 0x14000000

    or-int/2addr v13, v14

    invoke-virtual {v12, v13}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 2603
    invoke-direct {v0, v11}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v13

    int-to-float v13, v13

    invoke-virtual {v12, v13}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 2604
    invoke-virtual {v10, v12}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2606
    :cond_6
    new-instance v12, Lcom/termux/app/ux/UxBrowserPage$47;

    invoke-direct {v12, v0, v3}, Lcom/termux/app/ux/UxBrowserPage$47;-><init>(Lcom/termux/app/ux/UxBrowserPage;I)V

    invoke-virtual {v10, v12}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2613
    new-instance v12, Landroid/widget/FrameLayout;

    iget-object v13, v0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v12, v13}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 2614
    new-instance v13, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v13}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 2615
    iget v14, v0, Lcom/termux/app/ux/UxBrowserPage;->stroke:I

    invoke-virtual {v13, v14}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 2616
    const/high16 v14, 0x41000000    # 8.0f

    invoke-direct {v0, v14}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v14

    int-to-float v14, v14

    invoke-virtual {v13, v14}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 2617
    invoke-virtual {v12, v13}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2619
    new-instance v13, Landroid/widget/TextView;

    iget-object v14, v0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v13, v14}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2620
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

    .line 2621
    :goto_4
    if-nez v5, :cond_9

    goto :goto_5

    :cond_9
    move-object v6, v5

    :goto_5
    invoke-static {v6}, Lcom/termux/app/ux/UxBrowserPage;->hostOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 2622
    if-eqz v14, :cond_a

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v15

    if-nez v15, :cond_a

    .line 2623
    invoke-virtual {v6, v2, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    sget-object v15, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v6, v15}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    goto :goto_6

    :cond_a
    const-string v6, "\u65b0"

    .line 2622
    :goto_6
    invoke-virtual {v13, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2624
    invoke-virtual {v13, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2625
    const/16 v6, 0x11

    invoke-virtual {v13, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 2626
    iget v11, v0, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    invoke-virtual {v13, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2627
    const-string v11, "sans-serif-medium"

    invoke-static {v11, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v15

    invoke-virtual {v13, v15}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 2628
    new-instance v15, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v15, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v12, v13, v15}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2631
    new-instance v15, Landroid/widget/ImageView;

    iget-object v6, v0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v15, v6}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 2632
    sget-object v6, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v15, v6}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 2633
    const/high16 v6, 0x40a00000    # 5.0f

    invoke-direct {v0, v6}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v6

    .line 2634
    invoke-virtual {v15, v6, v6, v6, v6}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 2635
    const/4 v6, 0x4

    invoke-virtual {v15, v6}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 2636
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v6, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v12, v15, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2638
    if-eqz v14, :cond_b

    .line 2639
    iget-object v6, v0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    new-instance v14, Lcom/termux/app/ux/UxBrowserPage$48;

    invoke-direct {v14, v0, v15, v13}, Lcom/termux/app/ux/UxBrowserPage$48;-><init>(Lcom/termux/app/ux/UxBrowserPage;Landroid/widget/ImageView;Landroid/widget/TextView;)V

    invoke-static {v6, v5, v14}, Lcom/termux/app/ux/UxSiteIcon;->load(Landroid/content/Context;Ljava/lang/String;Lcom/termux/app/ux/UxSiteIcon$Callback;)V

    .line 2650
    :cond_b
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x41e00000    # 28.0f

    invoke-direct {v0, v6}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v13

    invoke-direct {v0, v6}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v6

    invoke-direct {v5, v13, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2651
    const/high16 v6, 0x41600000    # 14.0f

    invoke-direct {v0, v6}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 2652
    invoke-virtual {v10, v12, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2654
    new-instance v5, Landroid/widget/TextView;

    iget-object v6, v0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v5, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2655
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2656
    invoke-virtual {v5, v9}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 2657
    sget-object v6, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 2658
    const/high16 v6, 0x41700000    # 15.0f

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2659
    if-eqz v8, :cond_c

    iget v6, v0, Lcom/termux/app/ux/UxBrowserPage;->accent:I

    goto :goto_7

    :cond_c
    iget v6, v0, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    :goto_7
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2660
    if-eqz v8, :cond_d

    .line 2661
    invoke-static {v11, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v6

    goto :goto_8

    :cond_d
    sget-object v6, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    .line 2660
    :goto_8
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 2662
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v6, v2, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v10, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2665
    new-instance v5, Landroid/widget/TextView;

    iget-object v6, v0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v5, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2666
    const-string v6, "\u00d7"

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2667
    const/high16 v6, 0x41b00000    # 22.0f

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2668
    const/16 v6, 0x11

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 2669
    iget v6, v0, Lcom/termux/app/ux/UxBrowserPage;->textDim:I

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2670
    invoke-virtual {v5, v9}, Landroid/widget/TextView;->setClickable(Z)V

    .line 2671
    const-string v6, "\u5173\u95ed\u6807\u7b7e"

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 2672
    new-instance v6, Lcom/termux/app/ux/UxBrowserPage$49;

    invoke-direct {v6, v0, v3}, Lcom/termux/app/ux/UxBrowserPage$49;-><init>(Lcom/termux/app/ux/UxBrowserPage;I)V

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2677
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x42300000    # 44.0f

    invoke-direct {v0, v7}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v7

    const/high16 v8, 0x42400000    # 48.0f

    invoke-direct {v0, v8}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v8

    invoke-direct {v6, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2679
    iget-object v5, v0, Lcom/termux/app/ux/UxBrowserPage;->tabRows:Landroid/widget/LinearLayout;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    .line 2680
    const/high16 v7, 0x42600000    # 56.0f

    invoke-direct {v0, v7}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v7

    invoke-direct {v6, v4, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2679
    invoke-virtual {v5, v10, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2584
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    .line 2683
    :cond_e
    iget-object v2, v0, Lcom/termux/app/ux/UxBrowserPage;->tabScroll:Landroid/widget/ScrollView;

    if-eqz v2, :cond_f

    .line 2684
    iget-object v2, v0, Lcom/termux/app/ux/UxBrowserPage;->tabScroll:Landroid/widget/ScrollView;

    invoke-virtual {v2}, Landroid/widget/ScrollView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    .line 2685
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

    .line 2686
    iget-object v1, v0, Lcom/termux/app/ux/UxBrowserPage;->tabScroll:Landroid/widget/ScrollView;

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2688
    :cond_f
    iget-object v1, v0, Lcom/termux/app/ux/UxBrowserPage;->tabRows:Landroid/widget/LinearLayout;

    invoke-static {v1}, Lcom/termux/app/ux/UxPageAnim;->installClickFeedback(Landroid/view/View;)V

    .line 2689
    return-void
.end method

.method public static requestOpenUrl(Ljava/lang/String;)V
    .locals 0

    .line 379
    sput-object p0, Lcom/termux/app/ux/UxBrowserPage;->sPendingUrl:Ljava/lang/String;

    .line 380
    return-void
.end method

.method public static requestUaReload()V
    .locals 1

    .line 387
    const/4 v0, 0x1

    sput-boolean v0, Lcom/termux/app/ux/UxBrowserPage;->sPendingUaReload:Z

    .line 388
    return-void
.end method

.method private resDrawable(Ljava/lang/String;)I
    .locals 3

    .line 1862
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "drawable"

    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    .line 1863
    invoke-virtual {v2}, Lcom/termux/app/ux/UxShellActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 1862
    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    .line 1864
    :catchall_0
    move-exception p1

    .line 1865
    const/4 p1, 0x0

    return p1
.end method

.method private resetToFreshTab()V
    .locals 5

    .line 2707
    const-string v0, ""

    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->hideDevTools()V

    .line 2709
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

    .line 2711
    :try_start_1
    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v3}, Lorg/mozilla/geckoview/GeckoSession;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2713
    goto :goto_1

    .line 2712
    :catchall_0
    move-exception v3

    .line 2709
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 2716
    :cond_0
    goto :goto_2

    .line 2715
    :catchall_1
    move-exception v2

    .line 2717
    :goto_2
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 2718
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabTitles:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 2719
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabUrls:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 2721
    :try_start_2
    new-instance v2, Lorg/mozilla/geckoview/GeckoSession;

    invoke-direct {v2}, Lorg/mozilla/geckoview/GeckoSession;-><init>()V

    .line 2722
    sget-object v3, Lcom/termux/app/ux/UxBrowserPage;->sRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    invoke-virtual {v2, v3}, Lorg/mozilla/geckoview/GeckoSession;->open(Lorg/mozilla/geckoview/GeckoRuntime;)V

    .line 2723
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lorg/mozilla/geckoview/GeckoSession;->setActive(Z)V

    .line 2724
    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2725
    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->tabTitles:Ljava/util/List;

    const-string v4, "\u65b0\u6807\u7b7e"

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2726
    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->tabUrls:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2727
    iput v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activeTab:I

    .line 2728
    iput-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 2729
    iput-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->lastUrl:Ljava/lang/String;

    .line 2730
    iput-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->currentTitle:Ljava/lang/String;

    .line 2731
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->bindDelegates()V

    .line 2732
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    invoke-virtual {v0, v2}, Lorg/mozilla/geckoview/GeckoView;->setSession(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 2733
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->animateTabSwap()V

    .line 2734
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->showNewTabPage()V

    .line 2735
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->refreshAddressDisplay()V

    .line 2736
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->updateNewTabVisibility()V

    .line 2737
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->refreshNavButtons()V

    .line 2738
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->refreshTabCounter()V

    .line 2739
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->saveTabState()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 2741
    goto :goto_3

    .line 2740
    :catchall_2
    move-exception v0

    .line 2742
    :goto_3
    return-void
.end method

.method private resolveTheme()V
    .locals 2

    .line 3852
    const-string v0, "uxBg"

    sget v1, Lcom/termux/app/ux/UxTokens;->BG:I

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxBrowserPage;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxBrowserPage;->pageBg:I

    .line 3853
    const-string v0, "uxSurface"

    sget v1, Lcom/termux/app/ux/UxTokens;->SURFACE:I

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxBrowserPage;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxBrowserPage;->barBg:I

    .line 3854
    const-string v0, "uxDivider"

    sget v1, Lcom/termux/app/ux/UxTokens;->BORDER:I

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxBrowserPage;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxBrowserPage;->stroke:I

    .line 3855
    const-string v0, "uxText"

    sget v1, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxBrowserPage;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    .line 3856
    const-string v0, "uxTextSecondary"

    sget v1, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxBrowserPage;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxBrowserPage;->textDim:I

    .line 3857
    const-string v0, "colorPrimary"

    sget v1, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxBrowserPage;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxBrowserPage;->accent:I

    .line 3858
    return-void
.end method

.method private restoreLastTabs()Z
    .locals 12

    .line 202
    const-string v0, ""

    iget-boolean v1, p0, Lcom/termux/app/ux/UxBrowserPage;->incognito:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 203
    return v2

    .line 206
    :cond_0
    :try_start_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->browserSettings()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v3, "restore_tabs"

    const/4 v4, 0x1

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_1

    .line 207
    return v2

    .line 209
    :cond_1
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->browserSettings()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v3, "last_tabs"

    invoke-interface {v1, v3, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 210
    if-eqz v1, :cond_17

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_2

    goto/16 :goto_d

    .line 213
    :cond_2
    const-string v3, "\n"

    const/4 v5, -0x1

    invoke-virtual {v1, v3, v5}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v1

    .line 214
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 215
    move v5, v2

    :goto_0
    array-length v6, v1

    if-ge v5, v6, :cond_6

    .line 216
    aget-object v6, v1, v5

    if-nez v6, :cond_3

    move-object v6, v0

    goto :goto_1

    :cond_3
    aget-object v6, v1, v5

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 218
    :goto_1
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_4

    const-string v7, "http://"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_4

    const-string v7, "https://"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_4

    const-string v7, "about:"

    .line 219
    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_5

    .line 220
    :cond_4
    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 215
    :cond_5
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 223
    :cond_6
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_7

    .line 224
    return v2

    .line 226
    :cond_7
    nop

    .line 227
    move v1, v2

    :goto_2
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const-string v6, "about:blank"

    if-ge v1, v5, :cond_9

    .line 228
    :try_start_1
    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_8

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_8

    .line 229
    nop

    .line 230
    move v1, v4

    goto :goto_3

    .line 227
    :cond_8
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_9
    move v1, v2

    .line 233
    :goto_3
    if-nez v1, :cond_a

    .line 234
    return v2

    .line 238
    :cond_a
    nop

    .line 239
    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 240
    iget-object v5, p0, Lcom/termux/app/ux/UxBrowserPage;->tabUrls:Ljava/util/List;

    invoke-interface {v5, v2, v1}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 241
    iget-object v5, p0, Lcom/termux/app/ux/UxBrowserPage;->tabTitles:Ljava/util/List;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const-string v8, "\u65b0\u6807\u7b7e"

    if-nez v7, :cond_c

    :try_start_2
    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_b

    goto :goto_4

    :cond_b
    invoke-static {v1}, Lcom/termux/app/ux/UxBrowserPage;->hostOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_5

    :cond_c
    :goto_4
    move-object v1, v8

    :goto_5
    invoke-interface {v5, v2, v1}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 242
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 243
    move v5, v4

    :goto_6
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v7

    if-ge v5, v7, :cond_f

    .line 244
    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 245
    new-instance v9, Lorg/mozilla/geckoview/GeckoSession;

    invoke-direct {v9}, Lorg/mozilla/geckoview/GeckoSession;-><init>()V

    .line 246
    sget-object v10, Lcom/termux/app/ux/UxBrowserPage;->sRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    invoke-virtual {v9, v10}, Lorg/mozilla/geckoview/GeckoSession;->open(Lorg/mozilla/geckoview/GeckoRuntime;)V

    .line 247
    invoke-virtual {v9, v4}, Lorg/mozilla/geckoview/GeckoSession;->setActive(Z)V

    .line 248
    iget-object v10, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {v10, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 249
    iget-object v10, p0, Lcom/termux/app/ux/UxBrowserPage;->tabTitles:Ljava/util/List;

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_e

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_d

    goto :goto_7

    :cond_d
    invoke-static {v7}, Lcom/termux/app/ux/UxBrowserPage;->hostOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    goto :goto_8

    :cond_e
    :goto_7
    move-object v11, v8

    :goto_8
    invoke-interface {v10, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 250
    iget-object v10, p0, Lcom/termux/app/ux/UxBrowserPage;->tabUrls:Ljava/util/List;

    invoke-interface {v10, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 253
    iput-object v9, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 254
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->bindDelegates()V

    .line 255
    iput-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 243
    add-int/lit8 v5, v5, 0x1

    goto :goto_6

    .line 258
    :cond_f
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->browserSettings()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v5, "last_active_tab"

    invoke-interface {v1, v5, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 259
    if-ltz v1, :cond_10

    iget-object v5, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-lt v1, v5, :cond_11

    .line 260
    :cond_10
    move v1, v2

    .line 262
    :cond_11
    iput v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activeTab:I

    .line 263
    iget-object v5, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {v5, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/mozilla/geckoview/GeckoSession;

    iput-object v5, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 264
    iget-object v5, p0, Lcom/termux/app/ux/UxBrowserPage;->tabUrls:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ge v1, v5, :cond_12

    iget-object v5, p0, Lcom/termux/app/ux/UxBrowserPage;->tabUrls:Ljava/util/List;

    invoke-interface {v5, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    goto :goto_9

    :cond_12
    move-object v5, v0

    :goto_9
    iput-object v5, p0, Lcom/termux/app/ux/UxBrowserPage;->lastUrl:Ljava/lang/String;

    .line 265
    iget-object v5, p0, Lcom/termux/app/ux/UxBrowserPage;->tabTitles:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ge v1, v5, :cond_13

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabTitles:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    :cond_13
    iput-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->currentTitle:Ljava/lang/String;

    .line 266
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoView;->setSession(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 267
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->bindDelegates()V

    .line 269
    move v0, v2

    :goto_a
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_16

    .line 270
    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 271
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_14

    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-nez v5, :cond_14

    .line 273
    :try_start_3
    iget-object v5, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {v5, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v5, v1}, Lorg/mozilla/geckoview/GeckoSession;->loadUri(Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_b

    .line 274
    :catchall_0
    move-exception v1

    .line 275
    :goto_b
    goto :goto_c

    .line 276
    :cond_14
    :try_start_4
    iget v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activeTab:I

    if-ne v0, v1, :cond_15

    .line 277
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->showNewTabPage()V

    .line 269
    :cond_15
    :goto_c
    add-int/lit8 v0, v0, 0x1

    goto :goto_a

    .line 280
    :cond_16
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->refreshTabCounter()V

    .line 281
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->refreshNavButtons()V

    .line 282
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->refreshAddressDisplay()V

    .line 283
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->updateNewTabVisibility()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 284
    return v4

    .line 211
    :cond_17
    :goto_d
    return v2

    .line 285
    :catchall_1
    move-exception v0

    .line 286
    return v2
.end method

.method private rippleCircle()Landroid/graphics/drawable/RippleDrawable;
    .locals 4

    .line 1877
    iget v0, p0, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    const/16 v1, 0x1a

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxBrowserPage;->withAlpha(II)I

    move-result v0

    .line 1878
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1879
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 1880
    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1881
    new-instance v2, Landroid/graphics/drawable/RippleDrawable;

    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    const/4 v3, 0x0

    invoke-direct {v2, v0, v3, v1}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    return-object v2
.end method

.method private rowLp(I)Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    .line 2938
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2940
    int-to-float p1, p1

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result p1

    iput p1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 2941
    return-object v0
.end method

.method private runFind(I)V
    .locals 4

    .line 2180
    iget-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->findBarShown:Z

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->findInput:Landroid/widget/EditText;

    if-nez v0, :cond_0

    goto :goto_3

    .line 2183
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->findInput:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    const-string v1, ""

    if-nez v0, :cond_1

    move-object v0, v1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->findInput:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2184
    :goto_0
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    .line 2185
    iget p1, p0, Lcom/termux/app/ux/UxBrowserPage;->findSeq:I

    add-int/2addr p1, v3

    iput p1, p0, Lcom/termux/app/ux/UxBrowserPage;->findSeq:I

    .line 2186
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->findCount:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2188
    :try_start_0
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getFinder()Lorg/mozilla/geckoview/SessionFinder;

    move-result-object p1

    invoke-virtual {p1}, Lorg/mozilla/geckoview/SessionFinder;->clear()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2190
    goto :goto_1

    .line 2189
    :catchall_0
    move-exception p1

    .line 2191
    :goto_1
    return-void

    .line 2193
    :cond_2
    iget v1, p0, Lcom/termux/app/ux/UxBrowserPage;->findSeq:I

    add-int/2addr v1, v3

    iput v1, p0, Lcom/termux/app/ux/UxBrowserPage;->findSeq:I

    .line 2195
    or-int/2addr p1, v3

    .line 2196
    :try_start_1
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSession;->getFinder()Lorg/mozilla/geckoview/SessionFinder;

    move-result-object v2

    invoke-virtual {v2, v3}, Lorg/mozilla/geckoview/SessionFinder;->setDisplayFlags(I)V

    .line 2197
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 2198
    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSession;->getFinder()Lorg/mozilla/geckoview/SessionFinder;

    move-result-object v2

    invoke-virtual {v2, v0, p1}, Lorg/mozilla/geckoview/SessionFinder;->find(Ljava/lang/String;I)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 2199
    new-instance v0, Lcom/termux/app/ux/UxBrowserPage$42;

    invoke-direct {v0, p0, v1}, Lcom/termux/app/ux/UxBrowserPage$42;-><init>(Lcom/termux/app/ux/UxBrowserPage;I)V

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 2223
    goto :goto_2

    .line 2222
    :catchall_1
    move-exception p1

    .line 2224
    :goto_2
    return-void

    .line 2181
    :cond_3
    :goto_3
    return-void
.end method

.method private saveBookmarks([Ljava/lang/String;)V
    .locals 5

    .line 3732
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 3733
    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, p1, v2

    .line 3734
    if-eqz v3, :cond_1

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1

    .line 3735
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    if-lez v4, :cond_0

    .line 3736
    const/16 v4, 0xa

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 3738
    :cond_0
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3733
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 3741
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

    .line 3743
    goto :goto_1

    .line 3742
    :catchall_0
    move-exception p1

    .line 3744
    :goto_1
    return-void
.end method

.method private saveTabState()V
    .locals 6

    .line 168
    :try_start_0
    iget-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->incognito:Z

    if-eqz v0, :cond_0

    .line 169
    return-void

    .line 171
    :cond_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->browserSettings()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "restore_tabs"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_1

    .line 172
    return-void

    .line 174
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 175
    if-gtz v0, :cond_2

    .line 176
    return-void

    .line 178
    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 179
    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_6

    .line 180
    if-lez v2, :cond_3

    .line 181
    const/16 v3, 0xa

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 183
    :cond_3
    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->tabUrls:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v4, ""

    if-ge v2, v3, :cond_4

    :try_start_1
    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->tabUrls:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    goto :goto_1

    :cond_4
    move-object v3, v4

    .line 184
    :goto_1
    if-nez v3, :cond_5

    .line 185
    move-object v3, v4

    .line 187
    :cond_5
    const-string v5, "\n"

    invoke-virtual {v3, v5, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    const-string v5, "\r"

    invoke-virtual {v3, v5, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 179
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 189
    :cond_6
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->browserSettings()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "last_tabs"

    .line 190
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "last_active_tab"

    iget v2, p0, Lcom/termux/app/ux/UxBrowserPage;->activeTab:I

    .line 191
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 192
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 194
    goto :goto_2

    .line 193
    :catchall_0
    move-exception v0

    .line 195
    :goto_2
    return-void
.end method

.method public static searchEngineId(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 304
    invoke-static {p0}, Lcom/termux/app/ux/UxBrowserPage;->searchPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "search_engine"

    const-string v1, "bing"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 305
    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    move-object v1, p0

    :goto_0
    return-object v1
.end method

.method public static searchEngineName(Landroid/content/Context;)Ljava/lang/String;
    .locals 3

    .line 310
    invoke-static {p0}, Lcom/termux/app/ux/UxBrowserPage;->searchEngineId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 311
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    sget-object v2, Lcom/termux/app/ux/UxBrowserPage;->SEARCH_IDS:[Ljava/lang/String;

    array-length v2, v2

    if-ge v1, v2, :cond_1

    .line 312
    sget-object v2, Lcom/termux/app/ux/UxBrowserPage;->SEARCH_IDS:[Ljava/lang/String;

    aget-object v2, v2, v1

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 313
    sget-object p0, Lcom/termux/app/ux/UxBrowserPage;->SEARCH_NAMES:[Ljava/lang/String;

    aget-object p0, p0, v1

    return-object p0

    .line 311
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 316
    :cond_1
    sget-object p0, Lcom/termux/app/ux/UxBrowserPage;->SEARCH_NAMES:[Ljava/lang/String;

    aget-object p0, p0, v0

    return-object p0
.end method

.method private static searchPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 299
    const-string v0, "ux_browser_settings"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method public static searchTemplate(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 321
    invoke-static {p0}, Lcom/termux/app/ux/UxBrowserPage;->searchEngineId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 322
    const-string v1, "baidu"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 323
    const-string p0, "https://www.baidu.com/s?wd=%s"

    return-object p0

    .line 325
    :cond_0
    const-string v1, "google"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 326
    const-string p0, "https://www.google.com/search?q=%s"

    return-object p0

    .line 328
    :cond_1
    const-string v1, "custom"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 329
    invoke-static {p0}, Lcom/termux/app/ux/UxBrowserPage;->searchPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "search_custom"

    const-string v1, ""

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 330
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    .line 331
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/termux/app/ux/UxBrowserPage;->normalizeSearchTemplate(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 334
    :cond_2
    const-string p0, "https://www.bing.com/search?q=%s"

    return-object p0
.end method

.method public static searchUrl(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 367
    invoke-static {p0}, Lcom/termux/app/ux/UxBrowserPage;->searchTemplate(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 370
    const-string v0, ""

    if-nez p1, :cond_0

    move-object v1, v0

    goto :goto_0

    :cond_0
    move-object v1, p1

    :goto_0
    :try_start_0
    invoke-static {v1}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 373
    goto :goto_1

    .line 371
    :catchall_0
    move-exception v1

    .line 372
    if-nez p1, :cond_1

    move-object p1, v0

    .line 374
    :cond_1
    :goto_1
    const-string v0, "%s"

    invoke-virtual {p0, v0, p1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private selectableBg()Landroid/graphics/drawable/Drawable;
    .locals 4

    .line 3104
    :try_start_0
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 3105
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

    .line 3107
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

    .line 3110
    :cond_0
    goto :goto_0

    .line 3109
    :catchall_0
    move-exception v0

    .line 3111
    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method

.method private setBottomBarVisible(Z)V
    .locals 4

    .line 1617
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "ux_bottom_bar"

    const-string v2, "id"

    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    .line 1618
    invoke-virtual {v3}, Lcom/termux/app/ux/UxShellActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 1617
    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 1619
    if-nez v0, :cond_0

    .line 1620
    return-void

    .line 1622
    :cond_0
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v1, v0}, Lcom/termux/app/ux/UxShellActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 1623
    if-nez v0, :cond_1

    .line 1624
    return-void

    .line 1626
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

    .line 1627
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    instance-of v3, v3, Landroid/view/ViewGroup;

    if-eqz v3, :cond_4

    .line 1628
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    check-cast v3, Landroid/view/ViewGroup;

    .line 1629
    invoke-virtual {v3, v0}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v0

    .line 1630
    if-lez v0, :cond_4

    .line 1631
    add-int/lit8 v0, v0, -0x1

    invoke-virtual {v3, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 1632
    if-eqz v0, :cond_4

    .line 1633
    if-eqz p1, :cond_3

    goto :goto_1

    :cond_3
    move v1, v2

    :goto_1
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1638
    :cond_4
    goto :goto_2

    .line 1637
    :catchall_0
    move-exception p1

    .line 1639
    :goto_2
    return-void
.end method

.method private setLoading(Z)V
    .locals 1

    .line 1509
    iput-boolean p1, p0, Lcom/termux/app/ux/UxBrowserPage;->pageLoading:Z

    .line 1511
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->progress:Landroid/widget/ProgressBar;

    if-eqz v0, :cond_1

    .line 1512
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

    .line 1515
    :cond_1
    goto :goto_1

    .line 1514
    :catchall_0
    move-exception p1

    .line 1516
    :goto_1
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->setReloadIcon()V

    .line 1517
    return-void
.end method

.method private setReloadIcon()V
    .locals 4

    .line 1659
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->reload:Landroid/widget/ImageView;

    if-nez v0, :cond_0

    .line 1660
    return-void

    .line 1663
    :cond_0
    :try_start_0
    iget-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->pageLoading:Z

    if-eqz v0, :cond_1

    const-string v0, "ux_ic_close"

    goto :goto_0

    :cond_1
    const-string v0, "ux_ic_refresh"

    .line 1664
    :goto_0
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v1}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "drawable"

    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    .line 1665
    invoke-virtual {v3}, Lcom/termux/app/ux/UxShellActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 1664
    invoke-virtual {v1, v0, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 1666
    if-eqz v0, :cond_2

    .line 1667
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->reload:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 1668
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->reload:Landroid/widget/ImageView;

    iget v1, p0, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setColorFilter(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1671
    :cond_2
    goto :goto_1

    .line 1670
    :catchall_0
    move-exception v0

    .line 1672
    :goto_1
    return-void
.end method

.method public static setSearchEngine(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 357
    invoke-static {p0}, Lcom/termux/app/ux/UxBrowserPage;->searchPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 358
    if-nez p1, :cond_0

    const-string v0, "bing"

    goto :goto_0

    :cond_0
    move-object v0, p1

    :goto_0
    const-string v1, "search_engine"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 359
    const-string v0, "custom"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    if-eqz p2, :cond_1

    .line 360
    const-string p1, "search_custom"

    invoke-static {p2}, Lcom/termux/app/ux/UxBrowserPage;->normalizeSearchTemplate(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 362
    :cond_1
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 363
    return-void
.end method

.method private shareCurrentUrl()V
    .locals 6

    .line 3080
    invoke-virtual {p0}, Lcom/termux/app/ux/UxBrowserPage;->currentUrl()Ljava/lang/String;

    move-result-object v0

    .line 3081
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

    .line 3086
    :cond_0
    :try_start_0
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.SEND"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 3087
    const-string v3, "text/plain"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 3088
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

    .line 3089
    :goto_1
    const-string v4, "android.intent.extra.SUBJECT"

    invoke-virtual {v2, v4, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 3090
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

    .line 3091
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v3, "\u5206\u4eab\u7f51\u9875"

    invoke-static {v2, v3}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/termux/app/ux/UxShellActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3094
    goto :goto_2

    .line 3092
    :catchall_0
    move-exception v0

    .line 3093
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v2, "\u6ca1\u6709\u53ef\u7528\u7684\u5206\u4eab\u5e94\u7528"

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 3095
    :goto_2
    return-void

    .line 3082
    :cond_3
    :goto_3
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v2, "\u5f53\u524d\u6ca1\u6709\u53ef\u5206\u4eab\u7684\u7f51\u9875"

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 3083
    return-void
.end method

.method private shareText(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 2314
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.SEND"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 2315
    const-string v1, "text/plain"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 2316
    const-string v1, "android.intent.extra.SUBJECT"

    if-nez p2, :cond_0

    move-object p2, p1

    :cond_0
    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 2317
    const-string p2, "android.intent.extra.TEXT"

    invoke-virtual {v0, p2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 2318
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string p2, "\u5206\u4eab\u94fe\u63a5"

    invoke-static {v0, p2}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/termux/app/ux/UxShellActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2321
    goto :goto_0

    .line 2319
    :catchall_0
    move-exception p1

    .line 2320
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string p2, "\u6ca1\u6709\u53ef\u7528\u7684\u5206\u4eab\u5e94\u7528"

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 2322
    :goto_0
    return-void
.end method

.method private showBookmarks()V
    .locals 1

    .line 3788
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v0, p0}, Lcom/termux/app/ux/UxBrowserPages;->showBookmarks(Landroid/app/Activity;Lcom/termux/app/ux/UxBrowserPages$Host;)V

    .line 3789
    return-void
.end method

.method private showBrowserSettings()V
    .locals 1

    .line 3098
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v0, p0}, Lcom/termux/app/ux/UxBrowserPages;->showSettings(Landroid/app/Activity;Lcom/termux/app/ux/UxBrowserPages$Host;)V

    .line 3099
    return-void
.end method

.method private showContextMenu(Lorg/mozilla/geckoview/GeckoSession$ContentDelegate$ContextElement;)V
    .locals 16

    .line 2229
    move-object/from16 v4, p1

    iget-object v0, v4, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate$ContextElement;->linkUri:Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, v4, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate$ContextElement;->linkUri:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, v4, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate$ContextElement;->linkUri:Ljava/lang/String;

    move-object v3, v0

    goto :goto_0

    :cond_0
    move-object v3, v1

    .line 2230
    :goto_0
    iget-object v0, v4, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate$ContextElement;->srcUri:Ljava/lang/String;

    if-eqz v0, :cond_1

    iget-object v0, v4, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate$ContextElement;->srcUri:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v1, v4, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate$ContextElement;->srcUri:Ljava/lang/String;

    :cond_1
    move-object v5, v1

    .line 2231
    iget v0, v4, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate$ContextElement;->type:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_2

    if-eqz v5, :cond_2

    move v0, v1

    goto :goto_1

    :cond_2
    move v0, v2

    .line 2233
    :goto_1
    if-nez v3, :cond_3

    if-nez v0, :cond_3

    .line 2234
    return-void

    .line 2236
    :cond_3
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 2237
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 2238
    if-eqz v3, :cond_4

    .line 2239
    const-string v8, "\u5728\u65b0\u6807\u7b7e\u9875\u6253\u5f00"

    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2240
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v7, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2241
    const-string v8, "\u5728\u540e\u53f0\u6807\u7b7e\u9875\u6253\u5f00"

    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2242
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v7, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2243
    const-string v1, "\u590d\u5236\u94fe\u63a5"

    invoke-interface {v6, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2244
    const/4 v1, 0x2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v7, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2245
    const-string v1, "\u5206\u4eab\u94fe\u63a5"

    invoke-interface {v6, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2246
    const/4 v1, 0x3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v7, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2248
    :cond_4
    if-eqz v0, :cond_5

    .line 2249
    const-string v1, "\u4e0b\u8f7d\u56fe\u7247"

    invoke-interface {v6, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2250
    const/4 v1, 0x4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v7, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2251
    const-string v1, "\u590d\u5236\u56fe\u7247\u5730\u5740"

    invoke-interface {v6, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2252
    const/4 v1, 0x5

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v7, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2253
    const-string v1, "\u5728\u65b0\u6807\u7b7e\u9875\u6253\u5f00\u56fe\u7247"

    invoke-interface {v6, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2254
    const/4 v1, 0x6

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v7, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2256
    :cond_5
    if-eqz v3, :cond_6

    if-eqz v0, :cond_6

    const-string v0, "\u94fe\u63a5\u4e0e\u56fe\u7247"

    goto :goto_2

    :cond_6
    if-eqz v0, :cond_7

    const-string v0, "\u56fe\u7247"

    goto :goto_2

    :cond_7
    const-string v0, "\u94fe\u63a5"

    :goto_2
    move-object v9, v0

    .line 2257
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v0

    new-array v11, v0, [Ljava/lang/String;

    .line 2258
    if-eqz v3, :cond_8

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x78

    if-ge v0, v1, :cond_8

    .line 2259
    aput-object v3, v11, v2

    .line 2261
    :cond_8
    move-object/from16 v1, p0

    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    new-array v0, v2, [Ljava/lang/String;

    invoke-interface {v6, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    move-object v10, v0

    check-cast v10, [Ljava/lang/String;

    new-instance v0, Lcom/termux/app/ux/UxBrowserPage$43;

    move-object v2, v7

    invoke-direct/range {v0 .. v5}, Lcom/termux/app/ux/UxBrowserPage$43;-><init>(Lcom/termux/app/ux/UxBrowserPage;Ljava/util/List;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession$ContentDelegate$ContextElement;Ljava/lang/String;)V

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/4 v13, 0x0

    move-object v12, v0

    invoke-static/range {v8 .. v15}, Lcom/termux/app/ux/UxDialog;->list(Landroid/app/Activity;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Lcom/termux/app/ux/UxDialog$RowClick;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    .line 2297
    return-void
.end method

.method private showDevTools()V
    .locals 10

    .line 3588
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->floatHost:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 3591
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->devPanel:Landroid/view/View;

    const/high16 v1, 0x3f800000    # 1.0f

    if-eqz v0, :cond_1

    .line 3594
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->devPanel:Landroid/view/View;

    .line 3595
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->floatHost:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v0}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 3596
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->floatHost:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 3597
    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 3598
    invoke-virtual {v0, v1}, Landroid/view/View;->setScaleX(F)V

    .line 3599
    invoke-virtual {v0, v1}, Landroid/view/View;->setScaleY(F)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3601
    goto :goto_0

    .line 3600
    :catchall_0
    move-exception v0

    .line 3602
    :goto_0
    return-void

    .line 3605
    :cond_1
    :try_start_1
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 3606
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    new-instance v3, Lcom/termux/app/ux/UxBrowserPage$66;

    invoke-direct {v3, p0, v0}, Lcom/termux/app/ux/UxBrowserPage$66;-><init>(Lcom/termux/app/ux/UxBrowserPage;Lorg/mozilla/geckoview/GeckoSession;)V

    iget v4, p0, Lcom/termux/app/ux/UxBrowserPage;->pageBg:I

    iget v5, p0, Lcom/termux/app/ux/UxBrowserPage;->barBg:I

    iget v6, p0, Lcom/termux/app/ux/UxBrowserPage;->stroke:I

    iget v7, p0, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    iget v8, p0, Lcom/termux/app/ux/UxBrowserPage;->textDim:I

    iget v9, p0, Lcom/termux/app/ux/UxBrowserPage;->accent:I

    invoke-static/range {v2 .. v9}, Lcom/termux/app/ux/UxWebDebug;->buildPanel(Landroid/app/Activity;Lcom/termux/app/ux/UxWebDebug$Host;IIIIII)Landroid/view/View;

    move-result-object v0

    .line 3615
    iput-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->devPanel:Landroid/view/View;

    .line 3616
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->floatHost:Landroid/widget/FrameLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v0, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3618
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/View;->setAlpha(F)V

    .line 3619
    const v2, 0x3f75c28f    # 0.96f

    invoke-virtual {v0, v2}, Landroid/view/View;->setScaleX(F)V

    .line 3620
    invoke-virtual {v0, v2}, Landroid/view/View;->setScaleY(F)V

    .line 3621
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 3622
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 3623
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 3624
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 3625
    const-wide/16 v1, 0xbe

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    const v2, 0x3fcccccd    # 1.6f

    invoke-direct {v1, v2}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    .line 3626
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 3627
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 3631
    goto :goto_1

    .line 3628
    :catchall_1
    move-exception v0

    .line 3629
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->devPanel:Landroid/view/View;

    .line 3630
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "\u8c03\u8bd5\u7a97\u53e3\u6253\u5f00\u5931\u8d25"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 3632
    :goto_1
    return-void

    .line 3589
    :cond_2
    :goto_2
    return-void
.end method

.method private showDownloadConfirm(Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    .line 3558
    :try_start_0
    new-instance v0, Lcom/termux/app/ux/UxDialog$Opts;

    invoke-direct {v0}, Lcom/termux/app/ux/UxDialog$Opts;-><init>()V

    .line 3559
    const-string v1, "\u76f4\u63a5\u4e0b\u8f7d"

    iput-object v1, v0, Lcom/termux/app/ux/UxDialog$Opts;->positive:Ljava/lang/String;

    .line 3560
    const-string v1, "\u590d\u5236\u94fe\u63a5"

    iput-object v1, v0, Lcom/termux/app/ux/UxDialog$Opts;->negative:Ljava/lang/String;

    .line 3561
    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$64;

    invoke-direct {v1, p0, p1, p2}, Lcom/termux/app/ux/UxBrowserPage$64;-><init>(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v1, v0, Lcom/termux/app/ux/UxDialog$Opts;->onPositive:Landroid/content/DialogInterface$OnClickListener;

    .line 3567
    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$65;

    invoke-direct {v1, p0, p1}, Lcom/termux/app/ux/UxBrowserPage$65;-><init>(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;)V

    iput-object v1, v0, Lcom/termux/app/ux/UxDialog$Opts;->onNegative:Landroid/content/DialogInterface$OnClickListener;

    .line 3580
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

    .line 3583
    goto :goto_0

    .line 3582
    :catchall_0
    move-exception p1

    .line 3584
    :goto_0
    return-void
.end method

.method private showDownloads()V
    .locals 1

    .line 3806
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v0, p0}, Lcom/termux/app/ux/UxBrowserPages;->showDownloads(Landroid/app/Activity;Lcom/termux/app/ux/UxBrowserPages$Host;)V

    .line 3807
    return-void
.end method

.method private showHistory()V
    .locals 2

    .line 3064
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const/4 v1, 0x1

    invoke-static {v0, p0, v1}, Lcom/termux/app/ux/UxBrowserPages;->showBookmarks(Landroid/app/Activity;Lcom/termux/app/ux/UxBrowserPages$Host;I)V

    .line 3065
    return-void
.end method

.method private showMoreMenu(Landroid/view/View;)V
    .locals 9

    .line 1898
    :try_start_0
    new-instance v0, Landroid/widget/PopupWindow;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/PopupWindow;-><init>(Landroid/content/Context;)V

    .line 1899
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1900
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1901
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1902
    sget v4, Lcom/termux/app/ux/UxTokens;->SURFACE:I

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1903
    const/high16 v4, 0x41600000    # 14.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1904
    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v4

    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    sget v5, Lcom/termux/app/ux/UxTokens;->BORDER:I

    invoke-virtual {v3, v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1905
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1906
    const/high16 v3, 0x40c00000    # 6.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v4

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v3

    const/4 v5, 0x0

    invoke-virtual {v1, v5, v4, v5, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1908
    invoke-virtual {p0}, Lcom/termux/app/ux/UxBrowserPage;->currentUrl()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxBrowserPage;->isBookmarked(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v3, "\u79fb\u9664\u4e66\u7b7e"

    goto :goto_0

    :cond_0
    const-string v3, "\u6dfb\u52a0\u4e66\u7b7e"

    .line 1910
    :goto_0
    const-string v4, "\u4e3b\u9875"

    new-instance v6, Lcom/termux/app/ux/UxBrowserPage$26;

    invoke-direct {v6, p0}, Lcom/termux/app/ux/UxBrowserPage$26;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {p0, v1, v0, v4, v6}, Lcom/termux/app/ux/UxBrowserPage;->menuRow(Landroid/widget/LinearLayout;Landroid/widget/PopupWindow;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 1917
    new-instance v4, Lcom/termux/app/ux/UxBrowserPage$27;

    invoke-direct {v4, p0}, Lcom/termux/app/ux/UxBrowserPage$27;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {p0, v1, v0, v3, v4}, Lcom/termux/app/ux/UxBrowserPage;->menuRow(Landroid/widget/LinearLayout;Landroid/widget/PopupWindow;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 1922
    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxBrowserPage;->menuDivider(Landroid/widget/LinearLayout;)V

    .line 1923
    const-string v3, "\u4e66\u7b7e"

    new-instance v4, Lcom/termux/app/ux/UxBrowserPage$28;

    invoke-direct {v4, p0}, Lcom/termux/app/ux/UxBrowserPage$28;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {p0, v1, v0, v3, v4}, Lcom/termux/app/ux/UxBrowserPage;->menuRow(Landroid/widget/LinearLayout;Landroid/widget/PopupWindow;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 1928
    const-string v3, "\u4e0b\u8f7d\u7ba1\u7406"

    new-instance v4, Lcom/termux/app/ux/UxBrowserPage$29;

    invoke-direct {v4, p0}, Lcom/termux/app/ux/UxBrowserPage$29;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {p0, v1, v0, v3, v4}, Lcom/termux/app/ux/UxBrowserPage;->menuRow(Landroid/widget/LinearLayout;Landroid/widget/PopupWindow;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 1933
    const-string v3, "\u4e0b\u8f7d\u5f53\u524d\u94fe\u63a5"

    new-instance v4, Lcom/termux/app/ux/UxBrowserPage$30;

    invoke-direct {v4, p0}, Lcom/termux/app/ux/UxBrowserPage$30;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {p0, v1, v0, v3, v4}, Lcom/termux/app/ux/UxBrowserPage;->menuRow(Landroid/widget/LinearLayout;Landroid/widget/PopupWindow;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 1938
    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxBrowserPage;->menuDivider(Landroid/widget/LinearLayout;)V

    .line 1939
    iget-boolean v3, p0, Lcom/termux/app/ux/UxBrowserPage;->desktopUa:Z

    if-eqz v3, :cond_1

    const-string v3, "\u5207\u5230\u624b\u673a\u7248"

    goto :goto_1

    :cond_1
    const-string v3, "\u5207\u5230\u7535\u8111\u7248"

    :goto_1
    new-instance v4, Lcom/termux/app/ux/UxBrowserPage$31;

    invoke-direct {v4, p0}, Lcom/termux/app/ux/UxBrowserPage$31;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {p0, v1, v0, v3, v4}, Lcom/termux/app/ux/UxBrowserPage;->menuRow(Landroid/widget/LinearLayout;Landroid/widget/PopupWindow;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 1944
    const-string v3, "\u7528\u7cfb\u7edf\u6d4f\u89c8\u5668\u6253\u5f00"

    new-instance v4, Lcom/termux/app/ux/UxBrowserPage$32;

    invoke-direct {v4, p0}, Lcom/termux/app/ux/UxBrowserPage$32;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {p0, v1, v0, v3, v4}, Lcom/termux/app/ux/UxBrowserPage;->menuRow(Landroid/widget/LinearLayout;Landroid/widget/PopupWindow;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 1949
    const-string v3, "\u590d\u5236\u5f53\u524d\u7f51\u5740"

    new-instance v4, Lcom/termux/app/ux/UxBrowserPage$33;

    invoke-direct {v4, p0}, Lcom/termux/app/ux/UxBrowserPage$33;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {p0, v1, v0, v3, v4}, Lcom/termux/app/ux/UxBrowserPage;->menuRow(Landroid/widget/LinearLayout;Landroid/widget/PopupWindow;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 1954
    const-string v3, "\u7f51\u9875\u8c03\u8bd5 (F12)"

    new-instance v4, Lcom/termux/app/ux/UxBrowserPage$34;

    invoke-direct {v4, p0}, Lcom/termux/app/ux/UxBrowserPage$34;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {p0, v1, v0, v3, v4}, Lcom/termux/app/ux/UxBrowserPage;->menuRow(Landroid/widget/LinearLayout;Landroid/widget/PopupWindow;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 1960
    const/high16 v3, 0x43460000    # 198.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v3

    .line 1961
    invoke-virtual {v0, v1}, Landroid/widget/PopupWindow;->setContentView(Landroid/view/View;)V

    .line 1962
    invoke-virtual {v0, v3}, Landroid/widget/PopupWindow;->setWidth(I)V

    .line 1963
    const/4 v4, -0x2

    invoke-virtual {v0, v4}, Landroid/widget/PopupWindow;->setHeight(I)V

    .line 1964
    new-instance v4, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v4, v5}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v4}, Landroid/widget/PopupWindow;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1965
    invoke-virtual {v0, v2}, Landroid/widget/PopupWindow;->setOutsideTouchable(Z)V

    .line 1966
    invoke-virtual {v0, v2}, Landroid/widget/PopupWindow;->setFocusable(Z)V

    .line 1967
    const/high16 v4, 0x41200000    # 10.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v0, v4}, Landroid/widget/PopupWindow;->setElevation(F)V

    .line 1968
    invoke-virtual {v0, v5}, Landroid/widget/PopupWindow;->setAnimationStyle(I)V

    .line 1972
    const/high16 v4, 0x40000000    # 2.0f

    invoke-static {v3, v4}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v4

    .line 1973
    invoke-static {v5, v5}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v6

    .line 1972
    invoke-virtual {v1, v4, v6}, Landroid/widget/LinearLayout;->measure(II)V

    .line 1974
    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getMeasuredHeight()I

    move-result v1

    .line 1975
    const/4 v4, 0x2

    new-array v4, v4, [I

    .line 1976
    invoke-virtual {p1, v4}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 1977
    iget-object v6, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v6}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v6

    iget v6, v6, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 1978
    const/high16 v7, 0x41400000    # 12.0f

    invoke-direct {p0, v7}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v8

    sub-int/2addr v6, v3

    invoke-direct {p0, v7}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v3

    sub-int/2addr v6, v3

    invoke-static {v8, v6}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 1979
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

    .line 1980
    invoke-virtual {p1}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {v0, p1, v5, v3, v1}, Landroid/widget/PopupWindow;->showAtLocation(Landroid/view/View;III)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1982
    goto :goto_2

    .line 1981
    :catchall_0
    move-exception p1

    .line 1983
    :goto_2
    return-void
.end method

.method private showMorePanel()V
    .locals 17

    .line 2769
    move-object/from16 v1, p0

    :try_start_0
    new-instance v2, Landroid/app/Dialog;

    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 2770
    const/4 v0, 0x1

    invoke-virtual {v2, v0}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 2772
    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v3, v1, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v7, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2773
    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2774
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 2775
    sget v4, Lcom/termux/app/ux/UxTokens;->SURFACE:I

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 2776
    const/high16 v4, 0x41a00000    # 20.0f

    invoke-direct {v1, v4}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v4

    int-to-float v4, v4

    .line 2779
    const/16 v5, 0x8

    new-array v5, v5, [F

    const/4 v8, 0x0

    aput v4, v5, v8

    aput v4, v5, v0

    const/4 v9, 0x2

    aput v4, v5, v9

    const/4 v6, 0x3

    aput v4, v5, v6

    const/4 v6, 0x4

    aput v4, v5, v6

    const/4 v6, 0x5

    aput v4, v5, v6

    const/4 v10, 0x6

    aput v4, v5, v10

    const/4 v6, 0x7

    aput v4, v5, v6

    invoke-virtual {v3, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 2780
    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2781
    const/high16 v3, 0x41000000    # 8.0f

    invoke-direct {v1, v3}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v4

    const/high16 v11, 0x41200000    # 10.0f

    invoke-direct {v1, v11}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v5

    invoke-direct {v1, v3}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v3

    const/high16 v6, 0x41d00000    # 26.0f

    invoke-direct {v1, v6}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v6

    invoke-virtual {v7, v4, v5, v3, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2783
    new-instance v3, Landroid/view/View;

    iget-object v4, v1, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v3, v4}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 2784
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 2785
    sget v5, Lcom/termux/app/ux/UxTokens;->BORDER:I

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 2786
    const/high16 v12, 0x40000000    # 2.0f

    invoke-direct {v1, v12}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 2787
    invoke-virtual {v3, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2788
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42100000    # 36.0f

    invoke-direct {v1, v5}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v5

    const/high16 v6, 0x40800000    # 4.0f

    invoke-direct {v1, v6}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v6

    invoke-static {v0, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2789
    iput v0, v4, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 2790
    invoke-virtual {v7, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2792
    invoke-direct {v1}, Lcom/termux/app/ux/UxBrowserPage;->panelRow()Landroid/widget/LinearLayout;

    move-result-object v13

    .line 2793
    const-string v3, "ux_ic_bm_bookmark"

    const-string v4, "\u4e66\u7b7e"

    new-instance v5, Lcom/termux/app/ux/UxBrowserPage$50;

    invoke-direct {v5, v1}, Lcom/termux/app/ux/UxBrowserPage$50;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/termux/app/ux/UxBrowserPage;->panelItem(Landroid/app/Dialog;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v13, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2796
    const-string v3, "ux_ic_bm_history"

    const-string v4, "\u5386\u53f2"

    new-instance v5, Lcom/termux/app/ux/UxBrowserPage$51;

    invoke-direct {v5, v1}, Lcom/termux/app/ux/UxBrowserPage$51;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/termux/app/ux/UxBrowserPage;->panelItem(Landroid/app/Dialog;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v13, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2799
    const-string v3, "ux_ic_bm_download"

    const-string v4, "\u4e0b\u8f7d"

    new-instance v5, Lcom/termux/app/ux/UxBrowserPage$52;

    invoke-direct {v5, v1}, Lcom/termux/app/ux/UxBrowserPage$52;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/termux/app/ux/UxBrowserPage;->panelItem(Landroid/app/Dialog;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v13, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2802
    iget-boolean v3, v1, Lcom/termux/app/ux/UxBrowserPage;->incognito:Z

    .line 2803
    nop

    .line 2804
    if-eqz v3, :cond_0

    const-string v4, "ux_ic_bm_incognito"

    goto :goto_0

    :cond_0
    const-string v4, "ux_ic_bm_incognito_off"

    .line 2805
    :goto_0
    if-eqz v3, :cond_1

    const-string v5, "\u65e0\u75d5\u00b7\u5f00"

    goto :goto_1

    :cond_1
    const-string v5, "\u65e0\u75d5\u00b7\u5173"

    .line 2806
    :goto_1
    if-eqz v3, :cond_2

    iget v3, v1, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    goto :goto_2

    :cond_2
    iget v3, v1, Lcom/termux/app/ux/UxBrowserPage;->textDim:I

    :goto_2
    new-instance v6, Lcom/termux/app/ux/UxBrowserPage$53;

    invoke-direct {v6, v1}, Lcom/termux/app/ux/UxBrowserPage$53;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    .line 2803
    move-object/from16 v16, v5

    move v5, v3

    move-object v3, v4

    move-object/from16 v4, v16

    invoke-direct/range {v1 .. v6}, Lcom/termux/app/ux/UxBrowserPage;->panelItem(Landroid/app/Dialog;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Runnable;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v13, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2810
    const/16 v3, 0xe

    invoke-direct {v1, v3}, Lcom/termux/app/ux/UxBrowserPage;->rowLp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v7, v13, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2812
    invoke-direct {v1}, Lcom/termux/app/ux/UxBrowserPage;->panelRow()Landroid/widget/LinearLayout;

    move-result-object v3

    .line 2813
    const-string v4, "ux_ic_bm_share"

    const-string v5, "\u5206\u4eab"

    new-instance v6, Lcom/termux/app/ux/UxBrowserPage$54;

    invoke-direct {v6, v1}, Lcom/termux/app/ux/UxBrowserPage$54;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {v1, v2, v4, v5, v6}, Lcom/termux/app/ux/UxBrowserPage;->panelItem(Landroid/app/Dialog;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2816
    const-string v4, "ux_ic_bm_bookmark_add"

    const-string v5, "\u6dfb\u52a0\u4e66\u7b7e"

    new-instance v6, Lcom/termux/app/ux/UxBrowserPage$55;

    invoke-direct {v6, v1}, Lcom/termux/app/ux/UxBrowserPage$55;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {v1, v2, v4, v5, v6}, Lcom/termux/app/ux/UxBrowserPage;->panelItem(Landroid/app/Dialog;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2819
    const-string v4, "ux_ic_bm_desktop"

    const-string v5, "\u7535\u8111\u6a21\u5f0f"

    new-instance v6, Lcom/termux/app/ux/UxBrowserPage$56;

    invoke-direct {v6, v1}, Lcom/termux/app/ux/UxBrowserPage$56;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {v1, v2, v4, v5, v6}, Lcom/termux/app/ux/UxBrowserPage;->panelItem(Landroid/app/Dialog;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2822
    const-string v4, "ux_ic_bm_settings"

    const-string v5, "\u8bbe\u7f6e"

    new-instance v6, Lcom/termux/app/ux/UxBrowserPage$57;

    invoke-direct {v6, v1}, Lcom/termux/app/ux/UxBrowserPage$57;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {v1, v2, v4, v5, v6}, Lcom/termux/app/ux/UxBrowserPage;->panelItem(Landroid/app/Dialog;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2825
    invoke-direct {v1, v10}, Lcom/termux/app/ux/UxBrowserPage;->rowLp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v7, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2828
    invoke-direct {v1}, Lcom/termux/app/ux/UxBrowserPage;->panelRow()Landroid/widget/LinearLayout;

    move-result-object v3

    .line 2829
    const-string v4, "ux_ic_bm_debug"

    const-string v5, "\u7f51\u9875\u8c03\u8bd5"

    new-instance v6, Lcom/termux/app/ux/UxBrowserPage$58;

    invoke-direct {v6, v1}, Lcom/termux/app/ux/UxBrowserPage$58;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {v1, v2, v4, v5, v6}, Lcom/termux/app/ux/UxBrowserPage;->panelItem(Landroid/app/Dialog;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2832
    const-string v4, "ux_ic_bm_find"

    const-string v5, "\u9875\u5185\u67e5\u627e"

    new-instance v6, Lcom/termux/app/ux/UxBrowserPage$59;

    invoke-direct {v6, v1}, Lcom/termux/app/ux/UxBrowserPage$59;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {v1, v2, v4, v5, v6}, Lcom/termux/app/ux/UxBrowserPage;->panelItem(Landroid/app/Dialog;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2835
    move v4, v8

    :goto_3
    const/high16 v5, 0x3f800000    # 1.0f

    if-ge v4, v9, :cond_3

    .line 2836
    new-instance v6, Landroid/view/View;

    iget-object v13, v1, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v6, v13}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v13, v8, v0, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v6, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2835
    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    .line 2838
    :cond_3
    invoke-direct {v1, v10}, Lcom/termux/app/ux/UxBrowserPage;->rowLp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v7, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2841
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, v1, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2842
    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2843
    const/16 v4, 0x10

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2844
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    const/4 v9, -0x2

    invoke-direct {v4, v6, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2846
    const/high16 v10, 0x41600000    # 14.0f

    invoke-direct {v1, v10}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v13

    iput v13, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 2847
    invoke-virtual {v7, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2849
    new-instance v4, Landroid/view/View;

    iget-object v13, v1, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v4, v13}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 2850
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v13, v8, v0, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v4, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2852
    new-instance v4, Landroid/widget/TextView;

    iget-object v13, v1, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v4, v13}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2853
    const-string v13, "\u2022"

    invoke-virtual {v4, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2854
    const/high16 v13, 0x41900000    # 18.0f

    invoke-virtual {v4, v13}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2855
    iget v13, v1, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    invoke-virtual {v4, v13}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2856
    const/16 v13, 0x11

    invoke-virtual {v4, v13}, Landroid/widget/TextView;->setGravity(I)V

    .line 2857
    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v15, 0x41c00000    # 24.0f

    invoke-direct {v1, v15}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v11

    invoke-direct {v1, v15}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v15

    invoke-direct {v14, v11, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2859
    new-instance v4, Landroid/view/View;

    iget-object v11, v1, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v4, v11}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 2860
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v8, v0, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v4, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2862
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, v1, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2863
    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2864
    const v4, 0x800015

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2865
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v6, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2867
    invoke-virtual {v7, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2869
    new-instance v4, Landroid/view/View;

    iget-object v11, v1, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v4, v11}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 2870
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v8, v0, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v4, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2872
    iget-object v4, v1, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v11, "ux_ic_power"

    invoke-direct {v1, v4, v11}, Lcom/termux/app/ux/UxBrowserPage;->barIcon(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/ImageView;

    move-result-object v4

    .line 2873
    const-string v11, "\u5173\u95ed\u6d4f\u89c8\u5668"

    invoke-virtual {v4, v11}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 2874
    new-instance v11, Lcom/termux/app/ux/UxBrowserPage$60;

    invoke-direct {v11, v1, v2}, Lcom/termux/app/ux/UxBrowserPage$60;-><init>(Lcom/termux/app/ux/UxBrowserPage;Landroid/app/Dialog;)V

    invoke-virtual {v4, v11}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2883
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x42200000    # 40.0f

    invoke-direct {v1, v14}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v15

    invoke-direct {v1, v14}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v5

    invoke-direct {v11, v15, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2884
    invoke-direct {v1, v12}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v5

    iput v5, v11, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 2885
    invoke-virtual {v3, v4, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2887
    new-instance v4, Landroid/widget/TextView;

    iget-object v5, v1, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v4, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2888
    const-string v5, "\u25be"

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2889
    const/high16 v5, 0x41800000    # 16.0f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2890
    iget v5, v1, Lcom/termux/app/ux/UxBrowserPage;->textDim:I

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2891
    invoke-virtual {v4, v13}, Landroid/widget/TextView;->setGravity(I)V

    .line 2892
    invoke-direct {v1, v10}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v5

    const/high16 v10, 0x41200000    # 10.0f

    invoke-direct {v1, v10}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v10

    invoke-virtual {v4, v5, v8, v10, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2893
    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setClickable(Z)V

    .line 2894
    const-string v0, "\u6536\u8d77"

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 2895
    new-instance v0, Lcom/termux/app/ux/UxBrowserPage$61;

    invoke-direct {v0, v1, v2}, Lcom/termux/app/ux/UxBrowserPage$61;-><init>(Lcom/termux/app/ux/UxBrowserPage;Landroid/app/Dialog;)V

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2903
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v14}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v5

    invoke-direct {v0, v9, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2905
    invoke-virtual {v2, v7}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 2906
    invoke-virtual {v2}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 2907
    if-eqz v0, :cond_4

    .line 2908
    const/16 v3, 0x50

    invoke-virtual {v0, v3}, Landroid/view/Window;->setGravity(I)V

    .line 2909
    invoke-virtual {v0, v6, v9}, Landroid/view/Window;->setLayout(II)V

    .line 2911
    new-instance v3, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v3, v8}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v3}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 2913
    :cond_4
    invoke-virtual {v2}, Landroid/app/Dialog;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 2916
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 2917
    const/high16 v2, 0x42900000    # 72.0f

    invoke-direct {v1, v2}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->setTranslationY(F)V

    .line 2918
    invoke-virtual {v7}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    .line 2919
    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v2, v3}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    .line 2920
    invoke-virtual {v2, v0}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 2921
    const-wide/16 v2, 0xdc

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v2, Landroid/view/animation/DecelerateInterpolator;

    const v3, 0x3fcccccd    # 1.6f

    invoke-direct {v2, v3}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    .line 2922
    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 2923
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2925
    goto :goto_4

    .line 2924
    :catchall_0
    move-exception v0

    .line 2927
    :goto_4
    goto :goto_5

    .line 2926
    :catchall_1
    move-exception v0

    .line 2928
    :goto_5
    return-void
.end method

.method private showNewTabPage()V
    .locals 3

    .line 2746
    const-string v0, ""

    iput-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->lastUrl:Ljava/lang/String;

    .line 2747
    iput-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->currentTitle:Ljava/lang/String;

    .line 2749
    :try_start_0
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v1, :cond_0

    .line 2750
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    const-string v2, "about:blank"

    invoke-virtual {v1, v2}, Lorg/mozilla/geckoview/GeckoSession;->loadUri(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2753
    :cond_0
    goto :goto_0

    .line 2752
    :catchall_0
    move-exception v1

    .line 2754
    :goto_0
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->newTabView:Landroid/view/View;

    if-eqz v1, :cond_1

    .line 2755
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->newTabView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 2756
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->newTabView:Landroid/view/View;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 2757
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->newTabView:Landroid/view/View;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2}, Landroid/view/View;->setAlpha(F)V

    .line 2759
    :cond_1
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->hasFocus()Z

    move-result v1

    if-nez v1, :cond_2

    .line 2760
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 2762
    :cond_2
    return-void
.end method

.method private showNotice(Ljava/lang/String;)V
    .locals 1

    .line 1806
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    .line 1807
    return-void

    .line 1809
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->noticeText:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    .line 1810
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->noticeText:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1812
    :cond_1
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1814
    goto :goto_0

    .line 1813
    :catchall_0
    move-exception p1

    .line 1815
    :goto_0
    return-void
.end method

.method private showTabSheet()V
    .locals 5

    .line 2523
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheetHost:Landroid/widget/FrameLayout;

    if-nez v0, :cond_0

    .line 2524
    return-void

    .line 2526
    :cond_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->hideDevTools()V

    .line 2527
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->hideKeyboard()V

    .line 2528
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->refreshTabSheet()V

    .line 2529
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheetShown:Z

    .line 2530
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheetHost:Landroid/widget/FrameLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 2531
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabScrim:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 2532
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheet:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 2533
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabScrim:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 2534
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheet:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 2535
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheet:Landroid/widget/LinearLayout;

    const/high16 v2, 0x41d00000    # 26.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setTranslationY(F)V

    .line 2536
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

    .line 2537
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheet:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 2538
    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 2539
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 2540
    const-wide/16 v1, 0xdc

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    const v2, 0x3fcccccd    # 1.6f

    invoke-direct {v1, v2}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    .line 2541
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 2542
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 2543
    return-void
.end method

.method private startFind()V
    .locals 5

    .line 2132
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->findBar:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-nez v0, :cond_0

    goto :goto_1

    .line 2136
    :cond_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->hideKeyboard()V

    .line 2137
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->findBarShown:Z

    .line 2138
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->findBar:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 2139
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->findBar:Landroid/widget/LinearLayout;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 2140
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->findBar:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v2, 0xa0

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 2141
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->findInput:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    .line 2142
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->findInput:Landroid/widget/EditText;

    new-instance v2, Lcom/termux/app/ux/UxBrowserPage$41;

    invoke-direct {v2, p0}, Lcom/termux/app/ux/UxBrowserPage$41;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    const-wide/16 v3, 0x78

    invoke-virtual {v0, v2, v3, v4}, Landroid/widget/EditText;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 2154
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->findInput:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    if-nez v0, :cond_1

    const-string v0, ""

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->findInput:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2155
    :goto_0
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    .line 2156
    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxBrowserPage;->runFind(I)V

    .line 2158
    :cond_2
    return-void

    .line 2133
    :cond_3
    :goto_1
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v2, "\u9875\u9762\u5c1a\u672a\u5c31\u7eea"

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 2134
    return-void
.end method

.method private submitAddress()V
    .locals 2

    .line 1677
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    if-nez v0, :cond_0

    .line 1678
    return-void

    .line 1680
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

    .line 1681
    :goto_0
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1682
    return-void

    .line 1684
    :cond_2
    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxBrowserPage;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1685
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->hideKeyboard()V

    .line 1690
    :try_start_0
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->clearFocus()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1692
    goto :goto_1

    .line 1691
    :catchall_0
    move-exception v1

    .line 1693
    :goto_1
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v1, :cond_3

    .line 1694
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v1, v0}, Lorg/mozilla/geckoview/GeckoSession;->loadUri(Ljava/lang/String;)V

    .line 1696
    :cond_3
    return-void
.end method

.method private tabCount()I
    .locals 1

    .line 2027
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

    .line 890
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 891
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 892
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 893
    const-string v3, "\u6807\u7b7e"

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 894
    new-instance v3, Lcom/termux/app/ux/UxBrowserPage$16;

    invoke-direct {v3, p0}, Lcom/termux/app/ux/UxBrowserPage$16;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 904
    new-instance v3, Landroid/widget/TextView;

    iget-object v4, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v3, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->tabCounterView:Landroid/widget/TextView;

    .line 905
    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->tabCounterView:Landroid/widget/TextView;

    const/high16 v4, 0x41380000    # 11.5f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 906
    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->tabCounterView:Landroid/widget/TextView;

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 907
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabCounterView:Landroid/widget/TextView;

    iget v3, p0, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 908
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabCounterView:Landroid/widget/TextView;

    const-string v3, "sans-serif-medium"

    const/4 v4, 0x0

    invoke-static {v3, v4}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 909
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 910
    invoke-virtual {v1, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 911
    const/high16 v3, 0x40a00000    # 5.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 912
    const v3, 0x3fb33333    # 1.4f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    iget v4, p0, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    invoke-virtual {v1, v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 913
    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->tabCounterView:Landroid/widget/TextView;

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 914
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabCounterView:Landroid/widget/TextView;

    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->tabCount()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 915
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabCounterView:Landroid/widget/TextView;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x41b00000    # 22.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v4

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v3

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 916
    return-object v0
.end method

.method private themeColor(Ljava/lang/String;I)I
    .locals 3

    .line 3862
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "attr"

    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    .line 3863
    invoke-virtual {v2}, Lcom/termux/app/ux/UxShellActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 3862
    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 3864
    if-nez p1, :cond_0

    .line 3865
    return p2

    .line 3867
    :cond_0
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 3868
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v1}, Lcom/termux/app/ux/UxShellActivity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, p1, v0, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 3869
    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1c

    if-lt p1, v1, :cond_1

    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1f

    if-gt p1, v1, :cond_1

    .line 3871
    iget p1, v0, Landroid/util/TypedValue;->data:I

    return p1

    .line 3873
    :cond_1
    iget p1, v0, Landroid/util/TypedValue;->resourceId:I

    if-eqz p1, :cond_2

    .line 3874
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {p1}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    iget v0, v0, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    .line 3878
    :cond_2
    goto :goto_0

    .line 3877
    :catchall_0
    move-exception p1

    .line 3879
    :goto_0
    return p2
.end method

.method private toggleBookmark()V
    .locals 8

    .line 3761
    invoke-virtual {p0}, Lcom/termux/app/ux/UxBrowserPage;->currentUrl()Ljava/lang/String;

    move-result-object v0

    .line 3762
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

    .line 3766
    :cond_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->loadBookmarks()[Ljava/lang/String;

    move-result-object v2

    .line 3767
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 3768
    array-length v4, v2

    move v5, v1

    :goto_0
    if-ge v5, v4, :cond_3

    aget-object v6, v2, v5

    .line 3769
    const/16 v7, 0x9

    invoke-virtual {v6, v7}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    .line 3770
    if-ltz v7, :cond_1

    add-int/lit8 v7, v7, 0x1

    invoke-virtual {v6, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    goto :goto_1

    :cond_1
    move-object v7, v6

    .line 3771
    :goto_1
    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_2

    .line 3772
    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 3768
    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 3775
    :cond_3
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v4

    array-length v2, v2

    if-ne v4, v2, :cond_6

    .line 3777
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

    .line 3778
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

    .line 3779
    new-array v0, v1, [Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxBrowserPage;->saveBookmarks([Ljava/lang/String;)V

    .line 3780
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v2, "\u5df2\u6dfb\u52a0\u4e66\u7b7e"

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 3781
    goto :goto_4

    .line 3782
    :cond_6
    new-array v0, v1, [Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxBrowserPage;->saveBookmarks([Ljava/lang/String;)V

    .line 3783
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v2, "\u5df2\u79fb\u9664\u4e66\u7b7e"

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 3785
    :goto_4
    return-void

    .line 3763
    :cond_7
    :goto_5
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v2, "\u5f53\u524d\u9875\u9762\u65e0\u6cd5\u6536\u85cf"

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 3764
    return-void
.end method

.method private toggleIncognito()V
    .locals 3

    .line 3068
    iget-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->incognito:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->incognito:Z

    .line 3069
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->browserSettings()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "incognito"

    iget-boolean v2, p0, Lcom/termux/app/ux/UxBrowserPage;->incognito:Z

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3070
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

    .line 3071
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 3072
    return-void
.end method

.method private toggleUa()V
    .locals 3

    .line 3696
    iget-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->desktopUa:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->desktopUa:Z

    .line 3698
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

    .line 3700
    goto :goto_0

    .line 3699
    :catchall_0
    move-exception v0

    .line 3701
    :goto_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->applyUaMode()V

    .line 3703
    :try_start_1
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v0, :cond_0

    .line 3704
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->reload()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 3707
    :cond_0
    goto :goto_1

    .line 3706
    :catchall_1
    move-exception v0

    .line 3708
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

    .line 3709
    return-void
.end method

.method private uaPrefs()Landroid/content/SharedPreferences;
    .locals 3

    .line 3673
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "ux_browser_settings"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/termux/app/ux/UxShellActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private updateNewTabVisibility()V
    .locals 4

    .line 1085
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->newTabView:Landroid/view/View;

    if-nez v0, :cond_0

    .line 1086
    return-void

    .line 1088
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->newTabView:Landroid/view/View;

    .line 1089
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->rawUrl()Ljava/lang/String;

    move-result-object v1

    .line 1090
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

    .line 1091
    :goto_1
    const/4 v3, 0x0

    if-eqz v1, :cond_3

    .line 1092
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-eqz v1, :cond_4

    .line 1093
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 1094
    invoke-virtual {v0, v3}, Landroid/view/View;->setAlpha(F)V

    .line 1095
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 1096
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

    .line 1097
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1098
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_2

    .line 1100
    :cond_3
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_4

    .line 1101
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 1102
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

    .line 1103
    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    new-instance v2, Lcom/termux/app/ux/UxBrowserPage$19;

    invoke-direct {v2, p0, v0}, Lcom/termux/app/ux/UxBrowserPage$19;-><init>(Lcom/termux/app/ux/UxBrowserPage;Landroid/view/View;)V

    .line 1104
    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1113
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1115
    :cond_4
    :goto_2
    return-void
.end method

.method private updateProgress(I)V
    .locals 2

    .line 1521
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->progress:Landroid/widget/ProgressBar;

    if-nez v0, :cond_0

    .line 1522
    return-void

    .line 1524
    :cond_0
    const/16 v0, 0x64

    if-lt p1, v0, :cond_1

    .line 1525
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->progress:Landroid/widget/ProgressBar;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/ProgressBar;->setVisibility(I)V

    goto :goto_0

    .line 1527
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->progress:Landroid/widget/ProgressBar;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 1528
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->progress:Landroid/widget/ProgressBar;

    invoke-virtual {v0, p1}, Landroid/widget/ProgressBar;->setProgress(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1531
    :goto_0
    goto :goto_1

    .line 1530
    :catchall_0
    move-exception p1

    .line 1532
    :goto_1
    return-void
.end method

.method private verifyProxyPrefs()V
    .locals 4

    .line 1487
    :try_start_0
    const-string v0, "network.proxy.type"

    const-string v1, "network.proxy.http"

    const-string v2, "network.proxy.http_port"

    const-string v3, "network.proxy.ssl_port"

    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/String;

    move-result-object v0

    .line 1488
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoPreferenceController;->getGeckoPrefs(Ljava/util/List;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$25;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxBrowserPage$25;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    .line 1490
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1505
    goto :goto_0

    .line 1503
    :catchall_0
    move-exception v0

    .line 1504
    const-string v1, "UxProxyPrefs"

    const-string v2, "verify failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1506
    :goto_0
    return-void
.end method

.method private withAlpha(II)I
    .locals 1

    .line 3848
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

    .line 1782
    invoke-virtual {p0}, Lcom/termux/app/ux/UxBrowserPage;->hideOverlay()V

    .line 1783
    return-void
.end method

.method public currentTitle()Ljava/lang/String;
    .locals 1

    .line 1772
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->currentTitle:Ljava/lang/String;

    return-object v0
.end method

.method public currentUrl()Ljava/lang/String;
    .locals 2

    .line 1745
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->rawUrl()Ljava/lang/String;

    move-result-object v0

    .line 1746
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "about:blank"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 1747
    return-object v0

    .line 1750
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    if-eqz v0, :cond_3

    .line 1751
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

    .line 1752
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

    .line 1753
    :cond_2
    return-object v0

    .line 1757
    :cond_3
    goto :goto_1

    .line 1756
    :catchall_0
    move-exception v0

    .line 1758
    :goto_1
    const-string v0, "https://www.bing.com/"

    return-object v0
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 0

    .line 1643
    const/4 p1, 0x0

    return p1
.end method

.method public download(Ljava/lang/String;)V
    .locals 3

    .line 1787
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1790
    :cond_0
    invoke-static {p1}, Lcom/termux/app/ux/UxDownloader;->nameFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1791
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v1}, Lcom/termux/app/ux/UxShellActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, p1, v0, v2}, Lcom/termux/app/ux/UxDownloader;->enqueue(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Lcom/termux/app/ux/UxDownloader$Task;

    .line 1792
    return-void

    .line 1788
    :cond_1
    :goto_0
    return-void
.end method

.method public hideOverlay()V
    .locals 4

    .line 683
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->overlayHost:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->overlayHost:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 686
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->overlayHost:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v0

    if-lez v0, :cond_1

    .line 687
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->overlayHost:Landroid/widget/FrameLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->overlayHost:Landroid/widget/FrameLayout;

    .line 688
    :goto_0
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 689
    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$10;

    invoke-direct {v1, p0, v0}, Lcom/termux/app/ux/UxBrowserPage$10;-><init>(Lcom/termux/app/ux/UxBrowserPage;Landroid/view/View;)V

    .line 698
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 699
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 700
    const/high16 v2, 0x41600000    # 14.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 701
    const-wide/16 v2, 0xaa

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v2, Landroid/view/animation/AccelerateInterpolator;

    const v3, 0x3fb33333    # 1.4f

    invoke-direct {v2, v3}, Landroid/view/animation/AccelerateInterpolator;-><init>(F)V

    .line 702
    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 703
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 704
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 708
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->consumePendingUrl()V

    .line 709
    return-void

    .line 684
    :cond_2
    :goto_1
    return-void
.end method

.method public onBackPressed()Z
    .locals 3

    .line 1584
    iget-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheetShown:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 1585
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->hideTabSheet()V

    .line 1586
    return v1

    .line 1589
    :cond_0
    iget-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->findBarShown:Z

    if-eqz v0, :cond_1

    .line 1590
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->closeFind()V

    .line 1591
    return v1

    .line 1594
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->devPanel:Landroid/view/View;

    if-eqz v0, :cond_2

    .line 1595
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->hideDevTools()V

    .line 1596
    return v1

    .line 1599
    :cond_2
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->overlayHost:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->overlayHost:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_3

    .line 1600
    invoke-virtual {p0}, Lcom/termux/app/ux/UxBrowserPage;->hideOverlay()V

    .line 1601
    return v1

    .line 1603
    :cond_3
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v0, :cond_4

    iget-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->canGoBack:Z

    if-eqz v0, :cond_4

    .line 1604
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->goBack()V

    .line 1605
    return v1

    .line 1607
    :cond_4
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const/4 v2, 0x7

    invoke-virtual {v0, v2}, Lcom/termux/app/ux/UxShellActivity;->switchTo(I)V

    .line 1608
    return v1
.end method

.method public onCreate(Landroid/content/Context;Landroid/view/ViewGroup;)V
    .locals 16

    .line 392
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    invoke-direct {v1}, Lcom/termux/app/ux/UxBrowserPage;->resolveTheme()V

    .line 394
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->rootLayout:Landroid/widget/LinearLayout;

    .line 395
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->rootLayout:Landroid/widget/LinearLayout;

    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 396
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->rootLayout:Landroid/widget/LinearLayout;

    iget v5, v1, Lcom/termux/app/ux/UxBrowserPage;->pageBg:I

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 397
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->rootLayout:Landroid/widget/LinearLayout;

    new-instance v5, Landroid/view/ViewGroup$LayoutParams;

    const/4 v6, -0x1

    invoke-direct {v5, v6, v6}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 401
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 402
    const/4 v5, 0x0

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 403
    const/16 v7, 0x10

    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 404
    iget v8, v1, Lcom/termux/app/ux/UxBrowserPage;->barBg:I

    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 405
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

    .line 407
    const-string v8, "ux_ic_back"

    invoke-direct {v1, v2, v8}, Lcom/termux/app/ux/UxBrowserPage;->barIcon(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/ImageView;

    move-result-object v8

    iput-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->back:Landroid/widget/ImageView;

    .line 408
    const-string v8, "ux_ic_forward"

    invoke-direct {v1, v2, v8}, Lcom/termux/app/ux/UxBrowserPage;->barIcon(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/ImageView;

    move-result-object v8

    iput-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->forward:Landroid/widget/ImageView;

    .line 409
    const-string v8, "ux_ic_refresh"

    invoke-direct {v1, v2, v8}, Lcom/termux/app/ux/UxBrowserPage;->barIcon(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/ImageView;

    move-result-object v8

    iput-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->reload:Landroid/widget/ImageView;

    .line 410
    const-string v8, "ux_ic_more"

    invoke-direct {v1, v2, v8}, Lcom/termux/app/ux/UxBrowserPage;->barIcon(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/ImageView;

    move-result-object v8

    iput-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->more:Landroid/widget/ImageView;

    .line 412
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->back:Landroid/widget/ImageView;

    invoke-direct {v1}, Lcom/termux/app/ux/UxBrowserPage;->barIconLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v0, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 414
    new-instance v8, Landroid/widget/EditText;

    invoke-direct {v8, v2}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    .line 415
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    invoke-virtual {v8, v4}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 416
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    const/16 v9, 0x11

    invoke-virtual {v8, v9}, Landroid/widget/EditText;->setInputType(I)V

    .line 417
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    const/4 v10, 0x2

    invoke-virtual {v8, v10}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 418
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    const/high16 v10, 0x41580000    # 13.5f

    invoke-virtual {v8, v10}, Landroid/widget/EditText;->setTextSize(F)V

    .line 419
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    iget v10, v1, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    invoke-virtual {v8, v10}, Landroid/widget/EditText;->setTextColor(I)V

    .line 420
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    const-string v10, "\u8f93\u5165\u7f51\u5740\u6216\u641c\u7d22"

    invoke-virtual {v8, v10}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 421
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    iget v10, v1, Lcom/termux/app/ux/UxBrowserPage;->textDim:I

    invoke-virtual {v8, v10}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 422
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

    .line 423
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    invoke-direct {v1}, Lcom/termux/app/ux/UxBrowserPage;->pillBg()Landroid/graphics/drawable/GradientDrawable;

    move-result-object v11

    invoke-virtual {v8, v11}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 424
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v8, v5, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 426
    const/high16 v13, 0x40000000    # 2.0f

    invoke-direct {v1, v13}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v14

    iput v14, v8, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 427
    invoke-direct {v1, v13}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v14

    iput v14, v8, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 428
    iget-object v14, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    invoke-virtual {v0, v14, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 430
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->reload:Landroid/widget/ImageView;

    invoke-direct {v1}, Lcom/termux/app/ux/UxBrowserPage;->barIconLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v14

    invoke-virtual {v0, v8, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 434
    new-instance v8, Landroid/widget/TextView;

    invoke-direct {v8, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 435
    const-string v14, "\u5173\u95ed"

    invoke-virtual {v8, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 436
    const/high16 v14, 0x41500000    # 13.0f

    invoke-virtual {v8, v14}, Landroid/widget/TextView;->setTextSize(F)V

    .line 437
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setGravity(I)V

    .line 438
    iget v14, v1, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    invoke-virtual {v8, v14}, Landroid/widget/TextView;->setTextColor(I)V

    .line 439
    const-string v14, "sans-serif-medium"

    invoke-static {v14, v5}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v15

    invoke-virtual {v8, v15}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 440
    const/high16 v15, 0x41200000    # 10.0f

    invoke-direct {v1, v15}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v10

    invoke-direct {v1, v15}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v15

    invoke-virtual {v8, v10, v5, v15, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 441
    invoke-direct {v1}, Lcom/termux/app/ux/UxBrowserPage;->rippleCircle()Landroid/graphics/drawable/RippleDrawable;

    move-result-object v10

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 442
    invoke-virtual {v8, v4}, Landroid/widget/TextView;->setClickable(Z)V

    .line 443
    invoke-virtual {v8, v4}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 444
    const-string v10, "\u5173\u95ed\u6d4f\u89c8\u5668"

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 445
    new-instance v10, Lcom/termux/app/ux/UxBrowserPage$1;

    invoke-direct {v10, v1}, Lcom/termux/app/ux/UxBrowserPage$1;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 450
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    .line 451
    const/high16 v15, 0x42200000    # 40.0f

    invoke-direct {v1, v15}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v15

    invoke-direct {v10, v11, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 450
    invoke-virtual {v0, v8, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 452
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->rootLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 455
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    invoke-virtual {v0, v4}, Landroid/widget/EditText;->setSelectAllOnFocus(Z)V

    .line 456
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    new-instance v4, Lcom/termux/app/ux/UxBrowserPage$2;

    invoke-direct {v4, v1}, Lcom/termux/app/ux/UxBrowserPage$2;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v4}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 471
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    new-instance v4, Lcom/termux/app/ux/UxBrowserPage$3;

    invoke-direct {v4, v1}, Lcom/termux/app/ux/UxBrowserPage$3;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v4}, Landroid/widget/EditText;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 496
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    new-instance v4, Lcom/termux/app/ux/UxBrowserPage$4;

    invoke-direct {v4, v1}, Lcom/termux/app/ux/UxBrowserPage$4;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v4}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 508
    new-instance v0, Landroid/widget/ProgressBar;

    const/4 v4, 0x0

    const v8, 0x1010078

    invoke-direct {v0, v2, v4, v8}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    iput-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->progress:Landroid/widget/ProgressBar;

    .line 509
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->progress:Landroid/widget/ProgressBar;

    const/16 v4, 0x64

    invoke-virtual {v0, v4}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 510
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->progress:Landroid/widget/ProgressBar;

    const/16 v4, 0x8

    invoke-virtual {v0, v4}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 511
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->rootLayout:Landroid/widget/LinearLayout;

    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->progress:Landroid/widget/ProgressBar;

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    .line 512
    invoke-direct {v1, v13}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v13

    invoke-direct {v10, v6, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 511
    invoke-virtual {v0, v8, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 517
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->back:Landroid/widget/ImageView;

    new-instance v8, Lcom/termux/app/ux/UxBrowserPage$5;

    invoke-direct {v8, v1}, Lcom/termux/app/ux/UxBrowserPage$5;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v8}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 522
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->forward:Landroid/widget/ImageView;

    new-instance v8, Lcom/termux/app/ux/UxBrowserPage$6;

    invoke-direct {v8, v1}, Lcom/termux/app/ux/UxBrowserPage$6;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v8}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 529
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->reload:Landroid/widget/ImageView;

    new-instance v8, Lcom/termux/app/ux/UxBrowserPage$7;

    invoke-direct {v8, v1}, Lcom/termux/app/ux/UxBrowserPage$7;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v8}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 541
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->more:Landroid/widget/ImageView;

    new-instance v8, Lcom/termux/app/ux/UxBrowserPage$8;

    invoke-direct {v8, v1}, Lcom/termux/app/ux/UxBrowserPage$8;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v8}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 548
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    .line 549
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 550
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 551
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    const/high16 v7, 0x41400000    # 12.0f

    invoke-direct {v1, v7}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v8

    const/high16 v10, 0x41000000    # 8.0f

    invoke-direct {v1, v10}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v13

    invoke-direct {v1, v10}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v15

    invoke-direct {v1, v10}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v9

    invoke-virtual {v0, v8, v13, v15, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 552
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 553
    const/high16 v8, 0x1f000000

    invoke-virtual {v0, v8}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 554
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 555
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 557
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeText:Landroid/widget/TextView;

    .line 558
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeText:Landroid/widget/TextView;

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 559
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeText:Landroid/widget/TextView;

    iget v8, v1, Lcom/termux/app/ux/UxBrowserPage;->textDim:I

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 560
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeText:Landroid/widget/TextView;

    const-string v8, "\u6b64\u7ad9\u663e\u793a\u4e0d\u5168\uff0c\u5efa\u8bae\u7528\u7cfb\u7edf\u6d4f\u89c8\u5668\u6253\u5f00"

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 561
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeText:Landroid/widget/TextView;

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v5, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 564
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 565
    const-string v8, "\u7528\u6d4f\u89c8\u5668\u6253\u5f00"

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 566
    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 567
    invoke-static {v14, v5}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v8

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 568
    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 569
    const/16 v8, 0x11

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 570
    invoke-direct {v1, v7}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v8

    const/high16 v9, 0x40a00000    # 5.0f

    invoke-direct {v1, v9}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v13

    invoke-direct {v1, v7}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v7

    invoke-direct {v1, v9}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v9

    invoke-virtual {v0, v8, v13, v7, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 571
    new-instance v7, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v7}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 572
    iget v8, v1, Lcom/termux/app/ux/UxBrowserPage;->accent:I

    invoke-virtual {v7, v8}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 573
    const/high16 v8, 0x41600000    # 14.0f

    invoke-direct {v1, v8}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {v7, v8}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 574
    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 575
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v11, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 577
    invoke-direct {v1, v10}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v8

    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 578
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v0, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 579
    new-instance v7, Lcom/termux/app/ux/UxBrowserPage$9;

    invoke-direct {v7, v1}, Lcom/termux/app/ux/UxBrowserPage$9;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 584
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->rootLayout:Landroid/widget/LinearLayout;

    iget-object v7, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 587
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 588
    iget v7, v1, Lcom/termux/app/ux/UxBrowserPage;->stroke:I

    invoke-virtual {v0, v7}, Landroid/view/View;->setBackgroundColor(I)V

    .line 589
    iget-object v7, v1, Lcom/termux/app/ux/UxBrowserPage;->rootLayout:Landroid/widget/LinearLayout;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    .line 590
    invoke-direct {v1, v12}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v9

    invoke-direct {v8, v6, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 589
    invoke-virtual {v7, v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 592
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->contentWrap:Landroid/widget/FrameLayout;

    .line 593
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->rootLayout:Landroid/widget/LinearLayout;

    iget-object v7, v1, Lcom/termux/app/ux/UxBrowserPage;->contentWrap:Landroid/widget/FrameLayout;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v6, v5, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 596
    new-instance v0, Lorg/mozilla/geckoview/GeckoView;

    invoke-direct {v0, v2}, Lorg/mozilla/geckoview/GeckoView;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    .line 597
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v7, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v7}, Lorg/mozilla/geckoview/GeckoView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 604
    :try_start_0
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    invoke-virtual {v0, v4}, Lorg/mozilla/geckoview/GeckoView;->setImportantForAutofill(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 606
    goto :goto_0

    .line 605
    :catchall_0
    move-exception v0

    .line 607
    :goto_0
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->contentWrap:Landroid/widget/FrameLayout;

    iget-object v7, v1, Lcom/termux/app/ux/UxBrowserPage;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    invoke-virtual {v0, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 609
    :try_start_1
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    iget v7, v1, Lcom/termux/app/ux/UxBrowserPage;->pageBg:I

    invoke-virtual {v0, v7}, Lorg/mozilla/geckoview/GeckoView;->setBackgroundColor(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 611
    goto :goto_1

    .line 610
    :catchall_1
    move-exception v0

    .line 613
    :goto_1
    invoke-direct/range {p0 .. p1}, Lcom/termux/app/ux/UxBrowserPage;->initGecko(Landroid/content/Context;)V

    .line 617
    invoke-direct/range {p0 .. p1}, Lcom/termux/app/ux/UxBrowserPage;->buildNewTabPage(Landroid/content/Context;)Landroid/view/View;

    move-result-object v0

    iput-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->newTabView:Landroid/view/View;

    .line 618
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 620
    iget-object v7, v1, Lcom/termux/app/ux/UxBrowserPage;->contentWrap:Landroid/widget/FrameLayout;

    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->newTabView:Landroid/view/View;

    invoke-virtual {v7, v8, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 623
    invoke-direct/range {p0 .. p1}, Lcom/termux/app/ux/UxBrowserPage;->buildFindBar(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->findBar:Landroid/widget/LinearLayout;

    .line 624
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, v6, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 626
    const/16 v7, 0x30

    iput v7, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 627
    iget-object v7, v1, Lcom/termux/app/ux/UxBrowserPage;->contentWrap:Landroid/widget/FrameLayout;

    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->findBar:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v8, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 631
    invoke-direct/range {p0 .. p1}, Lcom/termux/app/ux/UxBrowserPage;->buildTabSheet(Landroid/content/Context;)Landroid/widget/FrameLayout;

    move-result-object v0

    iput-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->tabSheetHost:Landroid/widget/FrameLayout;

    .line 632
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->contentWrap:Landroid/widget/FrameLayout;

    iget-object v7, v1, Lcom/termux/app/ux/UxBrowserPage;->tabSheetHost:Landroid/widget/FrameLayout;

    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v8, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v7, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 635
    invoke-direct/range {p0 .. p1}, Lcom/termux/app/ux/UxBrowserPage;->buildBottomBar(Landroid/content/Context;)V

    .line 637
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 638
    iget-object v7, v1, Lcom/termux/app/ux/UxBrowserPage;->rootLayout:Landroid/widget/LinearLayout;

    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v8, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v7, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 643
    new-instance v7, Landroid/widget/FrameLayout;

    invoke-direct {v7, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v7, v1, Lcom/termux/app/ux/UxBrowserPage;->overlayHost:Landroid/widget/FrameLayout;

    .line 644
    iget-object v7, v1, Lcom/termux/app/ux/UxBrowserPage;->overlayHost:Landroid/widget/FrameLayout;

    invoke-virtual {v7, v4}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 645
    iget-object v4, v1, Lcom/termux/app/ux/UxBrowserPage;->overlayHost:Landroid/widget/FrameLayout;

    iget v7, v1, Lcom/termux/app/ux/UxBrowserPage;->pageBg:I

    invoke-virtual {v4, v7}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 646
    iget-object v4, v1, Lcom/termux/app/ux/UxBrowserPage;->overlayHost:Landroid/widget/FrameLayout;

    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v7, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v4, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 651
    new-instance v4, Landroid/widget/FrameLayout;

    invoke-direct {v4, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v4, v1, Lcom/termux/app/ux/UxBrowserPage;->floatHost:Landroid/widget/FrameLayout;

    .line 652
    iget-object v2, v1, Lcom/termux/app/ux/UxBrowserPage;->floatHost:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v5}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    .line 653
    iget-object v2, v1, Lcom/termux/app/ux/UxBrowserPage;->floatHost:Landroid/widget/FrameLayout;

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v4, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 656
    iput-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->root:Landroid/view/View;

    .line 657
    if-eqz v3, :cond_0

    .line 658
    invoke-virtual {v3, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 660
    :cond_0
    return-void
.end method

.method public onHide()V
    .locals 2

    .line 1568
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->hideDevTools()V

    .line 1569
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->dismissTabSheetNow()V

    .line 1570
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->closeFind()V

    .line 1571
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxBrowserPage;->setBottomBarVisible(Z)V

    .line 1572
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->hideKeyboard()V

    .line 1574
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v0, :cond_0

    .line 1575
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession;->setActive(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1578
    :cond_0
    goto :goto_0

    .line 1577
    :catchall_0
    move-exception v0

    .line 1579
    :goto_0
    return-void
.end method

.method public onShow()V
    .locals 3

    .line 1536
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->resolveTheme()V

    .line 1537
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 1539
    iput-boolean v1, p0, Lcom/termux/app/ux/UxBrowserPage;->loadRequested:Z

    .line 1540
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxBrowserPage;->initGecko(Landroid/content/Context;)V

    .line 1542
    :cond_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->browserSettings()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "incognito"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->incognito:Z

    .line 1543
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->setReloadIcon()V

    .line 1545
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v0, :cond_1

    .line 1546
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lorg/mozilla/geckoview/GeckoSession;->setActive(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1549
    :cond_1
    goto :goto_0

    .line 1548
    :catchall_0
    move-exception v0

    .line 1550
    :goto_0
    sget-boolean v0, Lcom/termux/app/ux/UxBrowserPage;->sPendingUaReload:Z

    if-eqz v0, :cond_2

    .line 1551
    sput-boolean v1, Lcom/termux/app/ux/UxBrowserPage;->sPendingUaReload:Z

    .line 1552
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->uaPrefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "desktop"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->desktopUa:Z

    .line 1553
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->applyUaMode()V

    .line 1554
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v0, :cond_2

    .line 1556
    :try_start_1
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->reload()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1558
    goto :goto_1

    .line 1557
    :catchall_1
    move-exception v0

    .line 1562
    :cond_2
    :goto_1
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->consumePendingUrl()V

    .line 1563
    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxBrowserPage;->setBottomBarVisible(Z)V

    .line 1564
    return-void
.end method

.method public openUrl(Ljava/lang/String;)V
    .locals 1

    .line 1765
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1766
    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->requestOpenUrl(Ljava/lang/String;)V

    .line 1768
    :cond_0
    return-void
.end method

.method public showOverlay(Landroid/view/View;)V
    .locals 4

    .line 664
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->overlayHost:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_2

    if-nez p1, :cond_0

    goto :goto_1

    .line 667
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->overlayHost:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 668
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->overlayHost:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v0

    .line 669
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    .line 670
    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->overlayHost:Landroid/widget/FrameLayout;

    invoke-virtual {v3, v2}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 669
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 672
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->overlayHost:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 673
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->overlayHost:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 675
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->overlayHost:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 676
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->overlayHost:Landroid/widget/FrameLayout;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setAlpha(F)V

    .line 678
    invoke-static {p1}, Lcom/termux/app/ux/UxPageAnim;->animateIn(Landroid/view/View;)V

    .line 679
    return-void

    .line 665
    :cond_2
    :goto_1
    return-void
.end method

.method public showPage(Landroid/view/View;)V
    .locals 0

    .line 1777
    invoke-virtual {p0, p1}, Lcom/termux/app/ux/UxBrowserPage;->showOverlay(Landroid/view/View;)V

    .line 1778
    return-void
.end method
