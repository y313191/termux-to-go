.class public final Lcom/termux/app/ux/ServicePanelView;
.super Landroid/widget/LinearLayout;
.source "ServicePanelView.java"


# static fields
.field private static final ENGINE_BORE:I = 0x0

.field private static final ENGINE_FRP:I = 0x1

.field private static final F_ACCENT:I = -0xc28101

.field private static final F_CARD_DARK:I = -0xe3e1de

.field private static final F_CARD_LIGHT:I = -0x1

.field private static final F_DIM_DARK:I = -0x655f56

.field private static final F_DIM_LIGHT:I = -0x837968

.field private static final F_PAGE_DARK:I = -0xedecea

.field private static final F_PAGE_LIGHT:I = -0x80706

.field private static final F_STROKE_DARK:I = -0xd5d2cd

.field private static final F_STROKE_LIGHT:I = -0x161411

.field private static final F_TEXT_DARK:I = -0x191716

.field private static final F_TEXT_LIGHT:I = -0xe9e7e3

.field private static final PREFS:Ljava/lang/String; = "filesvc"

.field private static final SVC_TUNNEL:I = 0x9

.field private static final sMain:Landroid/os/Handler;


# instance fields
.field private accent:I

.field private final act:Landroid/app/Activity;

.field private cardBg:I

.field private content:Landroid/widget/LinearLayout;

.field private dark:Z

.field private final frpTicker:Ljava/lang/Runnable;

.field private ftpCopy:Landroid/widget/TextView;

.field private final ftpListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;

.field private ftpStatus:Landroid/widget/TextView;

.field private ftpSwitch:Landroid/widget/Switch;

.field private pageBg:I

.field private stroke:I

.field private textDim:I

.field private textMain:I

.field private tunCopy:Landroid/widget/TextView;

.field private final tunListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;

.field private tunStatus:Landroid/widget/TextView;

.field private tunSwitch:Landroid/widget/Switch;

.field private webCopy:Landroid/widget/TextView;

.field private final webListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;

.field private webStatus:Landroid/widget/TextView;

.field private webSwitch:Landroid/widget/Switch;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 68
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/termux/app/ux/ServicePanelView;->sMain:Landroid/os/Handler;

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;)V
    .locals 1

    .line 87
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 69
    new-instance v0, Lcom/termux/app/ux/ServicePanelView$1;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/ServicePanelView$1;-><init>(Lcom/termux/app/ux/ServicePanelView;)V

    iput-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->frpTicker:Ljava/lang/Runnable;

    .line 497
    new-instance v0, Lcom/termux/app/ux/ServicePanelView$8;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/ServicePanelView$8;-><init>(Lcom/termux/app/ux/ServicePanelView;)V

    iput-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->webListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;

    .line 504
    new-instance v0, Lcom/termux/app/ux/ServicePanelView$9;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/ServicePanelView$9;-><init>(Lcom/termux/app/ux/ServicePanelView;)V

    iput-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->ftpListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;

    .line 511
    new-instance v0, Lcom/termux/app/ux/ServicePanelView$10;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/ServicePanelView$10;-><init>(Lcom/termux/app/ux/ServicePanelView;)V

    iput-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->tunListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;

    .line 88
    iput-object p1, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    .line 89
    invoke-static {p1}, Lcom/termux/app/ux/ServerRoot;->init(Landroid/content/Context;)V

    .line 90
    invoke-static {p1}, Lcom/termux/app/ux/FrpClient;->init(Landroid/content/Context;)V

    .line 91
    invoke-static {p1}, Lcom/termux/app/ux/BoreTunnel;->init(Landroid/content/Context;)V

    .line 92
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/termux/app/ux/ServicePanelView;->setOrientation(I)V

    .line 93
    const-string p1, "svc_panel"

    invoke-virtual {p0, p1}, Lcom/termux/app/ux/ServicePanelView;->setTag(Ljava/lang/Object;)V

    .line 94
    invoke-direct {p0}, Lcom/termux/app/ux/ServicePanelView;->resolveTheme()V

    .line 95
    invoke-direct {p0}, Lcom/termux/app/ux/ServicePanelView;->buildUi()V

    .line 96
    return-void
.end method

.method static synthetic access$000(Lcom/termux/app/ux/ServicePanelView;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Lcom/termux/app/ux/ServicePanelView;->refreshTunnel()V

    return-void
.end method

.method static synthetic access$100()Landroid/os/Handler;
    .locals 1

    .line 34
    sget-object v0, Lcom/termux/app/ux/ServicePanelView;->sMain:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$1000(Lcom/termux/app/ux/ServicePanelView;)Landroid/widget/Switch;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/termux/app/ux/ServicePanelView;->ftpSwitch:Landroid/widget/Switch;

    return-object p0
.end method

.method static synthetic access$1100(Lcom/termux/app/ux/ServicePanelView;ZZ)V
    .locals 0

    .line 34
    invoke-direct {p0, p1, p2}, Lcom/termux/app/ux/ServicePanelView;->prefs(ZZ)V

    return-void
.end method

.method static synthetic access$1200(Lcom/termux/app/ux/ServicePanelView;Ljava/lang/String;)V
    .locals 0

    .line 34
    invoke-direct {p0, p1}, Lcom/termux/app/ux/ServicePanelView;->toast(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1300(Lcom/termux/app/ux/ServicePanelView;)Landroid/widget/Switch;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/termux/app/ux/ServicePanelView;->webSwitch:Landroid/widget/Switch;

    return-object p0
.end method

.method static synthetic access$1400(Lcom/termux/app/ux/ServicePanelView;Landroid/widget/Switch;Z)V
    .locals 0

    .line 34
    invoke-direct {p0, p1, p2}, Lcom/termux/app/ux/ServicePanelView;->setSilent(Landroid/widget/Switch;Z)V

    return-void
.end method

.method static synthetic access$1500(Lcom/termux/app/ux/ServicePanelView;)Landroid/app/Activity;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    return-object p0
.end method

.method static synthetic access$1600(Lcom/termux/app/ux/ServicePanelView;)Landroid/widget/Switch;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/termux/app/ux/ServicePanelView;->tunSwitch:Landroid/widget/Switch;

    return-object p0
.end method

.method static synthetic access$1700(Lcom/termux/app/ux/ServicePanelView;Z)V
    .locals 0

    .line 34
    invoke-direct {p0, p1}, Lcom/termux/app/ux/ServicePanelView;->setTunnelAutoStart(Z)V

    return-void
.end method

.method static synthetic access$1800(Lcom/termux/app/ux/ServicePanelView;I)Ljava/lang/String;
    .locals 0

    .line 34
    invoke-direct {p0, p1}, Lcom/termux/app/ux/ServicePanelView;->engineDetail(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1900(Lcom/termux/app/ux/ServicePanelView;I)Ljava/lang/String;
    .locals 0

    .line 34
    invoke-direct {p0, p1}, Lcom/termux/app/ux/ServicePanelView;->engineStatus(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Lcom/termux/app/ux/ServicePanelView;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Lcom/termux/app/ux/ServicePanelView;->copyTunnelUrl()V

    return-void
.end method

.method static synthetic access$2000(Lcom/termux/app/ux/ServicePanelView;Landroid/widget/TextView;Z)V
    .locals 0

    .line 34
    invoke-direct {p0, p1, p2}, Lcom/termux/app/ux/ServicePanelView;->styleChip(Landroid/widget/TextView;Z)V

    return-void
.end method

.method static synthetic access$2100(Lcom/termux/app/ux/ServicePanelView;I)V
    .locals 0

    .line 34
    invoke-direct {p0, p1}, Lcom/termux/app/ux/ServicePanelView;->setEngine(I)V

    return-void
.end method

.method static synthetic access$2200(Ljava/lang/String;I)I
    .locals 0

    .line 34
    invoke-static {p0, p1}, Lcom/termux/app/ux/ServicePanelView;->parseInt(Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method static synthetic access$2300(Lcom/termux/app/ux/ServicePanelView;)Z
    .locals 0

    .line 34
    invoke-direct {p0}, Lcom/termux/app/ux/ServicePanelView;->tunnelAutoStart()Z

    move-result p0

    return p0
.end method

.method static synthetic access$300(Lcom/termux/app/ux/ServicePanelView;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Lcom/termux/app/ux/ServicePanelView;->showTunnelLog()V

    return-void
.end method

.method static synthetic access$400(Lcom/termux/app/ux/ServicePanelView;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Lcom/termux/app/ux/ServicePanelView;->openTunnelConfig()V

    return-void
.end method

.method static synthetic access$500(Lcom/termux/app/ux/ServicePanelView;I)V
    .locals 0

    .line 34
    invoke-direct {p0, p1}, Lcom/termux/app/ux/ServicePanelView;->copyServiceUrl(I)V

    return-void
.end method

.method static synthetic access$600(Lcom/termux/app/ux/ServicePanelView;II[Landroid/widget/TextView;)V
    .locals 0

    .line 34
    invoke-direct {p0, p1, p2, p3}, Lcom/termux/app/ux/ServicePanelView;->onPickRoot(II[Landroid/widget/TextView;)V

    return-void
.end method

.method static synthetic access$700(Lcom/termux/app/ux/ServicePanelView;Z)V
    .locals 0

    .line 34
    invoke-direct {p0, p1}, Lcom/termux/app/ux/ServicePanelView;->onToggleWeb(Z)V

    return-void
.end method

.method static synthetic access$800(Lcom/termux/app/ux/ServicePanelView;Z)V
    .locals 0

    .line 34
    invoke-direct {p0, p1}, Lcom/termux/app/ux/ServicePanelView;->onToggleFtp(Z)V

    return-void
.end method

.method static synthetic access$900(Lcom/termux/app/ux/ServicePanelView;Z)V
    .locals 0

    .line 34
    invoke-direct {p0, p1}, Lcom/termux/app/ux/ServicePanelView;->onToggleTunnel(Z)V

    return-void
.end method

.method private askStorage()V
    .locals 3

    .line 525
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    const-string v1, "android.permission.READ_EXTERNAL_STORAGE"

    const-string v2, "android.permission.WRITE_EXTERNAL_STORAGE"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x1b59

    invoke-virtual {v0, v1, v2}, Landroid/app/Activity;->requestPermissions([Ljava/lang/String;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 529
    goto :goto_0

    .line 528
    :catchall_0
    move-exception v0

    .line 530
    :goto_0
    return-void
.end method

.method public static attach(Landroid/app/Activity;)Lcom/termux/app/ux/ServicePanelView;
    .locals 6

    .line 1100
    const-string v0, "activity_termux_root_view"

    invoke-static {p0, v0}, Lcom/termux/app/ux/ServicePanelView;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 1101
    if-nez v0, :cond_0

    .line 1102
    const/4 p0, 0x0

    return-object p0

    .line 1104
    :cond_0
    const-string v1, "svc_panel"

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    .line 1105
    instance-of v2, v1, Lcom/termux/app/ux/ServicePanelView;

    if-eqz v2, :cond_1

    .line 1106
    check-cast v1, Lcom/termux/app/ux/ServicePanelView;

    .line 1107
    invoke-virtual {v1}, Lcom/termux/app/ux/ServicePanelView;->applyTheme()V

    .line 1108
    return-object v1

    .line 1110
    :cond_1
    new-instance v1, Lcom/termux/app/ux/ServicePanelView;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/ServicePanelView;-><init>(Landroid/app/Activity;)V

    .line 1111
    const-string v2, "bottom_tab_bar"

    invoke-static {p0, v2}, Lcom/termux/app/ux/ServicePanelView;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p0

    .line 1112
    if-eqz p0, :cond_2

    invoke-static {v0, p0}, Lcom/termux/app/ux/ServicePanelView;->indexOfChildSafe(Landroid/view/ViewGroup;Landroid/view/View;)I

    move-result p0

    goto :goto_0

    :cond_2
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p0

    .line 1113
    :goto_0
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, -0x1

    invoke-direct {v2, v5, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1114
    invoke-virtual {v0, v1, p0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 1115
    return-object v1
.end method

.method private buildUi()V
    .locals 18

    .line 169
    move-object/from16 v0, p0

    invoke-virtual {v0}, Lcom/termux/app/ux/ServicePanelView;->removeAllViews()V

    .line 170
    iget v1, v0, Lcom/termux/app/ux/ServicePanelView;->pageBg:I

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/ServicePanelView;->setBackgroundColor(I)V

    .line 172
    new-instance v1, Landroid/widget/ScrollView;

    iget-object v2, v0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 173
    const/4 v7, 0x1

    invoke-virtual {v1, v7}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 174
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, v0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/termux/app/ux/ServicePanelView;->content:Landroid/widget/LinearLayout;

    .line 175
    iget-object v2, v0, Lcom/termux/app/ux/ServicePanelView;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 176
    iget-object v2, v0, Lcom/termux/app/ux/ServicePanelView;->content:Landroid/widget/LinearLayout;

    const/16 v8, 0x10

    invoke-direct {v0, v8}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v3

    invoke-direct {v0, v8}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v4

    invoke-direct {v0, v8}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v5

    invoke-direct {v0, v8}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v6

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 177
    iget-object v2, v0, Lcom/termux/app/ux/ServicePanelView;->content:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/view/ViewGroup$LayoutParams;

    const/4 v4, -0x1

    const/4 v9, -0x2

    invoke-direct {v3, v4, v9}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 178
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Lcom/termux/app/ux/ServicePanelView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 181
    new-instance v10, Landroid/widget/TextView;

    iget-object v1, v0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v10, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 182
    const-string v1, "\u670d\u52a1"

    invoke-virtual {v10, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 183
    const/high16 v1, 0x41c00000    # 24.0f

    invoke-virtual {v10, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 184
    const-string v1, "sans-serif"

    invoke-static {v1, v7}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v10, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 185
    iget v1, v0, Lcom/termux/app/ux/ServicePanelView;->textMain:I

    invoke-virtual {v10, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 186
    iget-object v11, v0, Lcom/termux/app/ux/ServicePanelView;->content:Landroid/widget/LinearLayout;

    const/16 v12, 0xe

    invoke-direct {v0, v12}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v6

    const/4 v1, -0x1

    const/4 v2, -0x2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v6}, Lcom/termux/app/ux/ServicePanelView;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v11, v10, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 189
    new-instance v10, Landroid/widget/LinearLayout;

    iget-object v1, v0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v10, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 190
    invoke-virtual {v10, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 191
    invoke-direct {v0}, Lcom/termux/app/ux/ServicePanelView;->card()Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v10, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 192
    invoke-direct {v0, v8}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v1

    invoke-direct {v0, v12}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v2

    invoke-direct {v0, v8}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v3

    invoke-direct {v0, v12}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v4

    invoke-virtual {v10, v1, v2, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 194
    new-instance v11, Landroid/widget/LinearLayout;

    iget-object v1, v0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v11, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 195
    const/4 v13, 0x0

    invoke-virtual {v11, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 196
    invoke-virtual {v11, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 197
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, v0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 198
    const-string v2, "Web \u6587\u4ef6\u670d\u52a1\u5668"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 199
    iget v2, v0, Lcom/termux/app/ux/ServicePanelView;->textMain:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 200
    const/high16 v14, 0x41800000    # 16.0f

    invoke-virtual {v1, v14}, Landroid/widget/TextView;->setTextSize(F)V

    .line 201
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-direct {v2, v13, v9, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v11, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 202
    new-instance v1, Landroid/widget/Switch;

    iget-object v2, v0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/termux/app/ux/ServicePanelView;->webSwitch:Landroid/widget/Switch;

    .line 203
    iget-object v1, v0, Lcom/termux/app/ux/ServicePanelView;->webSwitch:Landroid/widget/Switch;

    invoke-direct {v0, v1}, Lcom/termux/app/ux/ServicePanelView;->tintSwitch(Landroid/widget/Switch;)V

    .line 204
    iget-object v1, v0, Lcom/termux/app/ux/ServicePanelView;->webSwitch:Landroid/widget/Switch;

    iget-object v2, v0, Lcom/termux/app/ux/ServicePanelView;->webListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;

    invoke-virtual {v1, v2}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 205
    iget-object v1, v0, Lcom/termux/app/ux/ServicePanelView;->webSwitch:Landroid/widget/Switch;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 206
    const/4 v6, 0x0

    const/4 v1, -0x2

    const/4 v2, -0x2

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct/range {v0 .. v6}, Lcom/termux/app/ux/ServicePanelView;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v10, v11, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 208
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, v0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/termux/app/ux/ServicePanelView;->webStatus:Landroid/widget/TextView;

    .line 209
    iget-object v1, v0, Lcom/termux/app/ux/ServicePanelView;->webStatus:Landroid/widget/TextView;

    iget v2, v0, Lcom/termux/app/ux/ServicePanelView;->textDim:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 210
    iget-object v1, v0, Lcom/termux/app/ux/ServicePanelView;->webStatus:Landroid/widget/TextView;

    const/high16 v11, 0x41500000    # 13.0f

    invoke-virtual {v1, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 211
    iget-object v1, v0, Lcom/termux/app/ux/ServicePanelView;->webStatus:Landroid/widget/TextView;

    invoke-direct {v0, v1, v13}, Lcom/termux/app/ux/ServicePanelView;->statusRow(Landroid/widget/TextView;I)Landroid/widget/LinearLayout;

    move-result-object v1

    const/16 v2, 0x8

    invoke-direct {v0, v2}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v4

    move-object v3, v1

    const/4 v1, -0x1

    const/16 v16, 0x8

    const/4 v2, -0x2

    move-object/from16 v17, v3

    const/4 v3, 0x0

    move-object/from16 v11, v17

    invoke-direct/range {v0 .. v6}, Lcom/termux/app/ux/ServicePanelView;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v10, v11, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 212
    invoke-direct {v0, v13}, Lcom/termux/app/ux/ServicePanelView;->rootRow(I)Landroid/widget/LinearLayout;

    move-result-object v11

    const/16 v1, 0xa

    invoke-direct {v0, v1}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v4

    const/16 v2, 0xa

    const/4 v1, -0x1

    const/16 v3, 0xa

    const/4 v2, -0x2

    const/16 v16, 0xa

    const/4 v3, 0x0

    invoke-direct/range {v0 .. v6}, Lcom/termux/app/ux/ServicePanelView;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v10, v11, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 214
    iget-object v11, v0, Lcom/termux/app/ux/ServicePanelView;->content:Landroid/widget/LinearLayout;

    invoke-direct {v0, v12}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v6

    const/4 v1, -0x1

    const/4 v4, 0x0

    invoke-direct/range {v0 .. v6}, Lcom/termux/app/ux/ServicePanelView;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v11, v10, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 217
    new-instance v10, Landroid/widget/LinearLayout;

    iget-object v1, v0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v10, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 218
    invoke-virtual {v10, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 219
    invoke-direct {v0}, Lcom/termux/app/ux/ServicePanelView;->card()Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v10, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 220
    invoke-direct {v0, v8}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v1

    invoke-direct {v0, v12}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v2

    invoke-direct {v0, v8}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v3

    invoke-direct {v0, v12}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v4

    invoke-virtual {v10, v1, v2, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 222
    new-instance v11, Landroid/widget/LinearLayout;

    iget-object v1, v0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v11, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 223
    invoke-virtual {v11, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 224
    invoke-virtual {v11, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 225
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, v0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 226
    const-string v2, "FTP \u670d\u52a1\u5668"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 227
    iget v2, v0, Lcom/termux/app/ux/ServicePanelView;->textMain:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 228
    invoke-virtual {v1, v14}, Landroid/widget/TextView;->setTextSize(F)V

    .line 229
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v13, v9, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v11, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 230
    new-instance v1, Landroid/widget/Switch;

    iget-object v2, v0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/termux/app/ux/ServicePanelView;->ftpSwitch:Landroid/widget/Switch;

    .line 231
    iget-object v1, v0, Lcom/termux/app/ux/ServicePanelView;->ftpSwitch:Landroid/widget/Switch;

    invoke-direct {v0, v1}, Lcom/termux/app/ux/ServicePanelView;->tintSwitch(Landroid/widget/Switch;)V

    .line 232
    iget-object v1, v0, Lcom/termux/app/ux/ServicePanelView;->ftpSwitch:Landroid/widget/Switch;

    iget-object v2, v0, Lcom/termux/app/ux/ServicePanelView;->ftpListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;

    invoke-virtual {v1, v2}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 233
    iget-object v1, v0, Lcom/termux/app/ux/ServicePanelView;->ftpSwitch:Landroid/widget/Switch;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 234
    const/4 v6, 0x0

    const/4 v1, -0x2

    const/4 v2, -0x2

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct/range {v0 .. v6}, Lcom/termux/app/ux/ServicePanelView;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v10, v11, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 236
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, v0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/termux/app/ux/ServicePanelView;->ftpStatus:Landroid/widget/TextView;

    .line 237
    iget-object v1, v0, Lcom/termux/app/ux/ServicePanelView;->ftpStatus:Landroid/widget/TextView;

    iget v2, v0, Lcom/termux/app/ux/ServicePanelView;->textDim:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 238
    iget-object v1, v0, Lcom/termux/app/ux/ServicePanelView;->ftpStatus:Landroid/widget/TextView;

    const/high16 v2, 0x41500000    # 13.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 239
    iget-object v1, v0, Lcom/termux/app/ux/ServicePanelView;->ftpStatus:Landroid/widget/TextView;

    invoke-direct {v0, v1, v7}, Lcom/termux/app/ux/ServicePanelView;->statusRow(Landroid/widget/TextView;I)Landroid/widget/LinearLayout;

    move-result-object v11

    const/16 v1, 0x8

    invoke-direct {v0, v1}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v4

    const/16 v16, 0x8

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct/range {v0 .. v6}, Lcom/termux/app/ux/ServicePanelView;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v10, v11, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 240
    invoke-direct {v0, v7}, Lcom/termux/app/ux/ServicePanelView;->rootRow(I)Landroid/widget/LinearLayout;

    move-result-object v11

    const/16 v1, 0xa

    invoke-direct {v0, v1}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v4

    const/16 v16, 0xa

    const/4 v1, -0x1

    invoke-direct/range {v0 .. v6}, Lcom/termux/app/ux/ServicePanelView;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v10, v11, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 242
    iget-object v11, v0, Lcom/termux/app/ux/ServicePanelView;->content:Landroid/widget/LinearLayout;

    invoke-direct {v0, v12}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v6

    const/4 v1, -0x1

    const/4 v4, 0x0

    invoke-direct/range {v0 .. v6}, Lcom/termux/app/ux/ServicePanelView;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v11, v10, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 245
    new-instance v10, Landroid/widget/LinearLayout;

    iget-object v1, v0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v10, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 246
    invoke-virtual {v10, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 247
    invoke-direct {v0}, Lcom/termux/app/ux/ServicePanelView;->card()Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v10, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 248
    invoke-direct {v0, v8}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v1

    invoke-direct {v0, v12}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v2

    invoke-direct {v0, v8}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v3

    invoke-direct {v0, v12}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v4

    invoke-virtual {v10, v1, v2, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 249
    new-instance v1, Lcom/termux/app/ux/ServicePanelView$2;

    invoke-direct {v1, v0}, Lcom/termux/app/ux/ServicePanelView$2;-><init>(Lcom/termux/app/ux/ServicePanelView;)V

    invoke-virtual {v10, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 254
    new-instance v1, Lcom/termux/app/ux/ServicePanelView$3;

    invoke-direct {v1, v0}, Lcom/termux/app/ux/ServicePanelView$3;-><init>(Lcom/termux/app/ux/ServicePanelView;)V

    invoke-virtual {v10, v1}, Landroid/widget/LinearLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 261
    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v1, v0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v7, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 262
    invoke-virtual {v7, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 263
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 264
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, v0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 265
    const-string v2, "\u5185\u7f51\u7a7f\u900f"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 266
    iget v2, v0, Lcom/termux/app/ux/ServicePanelView;->textMain:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 267
    invoke-virtual {v1, v14}, Landroid/widget/TextView;->setTextSize(F)V

    .line 268
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v13, v9, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 270
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, v0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 271
    const-string v2, "\u914d\u7f6e"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 272
    const/high16 v2, 0x41500000    # 13.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 273
    iget v2, v0, Lcom/termux/app/ux/ServicePanelView;->accent:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 274
    const/16 v2, 0xa

    invoke-direct {v0, v2}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v3

    const/4 v4, 0x4

    invoke-direct {v0, v4}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v5

    invoke-direct {v0, v2}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v2

    invoke-direct {v0, v4}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v6

    invoke-virtual {v1, v3, v5, v2, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 275
    new-instance v2, Lcom/termux/app/ux/ServicePanelView$4;

    invoke-direct {v2, v0}, Lcom/termux/app/ux/ServicePanelView$4;-><init>(Lcom/termux/app/ux/ServicePanelView;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 280
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 282
    new-instance v1, Landroid/widget/Switch;

    iget-object v2, v0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/termux/app/ux/ServicePanelView;->tunSwitch:Landroid/widget/Switch;

    .line 283
    iget-object v1, v0, Lcom/termux/app/ux/ServicePanelView;->tunSwitch:Landroid/widget/Switch;

    invoke-direct {v0, v1}, Lcom/termux/app/ux/ServicePanelView;->tintSwitch(Landroid/widget/Switch;)V

    .line 284
    iget-object v1, v0, Lcom/termux/app/ux/ServicePanelView;->tunSwitch:Landroid/widget/Switch;

    iget-object v2, v0, Lcom/termux/app/ux/ServicePanelView;->tunListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;

    invoke-virtual {v1, v2}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 285
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 286
    invoke-direct {v0, v4}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v2

    invoke-virtual {v1, v2, v13, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 287
    iget-object v2, v0, Lcom/termux/app/ux/ServicePanelView;->tunSwitch:Landroid/widget/Switch;

    invoke-virtual {v7, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 288
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v1, -0x2

    const/4 v2, -0x2

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct/range {v0 .. v6}, Lcom/termux/app/ux/ServicePanelView;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v10, v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 290
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, v0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/termux/app/ux/ServicePanelView;->tunStatus:Landroid/widget/TextView;

    .line 291
    iget-object v1, v0, Lcom/termux/app/ux/ServicePanelView;->tunStatus:Landroid/widget/TextView;

    iget v2, v0, Lcom/termux/app/ux/ServicePanelView;->textDim:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 292
    iget-object v1, v0, Lcom/termux/app/ux/ServicePanelView;->tunStatus:Landroid/widget/TextView;

    const/high16 v2, 0x41500000    # 13.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 293
    iget-object v1, v0, Lcom/termux/app/ux/ServicePanelView;->tunStatus:Landroid/widget/TextView;

    const/16 v2, 0x9

    invoke-direct {v0, v1, v2}, Lcom/termux/app/ux/ServicePanelView;->statusRow(Landroid/widget/TextView;I)Landroid/widget/LinearLayout;

    move-result-object v7

    const/16 v1, 0x8

    invoke-direct {v0, v1}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v4

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct/range {v0 .. v6}, Lcom/termux/app/ux/ServicePanelView;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v10, v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 295
    iget-object v7, v0, Lcom/termux/app/ux/ServicePanelView;->content:Landroid/widget/LinearLayout;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v6

    const/4 v1, -0x1

    const/4 v4, 0x0

    invoke-direct/range {v0 .. v6}, Lcom/termux/app/ux/ServicePanelView;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v7, v10, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 297
    invoke-virtual/range {p0 .. p0}, Lcom/termux/app/ux/ServicePanelView;->refresh()V

    .line 298
    invoke-direct/range {p0 .. p0}, Lcom/termux/app/ux/ServicePanelView;->playEnter()V

    .line 299
    return-void
.end method

.method private card()Landroid/graphics/drawable/GradientDrawable;
    .locals 3

    .line 161
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 162
    iget v1, p0, Lcom/termux/app/ux/ServicePanelView;->cardBg:I

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 163
    const/16 v1, 0xe

    invoke-direct {p0, v1}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 164
    const/4 v1, 0x1

    invoke-direct {p0, v1}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v1

    iget v2, p0, Lcom/termux/app/ux/ServicePanelView;->stroke:I

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 165
    return-object v0
.end method

.method private chip(Ljava/lang/String;Z)Landroid/widget/TextView;
    .locals 4

    .line 809
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 810
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 811
    const/high16 p1, 0x41500000    # 13.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 812
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 813
    const/16 p1, 0xc

    invoke-direct {p0, p1}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v1

    const/4 v2, 0x6

    invoke-direct {p0, v2}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v3

    invoke-direct {p0, p1}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result p1

    invoke-direct {p0, v2}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v2

    invoke-virtual {v0, v1, v3, p1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 814
    invoke-direct {p0, v0, p2}, Lcom/termux/app/ux/ServicePanelView;->styleChip(Landroid/widget/TextView;Z)V

    .line 815
    return-object v0
.end method

.method private copyBtn()Landroid/widget/TextView;
    .locals 5

    .line 369
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 370
    const-string v1, "\u590d\u5236"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 371
    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 372
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 373
    const/16 v1, 0xc

    invoke-direct {p0, v1}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v2

    const/4 v3, 0x4

    invoke-direct {p0, v3}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v1

    invoke-direct {p0, v3}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v3

    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 374
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 375
    const/16 v2, 0x8

    invoke-direct {p0, v2}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 376
    iget v2, p0, Lcom/termux/app/ux/ServicePanelView;->accent:I

    const v3, 0xffffff

    and-int/2addr v2, v3

    iget-boolean v4, p0, Lcom/termux/app/ux/ServicePanelView;->dark:Z

    if-eqz v4, :cond_0

    const/high16 v4, 0x1f000000

    goto :goto_0

    :cond_0
    const/high16 v4, 0x12000000

    :goto_0
    or-int/2addr v2, v4

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 377
    const/4 v2, 0x1

    invoke-direct {p0, v2}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v2

    iget v4, p0, Lcom/termux/app/ux/ServicePanelView;->accent:I

    and-int/2addr v3, v4

    const/high16 v4, 0x55000000

    or-int/2addr v3, v4

    invoke-virtual {v1, v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 378
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 379
    iget v1, p0, Lcom/termux/app/ux/ServicePanelView;->accent:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 380
    return-object v0
.end method

.method private copyServiceUrl(I)V
    .locals 2

    .line 386
    const-string v0, "\u5f00\u542f\u540e\u53ef\u590d\u5236\u5730\u5740"

    const-string v1, ":"

    if-nez p1, :cond_1

    .line 387
    invoke-static {}, Lcom/termux/app/ux/HttpFileServer;->isRunning()Z

    move-result p1

    if-nez p1, :cond_0

    .line 388
    invoke-direct {p0, v0}, Lcom/termux/app/ux/ServicePanelView;->toast(Ljava/lang/String;)V

    .line 389
    return-void

    .line 391
    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "http://"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {}, Lcom/termux/app/ux/HttpFileServer;->localIp()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {}, Lcom/termux/app/ux/HttpFileServer;->getPort()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 393
    :cond_1
    invoke-static {}, Lcom/termux/app/ux/FtpServer;->isRunning()Z

    move-result p1

    if-nez p1, :cond_2

    .line 394
    invoke-direct {p0, v0}, Lcom/termux/app/ux/ServicePanelView;->toast(Ljava/lang/String;)V

    .line 395
    return-void

    .line 397
    :cond_2
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "ftp://"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {}, Lcom/termux/app/ux/HttpFileServer;->localIp()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {}, Lcom/termux/app/ux/FtpServer;->getPort()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 399
    :goto_0
    invoke-direct {p0, p1}, Lcom/termux/app/ux/ServicePanelView;->copyText(Ljava/lang/String;)V

    .line 400
    return-void
.end method

.method private copyText(Ljava/lang/String;)V
    .locals 2

    .line 404
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    const-string v1, "clipboard"

    .line 405
    invoke-virtual {v0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    .line 406
    const-string v1, "url"

    invoke-static {v1, p1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 407
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5df2\u590d\u5236  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/termux/app/ux/ServicePanelView;->toast(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 409
    goto :goto_0

    .line 408
    :catchall_0
    move-exception p1

    .line 410
    :goto_0
    return-void
.end method

.method private copyTunnelUrl()V
    .locals 1

    .line 772
    invoke-direct {p0}, Lcom/termux/app/ux/ServicePanelView;->engine()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/termux/app/ux/ServicePanelView;->engineConnected(I)Z

    move-result v0

    if-nez v0, :cond_0

    .line 773
    const-string v0, "\u5f00\u542f\u540e\u8fd9\u91cc\u4f1a\u663e\u793a\u516c\u7f51\u5730\u5740"

    invoke-direct {p0, v0}, Lcom/termux/app/ux/ServicePanelView;->toast(Ljava/lang/String;)V

    .line 774
    return-void

    .line 776
    :cond_0
    invoke-direct {p0}, Lcom/termux/app/ux/ServicePanelView;->tunnelUrl()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/termux/app/ux/ServicePanelView;->copyText(Ljava/lang/String;)V

    .line 777
    return-void
.end method

.method private dp(I)I
    .locals 1

    .line 157
    int-to-float p1, p1

    invoke-virtual {p0}, Lcom/termux/app/ux/ServicePanelView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float p1, p1, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p1, v0

    float-to-int p1, p1

    return p1
.end method

.method private engine()I
    .locals 3

    .line 630
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    const-string v1, "filesvc"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "tunnel_engine"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method private engineConnected(I)Z
    .locals 0

    .line 650
    if-nez p1, :cond_0

    invoke-static {}, Lcom/termux/app/ux/BoreTunnel;->isConnected()Z

    move-result p1

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/termux/app/ux/FrpClient;->isConnected()Z

    move-result p1

    :goto_0
    return p1
.end method

.method private engineDetail(I)Ljava/lang/String;
    .locals 0

    .line 658
    if-nez p1, :cond_0

    invoke-static {}, Lcom/termux/app/ux/BoreTunnel;->detailText()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/termux/app/ux/FrpClient;->detailText()Ljava/lang/String;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method private engineRunning(I)Z
    .locals 0

    .line 646
    if-nez p1, :cond_0

    invoke-static {}, Lcom/termux/app/ux/BoreTunnel;->isRunning()Z

    move-result p1

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/termux/app/ux/FrpClient;->isRunning()Z

    move-result p1

    :goto_0
    return p1
.end method

.method private engineStatus(I)Ljava/lang/String;
    .locals 0

    .line 654
    if-nez p1, :cond_0

    invoke-static {}, Lcom/termux/app/ux/BoreTunnel;->statusText()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/termux/app/ux/FrpClient;->statusText()Ljava/lang/String;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method private hasStorage()Z
    .locals 2

    .line 519
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    const-string v1, "android.permission.READ_EXTERNAL_STORAGE"

    invoke-virtual {v0, v1}, Landroid/app/Activity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    .line 520
    const-string v1, "android.permission.WRITE_EXTERNAL_STORAGE"

    invoke-virtual {v0, v1}, Landroid/app/Activity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 519
    :goto_0
    return v0
.end method

.method public static id(Landroid/app/Activity;Ljava/lang/String;)I
    .locals 2

    .line 1128
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "id"

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p1, v1, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private static indexOfChildSafe(Landroid/view/ViewGroup;Landroid/view/View;)I
    .locals 2

    .line 1119
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 1120
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    if-ne v1, p1, :cond_0

    .line 1121
    return v0

    .line 1119
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1124
    :cond_1
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p0

    return p0
.end method

.method private input(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/EditText;
    .locals 3

    .line 833
    invoke-direct {p0, p2}, Lcom/termux/app/ux/ServicePanelView;->label(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 834
    new-instance p2, Landroid/widget/EditText;

    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {p2, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 835
    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 836
    const/high16 p3, 0x41700000    # 15.0f

    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setTextSize(F)V

    .line 837
    iget p3, p0, Lcom/termux/app/ux/ServicePanelView;->textMain:I

    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setTextColor(I)V

    .line 838
    iget p3, p0, Lcom/termux/app/ux/ServicePanelView;->textDim:I

    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 839
    const/4 p3, 0x1

    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 840
    const/4 p3, 0x2

    invoke-direct {p0, p3}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v0

    const/4 v1, 0x6

    invoke-direct {p0, v1}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p2, v2, v0, v2, v1}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 841
    if-eqz p4, :cond_0

    .line 842
    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setInputType(I)V

    goto :goto_0

    .line 844
    :cond_0
    const/16 p3, 0x91

    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setInputType(I)V

    .line 846
    :goto_0
    const/4 p3, 0x0

    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 847
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p4, -0x1

    const/4 v0, -0x2

    invoke-direct {p3, p4, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 848
    return-object p2
.end method

.method private label(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 3

    .line 800
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 801
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 802
    const/high16 p1, 0x41400000    # 12.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 803
    iget p1, p0, Lcom/termux/app/ux/ServicePanelView;->textDim:I

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 804
    const/16 p1, 0xa

    invoke-direct {p0, p1}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result p1

    const/4 v1, 0x2

    invoke-direct {p0, v1}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, p1, v2, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 805
    return-object v0
.end method

.method private lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    .locals 1

    .line 326
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, p1, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 327
    invoke-virtual {v0, p3, p4, p5, p6}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 328
    return-object v0
.end method

.method private needsStorage(I)Z
    .locals 0

    .line 549
    invoke-static {p1}, Lcom/termux/app/ux/ServerRoot;->mode(I)I

    move-result p1

    if-nez p1, :cond_0

    invoke-direct {p0}, Lcom/termux/app/ux/ServicePanelView;->hasStorage()Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private onPickRoot(II[Landroid/widget/TextView;)V
    .locals 8

    .line 451
    invoke-static {p1}, Lcom/termux/app/ux/ServerRoot;->mode(I)I

    move-result v0

    if-ne p2, v0, :cond_0

    .line 452
    return-void

    .line 454
    :cond_0
    const/4 v0, 0x1

    if-ne p2, v0, :cond_1

    invoke-static {}, Lcom/termux/app/ux/ServerRoot;->termuxAvailable()Z

    move-result v1

    if-nez v1, :cond_1

    .line 455
    const-string p1, "\u65e0\u6cd5\u8bbf\u95ee Termux \u4e3b\u76ee\u5f55"

    invoke-direct {p0, p1}, Lcom/termux/app/ux/ServicePanelView;->toast(Ljava/lang/String;)V

    .line 456
    return-void

    .line 458
    :cond_1
    iget-object v1, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-static {v1, p1, p2}, Lcom/termux/app/ux/ServerRoot;->setMode(Landroid/content/Context;II)V

    .line 459
    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    array-length v3, p3

    if-ge v2, v3, :cond_4

    .line 460
    aget-object v3, p3, v2

    if-nez v2, :cond_2

    const/4 v4, 0x0

    goto :goto_1

    :cond_2
    const/4 v4, 0x1

    :goto_1
    if-ne v4, p2, :cond_3

    const/4 v4, 0x1

    goto :goto_2

    :cond_3
    const/4 v4, 0x0

    :goto_2
    invoke-direct {p0, v3, v4}, Lcom/termux/app/ux/ServicePanelView;->styleChip(Landroid/widget/TextView;Z)V

    .line 461
    aget-object v3, p3, v2

    const/high16 v4, 0x41400000    # 12.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 462
    aget-object v3, p3, v2

    const/16 v4, 0xa

    invoke-direct {p0, v4}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v5

    const/4 v6, 0x5

    invoke-direct {p0, v6}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v7

    invoke-direct {p0, v4}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v4

    invoke-direct {p0, v6}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v6

    invoke-virtual {v3, v5, v7, v4, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 459
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 464
    :cond_4
    if-nez p1, :cond_5

    .line 465
    invoke-static {}, Lcom/termux/app/ux/HttpFileServer;->isRunning()Z

    move-result p2

    goto :goto_3

    :cond_5
    invoke-static {}, Lcom/termux/app/ux/FtpServer;->isRunning()Z

    move-result p2

    .line 466
    :goto_3
    invoke-virtual {p0}, Lcom/termux/app/ux/ServicePanelView;->refresh()V

    .line 467
    if-nez p2, :cond_6

    .line 468
    return-void

    .line 470
    :cond_6
    new-instance p2, Ljava/lang/Thread;

    new-instance p3, Lcom/termux/app/ux/ServicePanelView$7;

    invoke-direct {p3, p0, p1}, Lcom/termux/app/ux/ServicePanelView$7;-><init>(Lcom/termux/app/ux/ServicePanelView;I)V

    const-string p1, "root-switch"

    invoke-direct {p2, p3, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 493
    invoke-virtual {p2}, Ljava/lang/Thread;->start()V

    .line 494
    return-void
.end method

.method private onToggleFtp(Z)V
    .locals 2

    .line 587
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_2

    .line 588
    invoke-direct {p0, v0}, Lcom/termux/app/ux/ServicePanelView;->needsStorage(I)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 589
    iget-object p1, p0, Lcom/termux/app/ux/ServicePanelView;->ftpSwitch:Landroid/widget/Switch;

    invoke-direct {p0, p1, v1}, Lcom/termux/app/ux/ServicePanelView;->setSilent(Landroid/widget/Switch;Z)V

    .line 590
    iget-object p1, p0, Lcom/termux/app/ux/ServicePanelView;->webSwitch:Landroid/widget/Switch;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/termux/app/ux/ServicePanelView;->webSwitch:Landroid/widget/Switch;

    invoke-virtual {p1}, Landroid/widget/Switch;->isChecked()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/ServicePanelView;->prefs(ZZ)V

    .line 591
    invoke-direct {p0}, Lcom/termux/app/ux/ServicePanelView;->askStorage()V

    .line 592
    const-string p1, "\u9700\u8981\u5b58\u50a8\u6743\u9650\uff0c\u6388\u6743\u540e\u8bf7\u518d\u6b21\u6253\u5f00"

    invoke-direct {p0, p1}, Lcom/termux/app/ux/ServicePanelView;->toast(Ljava/lang/String;)V

    .line 593
    return-void

    .line 595
    :cond_1
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lcom/termux/app/ux/ServicePanelView$12;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/ServicePanelView$12;-><init>(Lcom/termux/app/ux/ServicePanelView;)V

    const-string v1, "ftp-start"

    invoke-direct {p1, v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 612
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 613
    goto :goto_2

    .line 614
    :cond_2
    invoke-static {}, Lcom/termux/app/ux/FtpServer;->stopServer()V

    .line 615
    iget-object p1, p0, Lcom/termux/app/ux/ServicePanelView;->webSwitch:Landroid/widget/Switch;

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/termux/app/ux/ServicePanelView;->webSwitch:Landroid/widget/Switch;

    invoke-virtual {p1}, Landroid/widget/Switch;->isChecked()Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_1

    :cond_3
    const/4 v0, 0x0

    :goto_1
    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/ServicePanelView;->prefs(ZZ)V

    .line 616
    invoke-virtual {p0}, Lcom/termux/app/ux/ServicePanelView;->refresh()V

    .line 618
    :goto_2
    return-void
.end method

.method private onToggleTunnel(Z)V
    .locals 4

    .line 676
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-static {v0}, Lcom/termux/app/ux/BoreTunnel;->init(Landroid/content/Context;)V

    .line 677
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-static {v0}, Lcom/termux/app/ux/FrpClient;->init(Landroid/content/Context;)V

    .line 678
    invoke-direct {p0}, Lcom/termux/app/ux/ServicePanelView;->engine()I

    move-result v0

    .line 679
    const/4 v1, 0x0

    if-eqz p1, :cond_4

    .line 680
    const/4 p1, 0x1

    if-ne v0, p1, :cond_0

    invoke-static {}, Lcom/termux/app/ux/FrpClient;->host()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 681
    iget-object p1, p0, Lcom/termux/app/ux/ServicePanelView;->tunSwitch:Landroid/widget/Switch;

    invoke-direct {p0, p1, v1}, Lcom/termux/app/ux/ServicePanelView;->setSilent(Landroid/widget/Switch;Z)V

    .line 682
    const-string p1, "\u8bf7\u5148\u914d\u7f6e FRP \u670d\u52a1\u5668"

    invoke-direct {p0, p1}, Lcom/termux/app/ux/ServicePanelView;->toast(Ljava/lang/String;)V

    .line 683
    invoke-direct {p0}, Lcom/termux/app/ux/ServicePanelView;->openTunnelConfig()V

    .line 684
    return-void

    .line 687
    :cond_0
    if-nez v0, :cond_1

    const/4 v2, 0x1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    invoke-direct {p0, v2}, Lcom/termux/app/ux/ServicePanelView;->stopEngine(I)V

    .line 688
    invoke-direct {p0, p1}, Lcom/termux/app/ux/ServicePanelView;->setTunnelAutoStart(Z)V

    .line 689
    if-nez v0, :cond_3

    .line 690
    invoke-static {}, Lcom/termux/app/ux/HttpFileServer;->isRunning()Z

    move-result v2

    if-nez v2, :cond_2

    .line 691
    invoke-static {}, Lcom/termux/app/ux/HttpFileServer;->startServer()Ljava/lang/String;

    .line 692
    iget-object v2, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    const-string v3, "filesvc"

    invoke-virtual {v2, v3, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "web"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 694
    :cond_2
    iget-object v1, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-static {v1, p1}, Lcom/termux/app/ux/BoreTunnel;->setAutoStart(Landroid/content/Context;Z)V

    goto :goto_1

    .line 696
    :cond_3
    iget-object v1, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-static {v1, p1}, Lcom/termux/app/ux/FrpClient;->setAutoStart(Landroid/content/Context;Z)V

    .line 698
    :goto_1
    new-instance p1, Ljava/lang/Thread;

    new-instance v1, Lcom/termux/app/ux/ServicePanelView$13;

    invoke-direct {v1, p0, v0}, Lcom/termux/app/ux/ServicePanelView$13;-><init>(Lcom/termux/app/ux/ServicePanelView;I)V

    const-string v0, "tunnel-start"

    invoke-direct {p1, v1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 715
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 716
    goto :goto_2

    .line 717
    :cond_4
    invoke-direct {p0, v0}, Lcom/termux/app/ux/ServicePanelView;->stopEngine(I)V

    .line 718
    invoke-direct {p0, v1}, Lcom/termux/app/ux/ServicePanelView;->setTunnelAutoStart(Z)V

    .line 720
    :goto_2
    invoke-direct {p0}, Lcom/termux/app/ux/ServicePanelView;->refreshTunnel()V

    .line 721
    return-void
.end method

.method private onToggleWeb(Z)V
    .locals 2

    .line 553
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_2

    .line 554
    invoke-direct {p0, v1}, Lcom/termux/app/ux/ServicePanelView;->needsStorage(I)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 555
    iget-object p1, p0, Lcom/termux/app/ux/ServicePanelView;->webSwitch:Landroid/widget/Switch;

    invoke-direct {p0, p1, v1}, Lcom/termux/app/ux/ServicePanelView;->setSilent(Landroid/widget/Switch;Z)V

    .line 556
    iget-object p1, p0, Lcom/termux/app/ux/ServicePanelView;->ftpSwitch:Landroid/widget/Switch;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/termux/app/ux/ServicePanelView;->ftpSwitch:Landroid/widget/Switch;

    invoke-virtual {p1}, Landroid/widget/Switch;->isChecked()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-direct {p0, v1, v0}, Lcom/termux/app/ux/ServicePanelView;->prefs(ZZ)V

    .line 557
    invoke-direct {p0}, Lcom/termux/app/ux/ServicePanelView;->askStorage()V

    .line 558
    const-string p1, "\u9700\u8981\u5b58\u50a8\u6743\u9650\uff0c\u6388\u6743\u540e\u8bf7\u518d\u6b21\u6253\u5f00"

    invoke-direct {p0, p1}, Lcom/termux/app/ux/ServicePanelView;->toast(Ljava/lang/String;)V

    .line 559
    return-void

    .line 561
    :cond_1
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lcom/termux/app/ux/ServicePanelView$11;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/ServicePanelView$11;-><init>(Lcom/termux/app/ux/ServicePanelView;)V

    const-string v1, "web-start"

    invoke-direct {p1, v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 578
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 579
    goto :goto_2

    .line 580
    :cond_2
    invoke-static {}, Lcom/termux/app/ux/HttpFileServer;->stopServer()V

    .line 581
    iget-object p1, p0, Lcom/termux/app/ux/ServicePanelView;->ftpSwitch:Landroid/widget/Switch;

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/termux/app/ux/ServicePanelView;->ftpSwitch:Landroid/widget/Switch;

    invoke-virtual {p1}, Landroid/widget/Switch;->isChecked()Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_1

    :cond_3
    const/4 v0, 0x0

    :goto_1
    invoke-direct {p0, v1, v0}, Lcom/termux/app/ux/ServicePanelView;->prefs(ZZ)V

    .line 582
    invoke-virtual {p0}, Lcom/termux/app/ux/ServicePanelView;->refresh()V

    .line 584
    :goto_2
    return-void
.end method

.method private openTunnelConfig()V
    .locals 26

    .line 861
    move-object/from16 v1, p0

    iget-object v0, v1, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-static {v0}, Lcom/termux/app/ux/FrpClient;->init(Landroid/content/Context;)V

    .line 862
    iget-object v0, v1, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-static {v0}, Lcom/termux/app/ux/BoreTunnel;->init(Landroid/content/Context;)V

    .line 863
    invoke-direct {v1}, Lcom/termux/app/ux/ServicePanelView;->engine()I

    move-result v0

    filled-new-array {v0}, [I

    move-result-object v9

    .line 864
    invoke-static {}, Lcom/termux/app/ux/FrpClient;->preset()I

    move-result v0

    filled-new-array {v0}, [I

    move-result-object v7

    .line 865
    invoke-static {}, Lcom/termux/app/ux/FrpClient;->localPort()I

    move-result v0

    filled-new-array {v0}, [I

    move-result-object v10

    .line 866
    invoke-static {}, Lcom/termux/app/ux/BoreTunnel;->wantedPort()I

    move-result v8

    .line 868
    new-instance v11, Landroid/widget/LinearLayout;

    iget-object v0, v1, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v11, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 869
    const/4 v12, 0x1

    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 870
    const/16 v0, 0x14

    invoke-direct {v1, v0}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v2

    const/4 v13, 0x2

    invoke-direct {v1, v13}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v3

    invoke-direct {v1, v0}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v0

    invoke-direct {v1, v13}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v4

    invoke-virtual {v11, v2, v3, v0, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 872
    const-string v0, "\u65b9\u5f0f"

    invoke-direct {v1, v0}, Lcom/termux/app/ux/ServicePanelView;->label(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v11, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 873
    const-string v0, "\u514d\u767b\u5f55\uff08bore.pub\uff09"

    const-string v2, "FRP \u670d\u52a1\u5668"

    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v0

    .line 874
    new-array v14, v13, [Landroid/widget/TextView;

    .line 875
    new-instance v15, Landroid/widget/LinearLayout;

    iget-object v2, v1, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v15, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 876
    const/4 v2, 0x0

    invoke-virtual {v15, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 877
    const/4 v3, 0x0

    :goto_0
    const/16 v4, 0x8

    const/4 v5, -0x2

    if-ge v3, v13, :cond_2

    .line 878
    aget-object v6, v0, v3

    aget v12, v9, v2

    if-ne v12, v3, :cond_0

    const/4 v12, 0x1

    goto :goto_1

    :cond_0
    const/4 v12, 0x0

    :goto_1
    invoke-direct {v1, v6, v12}, Lcom/termux/app/ux/ServicePanelView;->chip(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v6

    aput-object v6, v14, v3

    .line 879
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 880
    if-lez v3, :cond_1

    .line 881
    invoke-direct {v1, v4}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v4

    invoke-virtual {v6, v4, v2, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 883
    :cond_1
    aget-object v4, v14, v3

    invoke-virtual {v15, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 877
    add-int/lit8 v3, v3, 0x1

    const/4 v12, 0x1

    goto :goto_0

    .line 885
    :cond_2
    const/4 v0, -0x2

    const/4 v5, 0x0

    invoke-direct {v1, v13}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v6

    const/4 v1, -0x2

    const/4 v3, 0x0

    const/4 v2, -0x2

    const/4 v12, 0x0

    const/4 v3, 0x0

    const/16 v16, 0x8

    const/4 v4, 0x0

    const/4 v13, -0x2

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/termux/app/ux/ServicePanelView;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v11, v15, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 888
    new-instance v15, Landroid/widget/LinearLayout;

    iget-object v1, v0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v15, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 889
    const/4 v1, 0x1

    invoke-virtual {v15, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 890
    nop

    .line 891
    if-lez v8, :cond_3

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    :cond_3
    const-string v1, ""

    .line 890
    :goto_2
    const-string v2, "\u56fa\u5b9a\u516c\u7f51\u7aef\u53e3\uff08\u7559\u7a7a\u4e3a\u968f\u673a\uff09"

    const/4 v3, 0x1

    invoke-direct {v0, v15, v2, v1, v3}, Lcom/termux/app/ux/ServicePanelView;->input(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/EditText;

    move-result-object v18

    .line 892
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, v0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 893
    const-string v2, "\u8f6c\u53d1\u672c\u673a Web \u670d\u52a1 8090\uff0c\u4e0d\u9700\u8981\u8d26\u53f7\uff1b\u7559\u7a7a\u5219\u6bcf\u6b21\u968f\u673a\u7aef\u53e3\uff0c\u586b\u4e86\u4f1a\u5c3d\u91cf\u590d\u7528\uff0c\u88ab\u522b\u4eba\u5360\u7528\u65f6\u81ea\u52a8\u6362\u968f\u673a\u3002"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 894
    const/high16 v8, 0x41300000    # 11.0f

    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 895
    iget v2, v0, Lcom/termux/app/ux/ServicePanelView;->textDim:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 896
    const/4 v2, 0x4

    invoke-direct {v0, v2}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v3

    const/16 v4, 0xa

    invoke-direct {v0, v4}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v5

    invoke-virtual {v1, v12, v3, v12, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 897
    invoke-virtual {v15, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 898
    invoke-virtual {v11, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 901
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v3, v0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v1, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 902
    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 903
    const-string v3, "\u8282\u70b9"

    invoke-direct {v0, v3}, Lcom/termux/app/ux/ServicePanelView;->label(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 904
    const/4 v3, 0x3

    new-array v5, v3, [Landroid/widget/TextView;

    .line 905
    new-instance v6, Landroid/widget/LinearLayout;

    iget-object v2, v0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v6, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 906
    invoke-virtual {v6, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 907
    const/4 v2, 0x0

    :goto_3
    if-ge v2, v3, :cond_6

    .line 908
    sget-object v19, Lcom/termux/app/ux/FrpClient;->PRESET_NAMES:[Ljava/lang/String;

    aget-object v3, v19, v2

    aget v4, v7, v12

    if-ne v4, v2, :cond_4

    const/4 v4, 0x1

    goto :goto_4

    :cond_4
    const/4 v4, 0x0

    :goto_4
    invoke-direct {v0, v3, v4}, Lcom/termux/app/ux/ServicePanelView;->chip(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v3

    aput-object v3, v5, v2

    .line 909
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 910
    if-lez v2, :cond_5

    .line 911
    const/16 v4, 0x8

    invoke-direct {v0, v4}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v8

    invoke-virtual {v3, v8, v12, v12, v12}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 913
    :cond_5
    aget-object v4, v5, v2

    invoke-virtual {v6, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 907
    add-int/lit8 v2, v2, 0x1

    const/4 v3, 0x3

    const/16 v4, 0xa

    const/high16 v8, 0x41300000    # 11.0f

    goto :goto_3

    .line 915
    :cond_6
    const/4 v2, 0x6

    invoke-direct {v0, v2}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v2

    move-object v3, v1

    const/4 v1, -0x2

    move-object v4, v6

    move v6, v2

    const/4 v2, -0x2

    move-object v8, v3

    const/4 v3, 0x0

    move-object/from16 v21, v4

    const/4 v4, 0x0

    move-object/from16 v22, v5

    const/4 v5, 0x0

    move-object/from16 v13, v21

    invoke-direct/range {v0 .. v6}, Lcom/termux/app/ux/ServicePanelView;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v8, v13, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 917
    const-string v1, "\u670d\u52a1\u5668\u5730\u5740"

    invoke-static {}, Lcom/termux/app/ux/FrpClient;->host()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v8, v1, v2, v12}, Lcom/termux/app/ux/ServicePanelView;->input(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/EditText;

    move-result-object v5

    .line 918
    invoke-static {}, Lcom/termux/app/ux/FrpClient;->port()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u670d\u52a1\u7aef\u53e3"

    const/4 v3, 0x1

    invoke-direct {v0, v8, v2, v1, v3}, Lcom/termux/app/ux/ServicePanelView;->input(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/EditText;

    move-result-object v6

    .line 919
    const-string v1, "Token"

    invoke-static {}, Lcom/termux/app/ux/FrpClient;->token()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v8, v1, v2, v12}, Lcom/termux/app/ux/ServicePanelView;->input(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/EditText;

    move-result-object v1

    .line 920
    const-string v2, "\u7528\u6237\u540d\uff08\u53ef\u7559\u7a7a\uff09"

    invoke-static {}, Lcom/termux/app/ux/FrpClient;->user()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v8, v2, v3, v12}, Lcom/termux/app/ux/ServicePanelView;->input(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/EditText;

    move-result-object v2

    .line 922
    const/4 v3, 0x0

    :goto_5
    const/4 v13, 0x3

    if-ge v3, v13, :cond_7

    .line 923
    nop

    .line 924
    aget-object v4, v22, v3

    new-instance v0, Lcom/termux/app/ux/ServicePanelView$14;

    move-object v12, v4

    move-object v13, v8

    move-object/from16 v20, v10

    move-object/from16 v4, v22

    const/high16 v10, 0x41300000    # 11.0f

    move-object v8, v2

    move-object v2, v7

    move-object v7, v1

    move-object/from16 v1, p0

    invoke-direct/range {v0 .. v8}, Lcom/termux/app/ux/ServicePanelView$14;-><init>(Lcom/termux/app/ux/ServicePanelView;[II[Landroid/widget/TextView;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;)V

    move-object/from16 v21, v1

    move-object v1, v0

    move-object/from16 v0, v21

    move-object/from16 v21, v6

    move-object/from16 v23, v7

    move-object/from16 v24, v8

    move-object v7, v2

    move-object v8, v5

    invoke-virtual {v12, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 922
    add-int/lit8 v3, v3, 0x1

    move-object v8, v13

    move-object/from16 v10, v20

    move-object/from16 v1, v23

    move-object/from16 v2, v24

    const/4 v12, 0x0

    goto :goto_5

    .line 940
    :cond_7
    move-object/from16 v23, v1

    move-object/from16 v24, v2

    move-object/from16 v21, v6

    move-object v13, v8

    move-object/from16 v20, v10

    const/high16 v10, 0x41300000    # 11.0f

    move-object v8, v5

    const-string v1, "\u6620\u5c04\u5230"

    invoke-direct {v0, v1}, Lcom/termux/app/ux/ServicePanelView;->label(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v13, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 941
    const/4 v1, 0x2

    new-array v5, v1, [Landroid/widget/TextView;

    .line 942
    const/16 v1, 0x1f9a

    const/16 v2, 0x849

    filled-new-array {v1, v2}, [I

    move-result-object v3

    .line 943
    new-instance v12, Landroid/widget/LinearLayout;

    iget-object v1, v0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v12, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 944
    const/4 v1, 0x0

    invoke-virtual {v12, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 945
    const/4 v4, 0x0

    :goto_6
    const/4 v1, 0x2

    if-ge v4, v1, :cond_b

    .line 946
    nop

    .line 947
    if-nez v4, :cond_8

    const-string v1, "Web 8090"

    goto :goto_7

    :cond_8
    const-string v1, "FTP 2121"

    :goto_7
    const/16 v19, 0x0

    aget v2, v20, v19

    aget v6, v3, v4

    if-ne v2, v6, :cond_9

    const/4 v2, 0x1

    goto :goto_8

    :cond_9
    const/4 v2, 0x0

    :goto_8
    invoke-direct {v0, v1, v2}, Lcom/termux/app/ux/ServicePanelView;->chip(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v1

    aput-object v1, v5, v4

    .line 948
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v6, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 949
    if-lez v4, :cond_a

    .line 950
    const/16 v1, 0x8

    invoke-direct {v0, v1}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v2

    const/4 v1, 0x0

    invoke-virtual {v6, v2, v1, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 952
    :cond_a
    aget-object v1, v5, v4

    new-instance v0, Lcom/termux/app/ux/ServicePanelView$15;

    const/16 v17, 0x8

    move-object v10, v1

    move-object/from16 v2, v20

    move-object/from16 v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/termux/app/ux/ServicePanelView$15;-><init>(Lcom/termux/app/ux/ServicePanelView;[I[II[Landroid/widget/TextView;)V

    move-object/from16 v20, v1

    move-object v1, v0

    move-object/from16 v0, v20

    move-object/from16 v20, v2

    invoke-virtual {v10, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 960
    aget-object v1, v5, v4

    invoke-virtual {v12, v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 945
    add-int/lit8 v4, v4, 0x1

    const/high16 v10, 0x41300000    # 11.0f

    goto :goto_6

    .line 962
    :cond_b
    const/4 v5, 0x0

    const/4 v10, 0x4

    invoke-direct {v0, v10}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v6

    const/4 v1, -0x2

    const/4 v2, -0x2

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct/range {v0 .. v6}, Lcom/termux/app/ux/ServicePanelView;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v13, v12, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 964
    invoke-static {}, Lcom/termux/app/ux/FrpClient;->remotePort()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u516c\u7f51\u7aef\u53e3"

    const/4 v3, 0x1

    invoke-direct {v0, v13, v2, v1, v3}, Lcom/termux/app/ux/ServicePanelView;->input(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/EditText;

    move-result-object v6

    .line 966
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, v0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 967
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u53ef\u7528\u7aef\u53e3 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Lcom/termux/app/ux/FrpClient;->PRESET_PORTS:[Ljava/lang/String;

    const/16 v19, 0x0

    aget v4, v7, v19

    aget-object v3, v3, v4

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\uff0c\u9700\u8981\u81ea\u5df1\u6709 frps \u6216\u5df2\u6ce8\u518c\u7684\u514d\u8d39\u8282\u70b9\u3002"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 968
    const/high16 v2, 0x41300000    # 11.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 969
    iget v2, v0, Lcom/termux/app/ux/ServicePanelView;->textDim:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 970
    invoke-direct {v0, v10}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v2

    const/16 v3, 0xa

    invoke-direct {v0, v3}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v3

    const/4 v12, 0x0

    invoke-virtual {v1, v12, v2, v12, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 971
    invoke-virtual {v13, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 972
    invoke-virtual {v11, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 974
    new-instance v5, Lcom/termux/app/ux/ServicePanelView$16;

    invoke-direct {v5, v0, v15, v9, v13}, Lcom/termux/app/ux/ServicePanelView$16;-><init>(Lcom/termux/app/ux/ServicePanelView;Landroid/widget/LinearLayout;[ILandroid/widget/LinearLayout;)V

    .line 980
    invoke-interface {v5}, Ljava/lang/Runnable;->run()V

    .line 982
    const/4 v3, 0x0

    :goto_9
    const/4 v10, 0x2

    if-ge v3, v10, :cond_c

    .line 983
    nop

    .line 984
    aget-object v12, v14, v3

    new-instance v0, Lcom/termux/app/ux/ServicePanelView$17;

    move-object/from16 v1, p0

    move-object v2, v9

    move-object v4, v14

    invoke-direct/range {v0 .. v5}, Lcom/termux/app/ux/ServicePanelView$17;-><init>(Lcom/termux/app/ux/ServicePanelView;[II[Landroid/widget/TextView;Ljava/lang/Runnable;)V

    move-object/from16 v25, v1

    move-object v1, v0

    move-object/from16 v0, v25

    invoke-virtual {v12, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 982
    add-int/lit8 v3, v3, 0x1

    goto :goto_9

    .line 995
    :cond_c
    move-object v2, v9

    new-instance v1, Landroid/widget/ScrollView;

    iget-object v3, v0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v1, v3}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 996
    new-instance v3, Landroid/view/ViewGroup$LayoutParams;

    const/4 v4, -0x1

    const/4 v13, -0x2

    invoke-direct {v3, v4, v13}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v11, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 998
    new-instance v3, Landroid/app/AlertDialog$Builder;

    iget-object v4, v0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v3, v4}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 999
    const-string v4, "\u5185\u7f51\u7a7f\u900f"

    invoke-virtual {v3, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    .line 1000
    invoke-virtual {v3, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v11

    new-instance v0, Lcom/termux/app/ux/ServicePanelView$18;

    move-object/from16 v1, p0

    move-object v10, v6

    move-object v4, v7

    move-object v5, v8

    move-object/from16 v3, v18

    move-object/from16 v9, v20

    move-object/from16 v6, v21

    move-object/from16 v7, v23

    move-object/from16 v8, v24

    invoke-direct/range {v0 .. v10}, Lcom/termux/app/ux/ServicePanelView$18;-><init>(Lcom/termux/app/ux/ServicePanelView;[ILandroid/widget/EditText;[ILandroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;[ILandroid/widget/EditText;)V

    .line 1001
    const-string v1, "\u4fdd\u5b58"

    invoke-virtual {v11, v1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1042
    const-string v1, "\u53d6\u6d88"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1043
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 1044
    return-void
.end method

.method private static parseInt(Ljava/lang/String;I)I
    .locals 0

    .line 853
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 854
    :catchall_0
    move-exception p0

    .line 855
    return p1
.end method

.method private playEnter()V
    .locals 3

    .line 303
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->content:Landroid/widget/LinearLayout;

    const/16 v1, 0x3c

    const/16 v2, 0x37

    invoke-static {v0, v1, v2}, Lcom/termux/app/ux/UxPageAnim;->staggerIn(Landroid/view/ViewGroup;II)V

    .line 304
    return-void
.end method

.method private prefs(ZZ)V
    .locals 3

    .line 533
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    const-string v1, "filesvc"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 534
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "web"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "ftp"

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 535
    return-void
.end method

.method private refreshTunnel()V
    .locals 5

    .line 725
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->tunStatus:Landroid/widget/TextView;

    if-nez v0, :cond_0

    .line 726
    return-void

    .line 728
    :cond_0
    invoke-direct {p0}, Lcom/termux/app/ux/ServicePanelView;->engine()I

    move-result v0

    .line 731
    invoke-direct {p0, v0}, Lcom/termux/app/ux/ServicePanelView;->engineRunning(I)Z

    move-result v1

    const/16 v2, 0x8

    const/4 v3, 0x0

    if-eqz v1, :cond_4

    .line 732
    iget-object v1, p0, Lcom/termux/app/ux/ServicePanelView;->tunSwitch:Landroid/widget/Switch;

    const/4 v4, 0x1

    invoke-direct {p0, v1, v4}, Lcom/termux/app/ux/ServicePanelView;->setSilent(Landroid/widget/Switch;Z)V

    .line 733
    invoke-direct {p0, v0}, Lcom/termux/app/ux/ServicePanelView;->engineConnected(I)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 734
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5df2\u8fde\u63a5  \u00b7  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-direct {p0}, Lcom/termux/app/ux/ServicePanelView;->tunnelUrl()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 735
    iget v1, p0, Lcom/termux/app/ux/ServicePanelView;->accent:I

    .line 736
    iget-object v2, p0, Lcom/termux/app/ux/ServicePanelView;->tunCopy:Landroid/widget/TextView;

    if-eqz v2, :cond_9

    .line 737
    iget-object v2, p0, Lcom/termux/app/ux/ServicePanelView;->tunCopy:Landroid/widget/TextView;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setVisibility(I)V

    goto/16 :goto_4

    .line 740
    :cond_1
    invoke-direct {p0, v0}, Lcom/termux/app/ux/ServicePanelView;->engineDetail(I)Ljava/lang/String;

    move-result-object v1

    .line 741
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0, v0}, Lcom/termux/app/ux/ServicePanelView;->engineStatus(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_2

    const-string v1, ""

    goto :goto_0

    :cond_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "  \u00b7  "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 742
    iget v1, p0, Lcom/termux/app/ux/ServicePanelView;->textDim:I

    .line 743
    iget-object v3, p0, Lcom/termux/app/ux/ServicePanelView;->tunCopy:Landroid/widget/TextView;

    if-eqz v3, :cond_3

    .line 744
    iget-object v3, p0, Lcom/termux/app/ux/ServicePanelView;->tunCopy:Landroid/widget/TextView;

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 746
    :cond_3
    goto/16 :goto_4

    .line 748
    :cond_4
    iget-object v1, p0, Lcom/termux/app/ux/ServicePanelView;->tunSwitch:Landroid/widget/Switch;

    invoke-direct {p0, v1, v3}, Lcom/termux/app/ux/ServicePanelView;->setSilent(Landroid/widget/Switch;Z)V

    .line 749
    invoke-direct {p0, v0}, Lcom/termux/app/ux/ServicePanelView;->engineDetail(I)Ljava/lang/String;

    move-result-object v1

    .line 750
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_5

    .line 751
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u672a\u8fd0\u884c  \u00b7  "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_3

    .line 752
    :cond_5
    if-nez v0, :cond_7

    .line 753
    invoke-static {}, Lcom/termux/app/ux/BoreTunnel;->wantedPort()I

    move-result v0

    .line 754
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u514d\u767b\u5f55  \u00b7  bore.pub  "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-lez v0, :cond_6

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u56fa\u5b9a "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_6
    const-string v0, "\u968f\u673a\u7aef\u53e3"

    :goto_1
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 755
    goto :goto_3

    .line 756
    :cond_7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "FRP  \u00b7  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lcom/termux/app/ux/FrpClient;->host()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_8

    const-string v1, "\u9700\u81ea\u5907 frps \u670d\u52a1\u5668"

    goto :goto_2

    :cond_8
    invoke-static {}, Lcom/termux/app/ux/FrpClient;->host()Ljava/lang/String;

    move-result-object v1

    :goto_2
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 758
    :goto_3
    iget v1, p0, Lcom/termux/app/ux/ServicePanelView;->textDim:I

    .line 759
    iget-object v3, p0, Lcom/termux/app/ux/ServicePanelView;->tunCopy:Landroid/widget/TextView;

    if-eqz v3, :cond_9

    .line 760
    iget-object v3, p0, Lcom/termux/app/ux/ServicePanelView;->tunCopy:Landroid/widget/TextView;

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 763
    :cond_9
    :goto_4
    iget-object v2, p0, Lcom/termux/app/ux/ServicePanelView;->tunStatus:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_a

    .line 764
    iget-object v2, p0, Lcom/termux/app/ux/ServicePanelView;->tunStatus:Landroid/widget/TextView;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 766
    :cond_a
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->tunStatus:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v0

    if-eq v0, v1, :cond_b

    .line 767
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->tunStatus:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 769
    :cond_b
    return-void
.end method

.method private resolveTheme()V
    .locals 4

    .line 126
    invoke-direct {p0}, Lcom/termux/app/ux/ServicePanelView;->systemDark()Z

    move-result v0

    iput-boolean v0, p0, Lcom/termux/app/ux/ServicePanelView;->dark:Z

    .line 127
    iget-boolean v0, p0, Lcom/termux/app/ux/ServicePanelView;->dark:Z

    if-eqz v0, :cond_0

    const v0, -0xedecea

    goto :goto_0

    :cond_0
    const v0, -0x80706

    :goto_0
    const-string v1, "uxBg"

    invoke-direct {p0, v1, v0}, Lcom/termux/app/ux/ServicePanelView;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/ServicePanelView;->pageBg:I

    .line 128
    iget-boolean v0, p0, Lcom/termux/app/ux/ServicePanelView;->dark:Z

    if-eqz v0, :cond_1

    const v0, -0xe3e1de

    goto :goto_1

    :cond_1
    const/4 v0, -0x1

    :goto_1
    const-string v1, "uxSurface"

    invoke-direct {p0, v1, v0}, Lcom/termux/app/ux/ServicePanelView;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/ServicePanelView;->cardBg:I

    .line 129
    iget-boolean v0, p0, Lcom/termux/app/ux/ServicePanelView;->dark:Z

    if-eqz v0, :cond_2

    const v0, -0xd5d2cd

    goto :goto_2

    :cond_2
    const v0, -0x161411

    :goto_2
    const-string v1, "uxDivider"

    invoke-direct {p0, v1, v0}, Lcom/termux/app/ux/ServicePanelView;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/ServicePanelView;->stroke:I

    .line 130
    iget-boolean v0, p0, Lcom/termux/app/ux/ServicePanelView;->dark:Z

    if-eqz v0, :cond_3

    const v0, -0x191716

    goto :goto_3

    :cond_3
    const v0, -0xe9e7e3

    :goto_3
    const-string v1, "uxText"

    invoke-direct {p0, v1, v0}, Lcom/termux/app/ux/ServicePanelView;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/ServicePanelView;->textMain:I

    .line 131
    iget-boolean v0, p0, Lcom/termux/app/ux/ServicePanelView;->dark:Z

    if-eqz v0, :cond_4

    const v0, -0x655f56

    goto :goto_4

    :cond_4
    const v0, -0x837968

    :goto_4
    const-string v1, "uxTextSecondary"

    invoke-direct {p0, v1, v0}, Lcom/termux/app/ux/ServicePanelView;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/ServicePanelView;->textDim:I

    .line 132
    const-string v0, "colorPrimary"

    const v1, -0xc28101

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/ServicePanelView;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/ServicePanelView;->accent:I

    .line 133
    iget v0, p0, Lcom/termux/app/ux/ServicePanelView;->accent:I

    if-ne v0, v1, :cond_6

    .line 135
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "ux_accent"

    const-string v2, "color"

    iget-object v3, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-virtual {v3}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 136
    if-eqz v0, :cond_5

    .line 137
    iget-object v1, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/ServicePanelView;->accent:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 140
    :cond_5
    goto :goto_5

    .line 139
    :catchall_0
    move-exception v0

    .line 142
    :cond_6
    :goto_5
    return-void
.end method

.method public static restoreAsync(Landroid/app/Activity;)V
    .locals 2

    .line 1175
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/termux/app/ux/ServicePanelView$19;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/ServicePanelView$19;-><init>(Landroid/app/Activity;)V

    const-string p0, "svc-restore"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1218
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 1219
    return-void
.end method

.method private rootRow(I)Landroid/widget/LinearLayout;
    .locals 14

    .line 414
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 415
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 416
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 418
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 419
    const-string v3, "\u76ee\u5f55"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 420
    const/high16 v3, 0x41400000    # 12.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 421
    iget v4, p0, Lcom/termux/app/ux/ServicePanelView;->textDim:I

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 422
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, -0x2

    invoke-direct {v4, v1, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 424
    const/4 v2, 0x2

    new-array v12, v2, [Landroid/widget/TextView;

    .line 425
    const/4 v4, 0x1

    filled-new-array {v1, v4}, [I

    move-result-object v10

    .line 426
    const/4 v11, 0x0

    :goto_0
    if-ge v11, v2, :cond_5

    .line 427
    nop

    .line 428
    if-nez v11, :cond_0

    const-string v5, "\u5185\u90e8\u5b58\u50a8"

    goto :goto_1

    :cond_0
    const-string v5, "Termux \u4e3b\u76ee\u5f55"

    :goto_1
    invoke-static {p1}, Lcom/termux/app/ux/ServerRoot;->mode(I)I

    move-result v7

    aget v8, v10, v11

    if-ne v7, v8, :cond_1

    const/4 v7, 0x1

    goto :goto_2

    :cond_1
    const/4 v7, 0x0

    :goto_2
    invoke-direct {p0, v5, v7}, Lcom/termux/app/ux/ServicePanelView;->chip(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v5

    aput-object v5, v12, v11

    .line 429
    aget-object v5, v12, v11

    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 430
    aget-object v5, v12, v11

    const/16 v7, 0xa

    invoke-direct {p0, v7}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v8

    const/4 v9, 0x5

    invoke-direct {p0, v9}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v13

    invoke-direct {p0, v7}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v7

    invoke-direct {p0, v9}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v9

    invoke-virtual {v5, v8, v13, v7, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 431
    aget v5, v10, v11

    if-ne v5, v4, :cond_3

    invoke-static {}, Lcom/termux/app/ux/ServerRoot;->termuxAvailable()Z

    move-result v5

    if-nez v5, :cond_3

    .line 432
    aget-object v5, v12, v11

    iget-boolean v7, p0, Lcom/termux/app/ux/ServicePanelView;->dark:Z

    if-eqz v7, :cond_2

    const v7, -0xa5a09a

    goto :goto_3

    :cond_2
    const v7, -0x403a33

    :goto_3
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextColor(I)V

    move-object v8, p0

    move v9, p1

    goto :goto_4

    .line 434
    :cond_3
    aget-object v5, v12, v11

    new-instance v7, Lcom/termux/app/ux/ServicePanelView$6;

    move-object v8, p0

    move v9, p1

    invoke-direct/range {v7 .. v12}, Lcom/termux/app/ux/ServicePanelView$6;-><init>(Lcom/termux/app/ux/ServicePanelView;I[II[Landroid/widget/TextView;)V

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 440
    :goto_4
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 441
    if-lez v11, :cond_4

    .line 442
    const/16 v5, 0x8

    invoke-direct {p0, v5}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v5

    invoke-virtual {p1, v5, v1, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 444
    :cond_4
    aget-object v5, v12, v11

    invoke-virtual {v0, v5, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 426
    add-int/lit8 v11, v11, 0x1

    move p1, v9

    goto :goto_0

    .line 446
    :cond_5
    move-object v8, p0

    return-object v0
.end method

.method private setEngine(I)V
    .locals 3

    .line 634
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    const-string v1, "filesvc"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "tunnel_engine"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 635
    return-void
.end method

.method private setSilent(Landroid/widget/Switch;Z)V
    .locals 1

    .line 538
    if-nez p1, :cond_0

    .line 539
    return-void

    .line 541
    :cond_0
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 542
    invoke-virtual {p1, p2}, Landroid/widget/Switch;->setChecked(Z)V

    .line 543
    iget-object p2, p0, Lcom/termux/app/ux/ServicePanelView;->webSwitch:Landroid/widget/Switch;

    if-ne p1, p2, :cond_1

    iget-object p2, p0, Lcom/termux/app/ux/ServicePanelView;->webListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;

    goto :goto_0

    .line 544
    :cond_1
    iget-object p2, p0, Lcom/termux/app/ux/ServicePanelView;->ftpSwitch:Landroid/widget/Switch;

    if-ne p1, p2, :cond_2

    iget-object p2, p0, Lcom/termux/app/ux/ServicePanelView;->ftpListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;

    goto :goto_0

    :cond_2
    iget-object p2, p0, Lcom/termux/app/ux/ServicePanelView;->tunListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;

    .line 543
    :goto_0
    invoke-virtual {p1, p2}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 545
    return-void
.end method

.method private static setTab(Landroid/view/View;Z)V
    .locals 1

    .line 1168
    instance-of v0, p0, Landroid/widget/TextView;

    if-eqz v0, :cond_1

    .line 1169
    check-cast p0, Landroid/widget/TextView;

    if-eqz p1, :cond_0

    const/4 p1, -0x1

    goto :goto_0

    :cond_0
    const p1, -0x777778

    :goto_0
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1171
    :cond_1
    return-void
.end method

.method private setTunnelAutoStart(Z)V
    .locals 3

    .line 642
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    const-string v1, "filesvc"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "tunnel_on"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 643
    return-void
.end method

.method public static show(Landroid/app/Activity;Z)V
    .locals 7

    .line 1134
    :try_start_0
    const-string v0, "activity_termux_root_view"

    invoke-static {p0, v0}, Lcom/termux/app/ux/ServicePanelView;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 1135
    if-nez v0, :cond_0

    .line 1136
    return-void

    .line 1138
    :cond_0
    const-string v1, "activity_termux_root_relative_layout"

    invoke-static {p0, v1}, Lcom/termux/app/ux/ServicePanelView;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 1139
    const-string v2, "tab_terminal"

    invoke-static {p0, v2}, Lcom/termux/app/ux/ServicePanelView;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    .line 1140
    const-string v3, "tab_service"

    invoke-static {p0, v3}, Lcom/termux/app/ux/ServicePanelView;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v3

    invoke-virtual {p0, v3}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    .line 1141
    const/4 v4, 0x1

    const/16 v5, 0x8

    const/4 v6, 0x0

    if-eqz p1, :cond_3

    .line 1142
    invoke-static {p0}, Lcom/termux/app/ux/ServicePanelView;->attach(Landroid/app/Activity;)Lcom/termux/app/ux/ServicePanelView;

    move-result-object p0

    .line 1143
    if-eqz p0, :cond_1

    .line 1144
    invoke-virtual {p0, v6}, Lcom/termux/app/ux/ServicePanelView;->setVisibility(I)V

    .line 1145
    invoke-virtual {p0}, Lcom/termux/app/ux/ServicePanelView;->refresh()V

    .line 1147
    :cond_1
    if-eqz v1, :cond_2

    .line 1148
    invoke-virtual {v1, v5}, Landroid/view/View;->setVisibility(I)V

    .line 1150
    :cond_2
    invoke-static {v2, v6}, Lcom/termux/app/ux/ServicePanelView;->setTab(Landroid/view/View;Z)V

    .line 1151
    invoke-static {v3, v4}, Lcom/termux/app/ux/ServicePanelView;->setTab(Landroid/view/View;Z)V

    .line 1152
    goto :goto_0

    .line 1153
    :cond_3
    const-string p0, "svc_panel"

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p0

    .line 1154
    if-eqz p0, :cond_4

    .line 1155
    invoke-virtual {p0, v5}, Landroid/view/View;->setVisibility(I)V

    .line 1157
    :cond_4
    if-eqz v1, :cond_5

    .line 1158
    invoke-virtual {v1, v6}, Landroid/view/View;->setVisibility(I)V

    .line 1160
    :cond_5
    invoke-static {v2, v4}, Lcom/termux/app/ux/ServicePanelView;->setTab(Landroid/view/View;Z)V

    .line 1161
    invoke-static {v3, v6}, Lcom/termux/app/ux/ServicePanelView;->setTab(Landroid/view/View;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1164
    :goto_0
    goto :goto_1

    .line 1163
    :catchall_0
    move-exception p0

    .line 1165
    :goto_1
    return-void
.end method

.method private showTunnelLog()V
    .locals 6

    .line 780
    invoke-direct {p0}, Lcom/termux/app/ux/ServicePanelView;->engine()I

    move-result v0

    .line 781
    if-nez v0, :cond_0

    invoke-static {}, Lcom/termux/app/ux/BoreTunnel;->logText()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/termux/app/ux/FrpClient;->logText()Ljava/lang/String;

    move-result-object v1

    .line 782
    :goto_0
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 783
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0, v0}, Lcom/termux/app/ux/ServicePanelView;->engineStatus(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-direct {p0, v0}, Lcom/termux/app/ux/ServicePanelView;->engineDetail(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 785
    :cond_1
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 786
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 787
    const/high16 v1, 0x41300000    # 11.0f

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 788
    iget v1, p0, Lcom/termux/app/ux/ServicePanelView;->textMain:I

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 789
    sget-object v1, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 790
    const/16 v1, 0x10

    invoke-direct {p0, v1}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v3

    const/16 v4, 0xc

    invoke-direct {p0, v4}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v5

    invoke-direct {p0, v1}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v1

    invoke-direct {p0, v4}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v4

    invoke-virtual {v2, v3, v5, v1, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 791
    new-instance v1, Landroid/widget/ScrollView;

    iget-object v3, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v1, v3}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 792
    new-instance v3, Landroid/view/ViewGroup$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 793
    new-instance v2, Landroid/app/AlertDialog$Builder;

    iget-object v3, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 794
    if-nez v0, :cond_2

    const-string v0, "\u96a7\u9053\u65e5\u5fd7"

    goto :goto_1

    :cond_2
    const-string v0, "frpc \u65e5\u5fd7"

    :goto_1
    invoke-virtual {v2, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 795
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 796
    const-string v1, "\u5173\u95ed"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 797
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 798
    return-void
.end method

.method private statusRow(Landroid/widget/TextView;I)Landroid/widget/LinearLayout;
    .locals 5

    .line 336
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 337
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 338
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 339
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, -0x2

    invoke-direct {v2, v1, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 341
    invoke-direct {p0}, Lcom/termux/app/ux/ServicePanelView;->copyBtn()Landroid/widget/TextView;

    move-result-object v2

    .line 342
    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 343
    new-instance v3, Lcom/termux/app/ux/ServicePanelView$5;

    invoke-direct {v3, p0, p2}, Lcom/termux/app/ux/ServicePanelView$5;-><init>(Lcom/termux/app/ux/ServicePanelView;I)V

    .line 352
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 353
    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 354
    if-nez p2, :cond_0

    .line 355
    iput-object v2, p0, Lcom/termux/app/ux/ServicePanelView;->webCopy:Landroid/widget/TextView;

    goto :goto_0

    .line 356
    :cond_0
    const/4 p1, 0x1

    if-ne p2, p1, :cond_1

    .line 357
    iput-object v2, p0, Lcom/termux/app/ux/ServicePanelView;->ftpCopy:Landroid/widget/TextView;

    goto :goto_0

    .line 359
    :cond_1
    iput-object v2, p0, Lcom/termux/app/ux/ServicePanelView;->tunCopy:Landroid/widget/TextView;

    .line 361
    :goto_0
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 362
    const/16 p2, 0xa

    invoke-direct {p0, p2}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result p2

    invoke-virtual {p1, p2, v1, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 363
    invoke-virtual {v0, v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 364
    return-object v0
.end method

.method private stopEngine(I)V
    .locals 1

    .line 666
    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 667
    invoke-static {}, Lcom/termux/app/ux/BoreTunnel;->stop()V

    .line 668
    iget-object p1, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-static {p1, v0}, Lcom/termux/app/ux/BoreTunnel;->setAutoStart(Landroid/content/Context;Z)V

    goto :goto_0

    .line 670
    :cond_0
    invoke-static {}, Lcom/termux/app/ux/FrpClient;->stop()V

    .line 671
    iget-object p1, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-static {p1, v0}, Lcom/termux/app/ux/FrpClient;->setAutoStart(Landroid/content/Context;Z)V

    .line 673
    :goto_0
    return-void
.end method

.method private styleChip(Landroid/widget/TextView;Z)V
    .locals 2

    .line 819
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 820
    const/16 v1, 0x9

    invoke-direct {p0, v1}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 821
    if-eqz p2, :cond_0

    .line 822
    iget p2, p0, Lcom/termux/app/ux/ServicePanelView;->accent:I

    invoke-virtual {v0, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 823
    const/4 p2, -0x1

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_0

    .line 825
    :cond_0
    const/4 p2, 0x0

    invoke-virtual {v0, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 826
    const/4 p2, 0x1

    invoke-direct {p0, p2}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result p2

    iget v1, p0, Lcom/termux/app/ux/ServicePanelView;->stroke:I

    invoke-virtual {v0, p2, v1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 827
    iget p2, p0, Lcom/termux/app/ux/ServicePanelView;->textDim:I

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 829
    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 830
    return-void
.end method

.method private systemDark()Z
    .locals 2

    .line 99
    invoke-virtual {p0}, Lcom/termux/app/ux/ServicePanelView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v0, v0, 0x30

    const/16 v1, 0x20

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private themeColor(Ljava/lang/String;I)I
    .locals 3

    .line 106
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "attr"

    iget-object v2, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 107
    if-nez p1, :cond_0

    .line 108
    return p2

    .line 110
    :cond_0
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 111
    iget-object v1, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, p1, v0, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 112
    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1c

    if-lt p1, v1, :cond_1

    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1f

    if-gt p1, v1, :cond_1

    .line 114
    iget p1, v0, Landroid/util/TypedValue;->data:I

    return p1

    .line 116
    :cond_1
    iget p1, v0, Landroid/util/TypedValue;->resourceId:I

    if-eqz p1, :cond_2

    .line 117
    iget-object p1, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    iget v0, v0, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    .line 121
    :cond_2
    goto :goto_0

    .line 120
    :catchall_0
    move-exception p1

    .line 122
    :goto_0
    return p2
.end method

.method private tintSwitch(Landroid/widget/Switch;)V
    .locals 12

    .line 309
    :try_start_0
    iget v0, p0, Lcom/termux/app/ux/ServicePanelView;->accent:I

    .line 310
    iget-boolean v1, p0, Lcom/termux/app/ux/ServicePanelView;->dark:Z

    if-eqz v1, :cond_0

    const v1, -0x75706c

    goto :goto_0

    :cond_0
    const v1, -0x46413c

    .line 311
    :goto_0
    iget v2, p0, Lcom/termux/app/ux/ServicePanelView;->accent:I

    const v3, 0xffffff

    and-int/2addr v2, v3

    const/high16 v3, 0x55000000

    or-int/2addr v2, v3

    .line 312
    iget-boolean v3, p0, Lcom/termux/app/ux/ServicePanelView;->dark:Z

    if-eqz v3, :cond_1

    const v3, -0xc5c0bc

    goto :goto_1

    :cond_1
    const v3, -0x221e1c

    .line 313
    :goto_1
    new-instance v4, Landroid/content/res/ColorStateList;

    const v5, 0x10100a0

    filled-new-array {v5}, [I

    move-result-object v6

    const v7, -0x10100a0

    filled-new-array {v7}, [I

    move-result-object v8

    const/4 v9, 0x2

    new-array v10, v9, [[I

    const/4 v11, 0x0

    aput-object v6, v10, v11

    const/4 v6, 0x1

    aput-object v8, v10, v6

    filled-new-array {v0, v1}, [I

    move-result-object v0

    invoke-direct {v4, v10, v0}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    .line 316
    new-instance v0, Landroid/content/res/ColorStateList;

    filled-new-array {v5}, [I

    move-result-object v1

    filled-new-array {v7}, [I

    move-result-object v5

    new-array v7, v9, [[I

    aput-object v1, v7, v11

    aput-object v5, v7, v6

    filled-new-array {v2, v3}, [I

    move-result-object v1

    invoke-direct {v0, v7, v1}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    .line 319
    invoke-virtual {p1, v4}, Landroid/widget/Switch;->setThumbTintList(Landroid/content/res/ColorStateList;)V

    .line 320
    invoke-virtual {p1, v0}, Landroid/widget/Switch;->setTrackTintList(Landroid/content/res/ColorStateList;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 322
    goto :goto_2

    .line 321
    :catchall_0
    move-exception p1

    .line 323
    :goto_2
    return-void
.end method

.method private toast(Ljava/lang/String;)V
    .locals 2

    .line 622
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 624
    goto :goto_0

    .line 623
    :catchall_0
    move-exception p1

    .line 625
    :goto_0
    return-void
.end method

.method private tunnelAutoStart()Z
    .locals 3

    .line 638
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    const-string v1, "filesvc"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "tunnel_on"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method private tunnelUrl()Ljava/lang/String;
    .locals 1

    .line 662
    invoke-direct {p0}, Lcom/termux/app/ux/ServicePanelView;->engine()I

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/termux/app/ux/BoreTunnel;->publicUrl()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/termux/app/ux/FrpClient;->publicUrl()Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0
.end method


# virtual methods
.method public applyTheme()V
    .locals 4

    .line 146
    iget v0, p0, Lcom/termux/app/ux/ServicePanelView;->pageBg:I

    .line 147
    iget v1, p0, Lcom/termux/app/ux/ServicePanelView;->cardBg:I

    .line 148
    iget v2, p0, Lcom/termux/app/ux/ServicePanelView;->textMain:I

    .line 149
    invoke-direct {p0}, Lcom/termux/app/ux/ServicePanelView;->resolveTheme()V

    .line 150
    iget v3, p0, Lcom/termux/app/ux/ServicePanelView;->pageBg:I

    if-ne v3, v0, :cond_0

    iget v0, p0, Lcom/termux/app/ux/ServicePanelView;->cardBg:I

    if-ne v0, v1, :cond_0

    iget v0, p0, Lcom/termux/app/ux/ServicePanelView;->textMain:I

    if-eq v0, v2, :cond_1

    .line 151
    :cond_0
    invoke-direct {p0}, Lcom/termux/app/ux/ServicePanelView;->buildUi()V

    .line 152
    invoke-virtual {p0}, Lcom/termux/app/ux/ServicePanelView;->refresh()V

    .line 154
    :cond_1
    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 4

    .line 1049
    invoke-super {p0}, Landroid/widget/LinearLayout;->onAttachedToWindow()V

    .line 1050
    sget-object v0, Lcom/termux/app/ux/ServicePanelView;->sMain:Landroid/os/Handler;

    iget-object v1, p0, Lcom/termux/app/ux/ServicePanelView;->frpTicker:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1051
    sget-object v0, Lcom/termux/app/ux/ServicePanelView;->sMain:Landroid/os/Handler;

    iget-object v1, p0, Lcom/termux/app/ux/ServicePanelView;->frpTicker:Ljava/lang/Runnable;

    const-wide/16 v2, 0x320

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1052
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .line 1056
    invoke-super {p0}, Landroid/widget/LinearLayout;->onDetachedFromWindow()V

    .line 1057
    sget-object v0, Lcom/termux/app/ux/ServicePanelView;->sMain:Landroid/os/Handler;

    iget-object v1, p0, Lcom/termux/app/ux/ServicePanelView;->frpTicker:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1058
    return-void
.end method

.method public refresh()V
    .locals 8

    .line 1062
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->webStatus:Landroid/widget/TextView;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->ftpStatus:Landroid/widget/TextView;

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 1065
    :cond_0
    invoke-static {}, Lcom/termux/app/ux/HttpFileServer;->isRunning()Z

    move-result v0

    const/16 v1, 0x8

    const/4 v2, 0x1

    const-string v3, ":"

    const-string v4, "\u672a\u8fd0\u884c"

    const/4 v5, 0x0

    if-eqz v0, :cond_1

    .line 1066
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->webStatus:Landroid/widget/TextView;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u8fd0\u884c\u4e2d  \u00b7  http://"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-static {}, Lcom/termux/app/ux/HttpFileServer;->localIp()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-static {}, Lcom/termux/app/ux/HttpFileServer;->getPort()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1067
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->webStatus:Landroid/widget/TextView;

    iget v6, p0, Lcom/termux/app/ux/ServicePanelView;->accent:I

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1068
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->webSwitch:Landroid/widget/Switch;

    invoke-direct {p0, v0, v2}, Lcom/termux/app/ux/ServicePanelView;->setSilent(Landroid/widget/Switch;Z)V

    .line 1069
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->webCopy:Landroid/widget/TextView;

    if-eqz v0, :cond_2

    .line 1070
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->webCopy:Landroid/widget/TextView;

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 1073
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->webStatus:Landroid/widget/TextView;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1074
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->webStatus:Landroid/widget/TextView;

    iget v6, p0, Lcom/termux/app/ux/ServicePanelView;->textDim:I

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1075
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->webSwitch:Landroid/widget/Switch;

    invoke-direct {p0, v0, v5}, Lcom/termux/app/ux/ServicePanelView;->setSilent(Landroid/widget/Switch;Z)V

    .line 1076
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->webCopy:Landroid/widget/TextView;

    if-eqz v0, :cond_2

    .line 1077
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->webCopy:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1080
    :cond_2
    :goto_0
    invoke-static {}, Lcom/termux/app/ux/FtpServer;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1081
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->ftpStatus:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u8fd0\u884c\u4e2d  \u00b7  ftp://"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Lcom/termux/app/ux/HttpFileServer;->localIp()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Lcom/termux/app/ux/FtpServer;->getPort()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1082
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->ftpStatus:Landroid/widget/TextView;

    iget v1, p0, Lcom/termux/app/ux/ServicePanelView;->accent:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1083
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->ftpSwitch:Landroid/widget/Switch;

    invoke-direct {p0, v0, v2}, Lcom/termux/app/ux/ServicePanelView;->setSilent(Landroid/widget/Switch;Z)V

    .line 1084
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->ftpCopy:Landroid/widget/TextView;

    if-eqz v0, :cond_4

    .line 1085
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->ftpCopy:Landroid/widget/TextView;

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_1

    .line 1088
    :cond_3
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->ftpStatus:Landroid/widget/TextView;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1089
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->ftpStatus:Landroid/widget/TextView;

    iget v2, p0, Lcom/termux/app/ux/ServicePanelView;->textDim:I

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1090
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->ftpSwitch:Landroid/widget/Switch;

    invoke-direct {p0, v0, v5}, Lcom/termux/app/ux/ServicePanelView;->setSilent(Landroid/widget/Switch;Z)V

    .line 1091
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->ftpCopy:Landroid/widget/TextView;

    if-eqz v0, :cond_4

    .line 1092
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->ftpCopy:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1095
    :cond_4
    :goto_1
    invoke-direct {p0}, Lcom/termux/app/ux/ServicePanelView;->refreshTunnel()V

    .line 1096
    return-void

    .line 1063
    :cond_5
    :goto_2
    return-void
.end method
