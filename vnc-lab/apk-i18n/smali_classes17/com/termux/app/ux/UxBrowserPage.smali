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

.field private bottomBar:Landroid/widget/LinearLayout;

.field private canGoBack:Z

.field private canGoForward:Z

.field private contentWrap:Landroid/widget/FrameLayout;

.field private currentTitle:Ljava/lang/String;

.field private desktopUa:Z

.field private forward:Landroid/widget/ImageView;

.field private geckoView:Lorg/mozilla/geckoview/GeckoView;

.field private loadRequested:Z

.field private more:Landroid/widget/ImageView;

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

.field private textDim:I

.field private textMain:I


# direct methods
.method public constructor <init>(Lcom/termux/app/ux/UxShellActivity;)V
    .locals 0

    .line 113
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBasePage;-><init>(Lcom/termux/app/ux/UxShellActivity;)V

    .line 108
    const-string p1, ""

    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->currentTitle:Ljava/lang/String;

    .line 114
    return-void
.end method

.method static synthetic access$000(Lcom/termux/app/ux/UxBrowserPage;)Ljava/lang/String;
    .locals 0

    .line 66
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->currentUrl()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Lcom/termux/app/ux/UxBrowserPage;)Landroid/widget/EditText;
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;)V
    .locals 0

    .line 66
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBrowserPage;->openInSystemBrowser(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1100(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 66
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->showBookmarks()V

    return-void
.end method

.method static synthetic access$1200(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 66
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->showDownloads()V

    return-void
.end method

.method static synthetic access$1302(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 66
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->currentTitle:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1400(Lcom/termux/app/ux/UxBrowserPage;Z)V
    .locals 0

    .line 66
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBrowserPage;->setLoading(Z)V

    return-void
.end method

.method static synthetic access$1500(Lcom/termux/app/ux/UxBrowserPage;I)V
    .locals 0

    .line 66
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBrowserPage;->updateProgress(I)V

    return-void
.end method

.method static synthetic access$1600(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 66
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->updateNewTabVisibility()V

    return-void
.end method

.method static synthetic access$1700(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 66
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->refreshNavButtons()V

    return-void
.end method

.method static synthetic access$1800(Ljava/lang/String;)Z
    .locals 0

    .line 66
    invoke-static {p0}, Lcom/termux/app/ux/UxBrowserPage;->isDownloadUrl(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$1900(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;)V
    .locals 0

    .line 66
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBrowserPage;->showNotice(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$200(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 66
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->refreshAddressDisplay()V

    return-void
.end method

.method static synthetic access$2000(Lcom/termux/app/ux/UxBrowserPage;)Lorg/mozilla/geckoview/GeckoView;
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/termux/app/ux/UxBrowserPage;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    return-object p0
.end method

.method static synthetic access$2100(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 66
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->verifyProxyPrefs()V

    return-void
.end method

.method static synthetic access$2200(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 66
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->toggleBookmark()V

    return-void
.end method

.method static synthetic access$2300(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 66
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->downloadCurrentLink()V

    return-void
.end method

.method static synthetic access$2400(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 66
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->toggleUa()V

    return-void
.end method

.method static synthetic access$2500(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 66
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->copyCurrentUrl()V

    return-void
.end method

.method static synthetic access$2600(Lcom/termux/app/ux/UxBrowserPage;[Ljava/lang/String;)V
    .locals 0

    .line 66
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBrowserPage;->saveBookmarks([Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$300(Lcom/termux/app/ux/UxBrowserPage;)Z
    .locals 0

    .line 66
    iget-boolean p0, p0, Lcom/termux/app/ux/UxBrowserPage;->addressHadFocusOnDown:Z

    return p0
.end method

.method static synthetic access$302(Lcom/termux/app/ux/UxBrowserPage;Z)Z
    .locals 0

    .line 66
    iput-boolean p1, p0, Lcom/termux/app/ux/UxBrowserPage;->addressHadFocusOnDown:Z

    return p1
.end method

.method static synthetic access$400(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 66
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->submitAddress()V

    return-void
.end method

.method static synthetic access$500(Lcom/termux/app/ux/UxBrowserPage;)Lorg/mozilla/geckoview/GeckoSession;
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    return-object p0
.end method

.method static synthetic access$600(Lcom/termux/app/ux/UxBrowserPage;)Z
    .locals 0

    .line 66
    iget-boolean p0, p0, Lcom/termux/app/ux/UxBrowserPage;->canGoBack:Z

    return p0
.end method

.method static synthetic access$602(Lcom/termux/app/ux/UxBrowserPage;Z)Z
    .locals 0

    .line 66
    iput-boolean p1, p0, Lcom/termux/app/ux/UxBrowserPage;->canGoBack:Z

    return p1
.end method

.method static synthetic access$700(Lcom/termux/app/ux/UxBrowserPage;)Z
    .locals 0

    .line 66
    iget-boolean p0, p0, Lcom/termux/app/ux/UxBrowserPage;->canGoForward:Z

    return p0
.end method

.method static synthetic access$702(Lcom/termux/app/ux/UxBrowserPage;Z)Z
    .locals 0

    .line 66
    iput-boolean p1, p0, Lcom/termux/app/ux/UxBrowserPage;->canGoForward:Z

    return p1
.end method

.method static synthetic access$800(Lcom/termux/app/ux/UxBrowserPage;)Z
    .locals 0

    .line 66
    iget-boolean p0, p0, Lcom/termux/app/ux/UxBrowserPage;->pageLoading:Z

    return p0
.end method

.method static synthetic access$900(Lcom/termux/app/ux/UxBrowserPage;Landroid/view/View;)V
    .locals 0

    .line 66
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBrowserPage;->showMoreMenu(Landroid/view/View;)V

    return-void
.end method

.method private applyProxyPrefs()V
    .locals 6

    .line 783
    const-string v0, "127.0.0.1"

    :try_start_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 785
    const-string v2, "network.proxy.type"

    .line 786
    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x0

    invoke-static {v2, v3, v4}, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->setIntPref(Ljava/lang/String;Ljava/lang/Integer;I)Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;

    move-result-object v2

    .line 785
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 787
    const-string v2, "network.proxy.http"

    .line 788
    invoke-static {v2, v0, v4}, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->setStringPref(Ljava/lang/String;Ljava/lang/String;I)Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;

    move-result-object v2

    .line 787
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 789
    const-string v2, "network.proxy.http_port"

    .line 790
    const/16 v3, 0x46a0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v2, v5, v4}, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->setIntPref(Ljava/lang/String;Ljava/lang/Integer;I)Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;

    move-result-object v2

    .line 789
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 791
    const-string v2, "network.proxy.ssl"

    .line 792
    invoke-static {v2, v0, v4}, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->setStringPref(Ljava/lang/String;Ljava/lang/String;I)Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;

    move-result-object v0

    .line 791
    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 793
    const-string v0, "network.proxy.ssl_port"

    .line 794
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v0, v2, v4}, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->setIntPref(Ljava/lang/String;Ljava/lang/Integer;I)Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;

    move-result-object v0

    .line 793
    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 795
    const-string v0, "network.proxy.share_proxy_settings"

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 796
    invoke-static {v0, v2, v4}, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->setBoolPref(Ljava/lang/String;Ljava/lang/Boolean;I)Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;

    move-result-object v0

    .line 795
    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 797
    const-string v0, "network.proxy.no_proxies_on"

    const-string v2, ""

    .line 798
    invoke-static {v0, v2, v4}, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->setStringPref(Ljava/lang/String;Ljava/lang/String;I)Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;

    move-result-object v0

    .line 797
    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 800
    invoke-static {v1}, Lorg/mozilla/geckoview/GeckoPreferenceController;->setGeckoPrefs(Ljava/util/List;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$20;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxBrowserPage$20;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    .line 801
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 810
    goto :goto_0

    .line 808
    :catchall_0
    move-exception v0

    .line 809
    const-string v1, "UxProxyPrefs"

    const-string v2, "apply failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 811
    :goto_0
    return-void
.end method

.method private applyUaMode()V
    .locals 2

    .line 1285
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-nez v0, :cond_0

    .line 1286
    return-void

    .line 1288
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getSettings()Lorg/mozilla/geckoview/GeckoSessionSettings;

    move-result-object v0

    .line 1289
    iget-boolean v1, p0, Lcom/termux/app/ux/UxBrowserPage;->desktopUa:Z

    if-eqz v1, :cond_1

    .line 1290
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setUserAgentMode(I)V

    .line 1291
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setViewportMode(I)V

    goto :goto_0

    .line 1293
    :cond_1
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setUserAgentMode(I)V

    .line 1294
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setViewportMode(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1297
    :goto_0
    goto :goto_1

    .line 1296
    :catchall_0
    move-exception v0

    .line 1298
    :goto_1
    return-void
.end method

.method private barGlyph(Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;
    .locals 3

    .line 386
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 387
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 388
    const/16 v2, 0x11

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 389
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 390
    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 391
    invoke-virtual {v0, p3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 393
    new-instance p3, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {p3, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 394
    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 395
    const/high16 p1, 0x41880000    # 17.0f

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 396
    iget p1, p0, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 397
    invoke-virtual {p3, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 398
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {p1, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 401
    new-instance p1, Landroid/widget/TextView;

    iget-object p3, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {p1, p3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 402
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 403
    const/high16 p2, 0x41180000    # 9.5f

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 404
    iget p2, p0, Lcom/termux/app/ux/UxBrowserPage;->textDim:I

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 405
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 406
    const/high16 p2, 0x3f800000    # 1.0f

    invoke-direct {p0, p2}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result p2

    const/4 p3, 0x0

    invoke-virtual {p1, p3, p2, p3, p3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 407
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p2, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 409
    return-object v0
.end method

.method private barGlyphLp()Landroid/widget/LinearLayout$LayoutParams;
    .locals 4

    .line 382
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    invoke-direct {v0, v3, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    return-object v0
.end method

.method private barIcon(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/ImageView;
    .locals 3

    .line 1093
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 1095
    :try_start_0
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {p1}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const-string v1, "drawable"

    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    .line 1096
    invoke-virtual {v2}, Lcom/termux/app/ux/UxShellActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 1095
    invoke-virtual {p1, p2, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 1097
    if-eqz p1, :cond_0

    .line 1098
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1101
    :cond_0
    goto :goto_0

    .line 1100
    :catchall_0
    move-exception p1

    .line 1103
    :goto_0
    :try_start_1
    iget p1, p0, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setColorFilter(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1105
    goto :goto_1

    .line 1104
    :catchall_1
    move-exception p1

    .line 1106
    :goto_1
    sget-object p1, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 1107
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->rippleCircle()Landroid/graphics/drawable/RippleDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1108
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setClickable(Z)V

    .line 1109
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setFocusable(Z)V

    .line 1110
    return-object v0
.end method

.method private barIconLp()Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    .line 1114
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x42200000    # 40.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v2

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v1

    invoke-direct {v0, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1115
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1116
    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1117
    return-object v0
.end method

.method private bmPrefs()Landroid/content/SharedPreferences;
    .locals 3

    .line 1320
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "ux_browser_bookmarks"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/termux/app/ux/UxShellActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private bookmarkTile(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;
    .locals 6

    .line 505
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 506
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 507
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 508
    const/high16 v2, 0x40800000    # 4.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v2

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 509
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 510
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 511
    new-instance v2, Lcom/termux/app/ux/UxBrowserPage$14;

    invoke-direct {v2, p0, p2}, Lcom/termux/app/ux/UxBrowserPage$14;-><init>(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 519
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 520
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

    .line 521
    :goto_1
    invoke-virtual {p1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 522
    const/high16 p1, 0x41880000    # 17.0f

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 523
    const/16 p1, 0x11

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 524
    iget v3, p0, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 525
    const-string v3, "sans-serif-medium"

    invoke-static {v3, v4}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 526
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 527
    sget v4, Lcom/termux/app/ux/UxTokens;->SURFACE_2:I

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 528
    const/high16 v4, 0x41600000    # 14.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 529
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 530
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42580000    # 54.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v5

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v4

    invoke-direct {v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 532
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 533
    invoke-static {p2}, Lcom/termux/app/ux/UxBrowserPage;->hostOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 534
    const/high16 p2, 0x41200000    # 10.0f

    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 535
    iget p2, p0, Lcom/termux/app/ux/UxBrowserPage;->textDim:I

    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 536
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 537
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 538
    sget-object p1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 539
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x1

    const/4 v1, -0x2

    invoke-direct {p1, p2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 541
    const/high16 p2, 0x40a00000    # 5.0f

    invoke-direct {p0, p2}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result p2

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 542
    invoke-virtual {v0, v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 543
    return-object v0
.end method

.method private buildBottomBar(Landroid/content/Context;)V
    .locals 5

    .line 345
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 346
    iget v1, p0, Lcom/termux/app/ux/UxBrowserPage;->stroke:I

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 347
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->rootLayout:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    .line 348
    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v3

    const/4 v4, 0x1

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    const/4 v4, -0x1

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 347
    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 350
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->bottomBar:Landroid/widget/LinearLayout;

    .line 351
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->bottomBar:Landroid/widget/LinearLayout;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 352
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->bottomBar:Landroid/widget/LinearLayout;

    const/16 v0, 0x10

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 353
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->bottomBar:Landroid/widget/LinearLayout;

    iget v0, p0, Lcom/termux/app/ux/UxBrowserPage;->barBg:I

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 354
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->rootLayout:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->bottomBar:Landroid/widget/LinearLayout;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    .line 355
    const/high16 v2, 0x42380000    # 46.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v2

    invoke-direct {v1, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 354
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 357
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->bottomBar:Landroid/widget/LinearLayout;

    new-instance v0, Lcom/termux/app/ux/UxBrowserPage$9;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/UxBrowserPage$9;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    const-string v1, "\u2302"

    const-string v2, "\u4e3b\u9875"

    invoke-direct {p0, v1, v2, v0}, Lcom/termux/app/ux/UxBrowserPage;->barGlyph(Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v0

    .line 363
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->barGlyphLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    .line 357
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 364
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->bottomBar:Landroid/widget/LinearLayout;

    new-instance v0, Lcom/termux/app/ux/UxBrowserPage$10;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/UxBrowserPage$10;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    const-string v1, "\u2606"

    const-string v2, "\u4e66\u7b7e"

    invoke-direct {p0, v1, v2, v0}, Lcom/termux/app/ux/UxBrowserPage;->barGlyph(Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v0

    .line 368
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->barGlyphLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    .line 364
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 369
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->bottomBar:Landroid/widget/LinearLayout;

    new-instance v0, Lcom/termux/app/ux/UxBrowserPage$11;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/UxBrowserPage$11;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    const-string v1, "\u2193"

    const-string v2, "\u4e0b\u8f7d"

    invoke-direct {p0, v1, v2, v0}, Lcom/termux/app/ux/UxBrowserPage;->barGlyph(Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v0

    .line 373
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->barGlyphLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    .line 369
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 374
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->bottomBar:Landroid/widget/LinearLayout;

    new-instance v0, Lcom/termux/app/ux/UxBrowserPage$12;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/UxBrowserPage$12;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    const-string v1, "\u22ef"

    const-string v2, "\u83dc\u5355"

    invoke-direct {p0, v1, v2, v0}, Lcom/termux/app/ux/UxBrowserPage;->barGlyph(Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v0

    .line 378
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->barGlyphLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    .line 374
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 379
    return-void
.end method

.method private buildNewTabPage(Landroid/content/Context;)Landroid/view/View;
    .locals 14

    .line 414
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 415
    iget v1, p0, Lcom/termux/app/ux/UxBrowserPage;->pageBg:I

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 416
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 418
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 419
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 420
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

    .line 421
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 424
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 425
    const-string v7, "\u6d4f\u89c8"

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 426
    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 427
    const-string v7, "sans-serif-medium"

    const/4 v8, 0x0

    invoke-static {v7, v8}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v7

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 428
    iget v7, p0, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 429
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 431
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 432
    const-string v7, "\u641c\u7d22\u6216\u8f93\u5165\u7f51\u5740\uff0c\u6216\u4ece\u4e0b\u65b9\u4e66\u7b7e\u5f00\u59cb"

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 433
    const/high16 v7, 0x41400000    # 12.0f

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 434
    iget v9, p0, Lcom/termux/app/ux/UxBrowserPage;->textDim:I

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 435
    const/high16 v9, 0x40800000    # 4.0f

    invoke-direct {p0, v9}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v9

    invoke-virtual {v3, v8, v9, v8, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 436
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 438
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 439
    const-string v9, "\u641c\u7d22\u6216\u8f93\u5165\u7f51\u5740"

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 440
    const/high16 v9, 0x41580000    # 13.5f

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 441
    iget v9, p0, Lcom/termux/app/ux/UxBrowserPage;->textDim:I

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 442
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

    .line 443
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->pillBg()Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 444
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 445
    new-instance v9, Lcom/termux/app/ux/UxBrowserPage$13;

    invoke-direct {v9, p0}, Lcom/termux/app/ux/UxBrowserPage$13;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 452
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 454
    const/high16 v10, 0x41a00000    # 20.0f

    invoke-direct {p0, v10}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v10

    iput v10, v9, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 455
    invoke-virtual {v2, v3, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 457
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->loadBookmarks()[Ljava/lang/String;

    move-result-object v3

    .line 458
    array-length v9, v3

    if-lez v9, :cond_5

    .line 459
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 460
    const-string v10, "\u4e66\u7b7e"

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 461
    invoke-virtual {v9, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 462
    iget v7, p0, Lcom/termux/app/ux/UxBrowserPage;->textDim:I

    invoke-virtual {v9, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 463
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 465
    invoke-direct {p0, v6}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v6

    iput v6, v7, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 466
    invoke-virtual {v2, v9, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 468
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 469
    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 470
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 472
    const/high16 v9, 0x41200000    # 10.0f

    invoke-direct {p0, v9}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v9

    iput v9, v7, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 473
    invoke-virtual {v2, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 475
    nop

    .line 476
    array-length v2, v3

    const/16 v7, 0x8

    invoke-static {v2, v7}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 477
    const/4 v7, 0x0

    move v9, v8

    :goto_0
    const/high16 v10, 0x3f800000    # 1.0f

    if-ge v9, v2, :cond_4

    .line 478
    rem-int/lit8 v11, v9, 0x4

    if-nez v11, :cond_1

    .line 479
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 480
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 481
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 483
    if-nez v9, :cond_0

    move v12, v8

    goto :goto_1

    :cond_0
    const/high16 v12, 0x41600000    # 14.0f

    invoke-direct {p0, v12}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v12

    :goto_1
    iput v12, v11, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 484
    invoke-virtual {v6, v7, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 486
    :cond_1
    aget-object v11, v3, v9

    .line 487
    const/16 v12, 0x9

    invoke-virtual {v11, v12}, Ljava/lang/String;->indexOf(I)I

    move-result v12

    .line 488
    if-ltz v12, :cond_2

    invoke-virtual {v11, v8, v12}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v13

    goto :goto_2

    :cond_2
    move-object v13, v11

    .line 489
    :goto_2
    if-ltz v12, :cond_3

    add-int/lit8 v12, v12, 0x1

    invoke-virtual {v11, v12}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v11

    .line 490
    :cond_3
    invoke-direct {p0, v13, v11}, Lcom/termux/app/ux/UxBrowserPage;->bookmarkTile(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v11

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v12, v8, v5, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v11, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 477
    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    .line 494
    :cond_4
    const/4 v3, 0x4

    rem-int/2addr v2, v3

    .line 495
    if-eqz v2, :cond_5

    .line 496
    nop

    :goto_3
    if-ge v2, v3, :cond_5

    .line 497
    new-instance v4, Landroid/view/View;

    invoke-direct {v4, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v8, v1, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 496
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 501
    :cond_5
    return-object v0
.end method

.method private copyCurrentUrl()V
    .locals 3

    .line 1522
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "clipboard"

    .line 1523
    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxShellActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    .line 1524
    if-eqz v0, :cond_0

    .line 1525
    const-string v1, "url"

    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->currentUrl()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 1526
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "\u5df2\u590d\u5236\u7f51\u5740"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1529
    :cond_0
    goto :goto_0

    .line 1528
    :catchall_0
    move-exception v0

    .line 1530
    :goto_0
    return-void
.end method

.method private currentUrl()Ljava/lang/String;
    .locals 2

    .line 1036
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    if-eqz v0, :cond_2

    .line 1037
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

    .line 1038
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

    .line 1039
    :cond_1
    return-object v0

    .line 1043
    :cond_2
    goto :goto_1

    .line 1042
    :catchall_0
    move-exception v0

    .line 1044
    :goto_1
    const-string v0, "https://www.bing.com/"

    return-object v0
.end method

.method private static describeTaskState(Lcom/termux/app/ux/UxDownloader$Task;)Ljava/lang/String;
    .locals 3

    .line 1496
    iget v0, p0, Lcom/termux/app/ux/UxDownloader$Task;->state:I

    packed-switch v0, :pswitch_data_0

    .line 1506
    const-string p0, "\u6392\u961f\u4e2d"

    return-object p0

    .line 1502
    :pswitch_0
    const-string p0, "\u5df2\u53d6\u6d88"

    return-object p0

    .line 1500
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

    .line 1498
    :pswitch_2
    const-string p0, "\u5b8c\u6210"

    return-object p0

    .line 1504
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

    .line 1434
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->currentUrl()Ljava/lang/String;

    move-result-object v0

    .line 1435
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

    .line 1439
    :cond_0
    invoke-static {v0}, Lcom/termux/app/ux/UxDownloader;->nameFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1440
    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v3}, Lcom/termux/app/ux/UxShellActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v0, v2, v1}, Lcom/termux/app/ux/UxDownloader;->enqueue(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Lcom/termux/app/ux/UxDownloader$Task;

    move-result-object v0

    .line 1441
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

    .line 1442
    return-void

    .line 1436
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v2, "\u5f53\u524d\u9875\u9762\u65e0\u6cd5\u4e0b\u8f7d"

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 1437
    return-void
.end method

.method private dp(F)I
    .locals 1

    .line 1568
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

    .line 1081
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "input_method"

    .line 1082
    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxShellActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 1083
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    if-eqz v1, :cond_0

    .line 1084
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1087
    :cond_0
    goto :goto_0

    .line 1086
    :catchall_0
    move-exception v0

    .line 1088
    :goto_0
    return-void
.end method

.method private hideNotice()V
    .locals 2

    .line 1072
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    .line 1073
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1076
    :cond_0
    goto :goto_0

    .line 1075
    :catchall_0
    move-exception v0

    .line 1077
    :goto_0
    return-void
.end method

.method private static hostOf(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 548
    nop

    .line 549
    :try_start_0
    const-string v0, "://"

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    .line 550
    if-ltz v0, :cond_0

    .line 551
    add-int/lit8 v0, v0, 0x3

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 550
    :cond_0
    move-object v0, p0

    .line 553
    :goto_0
    const/16 v1, 0x2f

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 554
    if-ltz v1, :cond_1

    .line 555
    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 557
    :cond_1
    const-string v1, "www."

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 558
    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 560
    :cond_2
    return-object v0

    .line 561
    :catchall_0
    move-exception v0

    .line 562
    return-object p0
.end method

.method private static humanSize(J)Ljava/lang/String;
    .locals 4

    .line 1511
    const-wide/16 v0, 0x400

    cmp-long v2, p0, v0

    if-gez v2, :cond_0

    .line 1512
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

    .line 1514
    :cond_0
    const-wide/32 v2, 0x100000

    cmp-long v2, p0, v2

    if-gez v2, :cond_1

    .line 1515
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

    .line 1517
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

    .line 595
    const-string v0, "-setPref"

    const/4 v1, 0x1

    :try_start_0
    sget-object v2, Lcom/termux/app/ux/UxBrowserPage;->sRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    const/4 v3, 0x0

    if-nez v2, :cond_0

    .line 600
    invoke-static {}, Lcom/termux/app/ux/UxLocalProxy;->get()Lcom/termux/app/ux/UxLocalProxy;

    move-result-object v2

    iget-object v4, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v4}, Lcom/termux/app/ux/UxShellActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/termux/app/ux/UxLocalProxy;->start(Landroid/content/Context;)Z

    move-result v2

    .line 607
    new-instance v4, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    invoke-direct {v4}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;-><init>()V

    .line 608
    invoke-virtual {v4, v1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->javaScriptEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v4

    .line 609
    invoke-virtual {v4, v3}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->remoteDebuggingEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v4

    .line 610
    invoke-virtual {v4, v3}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->loginAutofillEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v4

    .line 611
    invoke-virtual {v4, v3}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->creditCardSecurityCodeEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v4

    .line 612
    invoke-virtual {v4, v3}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->isolatedProcessEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v4

    .line 613
    invoke-virtual {v4, v3}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->appZygoteProcessEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v4

    .line 614
    invoke-virtual {v4, v3}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->extensionsProcessEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v4

    .line 619
    const-string v5, "dom.forms.autocomplete.formautofill=false"

    const-string v6, "extensions.formautofill.available=false"

    filled-new-array {v0, v5, v0, v6}, [Ljava/lang/String;

    move-result-object v0

    .line 620
    invoke-virtual {v4, v0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->arguments([Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v0

    .line 624
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->build()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 625
    iget-object v4, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v4}, Lcom/termux/app/ux/UxShellActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, v0}, Lorg/mozilla/geckoview/GeckoRuntime;->create(Landroid/content/Context;Lorg/mozilla/geckoview/GeckoRuntimeSettings;)Lorg/mozilla/geckoview/GeckoRuntime;

    move-result-object v0

    sput-object v0, Lcom/termux/app/ux/UxBrowserPage;->sRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    .line 629
    if-eqz v2, :cond_0

    .line 630
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->applyProxyPrefs()V

    .line 633
    :cond_0
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoSession;-><init>()V

    iput-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 634
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    sget-object v2, Lcom/termux/app/ux/UxBrowserPage;->sRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    invoke-virtual {v0, v2}, Lorg/mozilla/geckoview/GeckoSession;->open(Lorg/mozilla/geckoview/GeckoRuntime;)V

    .line 635
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession;->setActive(Z)V

    .line 638
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->uaPrefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "desktop"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->desktopUa:Z

    .line 639
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->applyUaMode()V

    .line 641
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    new-instance v2, Lcom/termux/app/ux/UxBrowserPage$15;

    invoke-direct {v2, p0}, Lcom/termux/app/ux/UxBrowserPage$15;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v2}, Lorg/mozilla/geckoview/GeckoSession;->setProgressDelegate(Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate;)V

    .line 659
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    new-instance v2, Lcom/termux/app/ux/UxBrowserPage$16;

    invoke-direct {v2, p0}, Lcom/termux/app/ux/UxBrowserPage$16;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v2}, Lorg/mozilla/geckoview/GeckoSession;->setNavigationDelegate(Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;)V

    .line 704
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    new-instance v2, Lcom/termux/app/ux/UxBrowserPage$17;

    invoke-direct {v2, p0}, Lcom/termux/app/ux/UxBrowserPage$17;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v2}, Lorg/mozilla/geckoview/GeckoSession;->setNavigationDelegate(Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;)V

    .line 727
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    new-instance v2, Lcom/termux/app/ux/UxBrowserPage$18;

    invoke-direct {v2, p0}, Lcom/termux/app/ux/UxBrowserPage$18;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v2}, Lorg/mozilla/geckoview/GeckoSession;->setContentDelegate(Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;)V

    .line 750
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    new-instance v2, Lcom/termux/app/ux/UxBrowserPage$19;

    invoke-direct {v2, p0}, Lcom/termux/app/ux/UxBrowserPage$19;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v2}, Lorg/mozilla/geckoview/GeckoSession;->setAutofillDelegate(Lorg/mozilla/geckoview/Autofill$Delegate;)V

    .line 753
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0, v2}, Lorg/mozilla/geckoview/GeckoView;->setSession(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 754
    iput-boolean v1, p0, Lcom/termux/app/ux/UxBrowserPage;->sessionReady:Z

    .line 758
    invoke-static {}, Lcom/termux/app/ux/UxLocalProxy;->get()Lcom/termux/app/ux/UxLocalProxy;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/termux/app/ux/UxLocalProxy;->reload(Landroid/content/Context;)V

    .line 760
    iget-boolean p1, p0, Lcom/termux/app/ux/UxBrowserPage;->loadRequested:Z

    if-nez p1, :cond_1

    .line 761
    iput-boolean v1, p0, Lcom/termux/app/ux/UxBrowserPage;->loadRequested:Z

    .line 762
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    const-string v0, "https://www.bing.com/"

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoSession;->loadUri(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 771
    :cond_1
    goto :goto_0

    .line 764
    :catchall_0
    move-exception p1

    .line 766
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

    .line 767
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 768
    const-string v0, "UxBrowser"

    const-string v1, "GeckoView init failed"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 770
    goto :goto_0

    .line 769
    :catchall_1
    move-exception p1

    .line 772
    :goto_0
    return-void
.end method

.method private isBookmarked(Ljava/lang/String;)Z
    .locals 6

    .line 1353
    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 1354
    return v0

    .line 1356
    :cond_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->loadBookmarks()[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    move v3, v0

    :goto_0
    if-ge v3, v2, :cond_3

    aget-object v4, v1, v3

    .line 1357
    const/16 v5, 0x9

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    .line 1358
    if-ltz v5, :cond_1

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    .line 1359
    :cond_1
    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 1360
    const/4 p1, 0x1

    return p1

    .line 1356
    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1363
    :cond_3
    return v0
.end method

.method private static isDownloadUrl(Ljava/lang/String;)Z
    .locals 32

    .line 1012
    move-object/from16 v0, p0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 1013
    return v1

    .line 1015
    :cond_0
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 1016
    const/16 v2, 0x3f

    invoke-virtual {v0, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    .line 1017
    if-lez v2, :cond_1

    .line 1018
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 1020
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

    .line 1026
    move v3, v1

    :goto_0
    const/16 v4, 0x1e

    if-ge v3, v4, :cond_3

    aget-object v4, v2, v3

    .line 1027
    invoke-virtual {v0, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 1028
    const/4 v0, 0x1

    return v0

    .line 1026
    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1031
    :cond_3
    return v1
.end method

.method private loadBookmarks()[Ljava/lang/String;
    .locals 4

    .line 1326
    const/4 v0, 0x0

    :try_start_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->bmPrefs()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "items"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1327
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 1330
    :cond_0
    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1328
    :cond_1
    :goto_0
    new-array v0, v0, [Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 1331
    :catchall_0
    move-exception v1

    .line 1332
    new-array v0, v0, [Ljava/lang/String;

    return-object v0
.end method

.method private menuDivider(Landroid/widget/LinearLayout;)V
    .locals 4

    .line 1252
    new-instance v0, Landroid/view/View;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1253
    sget v1, Lcom/termux/app/ux/UxTokens;->BORDER:I

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 1254
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    .line 1255
    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v2

    const/4 v3, 0x1

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    const/4 v3, -0x1

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1256
    const/high16 v2, 0x40a00000    # 5.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1257
    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1258
    const/high16 v2, 0x41600000    # 14.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1259
    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1260
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1261
    return-void
.end method

.method private menuRow(Landroid/widget/LinearLayout;Landroid/widget/PopupWindow;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 4

    .line 1226
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1227
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1228
    const/high16 p3, 0x41600000    # 14.0f

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1229
    sget p3, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1230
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

    .line 1231
    const/4 p3, 0x1

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setClickable(Z)V

    .line 1232
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->selectableBg()Landroid/graphics/drawable/Drawable;

    move-result-object p3

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1233
    new-instance p3, Lcom/termux/app/ux/UxBrowserPage$30;

    invoke-direct {p3, p0, p2, p4}, Lcom/termux/app/ux/UxBrowserPage$30;-><init>(Lcom/termux/app/ux/UxBrowserPage;Landroid/widget/PopupWindow;Ljava/lang/Runnable;)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1247
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x1

    const/4 p4, -0x2

    invoke-direct {p2, p3, p4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1249
    return-void
.end method

.method private normalize(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 995
    const-string v0, "http://"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "https://"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 996
    const-string v1, "file://"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "about:"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 999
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

    .line 1000
    :goto_0
    if-eqz v1, :cond_2

    .line 1001
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1004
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

    .line 1005
    :catchall_0
    move-exception v1

    .line 1006
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 997
    :cond_3
    :goto_1
    return-object p1
.end method

.method private openInSystemBrowser(Ljava/lang/String;)V
    .locals 2

    .line 1049
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 1050
    const/high16 p1, 0x10000000

    invoke-virtual {v0, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1051
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {p1, v0}, Lcom/termux/app/ux/UxShellActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1054
    goto :goto_0

    .line 1052
    :catchall_0
    move-exception p1

    .line 1053
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v0, "\u6ca1\u6709\u53ef\u7528\u7684\u7cfb\u7edf\u6d4f\u89c8\u5668"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1055
    :goto_0
    return-void
.end method

.method private pillBg()Landroid/graphics/drawable/GradientDrawable;
    .locals 3

    .line 1129
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1130
    iget v1, p0, Lcom/termux/app/ux/UxBrowserPage;->pageBg:I

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1131
    const/high16 v1, 0x41a00000    # 20.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1132
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v1

    iget v2, p0, Lcom/termux/app/ux/UxBrowserPage;->stroke:I

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1133
    return-object v0
.end method

.method private refreshAddressDisplay()V
    .locals 2

    .line 581
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->hasFocus()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    .line 584
    :cond_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->currentUrl()Ljava/lang/String;

    move-result-object v0

    .line 585
    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "about:blank"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_1

    .line 589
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

    .line 590
    :cond_3
    :goto_0
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 591
    return-void

    .line 586
    :cond_4
    :goto_1
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 587
    return-void

    .line 582
    :cond_5
    :goto_2
    return-void
.end method

.method private refreshNavButtons()V
    .locals 4

    .line 944
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->back:Landroid/widget/ImageView;

    const/high16 v1, 0x3f800000    # 1.0f

    const v2, 0x3eb33333    # 0.35f

    if-eqz v0, :cond_1

    .line 945
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->back:Landroid/widget/ImageView;

    iget-boolean v3, p0, Lcom/termux/app/ux/UxBrowserPage;->canGoBack:Z

    if-eqz v3, :cond_0

    move v3, v1

    goto :goto_0

    :cond_0
    move v3, v2

    :goto_0
    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 947
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->forward:Landroid/widget/ImageView;

    if-eqz v0, :cond_3

    .line 948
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

    .line 951
    :cond_3
    goto :goto_2

    .line 950
    :catchall_0
    move-exception v0

    .line 952
    :goto_2
    return-void
.end method

.method public static requestOpenUrl(Ljava/lang/String;)V
    .locals 0

    .line 118
    sput-object p0, Lcom/termux/app/ux/UxBrowserPage;->sPendingUrl:Ljava/lang/String;

    .line 119
    return-void
.end method

.method private resolveTheme()V
    .locals 2

    .line 1537
    const-string v0, "uxBg"

    sget v1, Lcom/termux/app/ux/UxTokens;->BG:I

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxBrowserPage;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxBrowserPage;->pageBg:I

    .line 1538
    const-string v0, "uxSurface"

    sget v1, Lcom/termux/app/ux/UxTokens;->SURFACE:I

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxBrowserPage;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxBrowserPage;->barBg:I

    .line 1539
    const-string v0, "uxDivider"

    sget v1, Lcom/termux/app/ux/UxTokens;->BORDER:I

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxBrowserPage;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxBrowserPage;->stroke:I

    .line 1540
    const-string v0, "uxText"

    sget v1, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxBrowserPage;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    .line 1541
    const-string v0, "uxTextSecondary"

    sget v1, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxBrowserPage;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxBrowserPage;->textDim:I

    .line 1542
    const-string v0, "colorPrimary"

    sget v1, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxBrowserPage;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxBrowserPage;->accent:I

    .line 1543
    return-void
.end method

.method private rippleCircle()Landroid/graphics/drawable/RippleDrawable;
    .locals 4

    .line 1121
    iget v0, p0, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    const/16 v1, 0x1a

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxBrowserPage;->withAlpha(II)I

    move-result v0

    .line 1122
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1123
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 1124
    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1125
    new-instance v2, Landroid/graphics/drawable/RippleDrawable;

    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    const/4 v3, 0x0

    invoke-direct {v2, v0, v3, v1}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    return-object v2
.end method

.method private saveBookmarks([Ljava/lang/String;)V
    .locals 5

    .line 1338
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1339
    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, p1, v2

    .line 1340
    if-eqz v3, :cond_1

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1

    .line 1341
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    if-lez v4, :cond_0

    .line 1342
    const/16 v4, 0xa

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1344
    :cond_0
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1339
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1347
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

    .line 1349
    goto :goto_1

    .line 1348
    :catchall_0
    move-exception p1

    .line 1350
    :goto_1
    return-void
.end method

.method private selectableBg()Landroid/graphics/drawable/Drawable;
    .locals 4

    .line 1266
    :try_start_0
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 1267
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

    .line 1269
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

    .line 1272
    :cond_0
    goto :goto_0

    .line 1271
    :catchall_0
    move-exception v0

    .line 1273
    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method

.method private setBottomBarVisible(Z)V
    .locals 4

    .line 913
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "ux_bottom_bar"

    const-string v2, "id"

    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    .line 914
    invoke-virtual {v3}, Lcom/termux/app/ux/UxShellActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 913
    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 915
    if-nez v0, :cond_0

    .line 916
    return-void

    .line 918
    :cond_0
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v1, v0}, Lcom/termux/app/ux/UxShellActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 919
    if-nez v0, :cond_1

    .line 920
    return-void

    .line 922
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

    .line 923
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    instance-of v3, v3, Landroid/view/ViewGroup;

    if-eqz v3, :cond_4

    .line 924
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    check-cast v3, Landroid/view/ViewGroup;

    .line 925
    invoke-virtual {v3, v0}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v0

    .line 926
    if-lez v0, :cond_4

    .line 927
    add-int/lit8 v0, v0, -0x1

    invoke-virtual {v3, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 928
    if-eqz v0, :cond_4

    .line 929
    if-eqz p1, :cond_3

    goto :goto_1

    :cond_3
    move v1, v2

    :goto_1
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 934
    :cond_4
    goto :goto_2

    .line 933
    :catchall_0
    move-exception p1

    .line 935
    :goto_2
    return-void
.end method

.method private setLoading(Z)V
    .locals 1

    .line 838
    iput-boolean p1, p0, Lcom/termux/app/ux/UxBrowserPage;->pageLoading:Z

    .line 840
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->progress:Landroid/widget/ProgressBar;

    if-eqz v0, :cond_1

    .line 841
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

    .line 844
    :cond_1
    goto :goto_1

    .line 843
    :catchall_0
    move-exception p1

    .line 845
    :goto_1
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->setReloadIcon()V

    .line 846
    return-void
.end method

.method private setReloadIcon()V
    .locals 4

    .line 955
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->reload:Landroid/widget/ImageView;

    if-nez v0, :cond_0

    .line 956
    return-void

    .line 959
    :cond_0
    :try_start_0
    iget-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->pageLoading:Z

    if-eqz v0, :cond_1

    const-string v0, "ux_ic_close"

    goto :goto_0

    :cond_1
    const-string v0, "ux_ic_refresh"

    .line 960
    :goto_0
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v1}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "drawable"

    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    .line 961
    invoke-virtual {v3}, Lcom/termux/app/ux/UxShellActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 960
    invoke-virtual {v1, v0, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 962
    if-eqz v0, :cond_2

    .line 963
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->reload:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 964
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->reload:Landroid/widget/ImageView;

    iget v1, p0, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setColorFilter(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 967
    :cond_2
    goto :goto_1

    .line 966
    :catchall_0
    move-exception v0

    .line 968
    :goto_1
    return-void
.end method

.method private showBookmarks()V
    .locals 10

    .line 1394
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->loadBookmarks()[Ljava/lang/String;

    move-result-object v0

    .line 1395
    array-length v1, v0

    if-nez v1, :cond_0

    .line 1396
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "\u8fd8\u6ca1\u6709\u4e66\u7b7e\u3002\u6253\u5f00\u4e00\u4e2a\u7f51\u9875\u540e\uff0c\u5728 \u22ee \u83dc\u5355\u91cc\u70b9\u300c\u6dfb\u52a0\u4e66\u7b7e\u300d\u3002"

    const/4 v2, 0x0

    const-string v3, "\u4e66\u7b7e"

    invoke-static {v0, v3, v1, v2}, Lcom/termux/app/ux/UxDialog;->message(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lcom/termux/app/ux/UxDialog$Opts;)Landroid/app/Dialog;

    .line 1397
    return-void

    .line 1399
    :cond_0
    array-length v1, v0

    new-array v4, v1, [Ljava/lang/String;

    .line 1400
    array-length v1, v0

    new-array v5, v1, [Ljava/lang/String;

    .line 1401
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    array-length v3, v0

    if-ge v2, v3, :cond_4

    .line 1402
    aget-object v3, v0, v2

    .line 1403
    const/16 v6, 0x9

    invoke-virtual {v3, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    .line 1404
    if-ltz v6, :cond_1

    invoke-virtual {v3, v1, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    goto :goto_1

    :cond_1
    move-object v7, v3

    :goto_1
    aput-object v7, v4, v2

    .line 1405
    if-ltz v6, :cond_2

    add-int/lit8 v6, v6, 0x1

    invoke-virtual {v3, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    :cond_2
    aput-object v3, v5, v2

    .line 1406
    aget-object v3, v4, v2

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 1407
    aget-object v3, v5, v2

    aput-object v3, v4, v2

    .line 1401
    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1410
    :cond_4
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    new-instance v6, Lcom/termux/app/ux/UxBrowserPage$31;

    invoke-direct {v6, p0, v5}, Lcom/termux/app/ux/UxBrowserPage$31;-><init>(Lcom/termux/app/ux/UxBrowserPage;[Ljava/lang/String;)V

    new-instance v9, Lcom/termux/app/ux/UxBrowserPage$32;

    invoke-direct {v9, p0}, Lcom/termux/app/ux/UxBrowserPage$32;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    const-string v3, "\u4e66\u7b7e"

    const-string v7, "\u5173\u95ed"

    const-string v8, "\u6e05\u7a7a"

    invoke-static/range {v2 .. v9}, Lcom/termux/app/ux/UxDialog;->list(Landroid/app/Activity;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Lcom/termux/app/ux/UxDialog$RowClick;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    .line 1429
    return-void
.end method

.method private showDownloads()V
    .locals 10

    .line 1446
    new-instance v0, Ljava/util/ArrayList;

    .line 1447
    invoke-static {}, Lcom/termux/app/ux/UxDownloader;->tasks()Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1448
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1449
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "\u8fd8\u6ca1\u6709\u4e0b\u8f7d\u4efb\u52a1\u3002\u70b9\u7f51\u9875\u91cc\u7684\u6587\u4ef6\u94fe\u63a5\uff0c\u6216\u7528\u300c\u4e0b\u8f7d\u5f53\u524d\u94fe\u63a5\u300d\u5f00\u59cb\u3002"

    const/4 v2, 0x0

    const-string v3, "\u4e0b\u8f7d\u7ba1\u7406"

    invoke-static {v0, v3, v1, v2}, Lcom/termux/app/ux/UxDialog;->message(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lcom/termux/app/ux/UxDialog$Opts;)Landroid/app/Dialog;

    .line 1451
    return-void

    .line 1453
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    new-array v4, v1, [Ljava/lang/String;

    .line 1454
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    new-array v5, v1, [Ljava/lang/String;

    .line 1455
    const/4 v1, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 1456
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/termux/app/ux/UxDownloader$Task;

    iget-object v2, v2, Lcom/termux/app/ux/UxDownloader$Task;->name:Ljava/lang/String;

    aput-object v2, v4, v1

    .line 1457
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/termux/app/ux/UxDownloader$Task;

    invoke-static {v2}, Lcom/termux/app/ux/UxBrowserPage;->describeTaskState(Lcom/termux/app/ux/UxDownloader$Task;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v5, v1

    .line 1455
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1459
    :cond_1
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    new-instance v6, Lcom/termux/app/ux/UxBrowserPage$33;

    invoke-direct {v6, p0, v0}, Lcom/termux/app/ux/UxBrowserPage$33;-><init>(Lcom/termux/app/ux/UxBrowserPage;Ljava/util/List;)V

    new-instance v9, Lcom/termux/app/ux/UxBrowserPage$34;

    invoke-direct {v9, p0}, Lcom/termux/app/ux/UxBrowserPage$34;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    const-string v3, "\u4e0b\u8f7d\u7ba1\u7406"

    const-string v7, "\u5173\u95ed"

    const-string v8, "\u6e05\u7a7a\u5df2\u5b8c\u6210"

    invoke-static/range {v2 .. v9}, Lcom/termux/app/ux/UxDialog;->list(Landroid/app/Activity;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Lcom/termux/app/ux/UxDialog$RowClick;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    .line 1493
    return-void
.end method

.method private showMoreMenu(Landroid/view/View;)V
    .locals 9

    .line 1142
    :try_start_0
    new-instance v0, Landroid/widget/PopupWindow;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/PopupWindow;-><init>(Landroid/content/Context;)V

    .line 1143
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1144
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1145
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1146
    sget v4, Lcom/termux/app/ux/UxTokens;->SURFACE:I

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1147
    const/high16 v4, 0x41600000    # 14.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1148
    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v4

    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    sget v5, Lcom/termux/app/ux/UxTokens;->BORDER:I

    invoke-virtual {v3, v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1149
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1150
    const/high16 v3, 0x40c00000    # 6.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v4

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v3

    const/4 v5, 0x0

    invoke-virtual {v1, v5, v4, v5, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1152
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->currentUrl()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxBrowserPage;->isBookmarked(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v3, "\u79fb\u9664\u4e66\u7b7e"

    goto :goto_0

    :cond_0
    const-string v3, "\u6dfb\u52a0\u4e66\u7b7e"

    .line 1154
    :goto_0
    const-string v4, "\u4e3b\u9875"

    new-instance v6, Lcom/termux/app/ux/UxBrowserPage$22;

    invoke-direct {v6, p0}, Lcom/termux/app/ux/UxBrowserPage$22;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {p0, v1, v0, v4, v6}, Lcom/termux/app/ux/UxBrowserPage;->menuRow(Landroid/widget/LinearLayout;Landroid/widget/PopupWindow;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 1161
    new-instance v4, Lcom/termux/app/ux/UxBrowserPage$23;

    invoke-direct {v4, p0}, Lcom/termux/app/ux/UxBrowserPage$23;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {p0, v1, v0, v3, v4}, Lcom/termux/app/ux/UxBrowserPage;->menuRow(Landroid/widget/LinearLayout;Landroid/widget/PopupWindow;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 1166
    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxBrowserPage;->menuDivider(Landroid/widget/LinearLayout;)V

    .line 1167
    const-string v3, "\u4e66\u7b7e"

    new-instance v4, Lcom/termux/app/ux/UxBrowserPage$24;

    invoke-direct {v4, p0}, Lcom/termux/app/ux/UxBrowserPage$24;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {p0, v1, v0, v3, v4}, Lcom/termux/app/ux/UxBrowserPage;->menuRow(Landroid/widget/LinearLayout;Landroid/widget/PopupWindow;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 1172
    const-string v3, "\u4e0b\u8f7d\u7ba1\u7406"

    new-instance v4, Lcom/termux/app/ux/UxBrowserPage$25;

    invoke-direct {v4, p0}, Lcom/termux/app/ux/UxBrowserPage$25;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {p0, v1, v0, v3, v4}, Lcom/termux/app/ux/UxBrowserPage;->menuRow(Landroid/widget/LinearLayout;Landroid/widget/PopupWindow;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 1177
    const-string v3, "\u4e0b\u8f7d\u5f53\u524d\u94fe\u63a5"

    new-instance v4, Lcom/termux/app/ux/UxBrowserPage$26;

    invoke-direct {v4, p0}, Lcom/termux/app/ux/UxBrowserPage$26;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {p0, v1, v0, v3, v4}, Lcom/termux/app/ux/UxBrowserPage;->menuRow(Landroid/widget/LinearLayout;Landroid/widget/PopupWindow;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 1182
    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxBrowserPage;->menuDivider(Landroid/widget/LinearLayout;)V

    .line 1183
    iget-boolean v3, p0, Lcom/termux/app/ux/UxBrowserPage;->desktopUa:Z

    if-eqz v3, :cond_1

    const-string v3, "\u5207\u5230\u624b\u673a\u7248"

    goto :goto_1

    :cond_1
    const-string v3, "\u5207\u5230\u7535\u8111\u7248"

    :goto_1
    new-instance v4, Lcom/termux/app/ux/UxBrowserPage$27;

    invoke-direct {v4, p0}, Lcom/termux/app/ux/UxBrowserPage$27;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {p0, v1, v0, v3, v4}, Lcom/termux/app/ux/UxBrowserPage;->menuRow(Landroid/widget/LinearLayout;Landroid/widget/PopupWindow;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 1188
    const-string v3, "\u7528\u7cfb\u7edf\u6d4f\u89c8\u5668\u6253\u5f00"

    new-instance v4, Lcom/termux/app/ux/UxBrowserPage$28;

    invoke-direct {v4, p0}, Lcom/termux/app/ux/UxBrowserPage$28;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {p0, v1, v0, v3, v4}, Lcom/termux/app/ux/UxBrowserPage;->menuRow(Landroid/widget/LinearLayout;Landroid/widget/PopupWindow;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 1193
    const-string v3, "\u590d\u5236\u5f53\u524d\u7f51\u5740"

    new-instance v4, Lcom/termux/app/ux/UxBrowserPage$29;

    invoke-direct {v4, p0}, Lcom/termux/app/ux/UxBrowserPage$29;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {p0, v1, v0, v3, v4}, Lcom/termux/app/ux/UxBrowserPage;->menuRow(Landroid/widget/LinearLayout;Landroid/widget/PopupWindow;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 1199
    const/high16 v3, 0x43460000    # 198.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v3

    .line 1200
    invoke-virtual {v0, v1}, Landroid/widget/PopupWindow;->setContentView(Landroid/view/View;)V

    .line 1201
    invoke-virtual {v0, v3}, Landroid/widget/PopupWindow;->setWidth(I)V

    .line 1202
    const/4 v4, -0x2

    invoke-virtual {v0, v4}, Landroid/widget/PopupWindow;->setHeight(I)V

    .line 1203
    new-instance v4, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v4, v5}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v4}, Landroid/widget/PopupWindow;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1204
    invoke-virtual {v0, v2}, Landroid/widget/PopupWindow;->setOutsideTouchable(Z)V

    .line 1205
    invoke-virtual {v0, v2}, Landroid/widget/PopupWindow;->setFocusable(Z)V

    .line 1206
    const/high16 v4, 0x41200000    # 10.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v0, v4}, Landroid/widget/PopupWindow;->setElevation(F)V

    .line 1207
    invoke-virtual {v0, v5}, Landroid/widget/PopupWindow;->setAnimationStyle(I)V

    .line 1211
    const/high16 v4, 0x40000000    # 2.0f

    invoke-static {v3, v4}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v4

    .line 1212
    invoke-static {v5, v5}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v6

    .line 1211
    invoke-virtual {v1, v4, v6}, Landroid/widget/LinearLayout;->measure(II)V

    .line 1213
    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getMeasuredHeight()I

    move-result v1

    .line 1214
    const/4 v4, 0x2

    new-array v4, v4, [I

    .line 1215
    invoke-virtual {p1, v4}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 1216
    iget-object v6, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v6}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v6

    iget v6, v6, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 1217
    const/high16 v7, 0x41400000    # 12.0f

    invoke-direct {p0, v7}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v8

    sub-int/2addr v6, v3

    invoke-direct {p0, v7}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v3

    sub-int/2addr v6, v3

    invoke-static {v8, v6}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 1218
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

    .line 1219
    invoke-virtual {p1}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {v0, p1, v5, v3, v1}, Landroid/widget/PopupWindow;->showAtLocation(Landroid/view/View;III)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1221
    goto :goto_2

    .line 1220
    :catchall_0
    move-exception p1

    .line 1222
    :goto_2
    return-void
.end method

.method private showNotice(Ljava/lang/String;)V
    .locals 1

    .line 1059
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    .line 1060
    return-void

    .line 1062
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->noticeText:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    .line 1063
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->noticeText:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1065
    :cond_1
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1067
    goto :goto_0

    .line 1066
    :catchall_0
    move-exception p1

    .line 1068
    :goto_0
    return-void
.end method

.method private submitAddress()V
    .locals 2

    .line 973
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    if-nez v0, :cond_0

    .line 974
    return-void

    .line 976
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

    .line 977
    :goto_0
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 978
    return-void

    .line 980
    :cond_2
    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxBrowserPage;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 981
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->hideKeyboard()V

    .line 986
    :try_start_0
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->clearFocus()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 988
    goto :goto_1

    .line 987
    :catchall_0
    move-exception v1

    .line 989
    :goto_1
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v1, :cond_3

    .line 990
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v1, v0}, Lorg/mozilla/geckoview/GeckoSession;->loadUri(Ljava/lang/String;)V

    .line 992
    :cond_3
    return-void
.end method

.method private themeColor(Ljava/lang/String;I)I
    .locals 3

    .line 1547
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "attr"

    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    .line 1548
    invoke-virtual {v2}, Lcom/termux/app/ux/UxShellActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 1547
    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 1549
    if-nez p1, :cond_0

    .line 1550
    return p2

    .line 1552
    :cond_0
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 1553
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v1}, Lcom/termux/app/ux/UxShellActivity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, p1, v0, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 1554
    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1c

    if-lt p1, v1, :cond_1

    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1f

    if-gt p1, v1, :cond_1

    .line 1556
    iget p1, v0, Landroid/util/TypedValue;->data:I

    return p1

    .line 1558
    :cond_1
    iget p1, v0, Landroid/util/TypedValue;->resourceId:I

    if-eqz p1, :cond_2

    .line 1559
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {p1}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    iget v0, v0, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    .line 1563
    :cond_2
    goto :goto_0

    .line 1562
    :catchall_0
    move-exception p1

    .line 1564
    :goto_0
    return p2
.end method

.method private toggleBookmark()V
    .locals 8

    .line 1367
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->currentUrl()Ljava/lang/String;

    move-result-object v0

    .line 1368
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

    .line 1372
    :cond_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->loadBookmarks()[Ljava/lang/String;

    move-result-object v2

    .line 1373
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 1374
    array-length v4, v2

    move v5, v1

    :goto_0
    if-ge v5, v4, :cond_3

    aget-object v6, v2, v5

    .line 1375
    const/16 v7, 0x9

    invoke-virtual {v6, v7}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    .line 1376
    if-ltz v7, :cond_1

    add-int/lit8 v7, v7, 0x1

    invoke-virtual {v6, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    goto :goto_1

    :cond_1
    move-object v7, v6

    .line 1377
    :goto_1
    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_2

    .line 1378
    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1374
    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 1381
    :cond_3
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v4

    array-length v2, v2

    if-ne v4, v2, :cond_6

    .line 1383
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

    .line 1384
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

    .line 1385
    new-array v0, v1, [Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxBrowserPage;->saveBookmarks([Ljava/lang/String;)V

    .line 1386
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v2, "\u5df2\u6dfb\u52a0\u4e66\u7b7e"

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 1387
    goto :goto_4

    .line 1388
    :cond_6
    new-array v0, v1, [Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxBrowserPage;->saveBookmarks([Ljava/lang/String;)V

    .line 1389
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v2, "\u5df2\u79fb\u9664\u4e66\u7b7e"

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 1391
    :goto_4
    return-void

    .line 1369
    :cond_7
    :goto_5
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v2, "\u5f53\u524d\u9875\u9762\u65e0\u6cd5\u6536\u85cf"

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 1370
    return-void
.end method

.method private toggleUa()V
    .locals 3

    .line 1302
    iget-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->desktopUa:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->desktopUa:Z

    .line 1304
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

    .line 1306
    goto :goto_0

    .line 1305
    :catchall_0
    move-exception v0

    .line 1307
    :goto_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->applyUaMode()V

    .line 1309
    :try_start_1
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v0, :cond_0

    .line 1310
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->reload()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1313
    :cond_0
    goto :goto_1

    .line 1312
    :catchall_1
    move-exception v0

    .line 1314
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

    .line 1315
    return-void
.end method

.method private uaPrefs()Landroid/content/SharedPreferences;
    .locals 3

    .line 1279
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "ux_browser_settings"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/termux/app/ux/UxShellActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private updateNewTabVisibility()V
    .locals 3

    .line 568
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->newTabView:Landroid/view/View;

    if-nez v0, :cond_0

    .line 569
    return-void

    .line 571
    :cond_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->currentUrl()Ljava/lang/String;

    move-result-object v0

    .line 572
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

    .line 573
    :goto_1
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->newTabView:Landroid/view/View;

    if-eqz v0, :cond_3

    goto :goto_2

    :cond_3
    const/16 v1, 0x8

    :goto_2
    invoke-virtual {v2, v1}, Landroid/view/View;->setVisibility(I)V

    .line 574
    return-void
.end method

.method private updateProgress(I)V
    .locals 2

    .line 850
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->progress:Landroid/widget/ProgressBar;

    if-nez v0, :cond_0

    .line 851
    return-void

    .line 853
    :cond_0
    const/16 v0, 0x64

    if-lt p1, v0, :cond_1

    .line 854
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->progress:Landroid/widget/ProgressBar;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/ProgressBar;->setVisibility(I)V

    goto :goto_0

    .line 856
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->progress:Landroid/widget/ProgressBar;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 857
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->progress:Landroid/widget/ProgressBar;

    invoke-virtual {v0, p1}, Landroid/widget/ProgressBar;->setProgress(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 860
    :goto_0
    goto :goto_1

    .line 859
    :catchall_0
    move-exception p1

    .line 861
    :goto_1
    return-void
.end method

.method private verifyProxyPrefs()V
    .locals 4

    .line 816
    :try_start_0
    const-string v0, "network.proxy.type"

    const-string v1, "network.proxy.http"

    const-string v2, "network.proxy.http_port"

    const-string v3, "network.proxy.ssl_port"

    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/String;

    move-result-object v0

    .line 817
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoPreferenceController;->getGeckoPrefs(Ljava/util/List;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$21;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxBrowserPage$21;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    .line 819
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 834
    goto :goto_0

    .line 832
    :catchall_0
    move-exception v0

    .line 833
    const-string v1, "UxProxyPrefs"

    const-string v2, "verify failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 835
    :goto_0
    return-void
.end method

.method private withAlpha(II)I
    .locals 1

    .line 1533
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

    .line 939
    const/4 p1, 0x0

    return p1
.end method

.method public onBackPressed()Z
    .locals 3

    .line 899
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->canGoBack:Z

    if-eqz v0, :cond_0

    .line 900
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->goBack()V

    .line 901
    return v1

    .line 903
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const/4 v2, 0x7

    invoke-virtual {v0, v2}, Lcom/termux/app/ux/UxShellActivity;->switchTo(I)V

    .line 904
    return v1
.end method

.method public onCreate(Landroid/content/Context;Landroid/view/ViewGroup;)V
    .locals 16

    .line 123
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    invoke-direct {v1}, Lcom/termux/app/ux/UxBrowserPage;->resolveTheme()V

    .line 125
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->rootLayout:Landroid/widget/LinearLayout;

    .line 126
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->rootLayout:Landroid/widget/LinearLayout;

    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 127
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->rootLayout:Landroid/widget/LinearLayout;

    iget v5, v1, Lcom/termux/app/ux/UxBrowserPage;->pageBg:I

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 128
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->rootLayout:Landroid/widget/LinearLayout;

    new-instance v5, Landroid/view/ViewGroup$LayoutParams;

    const/4 v6, -0x1

    invoke-direct {v5, v6, v6}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 132
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 133
    const/4 v5, 0x0

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 134
    const/16 v7, 0x10

    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 135
    iget v8, v1, Lcom/termux/app/ux/UxBrowserPage;->barBg:I

    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 136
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

    .line 138
    const-string v8, "ux_ic_back"

    invoke-direct {v1, v2, v8}, Lcom/termux/app/ux/UxBrowserPage;->barIcon(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/ImageView;

    move-result-object v8

    iput-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->back:Landroid/widget/ImageView;

    .line 139
    const-string v8, "ux_ic_forward"

    invoke-direct {v1, v2, v8}, Lcom/termux/app/ux/UxBrowserPage;->barIcon(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/ImageView;

    move-result-object v8

    iput-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->forward:Landroid/widget/ImageView;

    .line 140
    const-string v8, "ux_ic_refresh"

    invoke-direct {v1, v2, v8}, Lcom/termux/app/ux/UxBrowserPage;->barIcon(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/ImageView;

    move-result-object v8

    iput-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->reload:Landroid/widget/ImageView;

    .line 141
    const-string v8, "ux_ic_more"

    invoke-direct {v1, v2, v8}, Lcom/termux/app/ux/UxBrowserPage;->barIcon(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/ImageView;

    move-result-object v8

    iput-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->more:Landroid/widget/ImageView;

    .line 143
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->back:Landroid/widget/ImageView;

    invoke-direct {v1}, Lcom/termux/app/ux/UxBrowserPage;->barIconLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v0, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 144
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->forward:Landroid/widget/ImageView;

    invoke-direct {v1}, Lcom/termux/app/ux/UxBrowserPage;->barIconLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v0, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 146
    new-instance v8, Landroid/widget/EditText;

    invoke-direct {v8, v2}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    .line 147
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    invoke-virtual {v8, v4}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 148
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    const/16 v9, 0x11

    invoke-virtual {v8, v9}, Landroid/widget/EditText;->setInputType(I)V

    .line 149
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    const/4 v10, 0x2

    invoke-virtual {v8, v10}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 150
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    const/high16 v10, 0x41580000    # 13.5f

    invoke-virtual {v8, v10}, Landroid/widget/EditText;->setTextSize(F)V

    .line 151
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    iget v10, v1, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    invoke-virtual {v8, v10}, Landroid/widget/EditText;->setTextColor(I)V

    .line 152
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    const-string v10, "\u8f93\u5165\u7f51\u5740\u6216\u641c\u7d22"

    invoke-virtual {v8, v10}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 153
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    iget v10, v1, Lcom/termux/app/ux/UxBrowserPage;->textDim:I

    invoke-virtual {v8, v10}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 154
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

    .line 155
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    invoke-direct {v1}, Lcom/termux/app/ux/UxBrowserPage;->pillBg()Landroid/graphics/drawable/GradientDrawable;

    move-result-object v11

    invoke-virtual {v8, v11}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 156
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v8, v5, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 158
    const/high16 v13, 0x40000000    # 2.0f

    invoke-direct {v1, v13}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v14

    iput v14, v8, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 159
    invoke-direct {v1, v13}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v14

    iput v14, v8, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 160
    iget-object v14, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    invoke-virtual {v0, v14, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 162
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->reload:Landroid/widget/ImageView;

    invoke-direct {v1}, Lcom/termux/app/ux/UxBrowserPage;->barIconLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v14

    invoke-virtual {v0, v8, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 163
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->rootLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 166
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    invoke-virtual {v0, v4}, Landroid/widget/EditText;->setSelectAllOnFocus(Z)V

    .line 167
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    new-instance v4, Lcom/termux/app/ux/UxBrowserPage$1;

    invoke-direct {v4, v1}, Lcom/termux/app/ux/UxBrowserPage$1;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v4}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 180
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    new-instance v4, Lcom/termux/app/ux/UxBrowserPage$2;

    invoke-direct {v4, v1}, Lcom/termux/app/ux/UxBrowserPage$2;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v4}, Landroid/widget/EditText;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 205
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    new-instance v4, Lcom/termux/app/ux/UxBrowserPage$3;

    invoke-direct {v4, v1}, Lcom/termux/app/ux/UxBrowserPage$3;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v4}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 217
    new-instance v0, Landroid/widget/ProgressBar;

    const/4 v4, 0x0

    const v8, 0x1010078

    invoke-direct {v0, v2, v4, v8}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    iput-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->progress:Landroid/widget/ProgressBar;

    .line 218
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->progress:Landroid/widget/ProgressBar;

    const/16 v4, 0x64

    invoke-virtual {v0, v4}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 219
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->progress:Landroid/widget/ProgressBar;

    const/16 v4, 0x8

    invoke-virtual {v0, v4}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 220
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->rootLayout:Landroid/widget/LinearLayout;

    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->progress:Landroid/widget/ProgressBar;

    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    .line 221
    invoke-direct {v1, v13}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v13

    invoke-direct {v14, v6, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 220
    invoke-virtual {v0, v8, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 224
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->back:Landroid/widget/ImageView;

    new-instance v8, Lcom/termux/app/ux/UxBrowserPage$4;

    invoke-direct {v8, v1}, Lcom/termux/app/ux/UxBrowserPage$4;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v8}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 231
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->forward:Landroid/widget/ImageView;

    new-instance v8, Lcom/termux/app/ux/UxBrowserPage$5;

    invoke-direct {v8, v1}, Lcom/termux/app/ux/UxBrowserPage$5;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v8}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 238
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->reload:Landroid/widget/ImageView;

    new-instance v8, Lcom/termux/app/ux/UxBrowserPage$6;

    invoke-direct {v8, v1}, Lcom/termux/app/ux/UxBrowserPage$6;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v8}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 250
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->more:Landroid/widget/ImageView;

    new-instance v8, Lcom/termux/app/ux/UxBrowserPage$7;

    invoke-direct {v8, v1}, Lcom/termux/app/ux/UxBrowserPage$7;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v8}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 257
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    .line 258
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 259
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 260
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

    .line 261
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 262
    const/high16 v8, 0x1f000000

    invoke-virtual {v0, v8}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 263
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 264
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 266
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeText:Landroid/widget/TextView;

    .line 267
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeText:Landroid/widget/TextView;

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 268
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeText:Landroid/widget/TextView;

    iget v8, v1, Lcom/termux/app/ux/UxBrowserPage;->textDim:I

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 269
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeText:Landroid/widget/TextView;

    const-string v8, "\u6b64\u7ad9\u663e\u793a\u4e0d\u5168\uff0c\u5efa\u8bae\u7528\u7cfb\u7edf\u6d4f\u89c8\u5668\u6253\u5f00"

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 270
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeText:Landroid/widget/TextView;

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v5, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v8, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 273
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 274
    const-string v8, "\u7528\u6d4f\u89c8\u5668\u6253\u5f00"

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 275
    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 276
    const-string v8, "sans-serif-medium"

    invoke-static {v8, v5}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v8

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 277
    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 278
    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setGravity(I)V

    .line 279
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

    .line 280
    new-instance v7, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v7}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 281
    iget v8, v1, Lcom/termux/app/ux/UxBrowserPage;->accent:I

    invoke-virtual {v7, v8}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 282
    const/high16 v8, 0x41600000    # 14.0f

    invoke-direct {v1, v8}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {v7, v8}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 283
    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 284
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v11, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 286
    invoke-direct {v1, v13}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v8

    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 287
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v0, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 288
    new-instance v7, Lcom/termux/app/ux/UxBrowserPage$8;

    invoke-direct {v7, v1}, Lcom/termux/app/ux/UxBrowserPage$8;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 293
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->rootLayout:Landroid/widget/LinearLayout;

    iget-object v7, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 296
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 297
    iget v7, v1, Lcom/termux/app/ux/UxBrowserPage;->stroke:I

    invoke-virtual {v0, v7}, Landroid/view/View;->setBackgroundColor(I)V

    .line 298
    iget-object v7, v1, Lcom/termux/app/ux/UxBrowserPage;->rootLayout:Landroid/widget/LinearLayout;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    .line 299
    invoke-direct {v1, v12}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v9

    invoke-direct {v8, v6, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 298
    invoke-virtual {v7, v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 301
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->contentWrap:Landroid/widget/FrameLayout;

    .line 302
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->rootLayout:Landroid/widget/LinearLayout;

    iget-object v7, v1, Lcom/termux/app/ux/UxBrowserPage;->contentWrap:Landroid/widget/FrameLayout;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v6, v5, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 305
    new-instance v0, Lorg/mozilla/geckoview/GeckoView;

    invoke-direct {v0, v2}, Lorg/mozilla/geckoview/GeckoView;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    .line 306
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v5}, Lorg/mozilla/geckoview/GeckoView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 313
    :try_start_0
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    invoke-virtual {v0, v4}, Lorg/mozilla/geckoview/GeckoView;->setImportantForAutofill(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 315
    goto :goto_0

    .line 314
    :catchall_0
    move-exception v0

    .line 316
    :goto_0
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->contentWrap:Landroid/widget/FrameLayout;

    iget-object v4, v1, Lcom/termux/app/ux/UxBrowserPage;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    invoke-virtual {v0, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 318
    :try_start_1
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    iget v4, v1, Lcom/termux/app/ux/UxBrowserPage;->pageBg:I

    invoke-virtual {v0, v4}, Lorg/mozilla/geckoview/GeckoView;->setBackgroundColor(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 320
    goto :goto_1

    .line 319
    :catchall_1
    move-exception v0

    .line 322
    :goto_1
    invoke-direct/range {p0 .. p1}, Lcom/termux/app/ux/UxBrowserPage;->initGecko(Landroid/content/Context;)V

    .line 326
    invoke-direct/range {p0 .. p1}, Lcom/termux/app/ux/UxBrowserPage;->buildNewTabPage(Landroid/content/Context;)Landroid/view/View;

    move-result-object v0

    iput-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->newTabView:Landroid/view/View;

    .line 327
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 329
    iget-object v4, v1, Lcom/termux/app/ux/UxBrowserPage;->contentWrap:Landroid/widget/FrameLayout;

    iget-object v5, v1, Lcom/termux/app/ux/UxBrowserPage;->newTabView:Landroid/view/View;

    invoke-virtual {v4, v5, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 331
    invoke-direct/range {p0 .. p1}, Lcom/termux/app/ux/UxBrowserPage;->buildBottomBar(Landroid/content/Context;)V

    .line 333
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->rootLayout:Landroid/widget/LinearLayout;

    iput-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->root:Landroid/view/View;

    .line 334
    if-eqz v3, :cond_0

    .line 335
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->rootLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 337
    :cond_0
    return-void
.end method

.method public onHide()V
    .locals 2

    .line 887
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxBrowserPage;->setBottomBarVisible(Z)V

    .line 888
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->hideKeyboard()V

    .line 890
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v0, :cond_0

    .line 891
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession;->setActive(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 894
    :cond_0
    goto :goto_0

    .line 893
    :catchall_0
    move-exception v0

    .line 895
    :goto_0
    return-void
.end method

.method public onShow()V
    .locals 2

    .line 865
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->resolveTheme()V

    .line 866
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->setReloadIcon()V

    .line 868
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v0, :cond_0

    .line 869
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession;->setActive(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 872
    :cond_0
    goto :goto_0

    .line 871
    :catchall_0
    move-exception v0

    .line 874
    :goto_0
    sget-object v0, Lcom/termux/app/ux/UxBrowserPage;->sPendingUrl:Ljava/lang/String;

    .line 875
    const/4 v1, 0x0

    sput-object v1, Lcom/termux/app/ux/UxBrowserPage;->sPendingUrl:Ljava/lang/String;

    .line 876
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v1, :cond_1

    .line 878
    :try_start_1
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v1, v0}, Lorg/mozilla/geckoview/GeckoSession;->loadUri(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 880
    goto :goto_1

    .line 879
    :catchall_1
    move-exception v0

    .line 882
    :cond_1
    :goto_1
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxBrowserPage;->setBottomBarVisible(Z)V

    .line 883
    return-void
.end method
