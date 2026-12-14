.class public final Lcom/termux/app/ux/ServicePanelView;
.super Landroid/widget/LinearLayout;
.source "ServicePanelView.java"


# static fields
.field private static final ENGINE_BORE:I = 0x0

.field private static final ENGINE_FRP:I = 0x1

.field private static final F_ACCENT:I

.field private static final F_CARD_DARK:I

.field private static final F_CARD_LIGHT:I

.field private static final F_DIM_DARK:I

.field private static final F_DIM_LIGHT:I

.field private static final F_ERR_DARK:I = -0x94cb

.field private static final F_ERR_LIGHT:I = -0x94cb

.field private static final F_PAGE_DARK:I

.field private static final F_PAGE_LIGHT:I

.field private static final F_STROKE_DARK:I

.field private static final F_STROKE_LIGHT:I

.field private static final F_TEXT_DARK:I

.field private static final F_TEXT_LIGHT:I

.field private static final PREFS:Ljava/lang/String; = "filesvc"

.field private static final SVC_TUNNEL:I = 0x9

.field private static final sMain:Landroid/os/Handler;


# instance fields
.field private accent:I

.field private final act:Landroid/app/Activity;

.field private cardBg:I

.field private content:Landroid/widget/LinearLayout;

.field private danger:I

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

.field private tunToastShown:Z

.field private webCopy:Landroid/widget/TextView;

.field private final webListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;

.field private webStatus:Landroid/widget/TextView;

.field private webSwitch:Landroid/widget/Switch;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 37
    sget v0, Lcom/termux/app/ux/UxTokens;->BG:I

    sput v0, Lcom/termux/app/ux/ServicePanelView;->F_PAGE_DARK:I

    .line 38
    sget v0, Lcom/termux/app/ux/UxTokens;->BG:I

    sput v0, Lcom/termux/app/ux/ServicePanelView;->F_PAGE_LIGHT:I

    .line 39
    sget v0, Lcom/termux/app/ux/UxTokens;->SURFACE:I

    sput v0, Lcom/termux/app/ux/ServicePanelView;->F_CARD_DARK:I

    .line 40
    sget v0, Lcom/termux/app/ux/UxTokens;->SURFACE:I

    sput v0, Lcom/termux/app/ux/ServicePanelView;->F_CARD_LIGHT:I

    .line 41
    sget v0, Lcom/termux/app/ux/UxTokens;->BORDER:I

    sput v0, Lcom/termux/app/ux/ServicePanelView;->F_STROKE_DARK:I

    .line 42
    sget v0, Lcom/termux/app/ux/UxTokens;->BORDER:I

    sput v0, Lcom/termux/app/ux/ServicePanelView;->F_STROKE_LIGHT:I

    .line 43
    sget v0, Lcom/termux/app/ux/UxTokens;->INK:I

    sput v0, Lcom/termux/app/ux/ServicePanelView;->F_TEXT_DARK:I

    .line 44
    sget v0, Lcom/termux/app/ux/UxTokens;->INK:I

    sput v0, Lcom/termux/app/ux/ServicePanelView;->F_TEXT_LIGHT:I

    .line 45
    sget v0, Lcom/termux/app/ux/UxTokens;->MUTED:I

    sput v0, Lcom/termux/app/ux/ServicePanelView;->F_DIM_DARK:I

    .line 46
    sget v0, Lcom/termux/app/ux/UxTokens;->MUTED:I

    sput v0, Lcom/termux/app/ux/ServicePanelView;->F_DIM_LIGHT:I

    .line 47
    sget v0, Lcom/termux/app/ux/UxTokens;->INK:I

    sput v0, Lcom/termux/app/ux/ServicePanelView;->F_ACCENT:I

    .line 70
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/termux/app/ux/ServicePanelView;->sMain:Landroid/os/Handler;

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;)V
    .locals 1

    .line 92
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 71
    new-instance v0, Lcom/termux/app/ux/ServicePanelView$1;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/ServicePanelView$1;-><init>(Lcom/termux/app/ux/ServicePanelView;)V

    iput-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->frpTicker:Ljava/lang/Runnable;

    .line 501
    new-instance v0, Lcom/termux/app/ux/ServicePanelView$8;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/ServicePanelView$8;-><init>(Lcom/termux/app/ux/ServicePanelView;)V

    iput-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->webListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;

    .line 508
    new-instance v0, Lcom/termux/app/ux/ServicePanelView$9;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/ServicePanelView$9;-><init>(Lcom/termux/app/ux/ServicePanelView;)V

    iput-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->ftpListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;

    .line 515
    new-instance v0, Lcom/termux/app/ux/ServicePanelView$10;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/ServicePanelView$10;-><init>(Lcom/termux/app/ux/ServicePanelView;)V

    iput-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->tunListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;

    .line 93
    iput-object p1, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    .line 94
    invoke-static {p1}, Lcom/termux/app/ux/ServerRoot;->init(Landroid/content/Context;)V

    .line 95
    invoke-static {p1}, Lcom/termux/app/ux/FrpClient;->init(Landroid/content/Context;)V

    .line 96
    invoke-static {p1}, Lcom/termux/app/ux/BoreTunnel;->init(Landroid/content/Context;)V

    .line 97
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/termux/app/ux/ServicePanelView;->setOrientation(I)V

    .line 98
    const-string p1, "svc_panel"

    invoke-virtual {p0, p1}, Lcom/termux/app/ux/ServicePanelView;->setTag(Ljava/lang/Object;)V

    .line 99
    invoke-direct {p0}, Lcom/termux/app/ux/ServicePanelView;->resolveTheme()V

    .line 100
    invoke-direct {p0}, Lcom/termux/app/ux/ServicePanelView;->buildUi()V

    .line 101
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

.method static synthetic access$1902(Lcom/termux/app/ux/ServicePanelView;Z)Z
    .locals 0

    .line 34
    iput-boolean p1, p0, Lcom/termux/app/ux/ServicePanelView;->tunToastShown:Z

    return p1
.end method

.method static synthetic access$200(Lcom/termux/app/ux/ServicePanelView;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Lcom/termux/app/ux/ServicePanelView;->copyTunnelUrl()V

    return-void
.end method

.method static synthetic access$2000(Lcom/termux/app/ux/ServicePanelView;I)Ljava/lang/String;
    .locals 0

    .line 34
    invoke-direct {p0, p1}, Lcom/termux/app/ux/ServicePanelView;->engineStatus(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2100(Lcom/termux/app/ux/ServicePanelView;Landroid/widget/TextView;Z)V
    .locals 0

    .line 34
    invoke-direct {p0, p1, p2}, Lcom/termux/app/ux/ServicePanelView;->styleChip(Landroid/widget/TextView;Z)V

    return-void
.end method

.method static synthetic access$2200(Lcom/termux/app/ux/ServicePanelView;I)V
    .locals 0

    .line 34
    invoke-direct {p0, p1}, Lcom/termux/app/ux/ServicePanelView;->setEngine(I)V

    return-void
.end method

.method static synthetic access$2300(Ljava/lang/String;I)I
    .locals 0

    .line 34
    invoke-static {p0, p1}, Lcom/termux/app/ux/ServicePanelView;->parseInt(Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method static synthetic access$2400(Lcom/termux/app/ux/ServicePanelView;)Z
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

    .line 529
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

    .line 533
    goto :goto_0

    .line 532
    :catchall_0
    move-exception v0

    .line 534
    :goto_0
    return-void
.end method

.method public static attach(Landroid/app/Activity;)Lcom/termux/app/ux/ServicePanelView;
    .locals 6

    .line 1153
    const-string v0, "activity_termux_root_view"

    invoke-static {p0, v0}, Lcom/termux/app/ux/ServicePanelView;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 1154
    if-nez v0, :cond_0

    .line 1155
    const/4 p0, 0x0

    return-object p0

    .line 1157
    :cond_0
    const-string v1, "svc_panel"

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    .line 1158
    instance-of v2, v1, Lcom/termux/app/ux/ServicePanelView;

    if-eqz v2, :cond_1

    .line 1159
    check-cast v1, Lcom/termux/app/ux/ServicePanelView;

    .line 1160
    invoke-virtual {v1}, Lcom/termux/app/ux/ServicePanelView;->applyTheme()V

    .line 1161
    return-object v1

    .line 1163
    :cond_1
    new-instance v1, Lcom/termux/app/ux/ServicePanelView;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/ServicePanelView;-><init>(Landroid/app/Activity;)V

    .line 1164
    const-string v2, "bottom_tab_bar"

    invoke-static {p0, v2}, Lcom/termux/app/ux/ServicePanelView;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p0

    .line 1165
    if-eqz p0, :cond_2

    invoke-static {v0, p0}, Lcom/termux/app/ux/ServicePanelView;->indexOfChildSafe(Landroid/view/ViewGroup;Landroid/view/View;)I

    move-result p0

    goto :goto_0

    :cond_2
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p0

    .line 1166
    :goto_0
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, -0x1

    invoke-direct {v2, v5, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1167
    invoke-virtual {v0, v1, p0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 1168
    return-object v1
.end method

.method private buildUi()V
    .locals 18

    .line 175
    move-object/from16 v0, p0

    invoke-virtual {v0}, Lcom/termux/app/ux/ServicePanelView;->removeAllViews()V

    .line 176
    iget v1, v0, Lcom/termux/app/ux/ServicePanelView;->pageBg:I

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/ServicePanelView;->setBackgroundColor(I)V

    .line 178
    new-instance v1, Landroid/widget/ScrollView;

    iget-object v2, v0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 179
    const/4 v7, 0x1

    invoke-virtual {v1, v7}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 180
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, v0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/termux/app/ux/ServicePanelView;->content:Landroid/widget/LinearLayout;

    .line 181
    iget-object v2, v0, Lcom/termux/app/ux/ServicePanelView;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 182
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

    .line 183
    iget-object v2, v0, Lcom/termux/app/ux/ServicePanelView;->content:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/view/ViewGroup$LayoutParams;

    const/4 v4, -0x1

    const/4 v9, -0x2

    invoke-direct {v3, v4, v9}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 184
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Lcom/termux/app/ux/ServicePanelView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 187
    new-instance v10, Landroid/widget/TextView;

    iget-object v1, v0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v10, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 188
    const-string v1, "\u670d\u52a1"

    invoke-virtual {v10, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 189
    const/high16 v1, 0x41d00000    # 26.0f

    invoke-virtual {v10, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 190
    invoke-static {}, Lcom/termux/app/ux/UxTokens;->titleFace()Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v10, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 191
    const v1, -0x43dc28f6    # -0.01f

    invoke-virtual {v10, v1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 192
    iget v1, v0, Lcom/termux/app/ux/ServicePanelView;->textMain:I

    invoke-virtual {v10, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 193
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

    .line 196
    new-instance v10, Landroid/widget/LinearLayout;

    iget-object v1, v0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v10, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 197
    invoke-virtual {v10, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 198
    invoke-direct {v0, v10}, Lcom/termux/app/ux/ServicePanelView;->styleCard(Landroid/view/View;)V

    .line 199
    invoke-direct {v0, v8}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v1

    invoke-direct {v0, v12}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v2

    invoke-direct {v0, v8}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v3

    invoke-direct {v0, v12}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v4

    invoke-virtual {v10, v1, v2, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 201
    new-instance v11, Landroid/widget/LinearLayout;

    iget-object v1, v0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v11, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 202
    const/4 v13, 0x0

    invoke-virtual {v11, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 203
    invoke-virtual {v11, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 204
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, v0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 205
    const-string v2, "Web \u6587\u4ef6\u670d\u52a1\u5668"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 206
    iget v2, v0, Lcom/termux/app/ux/ServicePanelView;->textMain:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 207
    const/high16 v14, 0x41800000    # 16.0f

    invoke-virtual {v1, v14}, Landroid/widget/TextView;->setTextSize(F)V

    .line 208
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-direct {v2, v13, v9, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v11, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 209
    new-instance v1, Landroid/widget/Switch;

    iget-object v2, v0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/termux/app/ux/ServicePanelView;->webSwitch:Landroid/widget/Switch;

    .line 210
    iget-object v1, v0, Lcom/termux/app/ux/ServicePanelView;->webSwitch:Landroid/widget/Switch;

    invoke-direct {v0, v1}, Lcom/termux/app/ux/ServicePanelView;->tintSwitch(Landroid/widget/Switch;)V

    .line 211
    iget-object v1, v0, Lcom/termux/app/ux/ServicePanelView;->webSwitch:Landroid/widget/Switch;

    iget-object v2, v0, Lcom/termux/app/ux/ServicePanelView;->webListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;

    invoke-virtual {v1, v2}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 212
    iget-object v1, v0, Lcom/termux/app/ux/ServicePanelView;->webSwitch:Landroid/widget/Switch;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 213
    const/4 v6, 0x0

    const/4 v1, -0x2

    const/4 v2, -0x2

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct/range {v0 .. v6}, Lcom/termux/app/ux/ServicePanelView;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v10, v11, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 215
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, v0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/termux/app/ux/ServicePanelView;->webStatus:Landroid/widget/TextView;

    .line 216
    iget-object v1, v0, Lcom/termux/app/ux/ServicePanelView;->webStatus:Landroid/widget/TextView;

    iget v2, v0, Lcom/termux/app/ux/ServicePanelView;->textDim:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 217
    iget-object v1, v0, Lcom/termux/app/ux/ServicePanelView;->webStatus:Landroid/widget/TextView;

    const/high16 v11, 0x41500000    # 13.0f

    invoke-virtual {v1, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 218
    iget-object v1, v0, Lcom/termux/app/ux/ServicePanelView;->webStatus:Landroid/widget/TextView;

    invoke-direct {v0, v1, v13}, Lcom/termux/app/ux/ServicePanelView;->statusRow(Landroid/widget/TextView;I)Landroid/widget/LinearLayout;

    move-result-object v1

    const/16 v2, 0x8

    invoke-direct {v0, v2}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v4

    move-object v3, v1

    const/4 v1, -0x1

    move/from16 v16, v2

    const/4 v2, -0x2

    move-object/from16 v17, v3

    const/4 v3, 0x0

    move-object/from16 v11, v17

    invoke-direct/range {v0 .. v6}, Lcom/termux/app/ux/ServicePanelView;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v10, v11, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 219
    invoke-direct {v0, v13}, Lcom/termux/app/ux/ServicePanelView;->rootRow(I)Landroid/widget/LinearLayout;

    move-result-object v11

    const/16 v1, 0xa

    invoke-direct {v0, v1}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v4

    move v2, v1

    const/4 v1, -0x1

    move v3, v2

    const/4 v2, -0x2

    move/from16 v16, v3

    const/4 v3, 0x0

    invoke-direct/range {v0 .. v6}, Lcom/termux/app/ux/ServicePanelView;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v10, v11, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 221
    iget-object v11, v0, Lcom/termux/app/ux/ServicePanelView;->content:Landroid/widget/LinearLayout;

    invoke-direct {v0, v12}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v6

    const/4 v1, -0x1

    const/4 v4, 0x0

    invoke-direct/range {v0 .. v6}, Lcom/termux/app/ux/ServicePanelView;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v11, v10, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 224
    new-instance v10, Landroid/widget/LinearLayout;

    iget-object v1, v0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v10, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 225
    invoke-virtual {v10, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 226
    invoke-direct {v0, v10}, Lcom/termux/app/ux/ServicePanelView;->styleCard(Landroid/view/View;)V

    .line 227
    invoke-direct {v0, v8}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v1

    invoke-direct {v0, v12}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v2

    invoke-direct {v0, v8}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v3

    invoke-direct {v0, v12}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v4

    invoke-virtual {v10, v1, v2, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 229
    new-instance v11, Landroid/widget/LinearLayout;

    iget-object v1, v0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v11, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 230
    invoke-virtual {v11, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 231
    invoke-virtual {v11, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 232
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, v0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 233
    const-string v2, "FTP \u670d\u52a1\u5668"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 234
    iget v2, v0, Lcom/termux/app/ux/ServicePanelView;->textMain:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 235
    invoke-virtual {v1, v14}, Landroid/widget/TextView;->setTextSize(F)V

    .line 236
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v13, v9, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v11, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 237
    new-instance v1, Landroid/widget/Switch;

    iget-object v2, v0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/termux/app/ux/ServicePanelView;->ftpSwitch:Landroid/widget/Switch;

    .line 238
    iget-object v1, v0, Lcom/termux/app/ux/ServicePanelView;->ftpSwitch:Landroid/widget/Switch;

    invoke-direct {v0, v1}, Lcom/termux/app/ux/ServicePanelView;->tintSwitch(Landroid/widget/Switch;)V

    .line 239
    iget-object v1, v0, Lcom/termux/app/ux/ServicePanelView;->ftpSwitch:Landroid/widget/Switch;

    iget-object v2, v0, Lcom/termux/app/ux/ServicePanelView;->ftpListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;

    invoke-virtual {v1, v2}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 240
    iget-object v1, v0, Lcom/termux/app/ux/ServicePanelView;->ftpSwitch:Landroid/widget/Switch;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 241
    const/4 v6, 0x0

    const/4 v1, -0x2

    const/4 v2, -0x2

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct/range {v0 .. v6}, Lcom/termux/app/ux/ServicePanelView;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v10, v11, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 243
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, v0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/termux/app/ux/ServicePanelView;->ftpStatus:Landroid/widget/TextView;

    .line 244
    iget-object v1, v0, Lcom/termux/app/ux/ServicePanelView;->ftpStatus:Landroid/widget/TextView;

    iget v2, v0, Lcom/termux/app/ux/ServicePanelView;->textDim:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 245
    iget-object v1, v0, Lcom/termux/app/ux/ServicePanelView;->ftpStatus:Landroid/widget/TextView;

    const/high16 v2, 0x41500000    # 13.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 246
    iget-object v1, v0, Lcom/termux/app/ux/ServicePanelView;->ftpStatus:Landroid/widget/TextView;

    invoke-direct {v0, v1, v7}, Lcom/termux/app/ux/ServicePanelView;->statusRow(Landroid/widget/TextView;I)Landroid/widget/LinearLayout;

    move-result-object v11

    const/16 v1, 0x8

    invoke-direct {v0, v1}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v4

    move/from16 v16, v1

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct/range {v0 .. v6}, Lcom/termux/app/ux/ServicePanelView;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v10, v11, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 247
    invoke-direct {v0, v7}, Lcom/termux/app/ux/ServicePanelView;->rootRow(I)Landroid/widget/LinearLayout;

    move-result-object v11

    const/16 v1, 0xa

    invoke-direct {v0, v1}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v4

    move/from16 v16, v1

    const/4 v1, -0x1

    invoke-direct/range {v0 .. v6}, Lcom/termux/app/ux/ServicePanelView;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v10, v11, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 249
    iget-object v11, v0, Lcom/termux/app/ux/ServicePanelView;->content:Landroid/widget/LinearLayout;

    invoke-direct {v0, v12}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v6

    const/4 v1, -0x1

    const/4 v4, 0x0

    invoke-direct/range {v0 .. v6}, Lcom/termux/app/ux/ServicePanelView;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v11, v10, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 252
    new-instance v10, Landroid/widget/LinearLayout;

    iget-object v1, v0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v10, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 253
    invoke-virtual {v10, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 254
    invoke-direct {v0, v10}, Lcom/termux/app/ux/ServicePanelView;->styleCard(Landroid/view/View;)V

    .line 255
    invoke-direct {v0, v8}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v1

    invoke-direct {v0, v12}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v2

    invoke-direct {v0, v8}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v3

    invoke-direct {v0, v12}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v4

    invoke-virtual {v10, v1, v2, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 256
    new-instance v1, Lcom/termux/app/ux/ServicePanelView$2;

    invoke-direct {v1, v0}, Lcom/termux/app/ux/ServicePanelView$2;-><init>(Lcom/termux/app/ux/ServicePanelView;)V

    invoke-virtual {v10, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 261
    new-instance v1, Lcom/termux/app/ux/ServicePanelView$3;

    invoke-direct {v1, v0}, Lcom/termux/app/ux/ServicePanelView$3;-><init>(Lcom/termux/app/ux/ServicePanelView;)V

    invoke-virtual {v10, v1}, Landroid/widget/LinearLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 268
    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v1, v0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v7, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 269
    invoke-virtual {v7, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 270
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 271
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, v0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 272
    const-string v2, "\u5185\u7f51\u7a7f\u900f"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 273
    iget v2, v0, Lcom/termux/app/ux/ServicePanelView;->textMain:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 274
    invoke-virtual {v1, v14}, Landroid/widget/TextView;->setTextSize(F)V

    .line 275
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v13, v9, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 277
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, v0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 278
    const-string v2, "\u914d\u7f6e"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 279
    const/high16 v2, 0x41500000    # 13.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 280
    iget v2, v0, Lcom/termux/app/ux/ServicePanelView;->accent:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 281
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

    .line 282
    new-instance v2, Lcom/termux/app/ux/ServicePanelView$4;

    invoke-direct {v2, v0}, Lcom/termux/app/ux/ServicePanelView$4;-><init>(Lcom/termux/app/ux/ServicePanelView;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 287
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 289
    new-instance v1, Landroid/widget/Switch;

    iget-object v2, v0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/termux/app/ux/ServicePanelView;->tunSwitch:Landroid/widget/Switch;

    .line 290
    iget-object v1, v0, Lcom/termux/app/ux/ServicePanelView;->tunSwitch:Landroid/widget/Switch;

    invoke-direct {v0, v1}, Lcom/termux/app/ux/ServicePanelView;->tintSwitch(Landroid/widget/Switch;)V

    .line 291
    iget-object v1, v0, Lcom/termux/app/ux/ServicePanelView;->tunSwitch:Landroid/widget/Switch;

    iget-object v2, v0, Lcom/termux/app/ux/ServicePanelView;->tunListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;

    invoke-virtual {v1, v2}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 292
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 293
    invoke-direct {v0, v4}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v2

    invoke-virtual {v1, v2, v13, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 294
    iget-object v2, v0, Lcom/termux/app/ux/ServicePanelView;->tunSwitch:Landroid/widget/Switch;

    invoke-virtual {v7, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 295
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v1, -0x2

    const/4 v2, -0x2

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct/range {v0 .. v6}, Lcom/termux/app/ux/ServicePanelView;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v10, v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 297
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, v0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/termux/app/ux/ServicePanelView;->tunStatus:Landroid/widget/TextView;

    .line 298
    iget-object v1, v0, Lcom/termux/app/ux/ServicePanelView;->tunStatus:Landroid/widget/TextView;

    iget v2, v0, Lcom/termux/app/ux/ServicePanelView;->textDim:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 299
    iget-object v1, v0, Lcom/termux/app/ux/ServicePanelView;->tunStatus:Landroid/widget/TextView;

    const/high16 v2, 0x41500000    # 13.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 300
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

    .line 302
    iget-object v7, v0, Lcom/termux/app/ux/ServicePanelView;->content:Landroid/widget/LinearLayout;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v6

    const/4 v1, -0x1

    const/4 v4, 0x0

    invoke-direct/range {v0 .. v6}, Lcom/termux/app/ux/ServicePanelView;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v7, v10, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 304
    invoke-virtual/range {p0 .. p0}, Lcom/termux/app/ux/ServicePanelView;->refresh()V

    .line 305
    invoke-direct/range {p0 .. p0}, Lcom/termux/app/ux/ServicePanelView;->playEnter()V

    .line 306
    return-void
.end method

.method private chip(Ljava/lang/String;Z)Landroid/widget/TextView;
    .locals 4

    .line 840
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 841
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 842
    const/high16 p1, 0x41500000    # 13.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 843
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 844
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

    .line 845
    invoke-direct {p0, v0, p2}, Lcom/termux/app/ux/ServicePanelView;->styleChip(Landroid/widget/TextView;Z)V

    .line 846
    return-object v0
.end method

.method private copyBtn()Landroid/widget/TextView;
    .locals 5

    .line 376
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 377
    const-string v1, "\u590d\u5236"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 378
    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 379
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 380
    const/16 v1, 0xe

    invoke-direct {p0, v1}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v2

    const/4 v3, 0x5

    invoke-direct {p0, v3}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v1

    invoke-direct {p0, v3}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v3

    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 381
    iget-object v1, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    const/16 v2, 0x3e7

    invoke-static {v1, v2}, Lcom/termux/app/ux/UxTokens;->outline(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 382
    sget v1, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 383
    const/4 v1, 0x1

    invoke-direct {p0, v1}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setElevation(F)V

    .line 384
    return-object v0
.end method

.method private copyServiceUrl(I)V
    .locals 2

    .line 390
    const-string v0, "\u5f00\u542f\u540e\u53ef\u590d\u5236\u5730\u5740"

    const-string v1, ":"

    if-nez p1, :cond_1

    .line 391
    invoke-static {}, Lcom/termux/app/ux/HttpFileServer;->isRunning()Z

    move-result p1

    if-nez p1, :cond_0

    .line 392
    invoke-direct {p0, v0}, Lcom/termux/app/ux/ServicePanelView;->toast(Ljava/lang/String;)V

    .line 393
    return-void

    .line 395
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

    .line 397
    :cond_1
    invoke-static {}, Lcom/termux/app/ux/FtpServer;->isRunning()Z

    move-result p1

    if-nez p1, :cond_2

    .line 398
    invoke-direct {p0, v0}, Lcom/termux/app/ux/ServicePanelView;->toast(Ljava/lang/String;)V

    .line 399
    return-void

    .line 401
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

    .line 403
    :goto_0
    invoke-direct {p0, p1}, Lcom/termux/app/ux/ServicePanelView;->copyText(Ljava/lang/String;)V

    .line 404
    return-void
.end method

.method private copyText(Ljava/lang/String;)V
    .locals 2

    .line 408
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    const-string v1, "clipboard"

    .line 409
    invoke-virtual {v0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    .line 410
    const-string v1, "url"

    invoke-static {v1, p1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 411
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

    .line 413
    goto :goto_0

    .line 412
    :catchall_0
    move-exception p1

    .line 414
    :goto_0
    return-void
.end method

.method private copyTunnelUrl()V
    .locals 1

    .line 803
    invoke-direct {p0}, Lcom/termux/app/ux/ServicePanelView;->engine()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/termux/app/ux/ServicePanelView;->engineConnected(I)Z

    move-result v0

    if-nez v0, :cond_0

    .line 804
    const-string v0, "\u5f00\u542f\u540e\u8fd9\u91cc\u4f1a\u663e\u793a\u516c\u7f51\u5730\u5740"

    invoke-direct {p0, v0}, Lcom/termux/app/ux/ServicePanelView;->toast(Ljava/lang/String;)V

    .line 805
    return-void

    .line 807
    :cond_0
    invoke-direct {p0}, Lcom/termux/app/ux/ServicePanelView;->tunnelUrl()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/termux/app/ux/ServicePanelView;->copyText(Ljava/lang/String;)V

    .line 808
    return-void
.end method

.method private dp(I)I
    .locals 1

    .line 162
    int-to-float p1, p1

    invoke-virtual {p0}, Lcom/termux/app/ux/ServicePanelView;->getResources()Landroid/content/res/Resources;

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

.method private engine()I
    .locals 3

    .line 634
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

    .line 654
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

    .line 662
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

.method private engineFailing(I)Z
    .locals 1

    .line 667
    if-nez p1, :cond_0

    .line 668
    invoke-static {}, Lcom/termux/app/ux/BoreTunnel;->isFailed()Z

    move-result p1

    return p1

    .line 670
    :cond_0
    invoke-static {}, Lcom/termux/app/ux/FrpClient;->statusText()Ljava/lang/String;

    move-result-object p1

    .line 671
    const-string v0, "\u5931\u8d25"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "\u65e0\u6cd5\u8fde\u63a5"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method

.method private engineRunning(I)Z
    .locals 0

    .line 650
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

    .line 658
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

    .line 523
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    const-string v1, "android.permission.READ_EXTERNAL_STORAGE"

    invoke-virtual {v0, v1}, Landroid/app/Activity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    .line 524
    const-string v1, "android.permission.WRITE_EXTERNAL_STORAGE"

    invoke-virtual {v0, v1}, Landroid/app/Activity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 523
    :goto_0
    return v0
.end method

.method public static id(Landroid/app/Activity;Ljava/lang/String;)I
    .locals 2

    .line 1181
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

    .line 1172
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 1173
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    if-ne v1, p1, :cond_0

    .line 1174
    return v0

    .line 1172
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1177
    :cond_1
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p0

    return p0
.end method

.method private input(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/EditText;
    .locals 3

    .line 861
    invoke-direct {p0, p2}, Lcom/termux/app/ux/ServicePanelView;->label(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 862
    new-instance p2, Landroid/widget/EditText;

    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {p2, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 863
    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 864
    const/high16 p3, 0x41700000    # 15.0f

    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setTextSize(F)V

    .line 865
    iget p3, p0, Lcom/termux/app/ux/ServicePanelView;->textMain:I

    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setTextColor(I)V

    .line 866
    iget p3, p0, Lcom/termux/app/ux/ServicePanelView;->textDim:I

    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 867
    const/4 p3, 0x1

    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 868
    iget-object p3, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-static {p3}, Lcom/termux/app/ux/UxTokens;->field(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 869
    const/16 p3, 0xc

    invoke-direct {p0, p3}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v0

    const/16 v1, 0x9

    invoke-direct {p0, v1}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v2

    invoke-direct {p0, p3}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result p3

    invoke-direct {p0, v1}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v1

    invoke-virtual {p2, v0, v2, p3, v1}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 870
    const/4 p3, 0x2

    if-eqz p4, :cond_0

    .line 871
    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setInputType(I)V

    goto :goto_0

    .line 873
    :cond_0
    const/16 p4, 0x91

    invoke-virtual {p2, p4}, Landroid/widget/EditText;->setInputType(I)V

    .line 875
    :goto_0
    new-instance p4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v0, -0x1

    const/4 v1, -0x2

    invoke-direct {p4, v0, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 876
    invoke-direct {p0, p3}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result p3

    iput p3, p4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 877
    const/4 p3, 0x6

    invoke-direct {p0, p3}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result p3

    iput p3, p4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 878
    invoke-virtual {p1, p2, p4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 879
    return-object p2
.end method

.method private label(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 3

    .line 831
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 832
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 833
    const/high16 p1, 0x41400000    # 12.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 834
    iget p1, p0, Lcom/termux/app/ux/ServicePanelView;->textDim:I

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 835
    const/16 p1, 0xa

    invoke-direct {p0, p1}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result p1

    const/4 v1, 0x2

    invoke-direct {p0, v1}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, p1, v2, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 836
    return-object v0
.end method

.method private lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    .locals 1

    .line 333
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, p1, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 334
    invoke-virtual {v0, p3, p4, p5, p6}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 335
    return-object v0
.end method

.method private markLive(Landroid/widget/TextView;Z)V
    .locals 3

    .line 1097
    if-nez p1, :cond_0

    .line 1098
    return-void

    .line 1100
    :cond_0
    if-eqz p2, :cond_1

    sget v0, Lcom/termux/app/ux/UxTokens;->INK:I

    goto :goto_0

    :cond_1
    sget v0, Lcom/termux/app/ux/UxTokens;->MUTED:I

    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1101
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1102
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 1103
    if-eqz p2, :cond_2

    .line 1104
    const p2, -0x94cb

    invoke-virtual {v0, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    goto :goto_1

    .line 1106
    :cond_2
    const/4 p2, 0x0

    invoke-virtual {v0, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1107
    invoke-direct {p0, v1}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result p2

    sget v1, Lcom/termux/app/ux/UxTokens;->BORDER:I

    invoke-virtual {v0, p2, v1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1109
    :goto_1
    const/4 p2, 0x7

    invoke-direct {p0, p2}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v1

    invoke-direct {p0, p2}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setSize(II)V

    .line 1110
    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1, v1, v1}, Landroid/widget/TextView;->setCompoundDrawablesRelativeWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 1111
    invoke-direct {p0, p2}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    .line 1112
    return-void
.end method

.method private needsStorage(I)Z
    .locals 0

    .line 553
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

    .line 455
    invoke-static {p1}, Lcom/termux/app/ux/ServerRoot;->mode(I)I

    move-result v0

    if-ne p2, v0, :cond_0

    .line 456
    return-void

    .line 458
    :cond_0
    const/4 v0, 0x1

    if-ne p2, v0, :cond_1

    invoke-static {}, Lcom/termux/app/ux/ServerRoot;->termuxAvailable()Z

    move-result v1

    if-nez v1, :cond_1

    .line 459
    const-string p1, "\u65e0\u6cd5\u8bbf\u95ee Termux \u4e3b\u76ee\u5f55"

    invoke-direct {p0, p1}, Lcom/termux/app/ux/ServicePanelView;->toast(Ljava/lang/String;)V

    .line 460
    return-void

    .line 462
    :cond_1
    iget-object v1, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-static {v1, p1, p2}, Lcom/termux/app/ux/ServerRoot;->setMode(Landroid/content/Context;II)V

    .line 463
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    array-length v3, p3

    if-ge v2, v3, :cond_4

    .line 464
    aget-object v3, p3, v2

    if-nez v2, :cond_2

    move v4, v1

    goto :goto_1

    :cond_2
    move v4, v0

    :goto_1
    if-ne v4, p2, :cond_3

    move v4, v0

    goto :goto_2

    :cond_3
    move v4, v1

    :goto_2
    invoke-direct {p0, v3, v4}, Lcom/termux/app/ux/ServicePanelView;->styleChip(Landroid/widget/TextView;Z)V

    .line 465
    aget-object v3, p3, v2

    const/high16 v4, 0x41400000    # 12.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 466
    aget-object v3, p3, v2

    const/16 v4, 0xc

    invoke-direct {p0, v4}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v5

    const/4 v6, 0x6

    invoke-direct {p0, v6}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v7

    invoke-direct {p0, v4}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v4

    invoke-direct {p0, v6}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v6

    invoke-virtual {v3, v5, v7, v4, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 463
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 468
    :cond_4
    if-nez p1, :cond_5

    .line 469
    invoke-static {}, Lcom/termux/app/ux/HttpFileServer;->isRunning()Z

    move-result p2

    goto :goto_3

    :cond_5
    invoke-static {}, Lcom/termux/app/ux/FtpServer;->isRunning()Z

    move-result p2

    .line 470
    :goto_3
    invoke-virtual {p0}, Lcom/termux/app/ux/ServicePanelView;->refresh()V

    .line 471
    if-nez p2, :cond_6

    .line 472
    return-void

    .line 474
    :cond_6
    new-instance p2, Ljava/lang/Thread;

    new-instance p3, Lcom/termux/app/ux/ServicePanelView$7;

    invoke-direct {p3, p0, p1}, Lcom/termux/app/ux/ServicePanelView$7;-><init>(Lcom/termux/app/ux/ServicePanelView;I)V

    const-string p1, "root-switch"

    invoke-direct {p2, p3, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 497
    invoke-virtual {p2}, Ljava/lang/Thread;->start()V

    .line 498
    return-void
.end method

.method private onToggleFtp(Z)V
    .locals 2

    .line 591
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_2

    .line 592
    invoke-direct {p0, v0}, Lcom/termux/app/ux/ServicePanelView;->needsStorage(I)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 593
    iget-object p1, p0, Lcom/termux/app/ux/ServicePanelView;->ftpSwitch:Landroid/widget/Switch;

    invoke-direct {p0, p1, v1}, Lcom/termux/app/ux/ServicePanelView;->setSilent(Landroid/widget/Switch;Z)V

    .line 594
    iget-object p1, p0, Lcom/termux/app/ux/ServicePanelView;->webSwitch:Landroid/widget/Switch;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/termux/app/ux/ServicePanelView;->webSwitch:Landroid/widget/Switch;

    invoke-virtual {p1}, Landroid/widget/Switch;->isChecked()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/ServicePanelView;->prefs(ZZ)V

    .line 595
    invoke-direct {p0}, Lcom/termux/app/ux/ServicePanelView;->askStorage()V

    .line 596
    const-string p1, "\u9700\u8981\u5b58\u50a8\u6743\u9650\uff0c\u6388\u6743\u540e\u8bf7\u518d\u6b21\u6253\u5f00"

    invoke-direct {p0, p1}, Lcom/termux/app/ux/ServicePanelView;->toast(Ljava/lang/String;)V

    .line 597
    return-void

    .line 599
    :cond_1
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lcom/termux/app/ux/ServicePanelView$12;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/ServicePanelView$12;-><init>(Lcom/termux/app/ux/ServicePanelView;)V

    const-string v1, "ftp-start"

    invoke-direct {p1, v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 616
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 617
    goto :goto_2

    .line 618
    :cond_2
    invoke-static {}, Lcom/termux/app/ux/FtpServer;->stopServer()V

    .line 619
    iget-object p1, p0, Lcom/termux/app/ux/ServicePanelView;->webSwitch:Landroid/widget/Switch;

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/termux/app/ux/ServicePanelView;->webSwitch:Landroid/widget/Switch;

    invoke-virtual {p1}, Landroid/widget/Switch;->isChecked()Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_1

    :cond_3
    move v0, v1

    :goto_1
    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/ServicePanelView;->prefs(ZZ)V

    .line 620
    invoke-virtual {p0}, Lcom/termux/app/ux/ServicePanelView;->refresh()V

    .line 622
    :goto_2
    return-void
.end method

.method private onToggleTunnel(Z)V
    .locals 4

    .line 689
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-static {v0}, Lcom/termux/app/ux/BoreTunnel;->init(Landroid/content/Context;)V

    .line 690
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-static {v0}, Lcom/termux/app/ux/FrpClient;->init(Landroid/content/Context;)V

    .line 691
    invoke-direct {p0}, Lcom/termux/app/ux/ServicePanelView;->engine()I

    move-result v0

    .line 692
    const/4 v1, 0x0

    if-eqz p1, :cond_4

    .line 693
    const/4 p1, 0x1

    if-ne v0, p1, :cond_0

    invoke-static {}, Lcom/termux/app/ux/FrpClient;->host()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 694
    iget-object p1, p0, Lcom/termux/app/ux/ServicePanelView;->tunSwitch:Landroid/widget/Switch;

    invoke-direct {p0, p1, v1}, Lcom/termux/app/ux/ServicePanelView;->setSilent(Landroid/widget/Switch;Z)V

    .line 695
    const-string p1, "\u8bf7\u5148\u914d\u7f6e FRP \u670d\u52a1\u5668"

    invoke-direct {p0, p1}, Lcom/termux/app/ux/ServicePanelView;->toast(Ljava/lang/String;)V

    .line 696
    invoke-direct {p0}, Lcom/termux/app/ux/ServicePanelView;->openTunnelConfig()V

    .line 697
    return-void

    .line 700
    :cond_0
    if-nez v0, :cond_1

    move v2, p1

    goto :goto_0

    :cond_1
    move v2, v1

    :goto_0
    invoke-direct {p0, v2}, Lcom/termux/app/ux/ServicePanelView;->stopEngine(I)V

    .line 701
    invoke-direct {p0, p1}, Lcom/termux/app/ux/ServicePanelView;->setTunnelAutoStart(Z)V

    .line 702
    if-nez v0, :cond_3

    .line 703
    invoke-static {}, Lcom/termux/app/ux/HttpFileServer;->isRunning()Z

    move-result v2

    if-nez v2, :cond_2

    .line 704
    invoke-static {}, Lcom/termux/app/ux/HttpFileServer;->startServer()Ljava/lang/String;

    .line 705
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

    .line 707
    :cond_2
    iget-object v1, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-static {v1, p1}, Lcom/termux/app/ux/BoreTunnel;->setAutoStart(Landroid/content/Context;Z)V

    goto :goto_1

    .line 709
    :cond_3
    iget-object v1, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-static {v1, p1}, Lcom/termux/app/ux/FrpClient;->setAutoStart(Landroid/content/Context;Z)V

    .line 711
    :goto_1
    new-instance p1, Ljava/lang/Thread;

    new-instance v1, Lcom/termux/app/ux/ServicePanelView$13;

    invoke-direct {v1, p0, v0}, Lcom/termux/app/ux/ServicePanelView$13;-><init>(Lcom/termux/app/ux/ServicePanelView;I)V

    const-string v0, "tunnel-start"

    invoke-direct {p1, v1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 729
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 730
    goto :goto_2

    .line 731
    :cond_4
    invoke-direct {p0, v0}, Lcom/termux/app/ux/ServicePanelView;->stopEngine(I)V

    .line 732
    invoke-direct {p0, v1}, Lcom/termux/app/ux/ServicePanelView;->setTunnelAutoStart(Z)V

    .line 734
    :goto_2
    invoke-direct {p0}, Lcom/termux/app/ux/ServicePanelView;->refreshTunnel()V

    .line 735
    return-void
.end method

.method private onToggleWeb(Z)V
    .locals 2

    .line 557
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_2

    .line 558
    invoke-direct {p0, v1}, Lcom/termux/app/ux/ServicePanelView;->needsStorage(I)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 559
    iget-object p1, p0, Lcom/termux/app/ux/ServicePanelView;->webSwitch:Landroid/widget/Switch;

    invoke-direct {p0, p1, v1}, Lcom/termux/app/ux/ServicePanelView;->setSilent(Landroid/widget/Switch;Z)V

    .line 560
    iget-object p1, p0, Lcom/termux/app/ux/ServicePanelView;->ftpSwitch:Landroid/widget/Switch;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/termux/app/ux/ServicePanelView;->ftpSwitch:Landroid/widget/Switch;

    invoke-virtual {p1}, Landroid/widget/Switch;->isChecked()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    invoke-direct {p0, v1, v0}, Lcom/termux/app/ux/ServicePanelView;->prefs(ZZ)V

    .line 561
    invoke-direct {p0}, Lcom/termux/app/ux/ServicePanelView;->askStorage()V

    .line 562
    const-string p1, "\u9700\u8981\u5b58\u50a8\u6743\u9650\uff0c\u6388\u6743\u540e\u8bf7\u518d\u6b21\u6253\u5f00"

    invoke-direct {p0, p1}, Lcom/termux/app/ux/ServicePanelView;->toast(Ljava/lang/String;)V

    .line 563
    return-void

    .line 565
    :cond_1
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lcom/termux/app/ux/ServicePanelView$11;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/ServicePanelView$11;-><init>(Lcom/termux/app/ux/ServicePanelView;)V

    const-string v1, "web-start"

    invoke-direct {p1, v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 582
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 583
    goto :goto_2

    .line 584
    :cond_2
    invoke-static {}, Lcom/termux/app/ux/HttpFileServer;->stopServer()V

    .line 585
    iget-object p1, p0, Lcom/termux/app/ux/ServicePanelView;->ftpSwitch:Landroid/widget/Switch;

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/termux/app/ux/ServicePanelView;->ftpSwitch:Landroid/widget/Switch;

    invoke-virtual {p1}, Landroid/widget/Switch;->isChecked()Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_1

    :cond_3
    move v0, v1

    :goto_1
    invoke-direct {p0, v1, v0}, Lcom/termux/app/ux/ServicePanelView;->prefs(ZZ)V

    .line 586
    invoke-virtual {p0}, Lcom/termux/app/ux/ServicePanelView;->refresh()V

    .line 588
    :goto_2
    return-void
.end method

.method private openTunnelConfig()V
    .locals 26

    .line 892
    move-object/from16 v1, p0

    iget-object v0, v1, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-static {v0}, Lcom/termux/app/ux/FrpClient;->init(Landroid/content/Context;)V

    .line 893
    iget-object v0, v1, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-static {v0}, Lcom/termux/app/ux/BoreTunnel;->init(Landroid/content/Context;)V

    .line 894
    invoke-direct {v1}, Lcom/termux/app/ux/ServicePanelView;->engine()I

    move-result v0

    filled-new-array {v0}, [I

    move-result-object v9

    .line 895
    invoke-static {}, Lcom/termux/app/ux/FrpClient;->preset()I

    move-result v0

    filled-new-array {v0}, [I

    move-result-object v7

    .line 896
    invoke-static {}, Lcom/termux/app/ux/FrpClient;->localPort()I

    move-result v0

    filled-new-array {v0}, [I

    move-result-object v10

    .line 897
    invoke-static {}, Lcom/termux/app/ux/BoreTunnel;->wantedPort()I

    move-result v8

    .line 899
    new-instance v11, Landroid/widget/LinearLayout;

    iget-object v0, v1, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v11, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 900
    const/4 v12, 0x1

    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 901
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

    .line 903
    const-string v0, "\u65b9\u5f0f"

    invoke-direct {v1, v0}, Lcom/termux/app/ux/ServicePanelView;->label(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v11, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 904
    const-string v0, "\u514d\u767b\u5f55\uff08bore.pub\uff09"

    const-string v2, "FRP \u670d\u52a1\u5668"

    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v0

    .line 905
    new-array v14, v13, [Landroid/widget/TextView;

    .line 906
    new-instance v15, Landroid/widget/LinearLayout;

    iget-object v2, v1, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v15, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 907
    const/4 v2, 0x0

    invoke-virtual {v15, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 908
    move v3, v2

    :goto_0
    const/16 v4, 0x8

    const/4 v5, -0x2

    if-ge v3, v13, :cond_2

    .line 909
    aget-object v6, v0, v3

    aget v12, v9, v2

    if-ne v12, v3, :cond_0

    const/4 v12, 0x1

    goto :goto_1

    :cond_0
    move v12, v2

    :goto_1
    invoke-direct {v1, v6, v12}, Lcom/termux/app/ux/ServicePanelView;->chip(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v6

    aput-object v6, v14, v3

    .line 910
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 911
    if-lez v3, :cond_1

    .line 912
    invoke-direct {v1, v4}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v4

    invoke-virtual {v6, v4, v2, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 914
    :cond_1
    aget-object v4, v14, v3

    invoke-virtual {v15, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 908
    add-int/lit8 v3, v3, 0x1

    const/4 v12, 0x1

    goto :goto_0

    .line 916
    :cond_2
    move v0, v5

    const/4 v5, 0x0

    invoke-direct {v1, v13}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v6

    const/4 v1, -0x2

    move v3, v2

    const/4 v2, -0x2

    move v12, v3

    const/4 v3, 0x0

    move/from16 v16, v4

    const/4 v4, 0x0

    move v13, v0

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/termux/app/ux/ServicePanelView;->lp(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v11, v15, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 919
    new-instance v15, Landroid/widget/LinearLayout;

    iget-object v1, v0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v15, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 920
    const/4 v1, 0x1

    invoke-virtual {v15, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 921
    nop

    .line 922
    if-lez v8, :cond_3

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    :cond_3
    const-string v1, ""

    .line 921
    :goto_2
    const-string v2, "\u56fa\u5b9a\u516c\u7f51\u7aef\u53e3\uff08\u7559\u7a7a\u4e3a\u968f\u673a\uff09"

    const/4 v3, 0x1

    invoke-direct {v0, v15, v2, v1, v3}, Lcom/termux/app/ux/ServicePanelView;->input(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/EditText;

    move-result-object v18

    .line 923
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, v0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 924
    const-string v2, "\u8f6c\u53d1\u672c\u673a Web \u670d\u52a1 8090\uff0c\u4e0d\u9700\u8981\u8d26\u53f7\uff1b\u7559\u7a7a\u5219\u6bcf\u6b21\u968f\u673a\u7aef\u53e3\uff0c\u586b\u4e86\u4f1a\u5c3d\u91cf\u590d\u7528\uff0c\u88ab\u522b\u4eba\u5360\u7528\u65f6\u81ea\u52a8\u6362\u968f\u673a\u3002"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 925
    const/high16 v8, 0x41300000    # 11.0f

    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 926
    iget v2, v0, Lcom/termux/app/ux/ServicePanelView;->textDim:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 927
    const/4 v2, 0x4

    invoke-direct {v0, v2}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v3

    const/16 v4, 0xa

    invoke-direct {v0, v4}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v5

    invoke-virtual {v1, v12, v3, v12, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 928
    invoke-virtual {v15, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 929
    invoke-virtual {v11, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 932
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v3, v0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v1, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 933
    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 934
    const-string v3, "\u8282\u70b9"

    invoke-direct {v0, v3}, Lcom/termux/app/ux/ServicePanelView;->label(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 935
    const/4 v3, 0x3

    new-array v5, v3, [Landroid/widget/TextView;

    .line 936
    new-instance v6, Landroid/widget/LinearLayout;

    iget-object v2, v0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v6, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 937
    invoke-virtual {v6, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 938
    move v2, v12

    :goto_3
    if-ge v2, v3, :cond_6

    .line 939
    sget-object v19, Lcom/termux/app/ux/FrpClient;->PRESET_NAMES:[Ljava/lang/String;

    aget-object v3, v19, v2

    aget v4, v7, v12

    if-ne v4, v2, :cond_4

    const/4 v4, 0x1

    goto :goto_4

    :cond_4
    move v4, v12

    :goto_4
    invoke-direct {v0, v3, v4}, Lcom/termux/app/ux/ServicePanelView;->chip(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v3

    aput-object v3, v5, v2

    .line 940
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 941
    if-lez v2, :cond_5

    .line 942
    const/16 v4, 0x8

    invoke-direct {v0, v4}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v8

    invoke-virtual {v3, v8, v12, v12, v12}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 944
    :cond_5
    aget-object v4, v5, v2

    invoke-virtual {v6, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 938
    add-int/lit8 v2, v2, 0x1

    const/4 v3, 0x3

    const/16 v4, 0xa

    const/high16 v8, 0x41300000    # 11.0f

    goto :goto_3

    .line 946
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

    .line 948
    const-string v1, "\u670d\u52a1\u5668\u5730\u5740"

    invoke-static {}, Lcom/termux/app/ux/FrpClient;->host()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v8, v1, v2, v12}, Lcom/termux/app/ux/ServicePanelView;->input(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/EditText;

    move-result-object v5

    .line 949
    invoke-static {}, Lcom/termux/app/ux/FrpClient;->port()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u670d\u52a1\u7aef\u53e3"

    const/4 v3, 0x1

    invoke-direct {v0, v8, v2, v1, v3}, Lcom/termux/app/ux/ServicePanelView;->input(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/EditText;

    move-result-object v6

    .line 950
    const-string v1, "Token"

    invoke-static {}, Lcom/termux/app/ux/FrpClient;->token()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v8, v1, v2, v12}, Lcom/termux/app/ux/ServicePanelView;->input(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/EditText;

    move-result-object v1

    .line 951
    const-string v2, "\u7528\u6237\u540d\uff08\u53ef\u7559\u7a7a\uff09"

    invoke-static {}, Lcom/termux/app/ux/FrpClient;->user()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v8, v2, v3, v12}, Lcom/termux/app/ux/ServicePanelView;->input(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/EditText;

    move-result-object v2

    .line 953
    move v3, v12

    :goto_5
    const/4 v13, 0x3

    if-ge v3, v13, :cond_7

    .line 954
    nop

    .line 955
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

    .line 953
    add-int/lit8 v3, v3, 0x1

    move-object v8, v13

    move-object/from16 v10, v20

    move-object/from16 v1, v23

    move-object/from16 v2, v24

    const/4 v12, 0x0

    goto :goto_5

    .line 971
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

    .line 972
    const/4 v1, 0x2

    new-array v5, v1, [Landroid/widget/TextView;

    .line 973
    const/16 v1, 0x1f9a

    const/16 v2, 0x849

    filled-new-array {v1, v2}, [I

    move-result-object v3

    .line 974
    new-instance v12, Landroid/widget/LinearLayout;

    iget-object v1, v0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v12, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 975
    const/4 v1, 0x0

    invoke-virtual {v12, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 976
    const/4 v4, 0x0

    :goto_6
    const/4 v1, 0x2

    if-ge v4, v1, :cond_b

    .line 977
    nop

    .line 978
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

    .line 979
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v6, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 980
    if-lez v4, :cond_a

    .line 981
    const/16 v1, 0x8

    invoke-direct {v0, v1}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v2

    const/4 v1, 0x0

    invoke-virtual {v6, v2, v1, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 983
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

    .line 991
    aget-object v1, v5, v4

    invoke-virtual {v12, v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 976
    add-int/lit8 v4, v4, 0x1

    const/high16 v10, 0x41300000    # 11.0f

    goto :goto_6

    .line 993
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

    .line 995
    invoke-static {}, Lcom/termux/app/ux/FrpClient;->remotePort()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u516c\u7f51\u7aef\u53e3"

    const/4 v3, 0x1

    invoke-direct {v0, v13, v2, v1, v3}, Lcom/termux/app/ux/ServicePanelView;->input(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/EditText;

    move-result-object v6

    .line 997
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, v0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 998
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

    .line 999
    const/high16 v2, 0x41300000    # 11.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1000
    iget v2, v0, Lcom/termux/app/ux/ServicePanelView;->textDim:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1001
    invoke-direct {v0, v10}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v2

    const/16 v3, 0xa

    invoke-direct {v0, v3}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v3

    const/4 v12, 0x0

    invoke-virtual {v1, v12, v2, v12, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1002
    invoke-virtual {v13, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1003
    invoke-virtual {v11, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1005
    new-instance v5, Lcom/termux/app/ux/ServicePanelView$16;

    invoke-direct {v5, v0, v15, v9, v13}, Lcom/termux/app/ux/ServicePanelView$16;-><init>(Lcom/termux/app/ux/ServicePanelView;Landroid/widget/LinearLayout;[ILandroid/widget/LinearLayout;)V

    .line 1011
    invoke-interface {v5}, Ljava/lang/Runnable;->run()V

    .line 1013
    move v3, v12

    :goto_9
    const/4 v10, 0x2

    if-ge v3, v10, :cond_c

    .line 1014
    nop

    .line 1015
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

    .line 1013
    add-int/lit8 v3, v3, 0x1

    goto :goto_9

    .line 1026
    :cond_c
    move-object v2, v9

    new-instance v1, Landroid/widget/ScrollView;

    iget-object v3, v0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v1, v3}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 1027
    new-instance v3, Landroid/view/ViewGroup$LayoutParams;

    const/4 v4, -0x1

    const/4 v13, -0x2

    invoke-direct {v3, v4, v13}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v11, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1029
    new-instance v3, Landroid/app/AlertDialog$Builder;

    iget-object v4, v0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v3, v4}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1030
    const-string v4, "\u5185\u7f51\u7a7f\u900f"

    invoke-virtual {v3, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    .line 1031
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

    .line 1032
    const-string v1, "\u4fdd\u5b58"

    invoke-virtual {v11, v1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1073
    const-string v1, "\u53d6\u6d88"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1074
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 1075
    return-void
.end method

.method private static parseInt(Ljava/lang/String;I)I
    .locals 0

    .line 884
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 885
    :catchall_0
    move-exception p0

    .line 886
    return p1
.end method

.method private playEnter()V
    .locals 3

    .line 310
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->content:Landroid/widget/LinearLayout;

    const/16 v1, 0x3c

    const/16 v2, 0x37

    invoke-static {v0, v1, v2}, Lcom/termux/app/ux/UxPageAnim;->staggerIn(Landroid/view/ViewGroup;II)V

    .line 311
    return-void
.end method

.method private prefs(ZZ)V
    .locals 3

    .line 537
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    const-string v1, "filesvc"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 538
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "web"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "ftp"

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 539
    return-void
.end method

.method private refreshTunnel()V
    .locals 9

    .line 739
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->tunStatus:Landroid/widget/TextView;

    if-nez v0, :cond_0

    .line 740
    return-void

    .line 742
    :cond_0
    invoke-direct {p0}, Lcom/termux/app/ux/ServicePanelView;->engine()I

    move-result v0

    .line 743
    invoke-direct {p0, v0}, Lcom/termux/app/ux/ServicePanelView;->engineRunning(I)Z

    move-result v1

    .line 744
    invoke-direct {p0, v0}, Lcom/termux/app/ux/ServicePanelView;->engineConnected(I)Z

    move-result v2

    .line 746
    const/4 v3, 0x0

    const/4 v4, 0x1

    if-nez v1, :cond_3

    if-nez v0, :cond_1

    invoke-static {}, Lcom/termux/app/ux/BoreTunnel;->isWanted()Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_0

    :cond_1
    invoke-static {}, Lcom/termux/app/ux/FrpClient;->isWanted()Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_0

    :cond_2
    move v1, v3

    goto :goto_1

    :cond_3
    :goto_0
    move v1, v4

    .line 747
    :goto_1
    if-nez v2, :cond_4

    invoke-direct {p0, v0}, Lcom/termux/app/ux/ServicePanelView;->engineFailing(I)Z

    move-result v5

    if-eqz v5, :cond_4

    move v5, v4

    goto :goto_2

    :cond_4
    move v5, v3

    .line 750
    :goto_2
    if-eqz v2, :cond_5

    .line 751
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->tunSwitch:Landroid/widget/Switch;

    invoke-direct {p0, v0, v4}, Lcom/termux/app/ux/ServicePanelView;->setSilent(Landroid/widget/Switch;Z)V

    .line 752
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

    .line 753
    iget v1, p0, Lcom/termux/app/ux/ServicePanelView;->accent:I

    .line 754
    iget-object v2, p0, Lcom/termux/app/ux/ServicePanelView;->tunCopy:Landroid/widget/TextView;

    if-eqz v2, :cond_11

    .line 755
    iget-object v2, p0, Lcom/termux/app/ux/ServicePanelView;->tunCopy:Landroid/widget/TextView;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setVisibility(I)V

    goto/16 :goto_9

    .line 757
    :cond_5
    const-string v2, ""

    const-string v6, "  \u00b7  "

    const/16 v7, 0x8

    if-eqz v5, :cond_a

    .line 759
    iget-object v8, p0, Lcom/termux/app/ux/ServicePanelView;->tunSwitch:Landroid/widget/Switch;

    invoke-direct {p0, v8, v1}, Lcom/termux/app/ux/ServicePanelView;->setSilent(Landroid/widget/Switch;Z)V

    .line 760
    invoke-direct {p0, v0}, Lcom/termux/app/ux/ServicePanelView;->engineDetail(I)Ljava/lang/String;

    move-result-object v0

    .line 761
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u26a0 \u8fde\u63a5\u5931\u8d25"

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_6

    goto :goto_3

    :cond_6
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_3
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 762
    iget v2, p0, Lcom/termux/app/ux/ServicePanelView;->danger:I

    .line 763
    iget-object v6, p0, Lcom/termux/app/ux/ServicePanelView;->tunCopy:Landroid/widget/TextView;

    if-eqz v6, :cond_7

    .line 764
    iget-object v6, p0, Lcom/termux/app/ux/ServicePanelView;->tunCopy:Landroid/widget/TextView;

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 766
    :cond_7
    iget-boolean v6, p0, Lcom/termux/app/ux/ServicePanelView;->tunToastShown:Z

    if-nez v6, :cond_9

    .line 767
    iput-boolean v4, p0, Lcom/termux/app/ux/ServicePanelView;->tunToastShown:Z

    .line 768
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_8

    const-string v0, "\u5185\u7f51\u7a7f\u900f\u8fde\u63a5\u5931\u8d25"

    goto :goto_4

    :cond_8
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u5185\u7f51\u7a7f\u900f\u8fde\u63a5\u5931\u8d25\uff1a"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_4
    invoke-direct {p0, v0}, Lcom/termux/app/ux/ServicePanelView;->toast(Ljava/lang/String;)V

    .line 770
    :cond_9
    move-object v0, v1

    move v1, v2

    goto/16 :goto_9

    :cond_a
    if-eqz v1, :cond_d

    .line 771
    iget-object v1, p0, Lcom/termux/app/ux/ServicePanelView;->tunSwitch:Landroid/widget/Switch;

    invoke-direct {p0, v1, v4}, Lcom/termux/app/ux/ServicePanelView;->setSilent(Landroid/widget/Switch;Z)V

    .line 772
    invoke-direct {p0, v0}, Lcom/termux/app/ux/ServicePanelView;->engineDetail(I)Ljava/lang/String;

    move-result-object v1

    .line 773
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0, v0}, Lcom/termux/app/ux/ServicePanelView;->engineStatus(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_b

    goto :goto_5

    :cond_b
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_5
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 774
    iget v1, p0, Lcom/termux/app/ux/ServicePanelView;->textDim:I

    .line 775
    iget-object v2, p0, Lcom/termux/app/ux/ServicePanelView;->tunCopy:Landroid/widget/TextView;

    if-eqz v2, :cond_c

    .line 776
    iget-object v2, p0, Lcom/termux/app/ux/ServicePanelView;->tunCopy:Landroid/widget/TextView;

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 778
    :cond_c
    goto :goto_9

    .line 779
    :cond_d
    iget-object v1, p0, Lcom/termux/app/ux/ServicePanelView;->tunSwitch:Landroid/widget/Switch;

    invoke-direct {p0, v1, v3}, Lcom/termux/app/ux/ServicePanelView;->setSilent(Landroid/widget/Switch;Z)V

    .line 780
    if-nez v0, :cond_f

    .line 781
    invoke-static {}, Lcom/termux/app/ux/BoreTunnel;->wantedPort()I

    move-result v0

    .line 782
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u514d\u767b\u5f55  \u00b7  bore.pub  "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-lez v0, :cond_e

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u56fa\u5b9a "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_6

    :cond_e
    const-string v0, "\u968f\u673a\u7aef\u53e3"

    :goto_6
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 783
    goto :goto_8

    .line 784
    :cond_f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "FRP  \u00b7  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lcom/termux/app/ux/FrpClient;->host()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_10

    const-string v1, "\u9700\u81ea\u5907 frps \u670d\u52a1\u5668"

    goto :goto_7

    :cond_10
    invoke-static {}, Lcom/termux/app/ux/FrpClient;->host()Ljava/lang/String;

    move-result-object v1

    :goto_7
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 786
    :goto_8
    iget v1, p0, Lcom/termux/app/ux/ServicePanelView;->textDim:I

    .line 787
    iget-object v2, p0, Lcom/termux/app/ux/ServicePanelView;->tunCopy:Landroid/widget/TextView;

    if-eqz v2, :cond_11

    .line 788
    iget-object v2, p0, Lcom/termux/app/ux/ServicePanelView;->tunCopy:Landroid/widget/TextView;

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 791
    :cond_11
    :goto_9
    if-nez v5, :cond_12

    .line 792
    iput-boolean v3, p0, Lcom/termux/app/ux/ServicePanelView;->tunToastShown:Z

    .line 794
    :cond_12
    iget-object v2, p0, Lcom/termux/app/ux/ServicePanelView;->tunStatus:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_13

    .line 795
    iget-object v2, p0, Lcom/termux/app/ux/ServicePanelView;->tunStatus:Landroid/widget/TextView;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 797
    :cond_13
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->tunStatus:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v0

    if-eq v0, v1, :cond_14

    .line 798
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->tunStatus:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 800
    :cond_14
    return-void
.end method

.method private resolveTheme()V
    .locals 4

    .line 130
    invoke-direct {p0}, Lcom/termux/app/ux/ServicePanelView;->systemDark()Z

    move-result v0

    iput-boolean v0, p0, Lcom/termux/app/ux/ServicePanelView;->dark:Z

    .line 131
    iget-boolean v0, p0, Lcom/termux/app/ux/ServicePanelView;->dark:Z

    if-eqz v0, :cond_0

    sget v0, Lcom/termux/app/ux/ServicePanelView;->F_PAGE_DARK:I

    goto :goto_0

    :cond_0
    sget v0, Lcom/termux/app/ux/ServicePanelView;->F_PAGE_LIGHT:I

    :goto_0
    const-string v1, "uxBg"

    invoke-direct {p0, v1, v0}, Lcom/termux/app/ux/ServicePanelView;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/ServicePanelView;->pageBg:I

    .line 132
    iget-boolean v0, p0, Lcom/termux/app/ux/ServicePanelView;->dark:Z

    if-eqz v0, :cond_1

    sget v0, Lcom/termux/app/ux/ServicePanelView;->F_CARD_DARK:I

    goto :goto_1

    :cond_1
    sget v0, Lcom/termux/app/ux/ServicePanelView;->F_CARD_LIGHT:I

    :goto_1
    const-string v1, "uxSurface"

    invoke-direct {p0, v1, v0}, Lcom/termux/app/ux/ServicePanelView;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/ServicePanelView;->cardBg:I

    .line 133
    iget-boolean v0, p0, Lcom/termux/app/ux/ServicePanelView;->dark:Z

    if-eqz v0, :cond_2

    sget v0, Lcom/termux/app/ux/ServicePanelView;->F_STROKE_DARK:I

    goto :goto_2

    :cond_2
    sget v0, Lcom/termux/app/ux/ServicePanelView;->F_STROKE_LIGHT:I

    :goto_2
    const-string v1, "uxDivider"

    invoke-direct {p0, v1, v0}, Lcom/termux/app/ux/ServicePanelView;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/ServicePanelView;->stroke:I

    .line 134
    iget-boolean v0, p0, Lcom/termux/app/ux/ServicePanelView;->dark:Z

    if-eqz v0, :cond_3

    sget v0, Lcom/termux/app/ux/ServicePanelView;->F_TEXT_DARK:I

    goto :goto_3

    :cond_3
    sget v0, Lcom/termux/app/ux/ServicePanelView;->F_TEXT_LIGHT:I

    :goto_3
    const-string v1, "uxText"

    invoke-direct {p0, v1, v0}, Lcom/termux/app/ux/ServicePanelView;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/ServicePanelView;->textMain:I

    .line 135
    iget-boolean v0, p0, Lcom/termux/app/ux/ServicePanelView;->dark:Z

    if-eqz v0, :cond_4

    sget v0, Lcom/termux/app/ux/ServicePanelView;->F_DIM_DARK:I

    goto :goto_4

    :cond_4
    sget v0, Lcom/termux/app/ux/ServicePanelView;->F_DIM_LIGHT:I

    :goto_4
    const-string v1, "uxTextSecondary"

    invoke-direct {p0, v1, v0}, Lcom/termux/app/ux/ServicePanelView;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/ServicePanelView;->textDim:I

    .line 136
    const-string v0, "colorPrimary"

    sget v1, Lcom/termux/app/ux/ServicePanelView;->F_ACCENT:I

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/ServicePanelView;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/ServicePanelView;->accent:I

    .line 137
    const v0, -0x94cb

    const-string v1, "uxDanger"

    invoke-direct {p0, v1, v0}, Lcom/termux/app/ux/ServicePanelView;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/ServicePanelView;->danger:I

    .line 138
    iget v0, p0, Lcom/termux/app/ux/ServicePanelView;->accent:I

    sget v1, Lcom/termux/app/ux/ServicePanelView;->F_ACCENT:I

    if-ne v0, v1, :cond_6

    .line 140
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

    .line 141
    if-eqz v0, :cond_5

    .line 142
    iget-object v1, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/ServicePanelView;->accent:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 145
    :cond_5
    goto :goto_5

    .line 144
    :catchall_0
    move-exception v0

    .line 147
    :cond_6
    :goto_5
    return-void
.end method

.method public static restoreAsync(Landroid/app/Activity;)V
    .locals 2

    .line 1228
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/termux/app/ux/ServicePanelView$19;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/ServicePanelView$19;-><init>(Landroid/app/Activity;)V

    const-string p0, "svc-restore"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1271
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 1272
    return-void
.end method

.method private rootRow(I)Landroid/widget/LinearLayout;
    .locals 14

    .line 418
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 419
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 420
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 422
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 423
    const-string v3, "\u76ee\u5f55"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 424
    const/high16 v3, 0x41400000    # 12.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 425
    iget v4, p0, Lcom/termux/app/ux/ServicePanelView;->textDim:I

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 426
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, -0x2

    invoke-direct {v4, v1, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 428
    const/4 v2, 0x2

    new-array v12, v2, [Landroid/widget/TextView;

    .line 429
    const/4 v4, 0x1

    filled-new-array {v1, v4}, [I

    move-result-object v10

    .line 430
    move v11, v1

    :goto_0
    if-ge v11, v2, :cond_5

    .line 431
    nop

    .line 432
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

    move v7, v4

    goto :goto_2

    :cond_1
    move v7, v1

    :goto_2
    invoke-direct {p0, v5, v7}, Lcom/termux/app/ux/ServicePanelView;->chip(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v5

    aput-object v5, v12, v11

    .line 433
    aget-object v5, v12, v11

    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 434
    aget-object v5, v12, v11

    const/16 v7, 0xc

    invoke-direct {p0, v7}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v8

    const/4 v9, 0x6

    invoke-direct {p0, v9}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v13

    invoke-direct {p0, v7}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v7

    invoke-direct {p0, v9}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v9

    invoke-virtual {v5, v8, v13, v7, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 435
    aget v5, v10, v11

    if-ne v5, v4, :cond_3

    invoke-static {}, Lcom/termux/app/ux/ServerRoot;->termuxAvailable()Z

    move-result v5

    if-nez v5, :cond_3

    .line 436
    aget-object v5, v12, v11

    iget-boolean v7, p0, Lcom/termux/app/ux/ServicePanelView;->dark:Z

    if-eqz v7, :cond_2

    sget v7, Lcom/termux/app/ux/UxTokens;->INK:I

    goto :goto_3

    :cond_2
    sget v7, Lcom/termux/app/ux/UxTokens;->MUTED:I

    :goto_3
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextColor(I)V

    move-object v8, p0

    move v9, p1

    goto :goto_4

    .line 438
    :cond_3
    aget-object v5, v12, v11

    new-instance v7, Lcom/termux/app/ux/ServicePanelView$6;

    move-object v8, p0

    move v9, p1

    invoke-direct/range {v7 .. v12}, Lcom/termux/app/ux/ServicePanelView$6;-><init>(Lcom/termux/app/ux/ServicePanelView;I[II[Landroid/widget/TextView;)V

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 444
    :goto_4
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 445
    if-lez v11, :cond_4

    .line 446
    const/16 v5, 0x8

    invoke-direct {p0, v5}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v5

    invoke-virtual {p1, v5, v1, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 448
    :cond_4
    aget-object v5, v12, v11

    invoke-virtual {v0, v5, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 430
    add-int/lit8 v11, v11, 0x1

    move p1, v9

    goto :goto_0

    .line 450
    :cond_5
    move-object v8, p0

    return-object v0
.end method

.method private setEngine(I)V
    .locals 3

    .line 638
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

    .line 639
    return-void
.end method

.method private setSilent(Landroid/widget/Switch;Z)V
    .locals 1

    .line 542
    if-nez p1, :cond_0

    .line 543
    return-void

    .line 545
    :cond_0
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 546
    invoke-virtual {p1, p2}, Landroid/widget/Switch;->setChecked(Z)V

    .line 547
    iget-object p2, p0, Lcom/termux/app/ux/ServicePanelView;->webSwitch:Landroid/widget/Switch;

    if-ne p1, p2, :cond_1

    iget-object p2, p0, Lcom/termux/app/ux/ServicePanelView;->webListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;

    goto :goto_0

    .line 548
    :cond_1
    iget-object p2, p0, Lcom/termux/app/ux/ServicePanelView;->ftpSwitch:Landroid/widget/Switch;

    if-ne p1, p2, :cond_2

    iget-object p2, p0, Lcom/termux/app/ux/ServicePanelView;->ftpListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;

    goto :goto_0

    :cond_2
    iget-object p2, p0, Lcom/termux/app/ux/ServicePanelView;->tunListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;

    .line 547
    :goto_0
    invoke-virtual {p1, p2}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 549
    return-void
.end method

.method private static setTab(Landroid/view/View;Z)V
    .locals 1

    .line 1221
    instance-of v0, p0, Landroid/widget/TextView;

    if-eqz v0, :cond_1

    .line 1222
    check-cast p0, Landroid/widget/TextView;

    if-eqz p1, :cond_0

    sget p1, Lcom/termux/app/ux/UxTokens;->ON_INK:I

    goto :goto_0

    :cond_0
    sget p1, Lcom/termux/app/ux/UxTokens;->MUTED:I

    :goto_0
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1224
    :cond_1
    return-void
.end method

.method private setTunnelAutoStart(Z)V
    .locals 3

    .line 646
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

    .line 647
    return-void
.end method

.method public static show(Landroid/app/Activity;Z)V
    .locals 7

    .line 1187
    :try_start_0
    const-string v0, "activity_termux_root_view"

    invoke-static {p0, v0}, Lcom/termux/app/ux/ServicePanelView;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 1188
    if-nez v0, :cond_0

    .line 1189
    return-void

    .line 1191
    :cond_0
    const-string v1, "activity_termux_root_relative_layout"

    invoke-static {p0, v1}, Lcom/termux/app/ux/ServicePanelView;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 1192
    const-string v2, "tab_terminal"

    invoke-static {p0, v2}, Lcom/termux/app/ux/ServicePanelView;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    .line 1193
    const-string v3, "tab_service"

    invoke-static {p0, v3}, Lcom/termux/app/ux/ServicePanelView;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v3

    invoke-virtual {p0, v3}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    .line 1194
    const/4 v4, 0x1

    const/16 v5, 0x8

    const/4 v6, 0x0

    if-eqz p1, :cond_3

    .line 1195
    invoke-static {p0}, Lcom/termux/app/ux/ServicePanelView;->attach(Landroid/app/Activity;)Lcom/termux/app/ux/ServicePanelView;

    move-result-object p0

    .line 1196
    if-eqz p0, :cond_1

    .line 1197
    invoke-virtual {p0, v6}, Lcom/termux/app/ux/ServicePanelView;->setVisibility(I)V

    .line 1198
    invoke-virtual {p0}, Lcom/termux/app/ux/ServicePanelView;->refresh()V

    .line 1200
    :cond_1
    if-eqz v1, :cond_2

    .line 1201
    invoke-virtual {v1, v5}, Landroid/view/View;->setVisibility(I)V

    .line 1203
    :cond_2
    invoke-static {v2, v6}, Lcom/termux/app/ux/ServicePanelView;->setTab(Landroid/view/View;Z)V

    .line 1204
    invoke-static {v3, v4}, Lcom/termux/app/ux/ServicePanelView;->setTab(Landroid/view/View;Z)V

    .line 1205
    goto :goto_0

    .line 1206
    :cond_3
    const-string p0, "svc_panel"

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p0

    .line 1207
    if-eqz p0, :cond_4

    .line 1208
    invoke-virtual {p0, v5}, Landroid/view/View;->setVisibility(I)V

    .line 1210
    :cond_4
    if-eqz v1, :cond_5

    .line 1211
    invoke-virtual {v1, v6}, Landroid/view/View;->setVisibility(I)V

    .line 1213
    :cond_5
    invoke-static {v2, v4}, Lcom/termux/app/ux/ServicePanelView;->setTab(Landroid/view/View;Z)V

    .line 1214
    invoke-static {v3, v6}, Lcom/termux/app/ux/ServicePanelView;->setTab(Landroid/view/View;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1217
    :goto_0
    goto :goto_1

    .line 1216
    :catchall_0
    move-exception p0

    .line 1218
    :goto_1
    return-void
.end method

.method private showTunnelLog()V
    .locals 6

    .line 811
    invoke-direct {p0}, Lcom/termux/app/ux/ServicePanelView;->engine()I

    move-result v0

    .line 812
    if-nez v0, :cond_0

    invoke-static {}, Lcom/termux/app/ux/BoreTunnel;->logText()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/termux/app/ux/FrpClient;->logText()Ljava/lang/String;

    move-result-object v1

    .line 813
    :goto_0
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 814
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

    .line 816
    :cond_1
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 817
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 818
    const/high16 v1, 0x41300000    # 11.0f

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 819
    iget v1, p0, Lcom/termux/app/ux/ServicePanelView;->textMain:I

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 820
    sget-object v1, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 821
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

    .line 822
    new-instance v1, Landroid/widget/ScrollView;

    iget-object v3, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v1, v3}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 823
    new-instance v3, Landroid/view/ViewGroup$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 824
    new-instance v2, Landroid/app/AlertDialog$Builder;

    iget-object v3, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 825
    if-nez v0, :cond_2

    const-string v0, "\u96a7\u9053\u65e5\u5fd7"

    goto :goto_1

    :cond_2
    const-string v0, "frpc \u65e5\u5fd7"

    :goto_1
    invoke-virtual {v2, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 826
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 827
    const-string v1, "\u5173\u95ed"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 828
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 829
    return-void
.end method

.method private statusRow(Landroid/widget/TextView;I)Landroid/widget/LinearLayout;
    .locals 5

    .line 343
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 344
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 345
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 346
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, -0x2

    invoke-direct {v2, v1, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 348
    invoke-direct {p0}, Lcom/termux/app/ux/ServicePanelView;->copyBtn()Landroid/widget/TextView;

    move-result-object v2

    .line 349
    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 350
    new-instance v3, Lcom/termux/app/ux/ServicePanelView$5;

    invoke-direct {v3, p0, p2}, Lcom/termux/app/ux/ServicePanelView$5;-><init>(Lcom/termux/app/ux/ServicePanelView;I)V

    .line 359
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 360
    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 361
    if-nez p2, :cond_0

    .line 362
    iput-object v2, p0, Lcom/termux/app/ux/ServicePanelView;->webCopy:Landroid/widget/TextView;

    goto :goto_0

    .line 363
    :cond_0
    const/4 p1, 0x1

    if-ne p2, p1, :cond_1

    .line 364
    iput-object v2, p0, Lcom/termux/app/ux/ServicePanelView;->ftpCopy:Landroid/widget/TextView;

    goto :goto_0

    .line 366
    :cond_1
    iput-object v2, p0, Lcom/termux/app/ux/ServicePanelView;->tunCopy:Landroid/widget/TextView;

    .line 368
    :goto_0
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 369
    const/16 p2, 0xa

    invoke-direct {p0, p2}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result p2

    invoke-virtual {p1, p2, v1, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 370
    invoke-virtual {v0, v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 371
    return-object v0
.end method

.method private stopEngine(I)V
    .locals 1

    .line 679
    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 680
    invoke-static {}, Lcom/termux/app/ux/BoreTunnel;->stop()V

    .line 681
    iget-object p1, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-static {p1, v0}, Lcom/termux/app/ux/BoreTunnel;->setAutoStart(Landroid/content/Context;Z)V

    goto :goto_0

    .line 683
    :cond_0
    invoke-static {}, Lcom/termux/app/ux/FrpClient;->stop()V

    .line 684
    iget-object p1, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-static {p1, v0}, Lcom/termux/app/ux/FrpClient;->setAutoStart(Landroid/content/Context;Z)V

    .line 686
    :goto_0
    return-void
.end method

.method private styleCard(Landroid/view/View;)V
    .locals 1

    .line 167
    if-nez p1, :cond_0

    .line 168
    return-void

    .line 170
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-static {v0}, Lcom/termux/app/ux/UxTokens;->cardBg(Landroid/content/Context;)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 171
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setElevation(F)V

    .line 172
    return-void
.end method

.method private styleChip(Landroid/widget/TextView;Z)V
    .locals 3

    .line 850
    const/16 v0, 0x3e7

    if-eqz p2, :cond_0

    .line 851
    iget-object v1, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    sget v2, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-static {v1, v2, v0}, Lcom/termux/app/ux/UxTokens;->solid(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 852
    sget v0, Lcom/termux/app/ux/UxTokens;->ON_INK:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_0

    .line 854
    :cond_0
    iget-object v1, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-static {v1, v0}, Lcom/termux/app/ux/UxTokens;->outline(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 855
    sget v0, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 857
    :goto_0
    if-eqz p2, :cond_1

    const/4 p2, 0x0

    goto :goto_1

    :cond_1
    const/4 p2, 0x1

    invoke-direct {p0, p2}, Lcom/termux/app/ux/ServicePanelView;->dp(I)I

    move-result p2

    int-to-float p2, p2

    :goto_1
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setElevation(F)V

    .line 858
    return-void
.end method

.method private systemDark()Z
    .locals 1

    .line 105
    const/4 v0, 0x0

    return v0
.end method

.method private themeColor(Ljava/lang/String;I)I
    .locals 3

    .line 110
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

    .line 111
    if-nez p1, :cond_0

    .line 112
    return p2

    .line 114
    :cond_0
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 115
    iget-object v1, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, p1, v0, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 116
    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1c

    if-lt p1, v1, :cond_1

    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1f

    if-gt p1, v1, :cond_1

    .line 118
    iget p1, v0, Landroid/util/TypedValue;->data:I

    return p1

    .line 120
    :cond_1
    iget p1, v0, Landroid/util/TypedValue;->resourceId:I

    if-eqz p1, :cond_2

    .line 121
    iget-object p1, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    iget v0, v0, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    .line 125
    :cond_2
    goto :goto_0

    .line 124
    :catchall_0
    move-exception p1

    .line 126
    :goto_0
    return p2
.end method

.method private tintSwitch(Landroid/widget/Switch;)V
    .locals 8

    .line 316
    :try_start_0
    sget v0, Lcom/termux/app/ux/UxTokens;->INK:I

    .line 317
    sget v1, Lcom/termux/app/ux/UxTokens;->SURFACE:I

    .line 318
    nop

    .line 319
    sget v2, Lcom/termux/app/ux/UxTokens;->SURFACE_2:I

    .line 320
    new-instance v3, Landroid/content/res/ColorStateList;

    const v4, 0x10100a0

    filled-new-array {v4}, [I

    move-result-object v5

    const v6, -0x10100a0

    filled-new-array {v6}, [I

    move-result-object v7

    filled-new-array {v5, v7}, [[I

    move-result-object v5

    filled-new-array {v0, v1}, [I

    move-result-object v0

    invoke-direct {v3, v5, v0}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    .line 323
    new-instance v0, Landroid/content/res/ColorStateList;

    filled-new-array {v4}, [I

    move-result-object v1

    filled-new-array {v6}, [I

    move-result-object v4

    filled-new-array {v1, v4}, [[I

    move-result-object v1

    const v4, -0x424243

    filled-new-array {v4, v2}, [I

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    .line 326
    invoke-virtual {p1, v3}, Landroid/widget/Switch;->setThumbTintList(Landroid/content/res/ColorStateList;)V

    .line 327
    invoke-virtual {p1, v0}, Landroid/widget/Switch;->setTrackTintList(Landroid/content/res/ColorStateList;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 329
    goto :goto_0

    .line 328
    :catchall_0
    move-exception p1

    .line 330
    :goto_0
    return-void
.end method

.method private toast(Ljava/lang/String;)V
    .locals 2

    .line 626
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->act:Landroid/app/Activity;

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 628
    goto :goto_0

    .line 627
    :catchall_0
    move-exception p1

    .line 629
    :goto_0
    return-void
.end method

.method private tunnelAutoStart()Z
    .locals 3

    .line 642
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

    .line 675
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

    .line 151
    iget v0, p0, Lcom/termux/app/ux/ServicePanelView;->pageBg:I

    .line 152
    iget v1, p0, Lcom/termux/app/ux/ServicePanelView;->cardBg:I

    .line 153
    iget v2, p0, Lcom/termux/app/ux/ServicePanelView;->textMain:I

    .line 154
    invoke-direct {p0}, Lcom/termux/app/ux/ServicePanelView;->resolveTheme()V

    .line 155
    iget v3, p0, Lcom/termux/app/ux/ServicePanelView;->pageBg:I

    if-ne v3, v0, :cond_0

    iget v0, p0, Lcom/termux/app/ux/ServicePanelView;->cardBg:I

    if-ne v0, v1, :cond_0

    iget v0, p0, Lcom/termux/app/ux/ServicePanelView;->textMain:I

    if-eq v0, v2, :cond_1

    .line 156
    :cond_0
    invoke-direct {p0}, Lcom/termux/app/ux/ServicePanelView;->buildUi()V

    .line 157
    invoke-virtual {p0}, Lcom/termux/app/ux/ServicePanelView;->refresh()V

    .line 159
    :cond_1
    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 4

    .line 1080
    invoke-super {p0}, Landroid/widget/LinearLayout;->onAttachedToWindow()V

    .line 1081
    sget-object v0, Lcom/termux/app/ux/ServicePanelView;->sMain:Landroid/os/Handler;

    iget-object v1, p0, Lcom/termux/app/ux/ServicePanelView;->frpTicker:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1082
    sget-object v0, Lcom/termux/app/ux/ServicePanelView;->sMain:Landroid/os/Handler;

    iget-object v1, p0, Lcom/termux/app/ux/ServicePanelView;->frpTicker:Ljava/lang/Runnable;

    const-wide/16 v2, 0x320

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1083
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .line 1087
    invoke-super {p0}, Landroid/widget/LinearLayout;->onDetachedFromWindow()V

    .line 1088
    sget-object v0, Lcom/termux/app/ux/ServicePanelView;->sMain:Landroid/os/Handler;

    iget-object v1, p0, Lcom/termux/app/ux/ServicePanelView;->frpTicker:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1089
    return-void
.end method

.method public refresh()V
    .locals 8

    .line 1115
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->webStatus:Landroid/widget/TextView;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->ftpStatus:Landroid/widget/TextView;

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 1118
    :cond_0
    invoke-static {}, Lcom/termux/app/ux/HttpFileServer;->isRunning()Z

    move-result v0

    const/16 v1, 0x8

    const-string v2, ":"

    const-string v3, "\u672a\u8fd0\u884c"

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v0, :cond_1

    .line 1119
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

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-static {}, Lcom/termux/app/ux/HttpFileServer;->getPort()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1120
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->webStatus:Landroid/widget/TextView;

    invoke-direct {p0, v0, v4}, Lcom/termux/app/ux/ServicePanelView;->markLive(Landroid/widget/TextView;Z)V

    .line 1121
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->webSwitch:Landroid/widget/Switch;

    invoke-direct {p0, v0, v4}, Lcom/termux/app/ux/ServicePanelView;->setSilent(Landroid/widget/Switch;Z)V

    .line 1122
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->webCopy:Landroid/widget/TextView;

    if-eqz v0, :cond_2

    .line 1123
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->webCopy:Landroid/widget/TextView;

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 1126
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->webStatus:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1127
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->webStatus:Landroid/widget/TextView;

    invoke-direct {p0, v0, v5}, Lcom/termux/app/ux/ServicePanelView;->markLive(Landroid/widget/TextView;Z)V

    .line 1128
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->webSwitch:Landroid/widget/Switch;

    invoke-direct {p0, v0, v5}, Lcom/termux/app/ux/ServicePanelView;->setSilent(Landroid/widget/Switch;Z)V

    .line 1129
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->webCopy:Landroid/widget/TextView;

    if-eqz v0, :cond_2

    .line 1130
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->webCopy:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1133
    :cond_2
    :goto_0
    invoke-static {}, Lcom/termux/app/ux/FtpServer;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1134
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->ftpStatus:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u8fd0\u884c\u4e2d  \u00b7  ftp://"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Lcom/termux/app/ux/HttpFileServer;->localIp()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Lcom/termux/app/ux/FtpServer;->getPort()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1135
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->ftpStatus:Landroid/widget/TextView;

    invoke-direct {p0, v0, v4}, Lcom/termux/app/ux/ServicePanelView;->markLive(Landroid/widget/TextView;Z)V

    .line 1136
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->ftpSwitch:Landroid/widget/Switch;

    invoke-direct {p0, v0, v4}, Lcom/termux/app/ux/ServicePanelView;->setSilent(Landroid/widget/Switch;Z)V

    .line 1137
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->ftpCopy:Landroid/widget/TextView;

    if-eqz v0, :cond_4

    .line 1138
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->ftpCopy:Landroid/widget/TextView;

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_1

    .line 1141
    :cond_3
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->ftpStatus:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1142
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->ftpStatus:Landroid/widget/TextView;

    invoke-direct {p0, v0, v5}, Lcom/termux/app/ux/ServicePanelView;->markLive(Landroid/widget/TextView;Z)V

    .line 1143
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->ftpSwitch:Landroid/widget/Switch;

    invoke-direct {p0, v0, v5}, Lcom/termux/app/ux/ServicePanelView;->setSilent(Landroid/widget/Switch;Z)V

    .line 1144
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->ftpCopy:Landroid/widget/TextView;

    if-eqz v0, :cond_4

    .line 1145
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView;->ftpCopy:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1148
    :cond_4
    :goto_1
    invoke-direct {p0}, Lcom/termux/app/ux/ServicePanelView;->refreshTunnel()V

    .line 1149
    return-void

    .line 1116
    :cond_5
    :goto_2
    return-void
.end method
