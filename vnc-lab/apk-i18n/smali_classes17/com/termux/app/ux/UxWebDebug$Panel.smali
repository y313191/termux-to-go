.class final Lcom/termux/app/ux/UxWebDebug$Panel;
.super Ljava/lang/Object;
.source "UxWebDebug.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/UxWebDebug;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Panel"
.end annotation


# static fields
.field static final TAB_APPLICATION:I = 0x4

.field static final TAB_CONSOLE:I = 0x1

.field static final TAB_ELEMENTS:I = 0x0

.field static final TAB_LABELS:[Ljava/lang/String;

.field static final TAB_NETWORK:I = 0x3

.field static final TAB_SOURCES:I = 0x2


# instance fields
.field final accent:I

.field final act:Landroid/app/Activity;

.field appBox:Landroid/widget/LinearLayout;

.field final barBg:I

.field bubble:Landroid/widget/TextView;

.field bubbleDownX:F

.field bubbleDownY:F

.field bubbleLp:Landroid/widget/FrameLayout$LayoutParams;

.field bubbleMoved:Z

.field bubbleStartLeft:I

.field bubbleStartTop:I

.field card:Landroid/widget/LinearLayout;

.field cardLp:Landroid/widget/FrameLayout$LayoutParams;

.field final colAttr:I

.field final colComment:I

.field final colCssVal:I

.field final colErr:I

.field final colOK:I

.field final colProp:I

.field final colSel:I

.field final colTag:I

.field final colValue:I

.field final colWarn:I

.field consoleBox:Landroid/widget/LinearLayout;

.field consoleInput:Landroid/widget/EditText;

.field consoleScroll:Landroid/widget/ScrollView;

.field currentTab:I

.field domInfo:Landroid/widget/TextView;

.field domLoading:Z

.field domNodes:Lorg/json/JSONArray;

.field dot:Landroid/view/View;

.field final host:Lcom/termux/app/ux/UxWebDebug$Host;

.field lastStylesFor:Ljava/lang/String;

.field minimized:Z

.field netBox:Landroid/widget/LinearLayout;

.field final netShown:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation
.end field

.field netSummary:Landroid/widget/TextView;

.field final pageBg:I

.field registered:Z

.field savedH:I

.field savedLeft:I

.field savedTop:I

.field savedW:I

.field selectedPath:Ljava/lang/String;

.field final session:Lorg/mozilla/geckoview/GeckoSession;

.field srcBox:Landroid/widget/LinearLayout;

.field srcListScroll:Landroid/widget/ScrollView;

.field srcViewer:Landroid/widget/LinearLayout;

.field srcViewerText:Landroid/widget/TextView;

.field srcViewerTitle:Landroid/widget/TextView;

.field statusText:Landroid/widget/TextView;

.field final stroke:I

.field stylesLoading:Z

.field stylesScroll:Landroid/widget/ScrollView;

.field stylesText:Landroid/widget/TextView;

.field stylesTitle:Landroid/widget/TextView;

.field final tabBars:[Landroid/view/View;

.field tabContent:Landroid/widget/FrameLayout;

.field final tabPages:[Landroid/view/View;

.field final tabViews:[Landroid/widget/TextView;

.field tabsRow:Landroid/widget/LinearLayout;

.field final textDim:I

.field final textMain:I

.field trackingBubble:Z

.field treeScroll:Landroid/widget/ScrollView;

.field treeText:Landroid/widget/TextView;

.field wrapper:Landroid/widget/FrameLayout;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 649
    const-string v0, "\u7f51\u7edc"

    const-string v1, "\u5e94\u7528"

    const-string v2, "\u5143\u7d20"

    const-string v3, "\u63a7\u5236\u53f0"

    const-string v4, "\u6e90\u4ee3\u7801"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/termux/app/ux/UxWebDebug$Panel;->TAB_LABELS:[Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Landroid/app/Activity;Lcom/termux/app/ux/UxWebDebug$Host;IIIIII)V
    .locals 1

    .line 737
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 680
    sget-object v0, Lcom/termux/app/ux/UxWebDebug$Panel;->TAB_LABELS:[Ljava/lang/String;

    array-length v0, v0

    new-array v0, v0, [Landroid/widget/TextView;

    iput-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->tabViews:[Landroid/widget/TextView;

    .line 681
    sget-object v0, Lcom/termux/app/ux/UxWebDebug$Panel;->TAB_LABELS:[Ljava/lang/String;

    array-length v0, v0

    new-array v0, v0, [Landroid/view/View;

    iput-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->tabBars:[Landroid/view/View;

    .line 683
    sget-object v0, Lcom/termux/app/ux/UxWebDebug$Panel;->TAB_LABELS:[Ljava/lang/String;

    array-length v0, v0

    new-array v0, v0, [Landroid/view/View;

    iput-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->tabPages:[Landroid/view/View;

    .line 684
    const/4 v0, -0x1

    iput v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->currentTab:I

    .line 707
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->netShown:Ljava/util/ArrayList;

    .line 738
    iput-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    .line 739
    iput-object p2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->host:Lcom/termux/app/ux/UxWebDebug$Host;

    .line 740
    invoke-interface {p2}, Lcom/termux/app/ux/UxWebDebug$Host;->session()Lorg/mozilla/geckoview/GeckoSession;

    move-result-object p1

    iput-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 741
    iput p3, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->pageBg:I

    .line 742
    iput p4, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->barBg:I

    .line 743
    iput p5, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->stroke:I

    .line 744
    iput p6, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->textMain:I

    .line 745
    iput p7, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->textDim:I

    .line 746
    iput p8, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->accent:I

    .line 748
    invoke-static {}, Lcom/termux/app/ux/UxTokens;->isNight()Z

    move-result p1

    .line 749
    if-eqz p1, :cond_0

    const p2, -0x804701

    goto :goto_0

    :cond_0
    const p2, -0xe4a041

    :goto_0
    iput p2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->colTag:I

    .line 750
    if-eqz p1, :cond_1

    const p2, -0x1f5a95

    goto :goto_1

    :cond_1
    const p2, -0x57a300

    :goto_1
    iput p2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->colAttr:I

    .line 751
    if-eqz p1, :cond_2

    const p2, -0x702e75

    goto :goto_2

    :cond_2
    const p2, -0xd182ce

    :goto_2
    iput p2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->colValue:I

    .line 752
    if-eqz p1, :cond_3

    const p2, -0x264c01

    goto :goto_3

    :cond_3
    const p2, -0x84c04b

    :goto_3
    iput p2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->colSel:I

    .line 753
    if-eqz p1, :cond_4

    const p2, -0x632302

    goto :goto_4

    :cond_4
    const p2, -0xf49167

    :goto_4
    iput p2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->colProp:I

    .line 754
    if-eqz p1, :cond_5

    const p2, -0x316e88

    goto :goto_5

    :cond_5
    const p2, -0x4ca400

    :goto_5
    iput p2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->colCssVal:I

    .line 755
    iput p7, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->colComment:I

    .line 756
    if-eqz p1, :cond_6

    const p2, -0x943489

    goto :goto_6

    :cond_6
    const p2, -0xe161b6

    :goto_6
    iput p2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->colOK:I

    .line 757
    if-eqz p1, :cond_7

    const p2, -0x8586

    goto :goto_7

    :cond_7
    const p2, -0x26cfdb

    :goto_7
    iput p2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->colErr:I

    .line 758
    if-eqz p1, :cond_8

    const/16 p1, -0x3b95

    goto :goto_8

    :cond_8
    const p1, -0x4d9600

    :goto_8
    iput p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->colWarn:I

    .line 760
    invoke-direct {p0}, Lcom/termux/app/ux/UxWebDebug$Panel;->build()V

    .line 761
    invoke-static {}, Lcom/termux/app/ux/UxWebDebug;->access$500()Ljava/lang/Object;

    move-result-object p1

    monitor-enter p1

    .line 762
    :try_start_0
    invoke-static {}, Lcom/termux/app/ux/UxWebDebug;->access$700()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 763
    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 764
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->registered:Z

    .line 765
    iget-object p2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->wrapper:Landroid/widget/FrameLayout;

    new-instance p3, Lcom/termux/app/ux/UxWebDebug$Panel$1;

    invoke-direct {p3, p0}, Lcom/termux/app/ux/UxWebDebug$Panel$1;-><init>(Lcom/termux/app/ux/UxWebDebug$Panel;)V

    invoke-virtual {p2, p3}, Landroid/widget/FrameLayout;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 775
    invoke-direct {p0}, Lcom/termux/app/ux/UxWebDebug$Panel;->loadConsoleHistory()V

    .line 776
    invoke-virtual {p0}, Lcom/termux/app/ux/UxWebDebug$Panel;->onState()V

    .line 777
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxWebDebug$Panel;->switchTab(I)V

    .line 778
    return-void

    .line 763
    :catchall_0
    move-exception p2

    :try_start_1
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p2
.end method

.method static synthetic access$1000(Lcom/termux/app/ux/UxWebDebug$Panel;)V
    .locals 0

    .line 643
    invoke-direct {p0}, Lcom/termux/app/ux/UxWebDebug$Panel;->snapBubbleToEdge()V

    return-void
.end method

.method static synthetic access$1100(Lcom/termux/app/ux/UxWebDebug$Panel;)V
    .locals 0

    .line 643
    invoke-direct {p0}, Lcom/termux/app/ux/UxWebDebug$Panel;->restoreFromEdge()V

    return-void
.end method

.method static synthetic access$1200(Lcom/termux/app/ux/UxWebDebug$Panel;)V
    .locals 0

    .line 643
    invoke-direct {p0}, Lcom/termux/app/ux/UxWebDebug$Panel;->minimizeToEdge()V

    return-void
.end method

.method static synthetic access$1400(Lcom/termux/app/ux/UxWebDebug$Panel;I)V
    .locals 0

    .line 643
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxWebDebug$Panel;->switchTab(I)V

    return-void
.end method

.method static synthetic access$1500(Lcom/termux/app/ux/UxWebDebug$Panel;)V
    .locals 0

    .line 643
    invoke-direct {p0}, Lcom/termux/app/ux/UxWebDebug$Panel;->clearConsole()V

    return-void
.end method

.method static synthetic access$1600(Lcom/termux/app/ux/UxWebDebug$Panel;)V
    .locals 0

    .line 643
    invoke-direct {p0}, Lcom/termux/app/ux/UxWebDebug$Panel;->copyConsole()V

    return-void
.end method

.method static synthetic access$1700(Lcom/termux/app/ux/UxWebDebug$Panel;)V
    .locals 0

    .line 643
    invoke-direct {p0}, Lcom/termux/app/ux/UxWebDebug$Panel;->scrollConsoleToBottom()V

    return-void
.end method

.method static synthetic access$1800(Lcom/termux/app/ux/UxWebDebug$Panel;)V
    .locals 0

    .line 643
    invoke-direct {p0}, Lcom/termux/app/ux/UxWebDebug$Panel;->submitConsole()V

    return-void
.end method

.method static synthetic access$2100(Lcom/termux/app/ux/UxWebDebug$Panel;)V
    .locals 0

    .line 643
    invoke-direct {p0}, Lcom/termux/app/ux/UxWebDebug$Panel;->ensureDom()V

    return-void
.end method

.method static synthetic access$2200(Lcom/termux/app/ux/UxWebDebug$Panel;)V
    .locals 0

    .line 643
    invoke-direct {p0}, Lcom/termux/app/ux/UxWebDebug$Panel;->renderDomTree()V

    return-void
.end method

.method static synthetic access$2300(Lcom/termux/app/ux/UxWebDebug$Panel;)V
    .locals 0

    .line 643
    invoke-direct {p0}, Lcom/termux/app/ux/UxWebDebug$Panel;->inspectSelected()V

    return-void
.end method

.method static synthetic access$2400(Lcom/termux/app/ux/UxWebDebug$Panel;Lorg/json/JSONObject;)V
    .locals 0

    .line 643
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxWebDebug$Panel;->renderStyles(Lorg/json/JSONObject;)V

    return-void
.end method

.method static synthetic access$2500(Lcom/termux/app/ux/UxWebDebug$Panel;)V
    .locals 0

    .line 643
    invoke-direct {p0}, Lcom/termux/app/ux/UxWebDebug$Panel;->requestNetRefresh()V

    return-void
.end method

.method static synthetic access$2700(Lcom/termux/app/ux/UxWebDebug$Panel;)V
    .locals 0

    .line 643
    invoke-direct {p0}, Lcom/termux/app/ux/UxWebDebug$Panel;->refreshNetworkList()V

    return-void
.end method

.method static synthetic access$2800(Lcom/termux/app/ux/UxWebDebug$Panel;Lorg/json/JSONObject;)V
    .locals 0

    .line 643
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxWebDebug$Panel;->showNetDetail(Lorg/json/JSONObject;)V

    return-void
.end method

.method static synthetic access$3100(Lcom/termux/app/ux/UxWebDebug$Panel;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 643
    invoke-direct {p0, p1, p2}, Lcom/termux/app/ux/UxWebDebug$Panel;->copyText(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$3200(Lcom/termux/app/ux/UxWebDebug$Panel;Lorg/json/JSONArray;)V
    .locals 0

    .line 643
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxWebDebug$Panel;->renderSources(Lorg/json/JSONArray;)V

    return-void
.end method

.method static synthetic access$3300(Lcom/termux/app/ux/UxWebDebug$Panel;I)V
    .locals 0

    .line 643
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxWebDebug$Panel;->openSource(I)V

    return-void
.end method

.method static synthetic access$3400(Lcom/termux/app/ux/UxWebDebug$Panel;Lorg/json/JSONObject;)V
    .locals 0

    .line 643
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxWebDebug$Panel;->renderStorage(Lorg/json/JSONObject;)V

    return-void
.end method

.method static synthetic access$800(Lcom/termux/app/ux/UxWebDebug$Panel;)V
    .locals 0

    .line 643
    invoke-direct {p0}, Lcom/termux/app/ux/UxWebDebug$Panel;->unregister()V

    return-void
.end method

.method static synthetic access$900(Lcom/termux/app/ux/UxWebDebug$Panel;F)I
    .locals 0

    .line 643
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result p0

    return p0
.end method

.method private addAppEmpty(Ljava/lang/String;)V
    .locals 4

    .line 2492
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2493
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2494
    const/4 p1, 0x2

    const/high16 v1, 0x41280000    # 10.5f

    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 2495
    iget p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->textDim:I

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2496
    const/high16 p1, 0x40c00000    # 6.0f

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v1

    const/high16 v2, 0x40800000    # 4.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v2

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result p1

    invoke-virtual {v0, v1, v3, v2, p1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2497
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->appBox:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2498
    return-void
.end method

.method private addAppRow(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 6

    .line 2460
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2461
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2462
    const/16 v2, 0x30

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2463
    const/high16 v2, 0x40800000    # 4.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v3

    const/high16 v4, 0x40a00000    # 5.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v2

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v4

    invoke-virtual {v0, v3, v5, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2464
    if-eqz p3, :cond_0

    .line 2465
    const/4 p3, 0x1

    invoke-virtual {v0, p3}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 2466
    invoke-direct {p0}, Lcom/termux/app/ux/UxWebDebug$Panel;->selectableBg()Landroid/graphics/drawable/Drawable;

    move-result-object p3

    invoke-virtual {v0, p3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2467
    new-instance p3, Lcom/termux/app/ux/UxWebDebug$Panel$32;

    invoke-direct {p3, p0, p1, p2}, Lcom/termux/app/ux/UxWebDebug$Panel$32;-><init>(Lcom/termux/app/ux/UxWebDebug$Panel;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, p3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2473
    :cond_0
    new-instance p3, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {p3, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2474
    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2475
    const/4 p1, 0x2

    const/high16 v2, 0x41280000    # 10.5f

    invoke-virtual {p3, p1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 2476
    sget-object v3, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {p3, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 2477
    iget v3, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->textDim:I

    invoke-virtual {p3, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2478
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const v4, 0x3ed70a3d    # 0.42f

    const/4 v5, -0x2

    invoke-direct {v3, v1, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p3, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2480
    new-instance p3, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {p3, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2481
    invoke-virtual {p3, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2482
    invoke-virtual {p3, p1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 2483
    sget-object p1, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 2484
    iget p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->textMain:I

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2485
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const p2, 0x3f147ae1    # 0.58f

    invoke-direct {p1, v1, v5, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2487
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->appBox:Landroid/widget/LinearLayout;

    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x1

    invoke-direct {p2, p3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2489
    return-void
.end method

.method private addAppSection(Ljava/lang/String;Ljava/lang/String;)V
    .locals 7

    .line 2437
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2438
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2439
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2440
    const/high16 v2, 0x40000000    # 2.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v3

    const/high16 v4, 0x41200000    # 10.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v2

    const/high16 v6, 0x40800000    # 4.0f

    invoke-direct {p0, v6}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v6

    invoke-virtual {v0, v3, v5, v2, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2441
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2442
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2443
    const/high16 p1, 0x41380000    # 11.5f

    const/4 v3, 0x2

    invoke-virtual {v2, v3, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 2444
    const-string p1, "sans-serif-medium"

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 2445
    iget p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->accent:I

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2446
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2447
    if-eqz p2, :cond_0

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_0

    .line 2448
    new-instance p1, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {p1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2449
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2450
    invoke-virtual {p1, v3, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 2451
    iget p2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->textDim:I

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2452
    const/high16 p2, 0x40c00000    # 6.0f

    invoke-direct {p0, p2}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result p2

    invoke-virtual {p1, p2, v1, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2453
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2455
    :cond_0
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->appBox:Landroid/widget/LinearLayout;

    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {p2, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2457
    return-void
.end method

.method private addConsoleLine(Lcom/termux/app/ux/UxWebDebug$Entry;)V
    .locals 5

    .line 1459
    if-eqz p1, :cond_2

    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->consoleBox:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    goto :goto_1

    .line 1462
    :cond_0
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1463
    iget-object v1, p1, Lcom/termux/app/ux/UxWebDebug$Entry;->text:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1464
    const/4 v1, 0x2

    const/high16 v2, 0x41380000    # 11.5f

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1465
    sget-object v1, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1466
    iget-object p1, p1, Lcom/termux/app/ux/UxWebDebug$Entry;->level:Ljava/lang/String;

    iget v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->textMain:I

    iget v2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->textDim:I

    iget v3, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->accent:I

    invoke-static {p1, v1, v2, v3}, Lcom/termux/app/ux/UxWebDebug;->access$1900(Ljava/lang/String;III)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1467
    const/high16 p1, 0x3f800000    # 1.0f

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result p1

    int-to-float p1, p1

    const v1, 0x3f8f5c29    # 1.12f

    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 1468
    const/high16 p1, 0x40400000    # 3.0f

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v1

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result p1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1, v2, p1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1469
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->consoleBox:Landroid/widget/LinearLayout;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v1, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1471
    :goto_0
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->consoleBox:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p1

    const/16 v0, 0x258

    if-le p1, v0, :cond_1

    .line 1472
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->consoleBox:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->removeViewAt(I)V

    goto :goto_0

    .line 1474
    :cond_1
    return-void

    .line 1460
    :cond_2
    :goto_1
    return-void
.end method

.method private addNetCell(Landroid/widget/LinearLayout;Ljava/lang/String;III)V
    .locals 2

    .line 1992
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1993
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1994
    const/4 p2, 0x2

    const/high16 v1, 0x41200000    # 10.0f

    invoke-virtual {v0, p2, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1995
    sget-object p2, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1996
    invoke-virtual {v0, p4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1997
    or-int/lit8 p2, p5, 0x10

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setGravity(I)V

    .line 1998
    const/4 p2, 0x1

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1999
    sget-object p2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 2001
    const/4 p2, -0x2

    if-gtz p3, :cond_0

    .line 2002
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p4, 0x0

    const/high16 p5, 0x3f800000    # 1.0f

    invoke-direct {p3, p4, p2, p5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    goto :goto_0

    .line 2004
    :cond_0
    new-instance p4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p4, p3, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    move-object p3, p4

    .line 2006
    :goto_0
    invoke-virtual {p1, v0, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2007
    return-void
.end method

.method private appendCssDecls(Landroid/text/SpannableStringBuilder;Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    .line 1907
    if-nez p2, :cond_0

    .line 1908
    return-void

    .line 1910
    :cond_0
    const-string v0, ";"

    invoke-virtual {p2, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    .line 1911
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    array-length v2, p2

    if-ge v1, v2, :cond_3

    .line 1912
    aget-object v2, p2, v1

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 1913
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_1

    .line 1914
    goto :goto_1

    .line 1916
    :cond_1
    const/16 v3, 0x3a

    invoke-virtual {v2, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    .line 1917
    const-string v4, ";\n"

    const/16 v5, 0x21

    if-gtz v3, :cond_2

    .line 1918
    invoke-virtual {p1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v3

    .line 1919
    invoke-virtual {p1, p3}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 1920
    new-instance v2, Landroid/text/style/ForegroundColorSpan;

    iget v4, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->colCssVal:I

    invoke-direct {v2, v4}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {p1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v4

    invoke-virtual {p1, v2, v3, v4, v5}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 1922
    goto :goto_1

    .line 1924
    :cond_2
    invoke-virtual {v2, v0, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 1925
    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 1926
    invoke-virtual {p1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v3

    .line 1927
    invoke-virtual {p1, p3}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v6

    const-string v7, ": "

    invoke-virtual {v6, v7}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 1928
    new-instance v6, Landroid/text/style/ForegroundColorSpan;

    iget v7, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->colProp:I

    invoke-direct {v6, v7}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v7

    add-int/2addr v3, v7

    invoke-virtual {p1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v7

    invoke-virtual {p1, v6, v3, v7, v5}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 1930
    invoke-virtual {p1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v3

    .line 1931
    invoke-virtual {p1, v2}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 1932
    new-instance v2, Landroid/text/style/ForegroundColorSpan;

    iget v4, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->colCssVal:I

    invoke-direct {v2, v4}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {p1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v4

    invoke-virtual {p1, v2, v3, v4, v5}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 1911
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    .line 1935
    :cond_3
    return-void
.end method

.method private build()V
    .locals 16

    .line 833
    move-object/from16 v1, p0

    new-instance v0, Lcom/termux/app/ux/UxWebDebug$Panel$2;

    iget-object v2, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v0, v1, v2}, Lcom/termux/app/ux/UxWebDebug$Panel$2;-><init>(Lcom/termux/app/ux/UxWebDebug$Panel;Landroid/content/Context;)V

    iput-object v0, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->wrapper:Landroid/widget/FrameLayout;

    .line 892
    iget-object v0, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->wrapper:Landroid/widget/FrameLayout;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    .line 893
    iget-object v0, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->wrapper:Landroid/widget/FrameLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 896
    iget-object v0, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v3, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 897
    iget-object v0, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 898
    const/high16 v5, 0x41800000    # 16.0f

    invoke-direct {v1, v5}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v6

    sub-int v6, v3, v6

    const/high16 v7, 0x43e60000    # 460.0f

    invoke-direct {v1, v7}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v7

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 899
    const/high16 v7, 0x43820000    # 260.0f

    invoke-direct {v1, v7}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v7

    invoke-direct {v1, v5}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v8

    sub-int v8, v3, v8

    invoke-static {v7, v8}, Ljava/lang/Math;->max(II)I

    move-result v7

    .line 900
    if-le v7, v6, :cond_0

    .line 901
    goto :goto_0

    .line 900
    :cond_0
    move v6, v7

    .line 903
    :goto_0
    int-to-float v0, v0

    const v7, 0x3f2e147b    # 0.68f

    mul-float/2addr v0, v7

    float-to-int v7, v0

    .line 904
    const/high16 v0, 0x42940000    # 74.0f

    invoke-direct {v1, v0}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v8

    .line 906
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v9, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v0, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->card:Landroid/widget/LinearLayout;

    .line 907
    iget-object v0, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->card:Landroid/widget/LinearLayout;

    const/4 v9, 0x1

    invoke-virtual {v0, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 908
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 909
    sget v10, Lcom/termux/app/ux/UxTokens;->SURFACE:I

    invoke-virtual {v0, v10}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 910
    invoke-direct {v1, v5}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v10

    int-to-float v10, v10

    invoke-virtual {v0, v10}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 911
    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v1, v10}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v11

    invoke-static {v9, v11}, Ljava/lang/Math;->max(II)I

    move-result v11

    iget v12, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->stroke:I

    invoke-virtual {v0, v11, v12}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 912
    iget-object v11, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->card:Landroid/widget/LinearLayout;

    invoke-virtual {v11, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 913
    iget-object v0, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->card:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v9}, Landroid/widget/LinearLayout;->setClipToOutline(Z)V

    .line 915
    :try_start_0
    iget-object v0, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->card:Landroid/widget/LinearLayout;

    invoke-direct {v1, v5}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setElevation(F)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 917
    goto :goto_1

    .line 916
    :catchall_0
    move-exception v0

    .line 918
    :goto_1
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, v6, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    iput-object v0, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->cardLp:Landroid/widget/FrameLayout$LayoutParams;

    .line 919
    iget-object v0, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->cardLp:Landroid/widget/FrameLayout$LayoutParams;

    sub-int/2addr v3, v6

    const/4 v5, 0x2

    div-int/2addr v3, v5

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    iput v3, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 920
    iget-object v0, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->cardLp:Landroid/widget/FrameLayout$LayoutParams;

    iput v8, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 921
    iget-object v0, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->wrapper:Landroid/widget/FrameLayout;

    iget-object v3, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->card:Landroid/widget/LinearLayout;

    iget-object v6, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->cardLp:Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {v0, v3, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 924
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v3, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v0, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 925
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 926
    const/16 v3, 0x10

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 927
    const/high16 v6, 0x41400000    # 12.0f

    invoke-direct {v1, v6}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v7

    const/high16 v8, 0x41000000    # 8.0f

    invoke-direct {v1, v8}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v11

    invoke-direct {v1, v8}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v12

    const/high16 v13, 0x40c00000    # 6.0f

    invoke-direct {v1, v13}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v14

    invoke-virtual {v0, v7, v11, v12, v14}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 929
    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v11, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v7, v11}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 930
    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 931
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    invoke-direct {v11, v2, v12, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 933
    invoke-virtual {v0, v7, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 935
    new-instance v11, Landroid/widget/TextView;

    iget-object v14, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v11, v14}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 936
    const-string v14, "\u7f51\u9875\u8c03\u8bd5"

    invoke-virtual {v11, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 937
    const/high16 v14, 0x41680000    # 14.5f

    invoke-virtual {v11, v5, v14}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 938
    const-string v14, "sans-serif-medium"

    invoke-static {v14, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v15

    invoke-virtual {v11, v15}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 939
    iget v15, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->textMain:I

    invoke-virtual {v11, v15}, Landroid/widget/TextView;->setTextColor(I)V

    .line 940
    invoke-virtual {v11, v9}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 941
    invoke-virtual {v7, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 943
    new-instance v11, Landroid/widget/LinearLayout;

    iget-object v15, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v11, v15}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 944
    invoke-virtual {v11, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 945
    invoke-virtual {v11, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 946
    const/high16 v15, 0x40000000    # 2.0f

    invoke-direct {v1, v15}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v6

    invoke-virtual {v11, v2, v6, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 947
    new-instance v6, Landroid/view/View;

    iget-object v15, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v6, v15}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object v6, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->dot:Landroid/view/View;

    .line 948
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v13}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v15

    invoke-direct {v1, v13}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v3

    invoke-direct {v6, v15, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 949
    const/high16 v3, 0x40a00000    # 5.0f

    invoke-direct {v1, v3}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v15

    iput v15, v6, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 950
    iget-object v15, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->dot:Landroid/view/View;

    invoke-virtual {v11, v15, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 951
    new-instance v6, Landroid/widget/TextView;

    iget-object v15, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v6, v15}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v6, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->statusText:Landroid/widget/TextView;

    .line 952
    iget-object v6, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->statusText:Landroid/widget/TextView;

    const/high16 v15, 0x41200000    # 10.0f

    invoke-virtual {v6, v5, v15}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 953
    iget-object v6, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->statusText:Landroid/widget/TextView;

    iget v15, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->textDim:I

    invoke-virtual {v6, v15}, Landroid/widget/TextView;->setTextColor(I)V

    .line 954
    iget-object v6, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->statusText:Landroid/widget/TextView;

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 955
    iget-object v6, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->statusText:Landroid/widget/TextView;

    sget-object v15, Landroid/text/TextUtils$TruncateAt;->MIDDLE:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v6, v15}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 956
    iget-object v6, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->statusText:Landroid/widget/TextView;

    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v15, v2, v12, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v11, v6, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 958
    invoke-virtual {v7, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 960
    new-instance v6, Lcom/termux/app/ux/UxWebDebug$Panel$3;

    invoke-direct {v6, v1}, Lcom/termux/app/ux/UxWebDebug$Panel$3;-><init>(Lcom/termux/app/ux/UxWebDebug$Panel;)V

    const-string v7, "\u6700\u5c0f\u5316"

    invoke-direct {v1, v7, v6}, Lcom/termux/app/ux/UxWebDebug$Panel;->chip(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v6

    .line 965
    const-string v7, "\u6700\u5c0f\u5316\u9760\u8fb9"

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 966
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v12, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 968
    const/high16 v11, 0x40800000    # 4.0f

    invoke-direct {v1, v11}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v15

    iput v15, v7, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 969
    invoke-virtual {v0, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 971
    new-instance v6, Landroid/widget/TextView;

    iget-object v7, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v6, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 972
    const-string v7, "\u00d7"

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 973
    const/high16 v7, 0x41a00000    # 20.0f

    invoke-virtual {v6, v5, v7}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 974
    iget v7, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->textDim:I

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 975
    const/16 v7, 0x11

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 976
    invoke-direct {v1, v8}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v15

    invoke-direct {v1, v8}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v13

    invoke-virtual {v6, v15, v2, v13, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 977
    const-string v13, "\u5173\u95ed"

    invoke-virtual {v6, v13}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 978
    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setClickable(Z)V

    .line 979
    invoke-direct {v1}, Lcom/termux/app/ux/UxWebDebug$Panel;->selectableBg()Landroid/graphics/drawable/Drawable;

    move-result-object v13

    invoke-virtual {v6, v13}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 980
    new-instance v13, Lcom/termux/app/ux/UxWebDebug$Panel$4;

    invoke-direct {v13, v1}, Lcom/termux/app/ux/UxWebDebug$Panel$4;-><init>(Lcom/termux/app/ux/UxWebDebug$Panel;)V

    invoke-virtual {v6, v13}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 985
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v15, 0x42080000    # 34.0f

    invoke-direct {v1, v15}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v10

    invoke-direct {v1, v15}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v15

    invoke-direct {v13, v10, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v6, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 987
    new-instance v6, Lcom/termux/app/ux/UxWebDebug$Panel$5;

    invoke-direct {v6, v1}, Lcom/termux/app/ux/UxWebDebug$Panel$5;-><init>(Lcom/termux/app/ux/UxWebDebug$Panel;)V

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 1019
    iget-object v6, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->card:Landroid/widget/LinearLayout;

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v4, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v0, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1023
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v6, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v0, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->tabsRow:Landroid/widget/LinearLayout;

    .line 1024
    iget-object v0, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->tabsRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1025
    iget-object v0, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->tabsRow:Landroid/widget/LinearLayout;

    const/16 v6, 0x10

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1026
    iget-object v0, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->tabsRow:Landroid/widget/LinearLayout;

    iget v6, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->textDim:I

    const/16 v10, 0xe

    invoke-static {v6, v10}, Lcom/termux/app/ux/UxWebDebug;->access$1300(II)I

    move-result v6

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 1027
    move v0, v2

    :goto_2
    sget-object v6, Lcom/termux/app/ux/UxWebDebug$Panel;->TAB_LABELS:[Ljava/lang/String;

    array-length v6, v6

    const/high16 v10, 0x3fc00000    # 1.5f

    if-ge v0, v6, :cond_1

    .line 1028
    nop

    .line 1029
    new-instance v6, Landroid/widget/LinearLayout;

    iget-object v13, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v6, v13}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1030
    invoke-virtual {v6, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1031
    invoke-virtual {v6, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1032
    invoke-virtual {v6, v9}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 1033
    invoke-direct {v1}, Lcom/termux/app/ux/UxWebDebug$Panel;->selectableBg()Landroid/graphics/drawable/Drawable;

    move-result-object v13

    invoke-virtual {v6, v13}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1034
    new-instance v13, Landroid/widget/TextView;

    iget-object v15, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v13, v15}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1035
    sget-object v15, Lcom/termux/app/ux/UxWebDebug$Panel;->TAB_LABELS:[Ljava/lang/String;

    aget-object v15, v15, v0

    invoke-virtual {v13, v15}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1036
    const/high16 v15, 0x41400000    # 12.0f

    invoke-virtual {v13, v5, v15}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1037
    invoke-virtual {v13, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 1038
    invoke-virtual {v13, v9}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1039
    invoke-direct {v1, v8}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v15

    invoke-direct {v1, v3}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v8

    invoke-virtual {v13, v2, v15, v2, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1040
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v4, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v13, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1042
    new-instance v8, Landroid/view/View;

    iget-object v15, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v8, v15}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1043
    new-instance v15, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v15}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1044
    iget v3, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->accent:I

    invoke-virtual {v15, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1045
    invoke-direct {v1, v10}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v15, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1046
    invoke-virtual {v8, v15}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1047
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x41b00000    # 22.0f

    invoke-direct {v1, v10}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v10

    const/high16 v15, 0x40200000    # 2.5f

    invoke-direct {v1, v15}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v15

    invoke-direct {v3, v10, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1048
    invoke-direct {v1, v11}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v10

    iput v10, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1049
    invoke-virtual {v6, v8, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1050
    new-instance v3, Lcom/termux/app/ux/UxWebDebug$Panel$6;

    invoke-direct {v3, v1, v0}, Lcom/termux/app/ux/UxWebDebug$Panel$6;-><init>(Lcom/termux/app/ux/UxWebDebug$Panel;I)V

    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1055
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v3, v2, v12, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1057
    iget-object v10, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->tabsRow:Landroid/widget/LinearLayout;

    invoke-virtual {v10, v6, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1058
    iget-object v3, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->tabViews:[Landroid/widget/TextView;

    aput-object v13, v3, v0

    .line 1059
    iget-object v3, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->tabBars:[Landroid/view/View;

    aput-object v8, v3, v0

    .line 1027
    add-int/lit8 v0, v0, 0x1

    const/high16 v3, 0x40a00000    # 5.0f

    const/high16 v8, 0x41000000    # 8.0f

    goto/16 :goto_2

    .line 1061
    :cond_1
    iget-object v0, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->card:Landroid/widget/LinearLayout;

    iget-object v3, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->tabsRow:Landroid/widget/LinearLayout;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v4, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1065
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v3, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v0, v3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1066
    new-instance v3, Landroid/widget/FrameLayout;

    iget-object v6, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v3, v6}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->tabContent:Landroid/widget/FrameLayout;

    .line 1067
    iget-object v3, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->tabContent:Landroid/widget/FrameLayout;

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v6, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1069
    iget-object v3, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->card:Landroid/widget/LinearLayout;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v6, v4, v2, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1072
    iget-object v0, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->tabPages:[Landroid/view/View;

    invoke-direct {v1}, Lcom/termux/app/ux/UxWebDebug$Panel;->buildElementsTab()Landroid/view/View;

    move-result-object v3

    aput-object v3, v0, v2

    .line 1073
    iget-object v0, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->tabPages:[Landroid/view/View;

    invoke-direct {v1}, Lcom/termux/app/ux/UxWebDebug$Panel;->buildConsoleTab()Landroid/view/View;

    move-result-object v3

    aput-object v3, v0, v9

    .line 1074
    iget-object v0, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->tabPages:[Landroid/view/View;

    invoke-direct {v1}, Lcom/termux/app/ux/UxWebDebug$Panel;->buildSourcesTab()Landroid/view/View;

    move-result-object v3

    aput-object v3, v0, v5

    .line 1075
    iget-object v0, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->tabPages:[Landroid/view/View;

    const/4 v3, 0x3

    invoke-direct {v1}, Lcom/termux/app/ux/UxWebDebug$Panel;->buildNetworkTab()Landroid/view/View;

    move-result-object v6

    aput-object v6, v0, v3

    .line 1076
    iget-object v0, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->tabPages:[Landroid/view/View;

    const/4 v3, 0x4

    invoke-direct {v1}, Lcom/termux/app/ux/UxWebDebug$Panel;->buildApplicationTab()Landroid/view/View;

    move-result-object v6

    aput-object v6, v0, v3

    .line 1077
    move v0, v2

    :goto_3
    iget-object v3, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->tabPages:[Landroid/view/View;

    array-length v3, v3

    const/16 v6, 0x8

    if-ge v0, v3, :cond_2

    .line 1078
    iget-object v3, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->tabPages:[Landroid/view/View;

    aget-object v3, v3, v0

    invoke-virtual {v3, v6}, Landroid/view/View;->setVisibility(I)V

    .line 1079
    iget-object v3, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->tabContent:Landroid/widget/FrameLayout;

    iget-object v6, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->tabPages:[Landroid/view/View;

    aget-object v6, v6, v0

    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v8, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v6, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1077
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 1084
    :cond_2
    new-instance v0, Landroid/widget/TextView;

    iget-object v3, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v0, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1085
    const-string v3, "\u25e2"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1086
    const/high16 v3, 0x41300000    # 11.0f

    invoke-virtual {v0, v5, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1087
    iget v8, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->textDim:I

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1088
    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 1089
    const/high16 v8, 0x40c00000    # 6.0f

    invoke-direct {v1, v8}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v8

    const/high16 v12, 0x40000000    # 2.0f

    invoke-direct {v1, v12}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v13

    invoke-direct {v1, v11}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v11

    invoke-direct {v1, v12}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v15

    invoke-virtual {v0, v8, v13, v11, v15}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1090
    const-string v8, "\u8c03\u6574\u7a97\u53e3\u5927\u5c0f"

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 1091
    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v11, 0x41f00000    # 30.0f

    invoke-direct {v1, v11}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v11

    const/high16 v12, 0x41c00000    # 24.0f

    invoke-direct {v1, v12}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v12

    invoke-direct {v8, v11, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 1092
    const v11, 0x800055

    iput v11, v8, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 1093
    const/high16 v12, 0x40000000    # 2.0f

    invoke-direct {v1, v12}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v11

    iput v11, v8, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 1094
    invoke-direct {v1, v12}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v11

    iput v11, v8, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 1095
    new-instance v11, Lcom/termux/app/ux/UxWebDebug$Panel$7;

    invoke-direct {v11, v1}, Lcom/termux/app/ux/UxWebDebug$Panel$7;-><init>(Lcom/termux/app/ux/UxWebDebug$Panel;)V

    invoke-virtual {v0, v11}, Landroid/widget/TextView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 1127
    iget-object v11, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->wrapper:Landroid/widget/FrameLayout;

    invoke-virtual {v11, v0, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1130
    new-instance v0, Landroid/widget/TextView;

    iget-object v8, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v0, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->bubble:Landroid/widget/TextView;

    .line 1131
    iget-object v0, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->bubble:Landroid/widget/TextView;

    const-string v8, "\u8c03\u8bd5"

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1132
    iget-object v0, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->bubble:Landroid/widget/TextView;

    invoke-virtual {v0, v5, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1133
    iget-object v0, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->bubble:Landroid/widget/TextView;

    invoke-static {v14, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1134
    iget-object v0, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->bubble:Landroid/widget/TextView;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1135
    iget-object v0, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->bubble:Landroid/widget/TextView;

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 1136
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1137
    invoke-virtual {v0, v9}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 1138
    iget v3, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->accent:I

    invoke-virtual {v0, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1139
    invoke-direct {v1, v10}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v3

    invoke-static {v9, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    iget v4, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->stroke:I

    invoke-virtual {v0, v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1140
    iget-object v3, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->bubble:Landroid/widget/TextView;

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1141
    iget-object v0, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->bubble:Landroid/widget/TextView;

    const-string v3, "\u6062\u590d\u7f51\u9875\u8c03\u8bd5\u7a97\u53e3"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 1142
    iget-object v0, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->bubble:Landroid/widget/TextView;

    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setClickable(Z)V

    .line 1143
    iget-object v0, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->bubble:Landroid/widget/TextView;

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1145
    :try_start_1
    iget-object v0, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->bubble:Landroid/widget/TextView;

    const/high16 v15, 0x41400000    # 12.0f

    invoke-direct {v1, v15}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setElevation(F)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1147
    goto :goto_4

    .line 1146
    :catchall_1
    move-exception v0

    .line 1148
    :goto_4
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v3, 0x42380000    # 46.0f

    invoke-direct {v1, v3}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v4

    invoke-direct {v1, v3}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v3

    invoke-direct {v0, v4, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    iput-object v0, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->bubbleLp:Landroid/widget/FrameLayout$LayoutParams;

    .line 1149
    iget-object v0, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->bubbleLp:Landroid/widget/FrameLayout$LayoutParams;

    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 1150
    iget-object v0, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->bubbleLp:Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v2, 0x43480000    # 200.0f

    invoke-direct {v1, v2}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v2

    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 1151
    iget-object v0, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->wrapper:Landroid/widget/FrameLayout;

    iget-object v2, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->bubble:Landroid/widget/TextView;

    iget-object v3, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->bubbleLp:Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {v0, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1152
    return-void
.end method

.method private buildApplicationTab()Landroid/view/View;
    .locals 6

    .line 2403
    new-instance v0, Landroid/widget/ScrollView;

    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 2404
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->appBox:Landroid/widget/LinearLayout;

    .line 2405
    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->appBox:Landroid/widget/LinearLayout;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2406
    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->appBox:Landroid/widget/LinearLayout;

    const/high16 v2, 0x41200000    # 10.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v3

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v4

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v2

    const/high16 v5, 0x41400000    # 12.0f

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v5

    invoke-virtual {v1, v3, v4, v2, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2407
    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->appBox:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2409
    return-object v0
.end method

.method private buildConsoleTab()Landroid/view/View;
    .locals 15

    .line 1339
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1340
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1342
    new-instance v2, Landroid/widget/ScrollView;

    iget-object v3, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->consoleScroll:Landroid/widget/ScrollView;

    .line 1343
    iget-object v2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->consoleScroll:Landroid/widget/ScrollView;

    invoke-virtual {v2, v1}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 1344
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->consoleBox:Landroid/widget/LinearLayout;

    .line 1345
    iget-object v2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->consoleBox:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1346
    iget-object v2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->consoleBox:Landroid/widget/LinearLayout;

    const/high16 v3, 0x41200000    # 10.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v4

    const/high16 v5, 0x41000000    # 8.0f

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v6

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v7

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v8

    invoke-virtual {v2, v4, v6, v7, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1347
    iget-object v2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->consoleScroll:Landroid/widget/ScrollView;

    iget-object v4, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->consoleBox:Landroid/widget/LinearLayout;

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v7, -0x1

    const/4 v8, -0x2

    invoke-direct {v6, v7, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v6}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1349
    iget-object v2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->consoleScroll:Landroid/widget/ScrollView;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, 0x0

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v4, v7, v6, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1352
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v2, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1353
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1354
    const/16 v4, 0x10

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1355
    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v10

    const/high16 v11, 0x40000000    # 2.0f

    invoke-direct {p0, v11}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v11

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v12

    const/high16 v13, 0x40800000    # 4.0f

    invoke-direct {p0, v13}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v14

    invoke-virtual {v2, v10, v11, v12, v14}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1356
    new-instance v10, Lcom/termux/app/ux/UxWebDebug$Panel$11;

    invoke-direct {v10, p0}, Lcom/termux/app/ux/UxWebDebug$Panel$11;-><init>(Lcom/termux/app/ux/UxWebDebug$Panel;)V

    const-string v11, "\u6e05\u7a7a"

    invoke-direct {p0, v11, v10}, Lcom/termux/app/ux/UxWebDebug$Panel;->chip(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v10

    .line 1361
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1363
    const/high16 v12, 0x40c00000    # 6.0f

    invoke-direct {p0, v12}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v14

    iput v14, v11, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1364
    invoke-virtual {v2, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1365
    new-instance v10, Lcom/termux/app/ux/UxWebDebug$Panel$12;

    invoke-direct {v10, p0}, Lcom/termux/app/ux/UxWebDebug$Panel$12;-><init>(Lcom/termux/app/ux/UxWebDebug$Panel;)V

    const-string v11, "\u590d\u5236\u5168\u90e8"

    invoke-direct {p0, v11, v10}, Lcom/termux/app/ux/UxWebDebug$Panel;->chip(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v10

    .line 1370
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1372
    invoke-direct {p0, v12}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v12

    iput v12, v11, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1373
    invoke-virtual {v2, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1374
    new-instance v10, Lcom/termux/app/ux/UxWebDebug$Panel$13;

    invoke-direct {v10, p0}, Lcom/termux/app/ux/UxWebDebug$Panel$13;-><init>(Lcom/termux/app/ux/UxWebDebug$Panel;)V

    const-string v11, "\u56de\u5230\u5e95\u90e8"

    invoke-direct {p0, v11, v10}, Lcom/termux/app/ux/UxWebDebug$Panel;->chip(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v10

    .line 1379
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1381
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1384
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v10, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v2, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1385
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1386
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1387
    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v4

    invoke-direct {p0, v13}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v10

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v11

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v12

    invoke-virtual {v2, v4, v10, v11, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1389
    new-instance v4, Landroid/widget/EditText;

    iget-object v10, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v4, v10}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->consoleInput:Landroid/widget/EditText;

    .line 1390
    iget-object v4, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->consoleInput:Landroid/widget/EditText;

    invoke-virtual {v4, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 1391
    iget-object v4, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->consoleInput:Landroid/widget/EditText;

    const-string v10, "\u8f93\u5165 JavaScript\uff0c\u56de\u8f66\u6267\u884c"

    invoke-virtual {v4, v10}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 1392
    iget-object v4, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->consoleInput:Landroid/widget/EditText;

    iget v10, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->textDim:I

    invoke-virtual {v4, v10}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 1393
    iget-object v4, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->consoleInput:Landroid/widget/EditText;

    iget v10, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->textMain:I

    invoke-virtual {v4, v10}, Landroid/widget/EditText;->setTextColor(I)V

    .line 1394
    iget-object v4, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->consoleInput:Landroid/widget/EditText;

    const/4 v10, 0x2

    const/high16 v11, 0x41400000    # 12.0f

    invoke-virtual {v4, v10, v11}, Landroid/widget/EditText;->setTextSize(IF)V

    .line 1395
    iget-object v4, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->consoleInput:Landroid/widget/EditText;

    sget-object v12, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v4, v12}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1396
    iget-object v4, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->consoleInput:Landroid/widget/EditText;

    const v12, 0x80001

    invoke-virtual {v4, v12}, Landroid/widget/EditText;->setInputType(I)V

    .line 1398
    iget-object v4, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->consoleInput:Landroid/widget/EditText;

    invoke-virtual {v4, v10}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 1399
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1400
    iget v12, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->barBg:I

    invoke-virtual {v4, v12}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1401
    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v12

    int-to-float v12, v12

    invoke-virtual {v4, v12}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1402
    invoke-direct {p0, v9}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v12

    invoke-static {v1, v12}, Ljava/lang/Math;->max(II)I

    move-result v12

    iget v13, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->stroke:I

    invoke-virtual {v4, v12, v13}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1403
    iget-object v12, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->consoleInput:Landroid/widget/EditText;

    invoke-virtual {v12, v4}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1404
    iget-object v4, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->consoleInput:Landroid/widget/EditText;

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v12

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v13

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v3

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v14

    invoke-virtual {v4, v12, v13, v3, v14}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 1405
    iget-object v3, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->consoleInput:Landroid/widget/EditText;

    new-instance v4, Lcom/termux/app/ux/UxWebDebug$Panel$14;

    invoke-direct {v4, p0}, Lcom/termux/app/ux/UxWebDebug$Panel$14;-><init>(Lcom/termux/app/ux/UxWebDebug$Panel;)V

    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 1415
    iget-object v3, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->consoleInput:Landroid/widget/EditText;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v6, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1418
    new-instance v3, Landroid/widget/TextView;

    iget-object v4, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v3, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1419
    const-string v4, "\u6267\u884c"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1420
    invoke-virtual {v3, v10, v11}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1421
    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1422
    const-string v4, "sans-serif-medium"

    invoke-static {v4, v6}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1423
    const/16 v4, 0x11

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 1424
    const/high16 v4, 0x41600000    # 14.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v6

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v9

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v4

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v10

    invoke-virtual {v3, v6, v9, v4, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1425
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1426
    iget v6, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->accent:I

    invoke-virtual {v4, v6}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1427
    const v6, 0x4479c000    # 999.0f

    invoke-direct {p0, v6}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {v4, v6}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1428
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1429
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 1430
    new-instance v1, Lcom/termux/app/ux/UxWebDebug$Panel$15;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxWebDebug$Panel$15;-><init>(Lcom/termux/app/ux/UxWebDebug$Panel;)V

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1435
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1437
    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v4

    iput v4, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1438
    invoke-virtual {v2, v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1440
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1442
    return-object v0
.end method

.method private buildElementsTab()Landroid/view/View;
    .locals 16

    .line 1540
    move-object/from16 v0, p0

    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1541
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1543
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1544
    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1545
    const/16 v5, 0x10

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1546
    const/high16 v5, 0x41200000    # 10.0f

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v6

    const/high16 v7, 0x40c00000    # 6.0f

    invoke-direct {v0, v7}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v8

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v9

    const/high16 v10, 0x40800000    # 4.0f

    invoke-direct {v0, v10}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v11

    invoke-virtual {v3, v6, v8, v9, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1547
    new-instance v6, Lcom/termux/app/ux/UxWebDebug$Panel$17;

    invoke-direct {v6, v0}, Lcom/termux/app/ux/UxWebDebug$Panel$17;-><init>(Lcom/termux/app/ux/UxWebDebug$Panel;)V

    const-string v8, "\u5237\u65b0 DOM"

    invoke-direct {v0, v8, v6}, Lcom/termux/app/ux/UxWebDebug$Panel;->chip(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1553
    new-instance v6, Landroid/widget/TextView;

    iget-object v8, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v6, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v6, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->domInfo:Landroid/widget/TextView;

    .line 1554
    iget-object v6, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->domInfo:Landroid/widget/TextView;

    const/4 v8, 0x2

    const/high16 v9, 0x41280000    # 10.5f

    invoke-virtual {v6, v8, v9}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1555
    iget-object v6, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->domInfo:Landroid/widget/TextView;

    iget v11, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->textDim:I

    invoke-virtual {v6, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1556
    iget-object v6, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->domInfo:Landroid/widget/TextView;

    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1557
    iget-object v6, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->domInfo:Landroid/widget/TextView;

    sget-object v11, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v6, v11}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1558
    iget-object v6, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->domInfo:Landroid/widget/TextView;

    const/high16 v11, 0x41000000    # 8.0f

    invoke-direct {v0, v11}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v11

    invoke-virtual {v6, v11, v4, v4, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1559
    iget-object v6, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->domInfo:Landroid/widget/TextView;

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-direct {v11, v4, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v6, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1561
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x1

    invoke-direct {v6, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1564
    new-instance v3, Landroid/widget/ScrollView;

    iget-object v6, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v3, v6}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->treeScroll:Landroid/widget/ScrollView;

    .line 1565
    new-instance v3, Landroid/widget/TextView;

    iget-object v6, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v3, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->treeText:Landroid/widget/TextView;

    .line 1566
    iget-object v3, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->treeText:Landroid/widget/TextView;

    const/high16 v6, 0x41300000    # 11.0f

    invoke-virtual {v3, v8, v6}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1567
    iget-object v3, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->treeText:Landroid/widget/TextView;

    sget-object v6, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1568
    iget-object v3, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->treeText:Landroid/widget/TextView;

    iget v6, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->textMain:I

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1569
    iget-object v3, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->treeText:Landroid/widget/TextView;

    invoke-direct {v0, v13}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v6

    int-to-float v6, v6

    const v14, 0x3f8f5c29    # 1.12f

    invoke-virtual {v3, v6, v14}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 1570
    iget-object v3, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->treeText:Landroid/widget/TextView;

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v6

    invoke-direct {v0, v10}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v10

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v15

    invoke-direct {v0, v7}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v14

    invoke-virtual {v3, v6, v10, v15, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1571
    iget-object v3, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->treeText:Landroid/widget/TextView;

    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    .line 1572
    iget-object v3, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->treeText:Landroid/widget/TextView;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setHighlightColor(I)V

    .line 1573
    iget-object v3, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->treeScroll:Landroid/widget/ScrollView;

    iget-object v6, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->treeText:Landroid/widget/TextView;

    new-instance v10, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v10, v11, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v6, v10}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1575
    iget-object v3, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->treeScroll:Landroid/widget/ScrollView;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const v10, 0x3f147ae1    # 0.58f

    invoke-direct {v6, v11, v4, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1578
    new-instance v3, Landroid/view/View;

    iget-object v6, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v3, v6}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1579
    iget v6, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->stroke:I

    invoke-virtual {v3, v6}, Landroid/view/View;->setBackgroundColor(I)V

    .line 1580
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    .line 1581
    invoke-direct {v0, v13}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v10

    invoke-static {v2, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    invoke-direct {v6, v11, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1580
    invoke-virtual {v1, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1583
    new-instance v3, Landroid/widget/TextView;

    iget-object v6, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v3, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->stylesTitle:Landroid/widget/TextView;

    .line 1584
    iget-object v3, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->stylesTitle:Landroid/widget/TextView;

    const-string v6, "\u6837\u5f0f"

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1585
    iget-object v3, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->stylesTitle:Landroid/widget/TextView;

    const/high16 v6, 0x41380000    # 11.5f

    invoke-virtual {v3, v8, v6}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1586
    iget-object v3, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->stylesTitle:Landroid/widget/TextView;

    const-string v6, "sans-serif-medium"

    invoke-static {v6, v4}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1587
    iget-object v3, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->stylesTitle:Landroid/widget/TextView;

    iget v6, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->textMain:I

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1588
    iget-object v3, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->stylesTitle:Landroid/widget/TextView;

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1589
    iget-object v2, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->stylesTitle:Landroid/widget/TextView;

    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1590
    iget-object v2, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->stylesTitle:Landroid/widget/TextView;

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v3

    invoke-direct {v0, v7}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v6

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v7

    const/high16 v10, 0x40000000    # 2.0f

    invoke-direct {v0, v10}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v14

    invoke-virtual {v2, v3, v6, v7, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1591
    iget-object v2, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->stylesTitle:Landroid/widget/TextView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1594
    new-instance v2, Landroid/widget/ScrollView;

    iget-object v3, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->stylesScroll:Landroid/widget/ScrollView;

    .line 1595
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->stylesText:Landroid/widget/TextView;

    .line 1596
    iget-object v2, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->stylesText:Landroid/widget/TextView;

    invoke-virtual {v2, v8, v9}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1597
    iget-object v2, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->stylesText:Landroid/widget/TextView;

    sget-object v3, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1598
    iget-object v2, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->stylesText:Landroid/widget/TextView;

    iget v3, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->textMain:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1599
    iget-object v2, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->stylesText:Landroid/widget/TextView;

    invoke-direct {v0, v13}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v3

    int-to-float v3, v3

    const v6, 0x3f8f5c29    # 1.12f

    invoke-virtual {v2, v3, v6}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 1600
    iget-object v2, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->stylesText:Landroid/widget/TextView;

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v3

    invoke-direct {v0, v10}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v6

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v7

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v5

    invoke-virtual {v2, v3, v6, v7, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1601
    iget-object v2, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->stylesScroll:Landroid/widget/ScrollView;

    iget-object v3, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->stylesText:Landroid/widget/TextView;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v11, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v5}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1603
    iget-object v2, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->stylesScroll:Landroid/widget/ScrollView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const v5, 0x3ed70a3d    # 0.42f

    invoke-direct {v3, v11, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1606
    return-object v1
.end method

.method private buildNetworkTab()Landroid/view/View;
    .locals 14

    .line 1940
    new-instance v6, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v6, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1941
    const/4 v7, 0x1

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1943
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1944
    const/4 v8, 0x0

    invoke-virtual {v1, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1945
    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1946
    const/high16 v2, 0x41200000    # 10.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v3

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v4

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v5

    const/high16 v9, 0x40800000    # 4.0f

    invoke-direct {p0, v9}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v9

    invoke-virtual {v1, v3, v4, v5, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1947
    new-instance v3, Lcom/termux/app/ux/UxWebDebug$Panel$22;

    invoke-direct {v3, p0}, Lcom/termux/app/ux/UxWebDebug$Panel$22;-><init>(Lcom/termux/app/ux/UxWebDebug$Panel;)V

    const-string v4, "\u5237\u65b0"

    invoke-direct {p0, v4, v3}, Lcom/termux/app/ux/UxWebDebug$Panel;->chip(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1952
    new-instance v3, Landroid/widget/TextView;

    iget-object v4, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v3, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->netSummary:Landroid/widget/TextView;

    .line 1953
    iget-object v3, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->netSummary:Landroid/widget/TextView;

    const/4 v4, 0x2

    const/high16 v5, 0x41280000    # 10.5f

    invoke-virtual {v3, v4, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1954
    iget-object v3, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->netSummary:Landroid/widget/TextView;

    iget v4, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->textDim:I

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1955
    iget-object v3, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->netSummary:Landroid/widget/TextView;

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1956
    iget-object v3, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->netSummary:Landroid/widget/TextView;

    const/high16 v9, 0x41000000    # 8.0f

    invoke-direct {p0, v9}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v4

    invoke-virtual {v3, v4, v8, v8, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1957
    iget-object v3, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->netSummary:Landroid/widget/TextView;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x2

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v4, v8, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1959
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x1

    invoke-direct {v3, v12, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1963
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v1, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1964
    invoke-virtual {v1, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1965
    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v3

    const/high16 v13, 0x40000000    # 2.0f

    invoke-direct {p0, v13}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v4

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v2

    const/high16 v5, 0x40400000    # 3.0f

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v5

    invoke-virtual {v1, v3, v4, v2, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1966
    iget v4, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->textDim:I

    const v5, 0x800003

    const-string v2, "\u540d\u79f0"

    const/4 v3, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/termux/app/ux/UxWebDebug$Panel;->addNetCell(Landroid/widget/LinearLayout;Ljava/lang/String;III)V

    .line 1967
    const/high16 v2, 0x42100000    # 36.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v3

    iget v4, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->textDim:I

    const/16 v5, 0x11

    const-string v2, "\u72b6\u6001"

    invoke-direct/range {v0 .. v5}, Lcom/termux/app/ux/UxWebDebug$Panel;->addNetCell(Landroid/widget/LinearLayout;Ljava/lang/String;III)V

    .line 1968
    const/high16 v2, 0x42380000    # 46.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v3

    iget v4, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->textDim:I

    const v5, 0x800003

    const-string v2, "\u7c7b\u578b"

    invoke-direct/range {v0 .. v5}, Lcom/termux/app/ux/UxWebDebug$Panel;->addNetCell(Landroid/widget/LinearLayout;Ljava/lang/String;III)V

    .line 1969
    const/high16 v2, 0x42700000    # 60.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v3

    iget v4, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->textDim:I

    const v5, 0x800005

    const-string v2, "\u5927\u5c0f"

    invoke-direct/range {v0 .. v5}, Lcom/termux/app/ux/UxWebDebug$Panel;->addNetCell(Landroid/widget/LinearLayout;Ljava/lang/String;III)V

    .line 1970
    const/high16 v2, 0x42500000    # 52.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v3

    iget v4, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->textDim:I

    const-string v2, "\u8017\u65f6"

    invoke-direct/range {v0 .. v5}, Lcom/termux/app/ux/UxWebDebug$Panel;->addNetCell(Landroid/widget/LinearLayout;Ljava/lang/String;III)V

    .line 1971
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v12, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1974
    new-instance v1, Landroid/view/View;

    iget-object v2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1975
    iget v2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->stroke:I

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 1976
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    .line 1977
    invoke-direct {p0, v11}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v3

    invoke-static {v7, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-direct {v2, v12, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1976
    invoke-virtual {v6, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1979
    new-instance v1, Landroid/widget/ScrollView;

    iget-object v2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 1980
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->netBox:Landroid/widget/LinearLayout;

    .line 1981
    iget-object v2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->netBox:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1982
    iget-object v2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->netBox:Landroid/widget/LinearLayout;

    const/4 v3, 0x0

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v4

    invoke-direct {p0, v13}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v5

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v3

    invoke-direct {p0, v9}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v7

    invoke-virtual {v2, v4, v5, v3, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1983
    iget-object v2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->netBox:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v12, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1985
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v12, v8, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1987
    return-object v6
.end method

.method private buildSourcesTab()Landroid/view/View;
    .locals 13

    .line 2209
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 2211
    new-instance v1, Landroid/widget/ScrollView;

    iget-object v2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->srcListScroll:Landroid/widget/ScrollView;

    .line 2212
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->srcBox:Landroid/widget/LinearLayout;

    .line 2213
    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->srcBox:Landroid/widget/LinearLayout;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2214
    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->srcBox:Landroid/widget/LinearLayout;

    const/high16 v3, 0x41000000    # 8.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v4

    const/high16 v5, 0x40c00000    # 6.0f

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v6

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v7

    const/high16 v8, 0x41200000    # 10.0f

    invoke-direct {p0, v8}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v9

    invoke-virtual {v1, v4, v6, v7, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2215
    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->srcListScroll:Landroid/widget/ScrollView;

    iget-object v4, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->srcBox:Landroid/widget/LinearLayout;

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v7, -0x1

    const/4 v9, -0x2

    invoke-direct {v6, v7, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v4, v6}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2217
    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->srcListScroll:Landroid/widget/ScrollView;

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v4, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2220
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v1, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->srcViewer:Landroid/widget/LinearLayout;

    .line 2221
    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->srcViewer:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2222
    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->srcViewer:Landroid/widget/LinearLayout;

    sget v4, Lcom/termux/app/ux/UxTokens;->SURFACE:I

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 2223
    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->srcViewer:Landroid/widget/LinearLayout;

    const/16 v4, 0x8

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 2225
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v1, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2226
    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2227
    const/16 v6, 0x10

    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2228
    invoke-direct {p0, v8}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v6

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v5

    invoke-direct {p0, v8}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v10

    const/high16 v11, 0x40800000    # 4.0f

    invoke-direct {p0, v11}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v12

    invoke-virtual {v1, v6, v5, v10, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2229
    new-instance v5, Lcom/termux/app/ux/UxWebDebug$Panel$26;

    invoke-direct {v5, p0}, Lcom/termux/app/ux/UxWebDebug$Panel$26;-><init>(Lcom/termux/app/ux/UxWebDebug$Panel;)V

    const-string v6, "\u2190 \u8fd4\u56de\u5217\u8868"

    invoke-direct {p0, v6, v5}, Lcom/termux/app/ux/UxWebDebug$Panel;->chip(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2235
    new-instance v5, Landroid/widget/TextView;

    iget-object v6, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v5, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v5, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->srcViewerTitle:Landroid/widget/TextView;

    .line 2236
    iget-object v5, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->srcViewerTitle:Landroid/widget/TextView;

    const/high16 v6, 0x41280000    # 10.5f

    const/4 v10, 0x2

    invoke-virtual {v5, v10, v6}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 2237
    iget-object v5, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->srcViewerTitle:Landroid/widget/TextView;

    iget v6, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->textDim:I

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2238
    iget-object v5, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->srcViewerTitle:Landroid/widget/TextView;

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 2239
    iget-object v2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->srcViewerTitle:Landroid/widget/TextView;

    sget-object v5, Landroid/text/TextUtils$TruncateAt;->START:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 2240
    iget-object v2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->srcViewerTitle:Landroid/widget/TextView;

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v5

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v3

    invoke-virtual {v2, v5, v4, v3, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2241
    iget-object v2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->srcViewerTitle:Landroid/widget/TextView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v3, v4, v9, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2243
    new-instance v2, Lcom/termux/app/ux/UxWebDebug$Panel$27;

    invoke-direct {v2, p0}, Lcom/termux/app/ux/UxWebDebug$Panel$27;-><init>(Lcom/termux/app/ux/UxWebDebug$Panel;)V

    const-string v3, "\u590d\u5236"

    invoke-direct {p0, v3, v2}, Lcom/termux/app/ux/UxWebDebug$Panel;->chip(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2248
    iget-object v2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->srcViewer:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v7, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2251
    new-instance v1, Landroid/widget/ScrollView;

    iget-object v2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 2252
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->srcViewerText:Landroid/widget/TextView;

    .line 2253
    iget-object v2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->srcViewerText:Landroid/widget/TextView;

    invoke-virtual {v2, v10, v8}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 2254
    iget-object v2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->srcViewerText:Landroid/widget/TextView;

    sget-object v3, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 2255
    iget-object v2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->srcViewerText:Landroid/widget/TextView;

    iget v3, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->textMain:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2256
    iget-object v2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->srcViewerText:Landroid/widget/TextView;

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v3

    int-to-float v3, v3

    const v6, 0x3f8ccccd    # 1.1f

    invoke-virtual {v2, v3, v6}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 2257
    iget-object v2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->srcViewerText:Landroid/widget/TextView;

    invoke-direct {p0, v8}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v3

    invoke-direct {p0, v11}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v6

    invoke-direct {p0, v8}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v10

    invoke-direct {p0, v8}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v8

    invoke-virtual {v2, v3, v6, v10, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2258
    iget-object v2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->srcViewerText:Landroid/widget/TextView;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v7, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2260
    iget-object v2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->srcViewer:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v7, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2263
    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->srcViewer:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2265
    return-object v0
.end method

.method private chip(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;
    .locals 4

    .line 814
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 815
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 816
    const/4 p1, 0x2

    const/high16 v1, 0x41380000    # 11.5f

    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 817
    iget p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->textMain:I

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 818
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 819
    const/high16 p1, 0x41200000    # 10.0f

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v1

    const/high16 v2, 0x40a00000    # 5.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v3

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result p1

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v2

    invoke-virtual {v0, v1, v3, p1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 820
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 821
    iget v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->barBg:I

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 822
    const v1, 0x4479c000    # 999.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 823
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v1

    const/4 v2, 0x1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iget v3, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->stroke:I

    invoke-virtual {p1, v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 824
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 825
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setClickable(Z)V

    .line 826
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 827
    return-object v0
.end method

.method private clearConsole()V
    .locals 3

    .line 1495
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->consoleBox:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1496
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-static {v0}, Lcom/termux/app/ux/UxWebDebug;->access$2000(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 1497
    new-instance v0, Lcom/termux/app/ux/UxWebDebug$Entry;

    const-string v1, "system"

    const-string v2, "\u5df2\u6e05\u7a7a"

    invoke-direct {v0, v1, v2}, Lcom/termux/app/ux/UxWebDebug$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxWebDebug$Panel;->addConsoleLine(Lcom/termux/app/ux/UxWebDebug$Entry;)V

    .line 1498
    return-void
.end method

.method private copyConsole()V
    .locals 4

    .line 1501
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1502
    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->consoleBox:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 1503
    iget-object v2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->consoleBox:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 1504
    instance-of v3, v2, Landroid/widget/TextView;

    if-eqz v3, :cond_1

    .line 1505
    check-cast v2, Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    .line 1506
    if-eqz v2, :cond_1

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-lez v3, :cond_1

    .line 1507
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_0

    .line 1508
    const/16 v3, 0xa

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1510
    :cond_0
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 1502
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1514
    :cond_2
    const-string v1, "\u63a7\u5236\u53f0\u65e5\u5fd7"

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v1, v0}, Lcom/termux/app/ux/UxWebDebug$Panel;->copyText(Ljava/lang/String;Ljava/lang/String;)V

    .line 1515
    return-void
.end method

.method private copyText(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 2564
    const/4 v0, 0x0

    if-eqz p2, :cond_2

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 2569
    :cond_0
    :try_start_0
    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    const-string v2, "clipboard"

    .line 2570
    invoke-virtual {v1, v2}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/ClipboardManager;

    .line 2571
    if-eqz v1, :cond_1

    .line 2572
    invoke-static {p1, p2}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p2

    invoke-virtual {v1, p2}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 2573
    iget-object p2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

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

    .line 2576
    :cond_1
    goto :goto_0

    .line 2575
    :catchall_0
    move-exception p1

    .line 2577
    :goto_0
    return-void

    .line 2565
    :cond_2
    :goto_1
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    const-string p2, "\u6ca1\u6709\u53ef\u590d\u5236\u7684\u5185\u5bb9"

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 2566
    return-void
.end method

.method private dp(F)I
    .locals 1

    .line 781
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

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

.method private ensureDom()V
    .locals 2

    .line 1610
    iget-boolean v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->domLoading:Z

    if-eqz v0, :cond_0

    .line 1611
    return-void

    .line 1613
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->domNodes:Lorg/json/JSONArray;

    if-eqz v0, :cond_1

    .line 1614
    invoke-direct {p0}, Lcom/termux/app/ux/UxWebDebug$Panel;->renderDomTree()V

    .line 1615
    return-void

    .line 1617
    :cond_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->domLoading:Z

    .line 1618
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->domInfo:Landroid/widget/TextView;

    if-eqz v0, :cond_2

    .line 1619
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->domInfo:Landroid/widget/TextView;

    const-string v1, "\u52a0\u8f7d DOM \u4e2d\u2026"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1621
    :cond_2
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->session:Lorg/mozilla/geckoview/GeckoSession;

    new-instance v1, Lcom/termux/app/ux/UxWebDebug$Panel$18;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxWebDebug$Panel$18;-><init>(Lcom/termux/app/ux/UxWebDebug$Panel;)V

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxWebDebug;->requestDom(Lorg/mozilla/geckoview/GeckoSession;Lcom/termux/app/ux/UxWebDebug$Reply;)Z

    move-result v0

    .line 1651
    if-nez v0, :cond_3

    .line 1652
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->domLoading:Z

    .line 1653
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->domInfo:Landroid/widget/TextView;

    if-eqz v0, :cond_3

    .line 1654
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->domInfo:Landroid/widget/TextView;

    const-string v1, "\u8c03\u8bd5\u901a\u9053\u672a\u8fde\u63a5\uff0c\u7a0d\u540e\u70b9\u300c\u5237\u65b0 DOM\u300d\u91cd\u8bd5"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1657
    :cond_3
    return-void
.end method

.method private inspectSelected()V
    .locals 3

    .line 1773
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->stylesText:Landroid/widget/TextView;

    if-nez v0, :cond_0

    .line 1774
    return-void

    .line 1776
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->selectedPath:Ljava/lang/String;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-static {v0}, Lcom/termux/app/ux/UxWebDebug;->isConnected(Lorg/mozilla/geckoview/GeckoSession;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 1780
    :cond_1
    iget-boolean v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->stylesLoading:Z

    if-eqz v0, :cond_2

    .line 1781
    return-void

    .line 1783
    :cond_2
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->stylesLoading:Z

    .line 1784
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->selectedPath:Ljava/lang/String;

    iput-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->lastStylesFor:Ljava/lang/String;

    .line 1785
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->session:Lorg/mozilla/geckoview/GeckoSession;

    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->selectedPath:Ljava/lang/String;

    new-instance v2, Lcom/termux/app/ux/UxWebDebug$Panel$20;

    invoke-direct {v2, p0}, Lcom/termux/app/ux/UxWebDebug$Panel$20;-><init>(Lcom/termux/app/ux/UxWebDebug$Panel;)V

    invoke-static {v0, v1, v2}, Lcom/termux/app/ux/UxWebDebug;->requestStyles(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lcom/termux/app/ux/UxWebDebug$Reply;)Z

    move-result v0

    .line 1800
    if-nez v0, :cond_3

    .line 1801
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->stylesLoading:Z

    .line 1802
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->stylesText:Landroid/widget/TextView;

    const-string v1, "\u8c03\u8bd5\u901a\u9053\u672a\u8fde\u63a5"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1804
    :cond_3
    return-void

    .line 1777
    :cond_4
    :goto_0
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->stylesText:Landroid/widget/TextView;

    const-string v1, "\u9009\u62e9\u4e0a\u65b9\u5143\u7d20\u67e5\u770b\u6837\u5f0f"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1778
    return-void
.end method

.method private loadConsoleHistory()V
    .locals 3

    .line 1446
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-static {v0}, Lcom/termux/app/ux/UxWebDebug;->logsFor(Lorg/mozilla/geckoview/GeckoSession;)Ljava/util/List;

    move-result-object v0

    .line 1447
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1448
    new-instance v0, Lcom/termux/app/ux/UxWebDebug$Entry;

    const-string v1, "system"

    const-string v2, "\u9875\u9762 console \u8f93\u51fa\u4e0e\u8fd0\u884c\u65f6\u62a5\u9519\u4f1a\u663e\u793a\u5728\u8fd9\u91cc\uff1b\u4e0b\u65b9\u53ef\u8f93\u5165 JavaScript \u5728\u9875\u9762\u6267\u884c\u3002"

    invoke-direct {v0, v1, v2}, Lcom/termux/app/ux/UxWebDebug$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxWebDebug$Panel;->addConsoleLine(Lcom/termux/app/ux/UxWebDebug$Entry;)V

    goto :goto_1

    .line 1451
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/termux/app/ux/UxWebDebug$Entry;

    .line 1452
    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxWebDebug$Panel;->addConsoleLine(Lcom/termux/app/ux/UxWebDebug$Entry;)V

    .line 1453
    goto :goto_0

    .line 1455
    :cond_1
    :goto_1
    invoke-direct {p0}, Lcom/termux/app/ux/UxWebDebug$Panel;->scrollConsoleToBottom()V

    .line 1456
    return-void
.end method

.method private loadSources()V
    .locals 4

    .line 2269
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->srcBox:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    .line 2270
    return-void

    .line 2272
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->srcViewer:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 2273
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->srcListScroll:Landroid/widget/ScrollView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setVisibility(I)V

    .line 2274
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->srcBox:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 2275
    new-instance v0, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v0, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2276
    const-string v2, "\u52a0\u8f7d\u6e90\u6587\u4ef6\u5217\u8868\u2026"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2277
    const/4 v2, 0x2

    const/high16 v3, 0x41300000    # 11.0f

    invoke-virtual {v0, v2, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 2278
    iget v2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->textDim:I

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2279
    const/high16 v2, 0x40c00000    # 6.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v2

    const/high16 v3, 0x41200000    # 10.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v3

    invoke-virtual {v0, v2, v3, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2280
    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->srcBox:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2281
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->session:Lorg/mozilla/geckoview/GeckoSession;

    new-instance v1, Lcom/termux/app/ux/UxWebDebug$Panel$28;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxWebDebug$Panel$28;-><init>(Lcom/termux/app/ux/UxWebDebug$Panel;)V

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxWebDebug;->requestSources(Lorg/mozilla/geckoview/GeckoSession;Lcom/termux/app/ux/UxWebDebug$Reply;)Z

    move-result v0

    .line 2294
    if-nez v0, :cond_1

    .line 2295
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxWebDebug$Panel;->renderSources(Lorg/json/JSONArray;)V

    .line 2297
    :cond_1
    return-void
.end method

.method private loadStorage()V
    .locals 3

    .line 2413
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->appBox:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    .line 2414
    return-void

    .line 2416
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->appBox:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 2417
    const-string v0, "\u52a0\u8f7d\u4e2d\u2026"

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxWebDebug$Panel;->addAppSection(Ljava/lang/String;Ljava/lang/String;)V

    .line 2418
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->session:Lorg/mozilla/geckoview/GeckoSession;

    new-instance v2, Lcom/termux/app/ux/UxWebDebug$Panel$31;

    invoke-direct {v2, p0}, Lcom/termux/app/ux/UxWebDebug$Panel$31;-><init>(Lcom/termux/app/ux/UxWebDebug$Panel;)V

    invoke-static {v0, v2}, Lcom/termux/app/ux/UxWebDebug;->requestStorage(Lorg/mozilla/geckoview/GeckoSession;Lcom/termux/app/ux/UxWebDebug$Reply;)Z

    move-result v0

    .line 2431
    if-nez v0, :cond_1

    .line 2432
    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxWebDebug$Panel;->renderStorage(Lorg/json/JSONObject;)V

    .line 2434
    :cond_1
    return-void
.end method

.method private minimizeToEdge()V
    .locals 8

    .line 1158
    iget-boolean v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->minimized:Z

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->card:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->bubble:Landroid/widget/TextView;

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 1161
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->wrapper:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v0

    if-lez v0, :cond_1

    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->wrapper:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v0

    goto :goto_0

    .line 1162
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 1163
    :goto_0
    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->wrapper:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v1

    if-lez v1, :cond_2

    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->wrapper:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v1

    goto :goto_1

    .line 1164
    :cond_2
    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 1165
    :goto_1
    iget-object v2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->cardLp:Landroid/widget/FrameLayout$LayoutParams;

    iget v2, v2, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    iput v2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->savedLeft:I

    .line 1166
    iget-object v2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->cardLp:Landroid/widget/FrameLayout$LayoutParams;

    iget v2, v2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    iput v2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->savedTop:I

    .line 1167
    iget-object v2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->cardLp:Landroid/widget/FrameLayout$LayoutParams;

    iget v2, v2, Landroid/widget/FrameLayout$LayoutParams;->width:I

    iput v2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->savedW:I

    .line 1168
    iget-object v2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->cardLp:Landroid/widget/FrameLayout$LayoutParams;

    iget v2, v2, Landroid/widget/FrameLayout$LayoutParams;->height:I

    iput v2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->savedH:I

    .line 1169
    iget-object v2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->bubbleLp:Landroid/widget/FrameLayout$LayoutParams;

    iget v2, v2, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 1170
    const/high16 v3, 0x40800000    # 4.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v3

    sub-int/2addr v0, v2

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v4

    sub-int/2addr v0, v4

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 1171
    iget-object v3, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->cardLp:Landroid/widget/FrameLayout$LayoutParams;

    iget v3, v3, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    iget-object v4, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->cardLp:Landroid/widget/FrameLayout$LayoutParams;

    iget v4, v4, Landroid/widget/FrameLayout$LayoutParams;->height:I

    div-int/lit8 v4, v4, 0x2

    add-int/2addr v3, v4

    .line 1172
    const/high16 v4, 0x42700000    # 60.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v4

    const/high16 v5, 0x43160000    # 150.0f

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v5

    sub-int/2addr v1, v5

    div-int/lit8 v5, v2, 0x2

    sub-int/2addr v3, v5

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v4, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 1173
    iget-object v3, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->bubbleLp:Landroid/widget/FrameLayout$LayoutParams;

    iput v0, v3, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 1174
    iget-object v3, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->bubbleLp:Landroid/widget/FrameLayout$LayoutParams;

    iput v1, v3, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 1175
    iget-object v3, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->bubble:Landroid/widget/TextView;

    iget-object v4, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->bubbleLp:Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1176
    iget-object v3, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->bubble:Landroid/widget/TextView;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1177
    iget-object v3, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->bubble:Landroid/widget/TextView;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setAlpha(F)V

    .line 1178
    iget-object v3, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->bubble:Landroid/widget/TextView;

    const v5, 0x3ecccccd    # 0.4f

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setScaleX(F)V

    .line 1179
    iget-object v3, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->bubble:Landroid/widget/TextView;

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setScaleY(F)V

    .line 1180
    iget-object v3, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->bubble:Landroid/widget/TextView;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTranslationX(F)V

    .line 1181
    iget-object v3, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->bubble:Landroid/widget/TextView;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTranslationY(F)V

    .line 1183
    iget-object v3, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->cardLp:Landroid/widget/FrameLayout$LayoutParams;

    iget v3, v3, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    int-to-float v3, v3

    iget-object v5, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->cardLp:Landroid/widget/FrameLayout$LayoutParams;

    iget v5, v5, Landroid/widget/FrameLayout$LayoutParams;->width:I

    int-to-float v5, v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    add-float/2addr v3, v5

    .line 1184
    iget-object v5, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->cardLp:Landroid/widget/FrameLayout$LayoutParams;

    iget v5, v5, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    int-to-float v5, v5

    iget-object v7, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->cardLp:Landroid/widget/FrameLayout$LayoutParams;

    iget v7, v7, Landroid/widget/FrameLayout$LayoutParams;->height:I

    int-to-float v7, v7

    div-float/2addr v7, v6

    add-float/2addr v5, v7

    .line 1185
    int-to-float v0, v0

    int-to-float v2, v2

    div-float/2addr v2, v6

    add-float/2addr v0, v2

    .line 1186
    int-to-float v1, v1

    add-float/2addr v1, v2

    .line 1187
    iget-object v2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->card:Landroid/widget/LinearLayout;

    .line 1188
    invoke-virtual {v2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 1189
    invoke-virtual {v2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v6

    .line 1190
    invoke-virtual {v6, v4}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    .line 1191
    const v6, 0x3e3851ec    # 0.18f

    invoke-virtual {v4, v6}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    .line 1192
    invoke-virtual {v4, v6}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    sub-float/2addr v0, v3

    .line 1193
    invoke-virtual {v4, v0}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    sub-float/2addr v1, v5

    .line 1194
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1195
    const-wide/16 v3, 0xc8

    invoke-virtual {v0, v3, v4}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Landroid/view/animation/AccelerateInterpolator;

    const/high16 v3, 0x3fc00000    # 1.5f

    invoke-direct {v1, v3}, Landroid/view/animation/AccelerateInterpolator;-><init>(F)V

    .line 1196
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lcom/termux/app/ux/UxWebDebug$Panel$8;

    invoke-direct {v1, p0, v2}, Lcom/termux/app/ux/UxWebDebug$Panel$8;-><init>(Lcom/termux/app/ux/UxWebDebug$Panel;Landroid/view/View;)V

    .line 1197
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1210
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1211
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->bubble:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 1212
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->bubble:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1213
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1214
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1215
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1216
    const-wide/16 v1, 0x5a

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1217
    const-wide/16 v1, 0xb4

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    const v2, 0x3fcccccd    # 1.6f

    invoke-direct {v1, v2}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    .line 1218
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1219
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1220
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->minimized:Z

    .line 1221
    return-void

    .line 1159
    :cond_3
    :goto_2
    return-void
.end method

.method private netRow(Lorg/json/JSONObject;)Landroid/view/View;
    .locals 14

    .line 2077
    const-string v2, "url"

    const-string v3, ""

    invoke-virtual {p1, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 2078
    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxWebDebug$Panel;->shortPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 2079
    const-string v4, "status"

    const/4 v5, 0x0

    invoke-virtual {p1, v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    .line 2080
    const-string v4, "kind"

    invoke-virtual {p1, v4, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "type"

    invoke-virtual {p1, v4, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxWebDebug$Panel;->shortType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 2081
    const-string v3, "size"

    const-wide/16 v8, 0x0

    invoke-virtual {p1, v3, v8, v9}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v8

    .line 2082
    const-string v3, "duration"

    const-wide/16 v10, 0x0

    invoke-virtual {p1, v3, v10, v11}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v10

    .line 2084
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2085
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2086
    const/high16 v4, 0x41200000    # 10.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v5

    const/high16 v12, 0x40e00000    # 7.0f

    invoke-direct {p0, v12}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v13

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v4

    invoke-direct {p0, v12}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v12

    invoke-virtual {v3, v5, v13, v4, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2087
    const/4 v12, 0x1

    invoke-virtual {v3, v12}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 2088
    invoke-direct {p0}, Lcom/termux/app/ux/UxWebDebug$Panel;->selectableBg()Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2089
    new-instance v4, Lcom/termux/app/ux/UxWebDebug$Panel$24;

    invoke-direct {v4, p0, p1}, Lcom/termux/app/ux/UxWebDebug$Panel$24;-><init>(Lcom/termux/app/ux/UxWebDebug$Panel;Lorg/json/JSONObject;)V

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2095
    iget v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->textDim:I

    .line 2096
    const/16 v4, 0xc8

    const/16 v5, 0x12c

    if-lt v6, v4, :cond_0

    if-ge v6, v5, :cond_0

    .line 2097
    iget v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->colOK:I

    move v13, v1

    goto :goto_0

    .line 2098
    :cond_0
    const/16 v4, 0x190

    if-lt v6, v4, :cond_1

    .line 2099
    iget v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->colErr:I

    move v13, v1

    goto :goto_0

    .line 2100
    :cond_1
    if-lt v6, v5, :cond_2

    .line 2101
    iget v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->colProp:I

    move v13, v1

    goto :goto_0

    .line 2100
    :cond_2
    move v13, v1

    .line 2103
    :goto_0
    iget v4, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->textMain:I

    const v5, 0x800003

    move-object v1, v3

    const/4 v3, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/termux/app/ux/UxWebDebug$Panel;->addNetCell(Landroid/widget/LinearLayout;Ljava/lang/String;III)V

    .line 2104
    if-lez v6, :cond_3

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_3
    const-string v2, "\u2014"

    :goto_1
    const/high16 v3, 0x42100000    # 36.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v3

    const/16 v5, 0x11

    move-object v0, p0

    move v4, v13

    invoke-direct/range {v0 .. v5}, Lcom/termux/app/ux/UxWebDebug$Panel;->addNetCell(Landroid/widget/LinearLayout;Ljava/lang/String;III)V

    .line 2106
    const/high16 v2, 0x42380000    # 46.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v3

    iget v4, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->textDim:I

    const v5, 0x800003

    move-object v2, v7

    invoke-direct/range {v0 .. v5}, Lcom/termux/app/ux/UxWebDebug$Panel;->addNetCell(Landroid/widget/LinearLayout;Ljava/lang/String;III)V

    .line 2107
    invoke-static {v8, v9}, Lcom/termux/app/ux/UxWebDebug;->access$2900(J)Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x42700000    # 60.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v3

    iget v4, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->textDim:I

    const v5, 0x800005

    invoke-direct/range {v0 .. v5}, Lcom/termux/app/ux/UxWebDebug$Panel;->addNetCell(Landroid/widget/LinearLayout;Ljava/lang/String;III)V

    .line 2108
    invoke-static {v10, v11}, Lcom/termux/app/ux/UxWebDebug;->access$3000(D)Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x42500000    # 52.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v3

    iget v4, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->textDim:I

    invoke-direct/range {v0 .. v5}, Lcom/termux/app/ux/UxWebDebug$Panel;->addNetCell(Landroid/widget/LinearLayout;Ljava/lang/String;III)V

    .line 2110
    new-instance v2, Landroid/view/View;

    iget-object v3, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 2111
    iget v3, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->stroke:I

    const/16 v4, 0x80

    invoke-static {v3, v4}, Lcom/termux/app/ux/UxWebDebug;->access$1300(II)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundColor(I)V

    .line 2112
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2113
    invoke-virtual {v3, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2114
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/4 v6, -0x1

    invoke-direct {v4, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2116
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    .line 2117
    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v4

    invoke-static {v12, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-direct {v1, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2116
    invoke-virtual {v3, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2118
    return-object v3
.end method

.method private openSource(I)V
    .locals 2

    .line 2373
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->srcListScroll:Landroid/widget/ScrollView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setVisibility(I)V

    .line 2374
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->srcViewer:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 2375
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->srcViewerTitle:Landroid/widget/TextView;

    const-string v1, "\u52a0\u8f7d\u4e2d\u2026"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2376
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->srcViewerText:Landroid/widget/TextView;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2377
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->session:Lorg/mozilla/geckoview/GeckoSession;

    new-instance v1, Lcom/termux/app/ux/UxWebDebug$Panel$30;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxWebDebug$Panel$30;-><init>(Lcom/termux/app/ux/UxWebDebug$Panel;)V

    invoke-static {v0, p1, v1}, Lcom/termux/app/ux/UxWebDebug;->requestSource(Lorg/mozilla/geckoview/GeckoSession;ILcom/termux/app/ux/UxWebDebug$Reply;)Z

    move-result p1

    .line 2394
    if-nez p1, :cond_0

    .line 2395
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->srcViewerTitle:Landroid/widget/TextView;

    const-string v0, "\u672a\u8fde\u63a5"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2396
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->srcViewerText:Landroid/widget/TextView;

    const-string v0, "\u8c03\u8bd5\u901a\u9053\u672a\u8fde\u63a5\uff0c\u65e0\u6cd5\u8bfb\u53d6\u6e90\u6587\u4ef6"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2398
    :cond_0
    return-void
.end method

.method private refreshNetworkList()V
    .locals 5

    .line 2051
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->netBox:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    .line 2052
    return-void

    .line 2054
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->netShown:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 2055
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->netShown:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-static {v1}, Lcom/termux/app/ux/UxWebDebug;->netFor(Lorg/mozilla/geckoview/GeckoSession;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 2056
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->netBox:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 2057
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->netSummary:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5171 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->netShown:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u4e2a\u8bf7\u6c42"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2058
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->netShown:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2059
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2060
    const-string v1, "\u6682\u65e0\u7f51\u7edc\u8bf7\u6c42\uff08\u9875\u9762\u52a0\u8f7d\u6216\u53d1\u8bf7\u6c42\u540e\u70b9\u300c\u5237\u65b0\u300d\uff09"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2061
    const/4 v1, 0x2

    const/high16 v2, 0x41300000    # 11.0f

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 2062
    iget v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->textDim:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2063
    const/high16 v1, 0x41400000    # 12.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v2

    const/high16 v3, 0x41600000    # 14.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v1

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v3

    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2064
    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->netBox:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2065
    return-void

    .line 2067
    :cond_1
    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->netShown:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_3

    .line 2068
    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->netShown:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/json/JSONObject;

    .line 2069
    if-nez v1, :cond_2

    .line 2070
    goto :goto_1

    .line 2072
    :cond_2
    iget-object v2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->netBox:Landroid/widget/LinearLayout;

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxWebDebug$Panel;->netRow(Lorg/json/JSONObject;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2067
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 2074
    :cond_3
    return-void
.end method

.method private renderDomTree()V
    .locals 16

    .line 1660
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->treeText:Landroid/widget/TextView;

    if-eqz v1, :cond_f

    iget-object v1, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->domNodes:Lorg/json/JSONArray;

    if-nez v1, :cond_0

    goto/16 :goto_9

    .line 1663
    :cond_0
    new-instance v1, Landroid/text/SpannableStringBuilder;

    invoke-direct {v1}, Landroid/text/SpannableStringBuilder;-><init>()V

    .line 1664
    const/4 v2, 0x0

    move v3, v2

    :goto_0
    iget-object v4, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->domNodes:Lorg/json/JSONArray;

    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_e

    .line 1665
    iget-object v4, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->domNodes:Lorg/json/JSONArray;

    invoke-virtual {v4, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    .line 1666
    if-nez v4, :cond_1

    .line 1667
    goto/16 :goto_8

    .line 1669
    :cond_1
    const-string v5, "d"

    invoke-virtual {v4, v5, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    .line 1670
    const/16 v6, 0x28

    if-le v5, v6, :cond_2

    .line 1671
    move v5, v6

    .line 1673
    :cond_2
    invoke-virtual {v1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v6

    .line 1674
    move v7, v2

    :goto_1
    if-ge v7, v5, :cond_3

    .line 1675
    const-string v8, "  "

    invoke-virtual {v1, v8}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 1674
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 1677
    :cond_3
    const-string v5, "k"

    const-string v7, "el"

    invoke-virtual {v4, v5, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 1678
    const-string v8, "p"

    const-string v9, ""

    invoke-virtual {v4, v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 1679
    nop

    .line 1680
    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    const/16 v10, 0x21

    if-eqz v7, :cond_9

    .line 1681
    nop

    .line 1682
    const-string v5, "<"

    invoke-virtual {v1, v5}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 1683
    new-instance v5, Landroid/text/style/ForegroundColorSpan;

    iget v7, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->colComment:I

    invoke-direct {v5, v7}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v7

    invoke-virtual {v1, v5, v6, v7, v10}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 1685
    const-string v5, "tag"

    const-string v7, "div"

    invoke-virtual {v4, v5, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 1686
    invoke-virtual {v1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v7

    .line 1687
    invoke-virtual {v1, v5}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 1688
    new-instance v5, Landroid/text/style/ForegroundColorSpan;

    iget v11, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->colTag:I

    invoke-direct {v5, v11}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v11

    invoke-virtual {v1, v5, v7, v11, v10}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 1690
    const-string v5, "attrs"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    .line 1691
    const/4 v7, 0x1

    if-eqz v5, :cond_7

    .line 1692
    move v11, v2

    :goto_2
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v12

    if-ge v11, v12, :cond_7

    .line 1693
    invoke-virtual {v5, v11}, Lorg/json/JSONArray;->optJSONArray(I)Lorg/json/JSONArray;

    move-result-object v12

    .line 1694
    if-eqz v12, :cond_6

    invoke-virtual {v12}, Lorg/json/JSONArray;->length()I

    move-result v13

    const/4 v14, 0x2

    if-ge v13, v14, :cond_4

    .line 1695
    goto/16 :goto_3

    .line 1697
    :cond_4
    invoke-virtual {v12, v2, v9}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 1698
    invoke-virtual {v12, v7, v9}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 1699
    const-string v14, "\u2026"

    invoke-virtual {v14, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_5

    .line 1700
    invoke-virtual {v1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v12

    .line 1701
    const-string v13, " \u2026"

    invoke-virtual {v1, v13}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 1702
    new-instance v13, Landroid/text/style/ForegroundColorSpan;

    iget v14, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->colComment:I

    invoke-direct {v13, v14}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v14

    invoke-virtual {v1, v13, v12, v14, v10}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 1704
    goto :goto_3

    .line 1706
    :cond_5
    invoke-virtual {v1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v14

    .line 1707
    const-string v15, " "

    invoke-virtual {v1, v15}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 1708
    new-instance v15, Landroid/text/style/ForegroundColorSpan;

    iget v7, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->colComment:I

    invoke-direct {v15, v7}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v7

    invoke-virtual {v1, v15, v14, v7, v10}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 1710
    invoke-virtual {v1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v7

    .line 1711
    invoke-virtual {v1, v13}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 1712
    new-instance v13, Landroid/text/style/ForegroundColorSpan;

    iget v14, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->colAttr:I

    invoke-direct {v13, v14}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v14

    invoke-virtual {v1, v13, v7, v14, v10}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 1714
    invoke-virtual {v1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v7

    .line 1715
    const-string v13, "=\""

    invoke-virtual {v1, v13}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 1716
    new-instance v13, Landroid/text/style/ForegroundColorSpan;

    iget v14, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->colComment:I

    invoke-direct {v13, v14}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v14

    invoke-virtual {v1, v13, v7, v14, v10}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 1718
    invoke-virtual {v1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v7

    .line 1719
    invoke-virtual {v1, v12}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 1720
    new-instance v12, Landroid/text/style/ForegroundColorSpan;

    iget v13, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->colValue:I

    invoke-direct {v12, v13}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v13

    invoke-virtual {v1, v12, v7, v13, v10}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 1722
    invoke-virtual {v1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v7

    .line 1723
    const-string v12, "\""

    invoke-virtual {v1, v12}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 1724
    new-instance v12, Landroid/text/style/ForegroundColorSpan;

    iget v13, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->colComment:I

    invoke-direct {v12, v13}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v13

    invoke-virtual {v1, v12, v7, v13, v10}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 1692
    :cond_6
    :goto_3
    add-int/lit8 v11, v11, 0x1

    const/4 v7, 0x1

    goto/16 :goto_2

    .line 1728
    :cond_7
    invoke-virtual {v1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v5

    .line 1729
    const-string v7, "sc"

    invoke-virtual {v4, v7, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    const/4 v7, 0x1

    if-ne v4, v7, :cond_8

    const-string v4, " />"

    goto :goto_4

    :cond_8
    const-string v4, ">"

    :goto_4
    invoke-virtual {v1, v4}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 1730
    new-instance v4, Landroid/text/style/ForegroundColorSpan;

    iget v9, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->colComment:I

    invoke-direct {v4, v9}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v9

    invoke-virtual {v1, v4, v5, v9, v10}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 1732
    goto :goto_7

    :cond_9
    const-string v7, "text"

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    const-string v11, "t"

    if-eqz v7, :cond_a

    .line 1733
    invoke-virtual {v1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v5

    .line 1734
    invoke-virtual {v4, v11, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 1735
    new-instance v4, Landroid/text/style/ForegroundColorSpan;

    iget v7, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->textMain:I

    invoke-direct {v4, v7}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v7

    invoke-virtual {v1, v4, v5, v7, v10}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    goto :goto_5

    .line 1737
    :cond_a
    const-string v7, "comment"

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_b

    .line 1738
    invoke-virtual {v1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v5

    .line 1739
    const-string v7, "<!-- "

    invoke-virtual {v1, v7}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v7

    invoke-virtual {v4, v11, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v7, v4}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v4

    const-string v7, " -->"

    invoke-virtual {v4, v7}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 1740
    new-instance v4, Landroid/text/style/ForegroundColorSpan;

    iget v7, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->colComment:I

    invoke-direct {v4, v7}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v7

    invoke-virtual {v1, v4, v5, v7, v10}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    goto :goto_6

    .line 1737
    :cond_b
    :goto_5
    nop

    .line 1743
    :goto_6
    move v7, v2

    :goto_7
    invoke-virtual {v1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v4

    .line 1744
    const-string v5, "\n"

    invoke-virtual {v1, v5}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 1745
    if-eqz v7, :cond_d

    .line 1746
    iget-object v5, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->selectedPath:Ljava/lang/String;

    invoke-virtual {v8, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_c

    .line 1747
    new-instance v5, Landroid/text/style/BackgroundColorSpan;

    iget v7, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->accent:I

    const/16 v9, 0x2e

    invoke-static {v7, v9}, Lcom/termux/app/ux/UxWebDebug;->access$1300(II)I

    move-result v7

    invoke-direct {v5, v7}, Landroid/text/style/BackgroundColorSpan;-><init>(I)V

    invoke-virtual {v1, v5, v6, v4, v10}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 1750
    :cond_c
    nop

    .line 1751
    new-instance v5, Lcom/termux/app/ux/UxWebDebug$Panel$19;

    invoke-direct {v5, v0, v8}, Lcom/termux/app/ux/UxWebDebug$Panel$19;-><init>(Lcom/termux/app/ux/UxWebDebug$Panel;Ljava/lang/String;)V

    invoke-virtual {v1, v5, v6, v4, v10}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 1664
    :cond_d
    :goto_8
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    .line 1768
    :cond_e
    iget-object v2, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->treeText:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1769
    iget-object v1, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->treeText:Landroid/widget/TextView;

    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    .line 1770
    return-void

    .line 1661
    :cond_f
    :goto_9
    return-void
.end method

.method private renderSources(Lorg/json/JSONArray;)V
    .locals 18

    .line 2300
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->srcBox:Landroid/widget/LinearLayout;

    if-nez v2, :cond_0

    .line 2301
    return-void

    .line 2303
    :cond_0
    iget-object v2, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->srcBox:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 2304
    const/high16 v2, 0x41200000    # 10.0f

    const/high16 v3, 0x41300000    # 11.0f

    const/4 v4, 0x2

    const/4 v5, 0x0

    if-nez v1, :cond_1

    .line 2305
    new-instance v1, Landroid/widget/TextView;

    iget-object v6, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v1, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2306
    const-string v6, "\u8c03\u8bd5\u901a\u9053\u672a\u8fde\u63a5\uff0c\u65e0\u6cd5\u8bfb\u53d6\u6e90\u6587\u4ef6"

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2307
    invoke-virtual {v1, v4, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 2308
    iget v3, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->textDim:I

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2309
    const/high16 v3, 0x40c00000    # 6.0f

    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v3

    invoke-direct {v0, v2}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v2

    invoke-virtual {v1, v3, v2, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2310
    iget-object v2, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->srcBox:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2311
    return-void

    .line 2313
    :cond_1
    move v6, v5

    :goto_0
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v6, v7, :cond_8

    .line 2314
    invoke-virtual {v1, v6}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    .line 2315
    if-nez v7, :cond_2

    .line 2316
    move v8, v3

    move v3, v2

    goto/16 :goto_4

    .line 2318
    :cond_2
    const-string v8, "i"

    invoke-virtual {v7, v8, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v8

    .line 2319
    const-string v9, "kind"

    const-string v10, "js"

    invoke-virtual {v7, v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 2320
    const-string v10, "name"

    const-string v11, ""

    invoke-virtual {v7, v10, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 2321
    const-string v11, "size"

    const-wide/16 v12, 0x0

    invoke-virtual {v7, v11, v12, v13}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v14

    .line 2322
    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v11, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v7, v11}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2323
    invoke-virtual {v7, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2324
    const/16 v11, 0x10

    invoke-virtual {v7, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2325
    const/high16 v11, 0x41000000    # 8.0f

    move-wide/from16 v16, v12

    invoke-direct {v0, v11}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v12

    const/high16 v13, 0x41100000    # 9.0f

    invoke-direct {v0, v13}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v2

    invoke-direct {v0, v11}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v3

    invoke-direct {v0, v13}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v11

    invoke-virtual {v7, v12, v2, v3, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2326
    const/4 v2, 0x1

    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 2327
    invoke-direct {v0}, Lcom/termux/app/ux/UxWebDebug$Panel;->selectableBg()Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2328
    new-instance v3, Lcom/termux/app/ux/UxWebDebug$Panel$29;

    invoke-direct {v3, v0, v8}, Lcom/termux/app/ux/UxWebDebug$Panel$29;-><init>(Lcom/termux/app/ux/UxWebDebug$Panel;I)V

    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2333
    new-instance v3, Landroid/widget/TextView;

    iget-object v8, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v3, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2334
    const-string v8, "html"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    const-string v12, "css"

    if-eqz v11, :cond_3

    const-string v11, "HTML"

    goto :goto_1

    :cond_3
    invoke-virtual {v12, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_4

    const-string v11, "CSS"

    goto :goto_1

    :cond_4
    const-string v11, "JS"

    :goto_1
    invoke-virtual {v3, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2335
    invoke-virtual {v3, v4, v13}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 2336
    const-string v11, "sans-serif-medium"

    invoke-static {v11, v5}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v11

    invoke-virtual {v3, v11}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 2337
    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_5

    iget v8, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->colTag:I

    goto :goto_2

    :cond_5
    invoke-virtual {v12, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_6

    iget v8, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->colSel:I

    goto :goto_2

    :cond_6
    iget v8, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->colWarn:I

    :goto_2
    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2338
    const/16 v8, 0x11

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 2339
    const/high16 v8, 0x40a00000    # 5.0f

    invoke-direct {v0, v8}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v9

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v0, v11}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v12

    invoke-direct {v0, v8}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v8

    invoke-direct {v0, v11}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v13

    invoke-virtual {v3, v9, v12, v8, v13}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2340
    new-instance v8, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v8}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 2341
    iget v9, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->textDim:I

    const/16 v12, 0x1a

    invoke-static {v9, v12}, Lcom/termux/app/ux/UxWebDebug;->access$1300(II)I

    move-result v9

    invoke-virtual {v8, v9}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 2342
    const/high16 v9, 0x40800000    # 4.0f

    invoke-direct {v0, v9}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v9

    int-to-float v9, v9

    invoke-virtual {v8, v9}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 2343
    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2344
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    invoke-direct {v8, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2346
    const/high16 v12, 0x41000000    # 8.0f

    invoke-direct {v0, v12}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v13

    iput v13, v8, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 2347
    invoke-virtual {v7, v3, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2349
    new-instance v3, Landroid/widget/TextView;

    iget-object v8, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v3, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2350
    invoke-virtual {v3, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2351
    const/high16 v8, 0x41300000    # 11.0f

    invoke-virtual {v3, v4, v8}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 2352
    sget-object v10, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v3, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 2353
    iget v10, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->textMain:I

    invoke-virtual {v3, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2354
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 2355
    sget-object v2, Landroid/text/TextUtils$TruncateAt;->MIDDLE:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 2356
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v5, v9, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2359
    cmp-long v2, v14, v16

    if-lez v2, :cond_7

    .line 2360
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2361
    invoke-static {v14, v15}, Lcom/termux/app/ux/UxWebDebug;->access$2900(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2362
    const/high16 v3, 0x41200000    # 10.0f

    invoke-virtual {v2, v4, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 2363
    iget v10, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->textDim:I

    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2364
    const/high16 v12, 0x41000000    # 8.0f

    invoke-direct {v0, v12}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v10

    invoke-virtual {v2, v10, v5, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2365
    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_3

    .line 2359
    :cond_7
    const/high16 v3, 0x41200000    # 10.0f

    .line 2367
    :goto_3
    iget-object v2, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->srcBox:Landroid/widget/LinearLayout;

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x1

    invoke-direct {v10, v11, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v7, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2313
    :goto_4
    add-int/lit8 v6, v6, 0x1

    move v2, v3

    move v3, v8

    goto/16 :goto_0

    .line 2370
    :cond_8
    return-void
.end method

.method private renderStorage(Lorg/json/JSONObject;)V
    .locals 10

    .line 2501
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->appBox:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    .line 2502
    return-void

    .line 2504
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->appBox:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 2505
    if-nez p1, :cond_1

    .line 2506
    const-string p1, "\u8c03\u8bd5\u901a\u9053\u672a\u8fde\u63a5\uff0c\u65e0\u6cd5\u8bfb\u53d6\u9875\u9762\u6570\u636e"

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxWebDebug$Panel;->addAppEmpty(Ljava/lang/String;)V

    .line 2507
    return-void

    .line 2509
    :cond_1
    const-string v0, "info"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 2510
    const-string v1, "\u9875\u9762\u4fe1\u606f"

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2}, Lcom/termux/app/ux/UxWebDebug$Panel;->addAppSection(Ljava/lang/String;Ljava/lang/String;)V

    .line 2511
    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_4

    .line 2512
    const-string v3, "title"

    const-string v4, ""

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v5, "\u6807\u9898"

    invoke-direct {p0, v5, v3, v2}, Lcom/termux/app/ux/UxWebDebug$Panel;->addAppRow(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 2513
    const-string v3, "url"

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v5, "\u7f51\u5740"

    invoke-direct {p0, v5, v3, v2}, Lcom/termux/app/ux/UxWebDebug$Panel;->addAppRow(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 2514
    const-string v3, "origin"

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v5, "\u6765\u6e90"

    invoke-direct {p0, v5, v3, v2}, Lcom/termux/app/ux/UxWebDebug$Panel;->addAppRow(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 2515
    const-string v3, "viewport"

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v5, "\u89c6\u53e3"

    invoke-direct {p0, v5, v3, v1}, Lcom/termux/app/ux/UxWebDebug$Panel;->addAppRow(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 2516
    const-string v3, "ua"

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v5, "UA"

    invoke-direct {p0, v5, v3, v2}, Lcom/termux/app/ux/UxWebDebug$Panel;->addAppRow(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 2517
    const-string v3, "referrer"

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2518
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_2

    const-string v3, "\uff08\u65e0\uff09"

    goto :goto_0

    :cond_2
    move-object v3, v0

    :goto_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_3

    move v0, v2

    goto :goto_1

    :cond_3
    move v0, v1

    :goto_1
    const-string v4, "\u6765\u6e90\u9875"

    invoke-direct {p0, v4, v3, v0}, Lcom/termux/app/ux/UxWebDebug$Panel;->addAppRow(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 2521
    :cond_4
    const-string v0, "local"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 2522
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u5171 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    if-nez v0, :cond_5

    move v5, v1

    goto :goto_2

    :cond_5
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v5

    :goto_2
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " \u9879"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v6, "\u672c\u5730\u5b58\u50a8 localStorage"

    invoke-direct {p0, v6, v3}, Lcom/termux/app/ux/UxWebDebug$Panel;->addAppSection(Ljava/lang/String;Ljava/lang/String;)V

    .line 2523
    const/4 v3, 0x2

    const-string v6, "\uff08\u7a7a\uff09"

    if-eqz v0, :cond_8

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-nez v7, :cond_6

    goto :goto_4

    .line 2526
    :cond_6
    move v7, v1

    :goto_3
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v7, v8, :cond_9

    .line 2527
    invoke-virtual {v0, v7}, Lorg/json/JSONArray;->optJSONArray(I)Lorg/json/JSONArray;

    move-result-object v8

    .line 2528
    if-eqz v8, :cond_7

    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-lt v9, v3, :cond_7

    .line 2529
    invoke-virtual {v8, v1}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v2}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v8

    invoke-direct {p0, v9, v8, v2}, Lcom/termux/app/ux/UxWebDebug$Panel;->addAppRow(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 2526
    :cond_7
    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    .line 2524
    :cond_8
    :goto_4
    invoke-direct {p0, v6}, Lcom/termux/app/ux/UxWebDebug$Panel;->addAppEmpty(Ljava/lang/String;)V

    .line 2534
    :cond_9
    const-string v0, "session"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 2535
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    if-nez v0, :cond_a

    move v8, v1

    goto :goto_5

    :cond_a
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v8

    :goto_5
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v7, "\u4f1a\u8bdd\u5b58\u50a8 sessionStorage"

    invoke-direct {p0, v7, v5}, Lcom/termux/app/ux/UxWebDebug$Panel;->addAppSection(Ljava/lang/String;Ljava/lang/String;)V

    .line 2536
    if-eqz v0, :cond_d

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-nez v5, :cond_b

    goto :goto_7

    .line 2539
    :cond_b
    move v5, v1

    :goto_6
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v5, v7, :cond_e

    .line 2540
    invoke-virtual {v0, v5}, Lorg/json/JSONArray;->optJSONArray(I)Lorg/json/JSONArray;

    move-result-object v7

    .line 2541
    if-eqz v7, :cond_c

    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-lt v8, v3, :cond_c

    .line 2542
    invoke-virtual {v7, v1}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v2}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v7

    invoke-direct {p0, v8, v7, v2}, Lcom/termux/app/ux/UxWebDebug$Panel;->addAppRow(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 2539
    :cond_c
    add-int/lit8 v5, v5, 0x1

    goto :goto_6

    .line 2537
    :cond_d
    :goto_7
    invoke-direct {p0, v6}, Lcom/termux/app/ux/UxWebDebug$Panel;->addAppEmpty(Ljava/lang/String;)V

    .line 2547
    :cond_e
    const-string v0, "cookies"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    .line 2548
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-nez p1, :cond_f

    move v4, v1

    goto :goto_8

    :cond_f
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v4

    :goto_8
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " \u9879\uff08\u4ec5\u53ef\u89c1\u975e httpOnly\uff09"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v4, "Cookie"

    invoke-direct {p0, v4, v0}, Lcom/termux/app/ux/UxWebDebug$Panel;->addAppSection(Ljava/lang/String;Ljava/lang/String;)V

    .line 2549
    if-eqz p1, :cond_12

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-nez v0, :cond_10

    goto :goto_a

    .line 2552
    :cond_10
    move v0, v1

    :goto_9
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v0, v4, :cond_13

    .line 2553
    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->optJSONArray(I)Lorg/json/JSONArray;

    move-result-object v4

    .line 2554
    if-eqz v4, :cond_11

    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-lt v5, v3, :cond_11

    .line 2555
    invoke-virtual {v4, v1}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v2}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v5, v4, v2}, Lcom/termux/app/ux/UxWebDebug$Panel;->addAppRow(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 2552
    :cond_11
    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    .line 2550
    :cond_12
    :goto_a
    invoke-direct {p0, v6}, Lcom/termux/app/ux/UxWebDebug$Panel;->addAppEmpty(Ljava/lang/String;)V

    .line 2559
    :cond_13
    return-void
.end method

.method private renderStyles(Lorg/json/JSONObject;)V
    .locals 14

    .line 1807
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->stylesText:Landroid/widget/TextView;

    if-nez v0, :cond_0

    .line 1808
    return-void

    .line 1810
    :cond_0
    new-instance v0, Landroid/text/SpannableStringBuilder;

    invoke-direct {v0}, Landroid/text/SpannableStringBuilder;-><init>()V

    .line 1811
    const-string v1, "ok"

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_1

    .line 1812
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->stylesTitle:Landroid/widget/TextView;

    const-string v1, "\u6837\u5f0f"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1813
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->stylesText:Landroid/widget/TextView;

    const-string v1, "reason"

    const-string v2, "\u8282\u70b9\u5df2\u4e0d\u5b58\u5728\uff08\u9875\u9762\u53ef\u80fd\u5df2\u5237\u65b0\uff09"

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1814
    return-void

    .line 1816
    :cond_1
    const-string v1, "tag"

    const-string v3, ""

    invoke-virtual {p1, v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1817
    const-string v4, "id"

    invoke-virtual {p1, v4, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1818
    const-string v5, "cls"

    invoke-virtual {p1, v5, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 1819
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1820
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_2

    .line 1821
    const/16 v1, 0x23

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1823
    :cond_2
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_4

    .line 1824
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    const-string v4, "\\s+"

    invoke-virtual {v1, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 1825
    move v4, v2

    :goto_0
    array-length v5, v1

    if-ge v4, v5, :cond_4

    const/4 v5, 0x3

    if-ge v4, v5, :cond_4

    .line 1826
    aget-object v5, v1, v4

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_3

    .line 1827
    const/16 v5, 0x2e

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v5

    aget-object v7, v1, v4

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1825
    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 1831
    :cond_4
    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->stylesTitle:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u6837\u5f0f \u00b7 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1833
    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v1

    .line 1834
    invoke-virtual {v0, v6}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v4

    const-string v5, " {"

    invoke-virtual {v4, v5}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 1835
    new-instance v4, Landroid/text/style/ForegroundColorSpan;

    iget v5, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->colSel:I

    invoke-direct {v4, v5}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v5

    const/16 v6, 0x21

    invoke-virtual {v0, v4, v1, v5, v6}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 1837
    new-instance v4, Landroid/text/style/StyleSpan;

    const/4 v5, 0x1

    invoke-direct {v4, v5}, Landroid/text/style/StyleSpan;-><init>(I)V

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v7

    invoke-virtual {v0, v4, v1, v7, v6}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 1839
    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Landroid/text/SpannableStringBuilder;->append(C)Landroid/text/SpannableStringBuilder;

    .line 1841
    const-string v4, "inline"

    invoke-virtual {p1, v4, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1842
    const-string v7, "rules"

    invoke-virtual {p1, v7}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    .line 1843
    nop

    .line 1844
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    const-string v9, "  "

    if-lez v8, :cond_5

    .line 1845
    nop

    .line 1846
    invoke-direct {p0, v0, v4, v9}, Lcom/termux/app/ux/UxWebDebug$Panel;->appendCssDecls(Landroid/text/SpannableStringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    move v4, v5

    goto :goto_1

    .line 1844
    :cond_5
    move v4, v2

    .line 1848
    :goto_1
    const-string v8, "}\n"

    if-eqz v7, :cond_7

    .line 1849
    move v10, v2

    :goto_2
    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result v11

    if-ge v10, v11, :cond_7

    .line 1850
    invoke-virtual {v7, v10}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v11

    .line 1851
    if-nez v11, :cond_6

    .line 1852
    goto :goto_3

    .line 1854
    :cond_6
    nop

    .line 1855
    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v4

    .line 1856
    const-string v12, "s"

    invoke-virtual {v11, v12, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v0, v12}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 1857
    new-instance v12, Landroid/text/style/ForegroundColorSpan;

    iget v13, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->colSel:I

    invoke-direct {v12, v13}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v13

    invoke-virtual {v0, v12, v4, v13, v6}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 1859
    const-string v4, " {\n"

    invoke-virtual {v0, v4}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 1860
    const-string v4, "c"

    invoke-virtual {v11, v4, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v0, v4, v9}, Lcom/termux/app/ux/UxWebDebug$Panel;->appendCssDecls(Landroid/text/SpannableStringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 1861
    invoke-virtual {v0, v8}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move v4, v5

    .line 1849
    :goto_3
    add-int/lit8 v10, v10, 0x1

    goto :goto_2

    .line 1864
    :cond_7
    if-nez v4, :cond_8

    .line 1865
    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v4

    .line 1866
    const-string v7, "  \uff08\u6682\u65e0\u5339\u914d\u7684 CSS \u89c4\u5219\uff0c\u53ef\u80fd\u6765\u81ea\u8de8\u57df\u6837\u5f0f\u8868\u6216\u9634\u5f71 DOM\uff09"

    invoke-virtual {v0, v7}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 1867
    new-instance v7, Landroid/text/style/ForegroundColorSpan;

    iget v10, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->textDim:I

    invoke-direct {v7, v10}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v10

    invoke-virtual {v0, v7, v4, v10, v6}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 1869
    invoke-virtual {v0, v1}, Landroid/text/SpannableStringBuilder;->append(C)Landroid/text/SpannableStringBuilder;

    .line 1871
    :cond_8
    invoke-virtual {v0, v8}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 1873
    const-string v4, "computed"

    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    .line 1874
    if-eqz p1, :cond_b

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-lez v4, :cond_b

    .line 1875
    invoke-virtual {v0, v1}, Landroid/text/SpannableStringBuilder;->append(C)Landroid/text/SpannableStringBuilder;

    .line 1876
    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v4

    .line 1877
    const-string v7, "\u8ba1\u7b97\u6837\u5f0f"

    invoke-virtual {v0, v7}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 1878
    new-instance v7, Landroid/text/style/ForegroundColorSpan;

    iget v8, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->textDim:I

    invoke-direct {v7, v8}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v8

    invoke-virtual {v0, v7, v4, v8, v6}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 1880
    new-instance v7, Landroid/text/style/StyleSpan;

    invoke-direct {v7, v5}, Landroid/text/style/StyleSpan;-><init>(I)V

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v8

    invoke-virtual {v0, v7, v4, v8, v6}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 1882
    invoke-virtual {v0, v1}, Landroid/text/SpannableStringBuilder;->append(C)Landroid/text/SpannableStringBuilder;

    .line 1883
    move v1, v2

    :goto_4
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v1, v4, :cond_b

    .line 1884
    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->optJSONArray(I)Lorg/json/JSONArray;

    move-result-object v4

    .line 1885
    if-eqz v4, :cond_a

    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v7

    const/4 v8, 0x2

    if-ge v7, v8, :cond_9

    .line 1886
    goto :goto_5

    .line 1888
    :cond_9
    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v7

    .line 1889
    invoke-virtual {v0, v9}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v10

    invoke-virtual {v4, v2, v3}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v10

    const-string v11, ": "

    invoke-virtual {v10, v11}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 1890
    new-instance v10, Landroid/text/style/ForegroundColorSpan;

    iget v11, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->colProp:I

    invoke-direct {v10, v11}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    add-int/2addr v7, v8

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v8

    invoke-virtual {v0, v10, v7, v8, v6}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 1892
    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v7

    .line 1893
    invoke-virtual {v4, v5, v3}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v4

    const-string v8, ";\n"

    invoke-virtual {v4, v8}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 1894
    new-instance v4, Landroid/text/style/ForegroundColorSpan;

    iget v8, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->textMain:I

    invoke-direct {v4, v8}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v8

    invoke-virtual {v0, v4, v7, v8, v6}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 1883
    :cond_a
    :goto_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 1898
    :cond_b
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->stylesText:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1899
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->stylesScroll:Landroid/widget/ScrollView;

    new-instance v0, Lcom/termux/app/ux/UxWebDebug$Panel$21;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/UxWebDebug$Panel$21;-><init>(Lcom/termux/app/ux/UxWebDebug$Panel;)V

    invoke-virtual {p1, v0}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    .line 1904
    return-void
.end method

.method private requestNetRefresh()V
    .locals 2

    .line 2010
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->session:Lorg/mozilla/geckoview/GeckoSession;

    new-instance v1, Lcom/termux/app/ux/UxWebDebug$Panel$23;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxWebDebug$Panel$23;-><init>(Lcom/termux/app/ux/UxWebDebug$Panel;)V

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxWebDebug;->requestNet(Lorg/mozilla/geckoview/GeckoSession;Lcom/termux/app/ux/UxWebDebug$Reply;)Z

    move-result v0

    .line 2039
    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->netShown:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2040
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->netSummary:Landroid/widget/TextView;

    const-string v1, "\u8c03\u8bd5\u901a\u9053\u672a\u8fde\u63a5"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2042
    :cond_0
    return-void
.end method

.method private restoreFromEdge()V
    .locals 8

    .line 1225
    iget-boolean v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->minimized:Z

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->card:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->bubble:Landroid/widget/TextView;

    if-nez v0, :cond_0

    goto/16 :goto_4

    .line 1228
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->minimized:Z

    .line 1229
    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->wrapper:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v1

    if-lez v1, :cond_1

    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->wrapper:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v1

    goto :goto_0

    .line 1230
    :cond_1
    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 1231
    :goto_0
    iget-object v2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->wrapper:Landroid/widget/FrameLayout;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v2

    if-lez v2, :cond_2

    iget-object v2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->wrapper:Landroid/widget/FrameLayout;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v2

    goto :goto_1

    .line 1232
    :cond_2
    iget-object v2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 1233
    :goto_1
    const/high16 v3, 0x43820000    # 260.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v4

    iget v5, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->savedW:I

    if-lez v5, :cond_3

    iget v5, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->savedW:I

    goto :goto_2

    :cond_3
    const/high16 v5, 0x41800000    # 16.0f

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v5

    sub-int v5, v1, v5

    :goto_2
    const/high16 v6, 0x41000000    # 8.0f

    invoke-direct {p0, v6}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v6

    sub-int v6, v1, v6

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 1234
    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v3

    iget v5, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->savedH:I

    if-lez v5, :cond_4

    iget v5, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->savedH:I

    goto :goto_3

    :cond_4
    int-to-float v5, v2

    const v6, 0x3f2e147b    # 0.68f

    mul-float/2addr v5, v6

    float-to-int v5, v5

    :goto_3
    const/high16 v6, 0x42a00000    # 80.0f

    invoke-direct {p0, v6}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v7

    sub-int v7, v2, v7

    invoke-static {v5, v7}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-static {v3, v5}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 1235
    iget-object v5, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->cardLp:Landroid/widget/FrameLayout$LayoutParams;

    iput v4, v5, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 1236
    iget-object v5, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->cardLp:Landroid/widget/FrameLayout$LayoutParams;

    iput v3, v5, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 1237
    iget-object v5, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->cardLp:Landroid/widget/FrameLayout$LayoutParams;

    sub-int/2addr v1, v4

    iget v7, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->savedLeft:I

    invoke-static {v1, v7}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v5, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 1238
    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->cardLp:Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p0, v6}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v5

    sub-int/2addr v2, v5

    iget v5, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->savedTop:I

    invoke-static {v2, v5}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 1239
    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->card:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->cardLp:Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1241
    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->bubbleLp:Landroid/widget/FrameLayout$LayoutParams;

    iget v1, v1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    int-to-float v1, v1

    iget-object v2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->bubbleLp:Landroid/widget/FrameLayout$LayoutParams;

    iget v2, v2, Landroid/widget/FrameLayout$LayoutParams;->width:I

    int-to-float v2, v2

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v2, v5

    add-float/2addr v1, v2

    .line 1242
    iget-object v2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->bubbleLp:Landroid/widget/FrameLayout$LayoutParams;

    iget v2, v2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    int-to-float v2, v2

    iget-object v6, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->bubbleLp:Landroid/widget/FrameLayout$LayoutParams;

    iget v6, v6, Landroid/widget/FrameLayout$LayoutParams;->height:I

    int-to-float v6, v6

    div-float/2addr v6, v5

    add-float/2addr v2, v6

    .line 1243
    iget-object v6, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->cardLp:Landroid/widget/FrameLayout$LayoutParams;

    iget v6, v6, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    int-to-float v6, v6

    int-to-float v4, v4

    div-float/2addr v4, v5

    add-float/2addr v6, v4

    .line 1244
    iget-object v4, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->cardLp:Landroid/widget/FrameLayout$LayoutParams;

    iget v4, v4, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    int-to-float v4, v4

    int-to-float v3, v3

    div-float/2addr v3, v5

    add-float/2addr v4, v3

    .line 1245
    iget-object v3, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->card:Landroid/widget/LinearLayout;

    .line 1246
    invoke-virtual {v3}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 1247
    invoke-virtual {v3, v0}, Landroid/view/View;->setVisibility(I)V

    .line 1248
    const/4 v0, 0x0

    invoke-virtual {v3, v0}, Landroid/view/View;->setAlpha(F)V

    .line 1249
    const v5, 0x3e3851ec    # 0.18f

    invoke-virtual {v3, v5}, Landroid/view/View;->setScaleX(F)V

    .line 1250
    invoke-virtual {v3, v5}, Landroid/view/View;->setScaleY(F)V

    .line 1251
    sub-float/2addr v1, v6

    invoke-virtual {v3, v1}, Landroid/view/View;->setTranslationX(F)V

    .line 1252
    sub-float/2addr v2, v4

    invoke-virtual {v3, v2}, Landroid/view/View;->setTranslationY(F)V

    .line 1253
    invoke-virtual {v3}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    .line 1254
    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    .line 1255
    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    .line 1256
    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    .line 1257
    invoke-virtual {v1, v0}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    .line 1258
    invoke-virtual {v1, v0}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    .line 1259
    const-wide/16 v2, 0xd2

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    new-instance v2, Landroid/view/animation/DecelerateInterpolator;

    const v3, 0x3fcccccd    # 1.6f

    invoke-direct {v2, v3}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    .line 1260
    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    .line 1261
    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1263
    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->bubble:Landroid/widget/TextView;

    .line 1264
    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 1265
    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    .line 1266
    invoke-virtual {v2, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1267
    const v2, 0x3ecccccd    # 0.4f

    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1268
    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1269
    const-wide/16 v2, 0x78

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v2, Lcom/termux/app/ux/UxWebDebug$Panel$9;

    invoke-direct {v2, p0, v1}, Lcom/termux/app/ux/UxWebDebug$Panel$9;-><init>(Lcom/termux/app/ux/UxWebDebug$Panel;Landroid/view/View;)V

    .line 1270
    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1280
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1281
    return-void

    .line 1226
    :cond_5
    :goto_4
    return-void
.end method

.method private rippleCircle(I)Landroid/graphics/drawable/Drawable;
    .locals 3

    .line 795
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 796
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 797
    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 798
    new-instance v1, Landroid/graphics/drawable/RippleDrawable;

    invoke-static {p1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    const/4 v2, 0x0

    invoke-direct {v1, p1, v2, v0}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    return-object v1
.end method

.method private scrollConsoleToBottom()V
    .locals 2

    .line 1477
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->consoleScroll:Landroid/widget/ScrollView;

    if-nez v0, :cond_0

    .line 1478
    return-void

    .line 1480
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->consoleScroll:Landroid/widget/ScrollView;

    new-instance v1, Lcom/termux/app/ux/UxWebDebug$Panel$16;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxWebDebug$Panel$16;-><init>(Lcom/termux/app/ux/UxWebDebug$Panel;)V

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    .line 1485
    return-void
.end method

.method private selectableBg()Landroid/graphics/drawable/Drawable;
    .locals 4

    .line 803
    :try_start_0
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 804
    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const v2, 0x101030e

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v0, v3}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result v1

    if-eqz v1, :cond_0

    iget v1, v0, Landroid/util/TypedValue;->resourceId:I

    if-eqz v1, :cond_0

    .line 806
    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iget v0, v0, Landroid/util/TypedValue;->resourceId:I

    iget-object v2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 809
    :cond_0
    goto :goto_0

    .line 808
    :catchall_0
    move-exception v0

    .line 810
    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method

.method private shortPath(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 2157
    if-nez p1, :cond_0

    .line 2158
    const-string p1, ""

    return-object p1

    .line 2161
    :cond_0
    nop

    .line 2162
    const/16 v0, 0x3f

    :try_start_0
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 2163
    const/4 v1, 0x0

    if-lez v0, :cond_1

    .line 2164
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "?\u2026"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 2163
    :cond_1
    move-object v0, p1

    .line 2166
    :goto_0
    const/16 v2, 0x2f

    invoke-virtual {v0, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v3

    .line 2167
    const-string v4, "http"

    invoke-virtual {v0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    const/16 v4, 0x8

    if-le v3, v4, :cond_2

    .line 2168
    invoke-virtual {v0, v2, v4}, Ljava/lang/String;->indexOf(II)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 2169
    invoke-virtual {v0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    .line 2170
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    add-int/2addr v3, v4

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    add-int/lit8 v4, v4, -0x2

    if-ge v3, v4, :cond_2

    .line 2171
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/\u2026"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2174
    :cond_2
    return-object v0

    .line 2175
    :catchall_0
    move-exception v0

    .line 2176
    return-object p1
.end method

.method private shortType(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 2122
    if-nez p1, :cond_0

    .line 2123
    const-string p1, ""

    return-object p1

    .line 2125
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    .line 2126
    const-string v1, "document"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_11

    const-string v1, "doc"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto/16 :goto_7

    .line 2129
    :cond_1
    const-string v1, "script"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_10

    const-string v1, "js"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto/16 :goto_6

    .line 2132
    :cond_2
    const-string v1, "stylesheet"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f

    const-string v1, "css"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f

    const-string v1, "link"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    goto/16 :goto_5

    .line 2135
    :cond_3
    const-string v1, "img"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_e

    const-string v1, "image"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    goto/16 :goto_4

    .line 2138
    :cond_4
    const-string v1, "xmlhttprequest"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_d

    const-string v1, "xhr"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    goto :goto_3

    .line 2141
    :cond_5
    const-string v1, "font"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_c

    const-string v1, "fonts"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    goto :goto_2

    .line 2144
    :cond_6
    const-string v1, "media"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_b

    const-string v1, "video"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_b

    const-string v1, "audio"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    goto :goto_1

    .line 2147
    :cond_7
    const-string v1, "fetch"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    .line 2148
    return-object v1

    .line 2150
    :cond_8
    const-string v1, "other"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    const-string v1, "resource"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    const-string v1, "res"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_0

    .line 2153
    :cond_9
    return-object p1

    .line 2151
    :cond_a
    :goto_0
    const-string p1, "\u8d44\u6e90"

    return-object p1

    .line 2145
    :cond_b
    :goto_1
    const-string p1, "\u5a92\u4f53"

    return-object p1

    .line 2142
    :cond_c
    :goto_2
    const-string p1, "\u5b57\u4f53"

    return-object p1

    .line 2139
    :cond_d
    :goto_3
    const-string p1, "XHR"

    return-object p1

    .line 2136
    :cond_e
    :goto_4
    const-string p1, "\u56fe\u7247"

    return-object p1

    .line 2133
    :cond_f
    :goto_5
    const-string p1, "\u6837\u5f0f"

    return-object p1

    .line 2130
    :cond_10
    :goto_6
    const-string p1, "\u811a\u672c"

    return-object p1

    .line 2127
    :cond_11
    :goto_7
    const-string p1, "\u6587\u6863"

    return-object p1
.end method

.method private showNetDetail(Lorg/json/JSONObject;)V
    .locals 7

    .line 2182
    const-string v0, "status"

    const-string v1, ""

    :try_start_0
    const-string v2, "url"

    invoke-virtual {p1, v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 2183
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u7f51\u5740\uff1a"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n\u8bf7\u6c42\u65b9\u6cd5\uff1a"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "method"

    const-string v5, "GET"

    .line 2184
    invoke-virtual {p1, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n\u72b6\u6001\u7801\uff1a"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 2185
    const/4 v4, 0x0

    invoke-virtual {p1, v0, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v6, "\u2014"

    if-lez v5, :cond_0

    .line 2186
    :try_start_1
    invoke-virtual {p1, v0, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v6

    :goto_0
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "\n\u7c7b\u578b\uff1a"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "type"

    const-string v5, "kind"

    .line 2187
    invoke-virtual {p1, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxWebDebug$Panel;->shortType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "\n\u5927\u5c0f\uff1a"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "size"

    .line 2188
    const-wide/16 v5, 0x0

    invoke-virtual {p1, v3, v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v5

    invoke-static {v5, v6}, Lcom/termux/app/ux/UxWebDebug;->access$2900(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "\n\u8017\u65f6\uff1a"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "duration"

    .line 2189
    const-wide/16 v5, 0x0

    invoke-virtual {p1, v3, v5, v6}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v5

    invoke-static {v5, v6}, Lcom/termux/app/ux/UxWebDebug;->access$3000(D)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 2190
    const-string v3, "failed"

    invoke-virtual {p1, v3, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_1

    const-string v3, "\n\u7ed3\u679c\uff1a\u8bf7\u6c42\u5931\u8d25"

    goto :goto_1

    :cond_1
    move-object v3, v1

    :goto_1
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 2191
    const-string v3, "fromPerf"

    invoke-virtual {p1, v3, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_2

    const-string v1, "\n\u6765\u6e90\uff1a\u8d44\u6e90\u8ba1\u65f6\uff08\u72b6\u6001\u7801\u4e3a\u4f30\u7b97\uff09"

    :cond_2
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2192
    new-instance v0, Lcom/termux/app/ux/UxDialog$Opts;

    invoke-direct {v0}, Lcom/termux/app/ux/UxDialog$Opts;-><init>()V

    .line 2193
    const-string v1, "\u590d\u5236\u7f51\u5740"

    iput-object v1, v0, Lcom/termux/app/ux/UxDialog$Opts;->positive:Ljava/lang/String;

    .line 2194
    const-string v1, "\u5173\u95ed"

    iput-object v1, v0, Lcom/termux/app/ux/UxDialog$Opts;->negative:Ljava/lang/String;

    .line 2195
    nop

    .line 2196
    new-instance v1, Lcom/termux/app/ux/UxWebDebug$Panel$25;

    invoke-direct {v1, p0, v2}, Lcom/termux/app/ux/UxWebDebug$Panel$25;-><init>(Lcom/termux/app/ux/UxWebDebug$Panel;Ljava/lang/String;)V

    iput-object v1, v0, Lcom/termux/app/ux/UxDialog$Opts;->onPositive:Landroid/content/DialogInterface$OnClickListener;

    .line 2201
    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    const-string v2, "\u8bf7\u6c42\u8be6\u60c5"

    invoke-static {v1, v2, p1, v0}, Lcom/termux/app/ux/UxDialog;->message(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lcom/termux/app/ux/UxDialog$Opts;)Landroid/app/Dialog;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2203
    goto :goto_2

    .line 2202
    :catchall_0
    move-exception p1

    .line 2204
    :goto_2
    return-void
.end method

.method private snapBubbleToEdge()V
    .locals 6

    .line 1285
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->bubble:Landroid/widget/TextView;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->bubbleLp:Landroid/widget/FrameLayout$LayoutParams;

    if-nez v0, :cond_0

    goto/16 :goto_3

    .line 1288
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->wrapper:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v0

    if-lez v0, :cond_1

    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->wrapper:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v0

    goto :goto_0

    .line 1289
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 1290
    :goto_0
    const/high16 v1, 0x40c00000    # 6.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v2

    .line 1291
    iget-object v3, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->bubbleLp:Landroid/widget/FrameLayout$LayoutParams;

    iget v3, v3, Landroid/widget/FrameLayout$LayoutParams;->width:I

    sub-int v3, v0, v3

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxWebDebug$Panel;->dp(F)I

    move-result v1

    sub-int/2addr v3, v1

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 1292
    iget-object v3, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->bubbleLp:Landroid/widget/FrameLayout$LayoutParams;

    iget v3, v3, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    int-to-float v3, v3

    iget-object v4, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->bubbleLp:Landroid/widget/FrameLayout$LayoutParams;

    iget v4, v4, Landroid/widget/FrameLayout$LayoutParams;->width:I

    int-to-float v4, v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    add-float/2addr v3, v4

    int-to-float v0, v0

    div-float/2addr v0, v5

    cmpg-float v0, v3, v0

    if-gez v0, :cond_2

    const/4 v0, 0x1

    goto :goto_1

    :cond_2
    const/4 v0, 0x0

    .line 1293
    :goto_1
    iget-object v3, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->bubbleLp:Landroid/widget/FrameLayout$LayoutParams;

    iget v3, v3, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    if-eqz v0, :cond_3

    goto :goto_2

    :cond_3
    move v2, v1

    :goto_2
    filled-new-array {v3, v2}, [I

    move-result-object v0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object v0

    .line 1294
    const-wide/16 v1, 0xa0

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 1295
    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    const v2, 0x3fcccccd    # 1.6f

    invoke-direct {v1, v2}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 1296
    new-instance v1, Lcom/termux/app/ux/UxWebDebug$Panel$10;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxWebDebug$Panel$10;-><init>(Lcom/termux/app/ux/UxWebDebug$Panel;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 1302
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 1303
    return-void

    .line 1286
    :cond_4
    :goto_3
    return-void
.end method

.method private submitConsole()V
    .locals 5

    .line 1518
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->consoleInput:Landroid/widget/EditText;

    if-nez v0, :cond_0

    .line 1519
    return-void

    .line 1521
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->consoleInput:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    .line 1522
    const-string v1, ""

    if-nez v0, :cond_1

    move-object v0, v1

    goto :goto_0

    :cond_1
    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 1523
    :goto_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_2

    .line 1524
    return-void

    .line 1526
    :cond_2
    new-instance v2, Lcom/termux/app/ux/UxWebDebug$Entry;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u203a "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "input"

    invoke-direct {v2, v4, v3}, Lcom/termux/app/ux/UxWebDebug$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxWebDebug$Panel;->addConsoleLine(Lcom/termux/app/ux/UxWebDebug$Entry;)V

    .line 1527
    iget-object v2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-static {v2, v0}, Lcom/termux/app/ux/UxWebDebug;->eval(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;)Z

    move-result v0

    .line 1528
    if-nez v0, :cond_3

    .line 1529
    new-instance v0, Lcom/termux/app/ux/UxWebDebug$Entry;

    const-string v1, "warn"

    const-string v2, "\u5f53\u524d\u9875\u9762\u8fd8\u6ca1\u6709\u8c03\u8bd5\u901a\u9053\uff08about:blank \u6216\u9875\u9762\u5c1a\u672a\u52a0\u8f7d\u5b8c\u6210\uff09\uff0c\u8bf7\u7b49\u9875\u9762\u52a0\u8f7d\u5b8c\u6210\u540e\u518d\u8bd5\u3002"

    invoke-direct {v0, v1, v2}, Lcom/termux/app/ux/UxWebDebug$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxWebDebug$Panel;->addConsoleLine(Lcom/termux/app/ux/UxWebDebug$Entry;)V

    goto :goto_1

    .line 1532
    :cond_3
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->consoleInput:Landroid/widget/EditText;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1534
    :goto_1
    invoke-direct {p0}, Lcom/termux/app/ux/UxWebDebug$Panel;->scrollConsoleToBottom()V

    .line 1535
    return-void
.end method

.method private switchTab(I)V
    .locals 6

    .line 1308
    if-ltz p1, :cond_d

    sget-object v0, Lcom/termux/app/ux/UxWebDebug$Panel;->TAB_LABELS:[Ljava/lang/String;

    array-length v0, v0

    if-lt p1, v0, :cond_0

    goto/16 :goto_6

    .line 1311
    :cond_0
    iput p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->currentTab:I

    .line 1312
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    sget-object v2, Lcom/termux/app/ux/UxWebDebug$Panel;->TAB_LABELS:[Ljava/lang/String;

    array-length v2, v2

    const/4 v3, 0x4

    const/4 v4, 0x1

    if-ge v1, v2, :cond_6

    .line 1313
    if-ne v1, p1, :cond_1

    goto :goto_1

    :cond_1
    move v4, v0

    .line 1314
    :goto_1
    iget-object v2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->tabViews:[Landroid/widget/TextView;

    aget-object v2, v2, v1

    if-eqz v4, :cond_2

    iget v5, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->textMain:I

    goto :goto_2

    :cond_2
    iget v5, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->textDim:I

    :goto_2
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1315
    iget-object v2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->tabViews:[Landroid/widget/TextView;

    aget-object v2, v2, v1

    if-eqz v4, :cond_3

    const-string v5, "sans-serif-medium"

    goto :goto_3

    :cond_3
    const-string v5, "sans-serif"

    :goto_3
    invoke-static {v5, v0}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1317
    iget-object v2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->tabBars:[Landroid/view/View;

    aget-object v2, v2, v1

    if-eqz v4, :cond_4

    move v3, v0

    :cond_4
    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 1318
    iget-object v2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->tabPages:[Landroid/view/View;

    aget-object v2, v2, v1

    if-eqz v4, :cond_5

    move v3, v0

    goto :goto_4

    :cond_5
    const/16 v3, 0x8

    :goto_4
    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 1312
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1320
    :cond_6
    if-nez p1, :cond_7

    .line 1321
    invoke-direct {p0}, Lcom/termux/app/ux/UxWebDebug$Panel;->ensureDom()V

    goto :goto_5

    .line 1322
    :cond_7
    if-ne p1, v4, :cond_8

    .line 1323
    invoke-direct {p0}, Lcom/termux/app/ux/UxWebDebug$Panel;->scrollConsoleToBottom()V

    goto :goto_5

    .line 1324
    :cond_8
    const/4 v0, 0x2

    if-ne p1, v0, :cond_9

    .line 1325
    invoke-direct {p0}, Lcom/termux/app/ux/UxWebDebug$Panel;->loadSources()V

    goto :goto_5

    .line 1326
    :cond_9
    const/4 v0, 0x3

    if-ne p1, v0, :cond_b

    .line 1327
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->netShown:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_a

    .line 1328
    invoke-direct {p0}, Lcom/termux/app/ux/UxWebDebug$Panel;->refreshNetworkList()V

    .line 1330
    :cond_a
    invoke-direct {p0}, Lcom/termux/app/ux/UxWebDebug$Panel;->requestNetRefresh()V

    goto :goto_5

    .line 1331
    :cond_b
    if-ne p1, v3, :cond_c

    .line 1332
    invoke-direct {p0}, Lcom/termux/app/ux/UxWebDebug$Panel;->loadStorage()V

    .line 1334
    :cond_c
    :goto_5
    return-void

    .line 1309
    :cond_d
    :goto_6
    return-void
.end method

.method private unregister()V
    .locals 2

    .line 785
    iget-boolean v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->registered:Z

    if-nez v0, :cond_0

    .line 786
    return-void

    .line 788
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->registered:Z

    .line 789
    invoke-static {}, Lcom/termux/app/ux/UxWebDebug;->access$500()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 790
    :try_start_0
    invoke-static {}, Lcom/termux/app/ux/UxWebDebug;->access$700()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, p0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 791
    monitor-exit v0

    .line 792
    return-void

    .line 791
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method


# virtual methods
.method onEntry(Lcom/termux/app/ux/UxWebDebug$Entry;)V
    .locals 1

    .line 1488
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxWebDebug$Panel;->addConsoleLine(Lcom/termux/app/ux/UxWebDebug$Entry;)V

    .line 1489
    iget p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->currentTab:I

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 1490
    invoke-direct {p0}, Lcom/termux/app/ux/UxWebDebug$Panel;->scrollConsoleToBottom()V

    .line 1492
    :cond_0
    return-void
.end method

.method onNetChanged()V
    .locals 2

    .line 2045
    iget v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->currentTab:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    .line 2046
    invoke-direct {p0}, Lcom/termux/app/ux/UxWebDebug$Panel;->refreshNetworkList()V

    .line 2048
    :cond_0
    return-void
.end method

.method onState()V
    .locals 5

    .line 2580
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->statusText:Landroid/widget/TextView;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->dot:Landroid/view/View;

    if-nez v0, :cond_0

    goto :goto_2

    .line 2583
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-static {v0}, Lcom/termux/app/ux/UxWebDebug;->isConnected(Lorg/mozilla/geckoview/GeckoSession;)Z

    move-result v0

    .line 2584
    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-static {v1}, Lcom/termux/app/ux/UxWebDebug;->urlFor(Lorg/mozilla/geckoview/GeckoSession;)Ljava/lang/String;

    move-result-object v1

    .line 2585
    iget-object v2, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->statusText:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u5df2\u8fde\u63a5 \u00b7 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v1}, Lcom/termux/app/ux/UxWebDebug;->access$3500(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_1
    const-string v1, "\u7b49\u5f85\u9875\u9762\u8c03\u8bd5\u901a\u9053\u2026"

    :goto_0
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2586
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 2587
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 2588
    if-eqz v0, :cond_2

    const v0, -0xd152a5

    goto :goto_1

    :cond_2
    iget v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->textDim:I

    const/16 v2, 0x66

    invoke-static {v0, v2}, Lcom/termux/app/ux/UxWebDebug;->access$1300(II)I

    move-result v0

    :goto_1
    invoke-virtual {v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 2589
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$Panel;->dot:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2590
    return-void

    .line 2581
    :cond_3
    :goto_2
    return-void
.end method
