.class public Lcom/termux/app/ux/UxAutomationDrawer;
.super Landroid/widget/ScrollView;
.source "UxAutomationDrawer.java"


# static fields
.field private static final OPENCODE_BIN:Ljava/lang/String; = "/data/data/com.termux/files/usr/bin/opencode"

.field static final OPENCODE_INSTALL_CMD:Ljava/lang/String; = "curl -fsSL https://hope2333.github.io/repo/install.sh | sh -s -- --install opencode"

.field private static final PREFIX:Ljava/lang/String; = "/data/data/com.termux/files/usr"


# instance fields
.field private accent:I

.field private content:Landroid/widget/LinearLayout;

.field private ocBadge:Landroid/widget/TextView;

.field private ocSubtitle:Landroid/widget/TextView;

.field private qlBadge:Landroid/widget/TextView;

.field private qlProbe:I

.field private qlSubtitle:Landroid/widget/TextView;

.field private qlUp:Ljava/lang/Boolean;

.field private stroke:I

.field private surface:I

.field private textDim:I

.field private textMain:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 59
    invoke-direct {p0, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 60
    invoke-direct {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->init()V

    .line 61
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 64
    invoke-direct {p0, p1, p2}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 65
    invoke-direct {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->init()V

    .line 66
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 69
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 70
    invoke-direct {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->init()V

    .line 71
    return-void
.end method

.method static synthetic access$000(Lcom/termux/app/ux/UxAutomationDrawer;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->installOpenCode()V

    return-void
.end method

.method static synthetic access$100(Lcom/termux/app/ux/UxAutomationDrawer;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->tapQinglong()V

    return-void
.end method

.method static synthetic access$200(Lcom/termux/app/ux/UxAutomationDrawer;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->refreshQinglong()V

    return-void
.end method

.method static synthetic access$300(Lcom/termux/app/ux/UxAutomationDrawer;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->refreshOpenCode()V

    return-void
.end method

.method static synthetic access$400(Lcom/termux/app/ux/UxAutomationDrawer;)I
    .locals 0

    .line 33
    iget p0, p0, Lcom/termux/app/ux/UxAutomationDrawer;->qlProbe:I

    return p0
.end method

.method static synthetic access$502(Lcom/termux/app/ux/UxAutomationDrawer;Ljava/lang/Boolean;)Ljava/lang/Boolean;
    .locals 0

    .line 33
    iput-object p1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->qlUp:Ljava/lang/Boolean;

    return-object p1
.end method

.method static synthetic access$600(Lcom/termux/app/ux/UxAutomationDrawer;Z)V
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxAutomationDrawer;->paintQinglong(Z)V

    return-void
.end method

.method private closeDrawer()V
    .locals 1

    .line 332
    :try_start_0
    invoke-static {}, Lcom/termux/app/TermuxActivity;->getLastInstance()Lcom/termux/app/TermuxActivity;

    move-result-object v0

    .line 333
    if-nez v0, :cond_0

    .line 334
    return-void

    .line 336
    :cond_0
    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->getDrawer()Landroidx/drawerlayout/widget/DrawerLayout;

    move-result-object v0

    .line 337
    if-eqz v0, :cond_1

    .line 338
    invoke-virtual {v0}, Landroidx/drawerlayout/widget/DrawerLayout;->closeDrawers()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 341
    :cond_1
    goto :goto_0

    .line 340
    :catchall_0
    move-exception v0

    .line 342
    :goto_0
    return-void
.end method

.method private dp(F)I
    .locals 1

    .line 528
    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getResources()Landroid/content/res/Resources;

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

.method private init()V
    .locals 8

    .line 76
    invoke-direct {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->resolveTheme()V

    .line 77
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/termux/app/ux/UxAutomationDrawer;->setVerticalScrollBarEnabled(Z)V

    .line 78
    invoke-virtual {p0, v0}, Lcom/termux/app/ux/UxAutomationDrawer;->setFillViewport(Z)V

    .line 80
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->content:Landroid/widget/LinearLayout;

    .line 81
    iget-object v1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->content:Landroid/widget/LinearLayout;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 82
    iget-object v1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->content:Landroid/widget/LinearLayout;

    const/high16 v3, 0x41400000    # 12.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v4

    const/high16 v5, 0x40800000    # 4.0f

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v6

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v3

    const/high16 v7, 0x41800000    # 16.0f

    invoke-direct {p0, v7}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v7

    invoke-virtual {v1, v4, v6, v3, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 83
    iget-object v1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->content:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/view/ViewGroup$LayoutParams;

    const/4 v4, -0x1

    const/4 v6, -0x2

    invoke-direct {v3, v4, v6}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v1, v3}, Lcom/termux/app/ux/UxAutomationDrawer;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 86
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v1, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 87
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 88
    const/16 v3, 0x10

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 89
    iget-object v3, p0, Lcom/termux/app/ux/UxAutomationDrawer;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 91
    new-instance v3, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-direct {v3, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 92
    const-string v7, "\u81ea\u52a8\u5316"

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 93
    const/high16 v7, 0x41700000    # 15.0f

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 94
    const-string v7, "sans-serif-medium"

    invoke-static {v7, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 95
    iget v2, p0, Lcom/termux/app/ux/UxAutomationDrawer;->textMain:I

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 96
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v2, v0, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 99
    const-string v1, "AI \u5de5\u5177"

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxAutomationDrawer;->sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    .line 100
    iget-object v2, p0, Lcom/termux/app/ux/UxAutomationDrawer;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 102
    invoke-direct {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->openCodeCard()Landroid/view/View;

    move-result-object v1

    .line 103
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 104
    iget-object v3, p0, Lcom/termux/app/ux/UxAutomationDrawer;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 107
    iget-object v1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->content:Landroid/widget/LinearLayout;

    const-string v2, "\u670d\u52a1\u9762\u677f"

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxAutomationDrawer;->sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 108
    iget-object v1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->content:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->qinglongCard()Landroid/view/View;

    move-result-object v2

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 111
    new-instance v1, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 112
    const-string v2, "\u66f4\u591a\u81ea\u52a8\u5316\u80fd\u529b\u5efa\u8bbe\u4e2d"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 113
    const/high16 v2, 0x41200000    # 10.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 114
    iget v2, p0, Lcom/termux/app/ux/UxAutomationDrawer;->textDim:I

    const/16 v3, 0x80

    invoke-direct {p0, v2, v3}, Lcom/termux/app/ux/UxAutomationDrawer;->withAlpha(II)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 115
    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v2

    const/high16 v3, 0x41600000    # 14.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v3

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v4

    invoke-virtual {v1, v2, v3, v4, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 116
    iget-object v0, p0, Lcom/termux/app/ux/UxAutomationDrawer;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 117
    return-void
.end method

.method private installOpenCode()V
    .locals 4

    .line 285
    invoke-direct {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->closeDrawer()V

    .line 286
    iget-object v0, p0, Lcom/termux/app/ux/UxAutomationDrawer;->ocBadge:Landroid/widget/TextView;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 287
    iget-object v0, p0, Lcom/termux/app/ux/UxAutomationDrawer;->ocBadge:Landroid/widget/TextView;

    const-string v2, "\u5b89\u88c5\u4e2d"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 288
    iget-object v0, p0, Lcom/termux/app/ux/UxAutomationDrawer;->ocBadge:Landroid/widget/TextView;

    const/4 v2, -0x1

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 289
    iget-object v0, p0, Lcom/termux/app/ux/UxAutomationDrawer;->ocBadge:Landroid/widget/TextView;

    iget v2, p0, Lcom/termux/app/ux/UxAutomationDrawer;->accent:I

    const/high16 v3, 0x42c60000    # 99.0f

    invoke-direct {p0, v2, v3, v1}, Lcom/termux/app/ux/UxAutomationDrawer;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 291
    :cond_0
    const-string v0, "opencode"

    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->openCodeInstallScript()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/termux/app/ux/UxSessionLauncher;->start(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 292
    if-eqz v0, :cond_1

    .line 293
    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 294
    invoke-direct {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->refreshOpenCode()V

    .line 295
    return-void

    .line 298
    :cond_1
    new-instance v0, Lcom/termux/app/ux/UxAutomationDrawer$4;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/UxAutomationDrawer$4;-><init>(Lcom/termux/app/ux/UxAutomationDrawer;)V

    const-wide/16 v1, 0x4e20

    invoke-virtual {p0, v0, v1, v2}, Lcom/termux/app/ux/UxAutomationDrawer;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 303
    return-void
.end method

.method private openCodeCard()Landroid/view/View;
    .locals 12

    .line 121
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 122
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 123
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 124
    const/high16 v3, 0x41200000    # 10.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v4

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v5

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v6

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v7

    invoke-virtual {v0, v4, v5, v6, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 125
    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 126
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 128
    iget v5, p0, Lcom/termux/app/ux/UxAutomationDrawer;->surface:I

    const/16 v6, 0xe6

    invoke-direct {p0, v5, v6}, Lcom/termux/app/ux/UxAutomationDrawer;->withAlpha(II)I

    move-result v5

    const/high16 v6, 0x41700000    # 15.0f

    iget v7, p0, Lcom/termux/app/ux/UxAutomationDrawer;->stroke:I

    invoke-direct {p0, v5, v6, v7}, Lcom/termux/app/ux/UxAutomationDrawer;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    .line 129
    new-instance v6, Landroid/graphics/drawable/RippleDrawable;

    iget v7, p0, Lcom/termux/app/ux/UxAutomationDrawer;->accent:I

    .line 130
    const/16 v8, 0x33

    invoke-direct {p0, v7, v8}, Lcom/termux/app/ux/UxAutomationDrawer;->withAlpha(II)I

    move-result v7

    invoke-static {v7}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v7

    const/4 v8, 0x0

    invoke-direct {v6, v7, v5, v8}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 129
    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 132
    new-instance v5, Lcom/termux/app/ux/UxOpenCodeIcon;

    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v5, v6}, Lcom/termux/app/ux/UxOpenCodeIcon;-><init>(Landroid/content/Context;)V

    .line 133
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x42180000    # 38.0f

    invoke-direct {p0, v7}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v8

    invoke-direct {p0, v7}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v7

    invoke-direct {v6, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 135
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v5, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 136
    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 137
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v6, v1, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 138
    const/high16 v9, 0x41300000    # 11.0f

    invoke-direct {p0, v9}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v9

    iput v9, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 139
    invoke-virtual {v0, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 142
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-direct {v6, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 143
    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 144
    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 145
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 147
    new-instance v2, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-direct {v2, v9}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 148
    const-string v9, "OpenCode"

    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 149
    const/high16 v9, 0x41580000    # 13.5f

    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 150
    const-string v9, "sans-serif-medium"

    invoke-static {v9, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v10

    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 151
    iget v10, p0, Lcom/termux/app/ux/UxAutomationDrawer;->textMain:I

    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 152
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v1, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v2, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 154
    new-instance v2, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-direct {v2, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/termux/app/ux/UxAutomationDrawer;->ocBadge:Landroid/widget/TextView;

    .line 155
    iget-object v2, p0, Lcom/termux/app/ux/UxAutomationDrawer;->ocBadge:Landroid/widget/TextView;

    const/high16 v8, 0x41180000    # 9.5f

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 156
    iget-object v2, p0, Lcom/termux/app/ux/UxAutomationDrawer;->ocBadge:Landroid/widget/TextView;

    invoke-static {v9, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v8

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 157
    iget-object v2, p0, Lcom/termux/app/ux/UxAutomationDrawer;->ocBadge:Landroid/widget/TextView;

    const/16 v8, 0x11

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 158
    iget-object v2, p0, Lcom/termux/app/ux/UxAutomationDrawer;->ocBadge:Landroid/widget/TextView;

    const/high16 v8, 0x40e00000    # 7.0f

    invoke-direct {p0, v8}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v9

    const/high16 v10, 0x40000000    # 2.0f

    invoke-direct {p0, v10}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v11

    invoke-direct {p0, v8}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v8

    invoke-direct {p0, v10}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v10

    invoke-virtual {v2, v9, v11, v8, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 159
    iget-object v2, p0, Lcom/termux/app/ux/UxAutomationDrawer;->ocBadge:Landroid/widget/TextView;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v2, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 161
    new-instance v2, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v2, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/termux/app/ux/UxAutomationDrawer;->ocSubtitle:Landroid/widget/TextView;

    .line 162
    iget-object v2, p0, Lcom/termux/app/ux/UxAutomationDrawer;->ocSubtitle:Landroid/widget/TextView;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 163
    iget-object v2, p0, Lcom/termux/app/ux/UxAutomationDrawer;->ocSubtitle:Landroid/widget/TextView;

    iget v3, p0, Lcom/termux/app/ux/UxAutomationDrawer;->textDim:I

    const/16 v6, 0xcc

    invoke-direct {p0, v3, v6}, Lcom/termux/app/ux/UxAutomationDrawer;->withAlpha(II)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 164
    iget-object v2, p0, Lcom/termux/app/ux/UxAutomationDrawer;->ocSubtitle:Landroid/widget/TextView;

    const/high16 v3, 0x40400000    # 3.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v3

    invoke-virtual {v2, v1, v3, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 165
    iget-object v1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->ocSubtitle:Landroid/widget/TextView;

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 166
    iget-object v1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->ocSubtitle:Landroid/widget/TextView;

    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 167
    iget-object v1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->ocSubtitle:Landroid/widget/TextView;

    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 169
    new-instance v1, Lcom/termux/app/ux/UxAutomationDrawer$1;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxAutomationDrawer$1;-><init>(Lcom/termux/app/ux/UxAutomationDrawer;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 175
    invoke-direct {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->refreshOpenCode()V

    .line 176
    return-object v0
.end method

.method private openCodeInstalled()Z
    .locals 2

    .line 412
    :try_start_0
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/data/com.termux/files/usr/bin/opencode"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    .line 413
    :catchall_0
    move-exception v0

    .line 414
    const/4 v0, 0x0

    return v0
.end method

.method private paintQinglong(Z)V
    .locals 4

    .line 389
    iget-object v0, p0, Lcom/termux/app/ux/UxAutomationDrawer;->qlBadge:Landroid/widget/TextView;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/termux/app/ux/UxAutomationDrawer;->qlSubtitle:Landroid/widget/TextView;

    if-nez v0, :cond_0

    goto :goto_1

    .line 392
    :cond_0
    const/4 v0, 0x0

    const/high16 v1, 0x42c60000    # 99.0f

    const/4 v2, -0x1

    if-eqz p1, :cond_1

    .line 393
    iget-object p1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->qlBadge:Landroid/widget/TextView;

    const-string v3, "\u8fd0\u884c\u4e2d"

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 394
    iget-object p1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->qlBadge:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 395
    iget-object p1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->qlBadge:Landroid/widget/TextView;

    const v2, -0xe95cb6

    invoke-direct {p0, v2, v1, v0}, Lcom/termux/app/ux/UxAutomationDrawer;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 396
    iget-object p1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->qlSubtitle:Landroid/widget/TextView;

    const-string v0, "127.0.0.1:5700 \u00b7 \u70b9\u51fb\u6253\u5f00\u9762\u677f"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 397
    :cond_1
    invoke-static {}, Lcom/termux/app/ux/UxQinglong;->installed()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 398
    iget-object p1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->qlBadge:Landroid/widget/TextView;

    const-string v3, "\u542f\u52a8"

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 399
    iget-object p1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->qlBadge:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 400
    iget-object p1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->qlBadge:Landroid/widget/TextView;

    iget v2, p0, Lcom/termux/app/ux/UxAutomationDrawer;->accent:I

    invoke-direct {p0, v2, v1, v0}, Lcom/termux/app/ux/UxAutomationDrawer;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 401
    iget-object p1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->qlSubtitle:Landroid/widget/TextView;

    const-string v0, "\u5df2\u90e8\u7f72\uff0c\u70b9\u51fb\u542f\u52a8\u9762\u677f"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 403
    :cond_2
    iget-object p1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->qlBadge:Landroid/widget/TextView;

    const-string v3, "\u90e8\u7f72"

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 404
    iget-object p1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->qlBadge:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 405
    iget-object p1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->qlBadge:Landroid/widget/TextView;

    iget v2, p0, Lcom/termux/app/ux/UxAutomationDrawer;->accent:I

    invoke-direct {p0, v2, v1, v0}, Lcom/termux/app/ux/UxAutomationDrawer;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 406
    iget-object p1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->qlSubtitle:Landroid/widget/TextView;

    const-string v0, "\u6309\u9700\u90e8\u7f72 \u00b7 \u5b9a\u65f6\u4efb\u52a1\u9762\u677f"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 408
    :goto_0
    return-void

    .line 390
    :cond_3
    :goto_1
    return-void
.end method

.method private probeQinglong()V
    .locals 3

    .line 370
    iget v0, p0, Lcom/termux/app/ux/UxAutomationDrawer;->qlProbe:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/termux/app/ux/UxAutomationDrawer;->qlProbe:I

    .line 371
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/termux/app/ux/UxAutomationDrawer$5;

    invoke-direct {v2, p0, v0}, Lcom/termux/app/ux/UxAutomationDrawer$5;-><init>(Lcom/termux/app/ux/UxAutomationDrawer;I)V

    const-string v0, "ql-probe"

    invoke-direct {v1, v2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 385
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 386
    return-void
.end method

.method private qinglongCard()Landroid/view/View;
    .locals 12

    .line 181
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 182
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 183
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 184
    const/high16 v3, 0x41200000    # 10.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v4

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v5

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v6

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v7

    invoke-virtual {v0, v4, v5, v6, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 185
    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 186
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 188
    iget v5, p0, Lcom/termux/app/ux/UxAutomationDrawer;->surface:I

    const/16 v6, 0xe6

    invoke-direct {p0, v5, v6}, Lcom/termux/app/ux/UxAutomationDrawer;->withAlpha(II)I

    move-result v5

    const/high16 v6, 0x41700000    # 15.0f

    iget v7, p0, Lcom/termux/app/ux/UxAutomationDrawer;->stroke:I

    invoke-direct {p0, v5, v6, v7}, Lcom/termux/app/ux/UxAutomationDrawer;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    .line 189
    new-instance v6, Landroid/graphics/drawable/RippleDrawable;

    iget v7, p0, Lcom/termux/app/ux/UxAutomationDrawer;->accent:I

    .line 190
    const/16 v8, 0x33

    invoke-direct {p0, v7, v8}, Lcom/termux/app/ux/UxAutomationDrawer;->withAlpha(II)I

    move-result v7

    invoke-static {v7}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v7

    const/4 v8, 0x0

    invoke-direct {v6, v7, v5, v8}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 189
    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 192
    new-instance v5, Lcom/termux/app/ux/UxQinglongIcon;

    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v5, v6}, Lcom/termux/app/ux/UxQinglongIcon;-><init>(Landroid/content/Context;)V

    .line 193
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x42180000    # 38.0f

    invoke-direct {p0, v7}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v8

    invoke-direct {p0, v7}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v7

    invoke-direct {v6, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 195
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v5, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 196
    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 197
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v6, v1, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 198
    const/high16 v9, 0x41300000    # 11.0f

    invoke-direct {p0, v9}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v9

    iput v9, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 199
    invoke-virtual {v0, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 201
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-direct {v6, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 202
    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 203
    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 204
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 206
    new-instance v2, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-direct {v2, v9}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 207
    const-string v9, "\u9752\u9f99\u9762\u677f"

    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 208
    const/high16 v9, 0x41580000    # 13.5f

    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 209
    const-string v9, "sans-serif-medium"

    invoke-static {v9, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v10

    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 210
    iget v10, p0, Lcom/termux/app/ux/UxAutomationDrawer;->textMain:I

    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 211
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v1, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v2, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 213
    new-instance v2, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-direct {v2, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/termux/app/ux/UxAutomationDrawer;->qlBadge:Landroid/widget/TextView;

    .line 214
    iget-object v2, p0, Lcom/termux/app/ux/UxAutomationDrawer;->qlBadge:Landroid/widget/TextView;

    const/high16 v8, 0x41180000    # 9.5f

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 215
    iget-object v2, p0, Lcom/termux/app/ux/UxAutomationDrawer;->qlBadge:Landroid/widget/TextView;

    invoke-static {v9, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v8

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 216
    iget-object v2, p0, Lcom/termux/app/ux/UxAutomationDrawer;->qlBadge:Landroid/widget/TextView;

    const/16 v8, 0x11

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 217
    iget-object v2, p0, Lcom/termux/app/ux/UxAutomationDrawer;->qlBadge:Landroid/widget/TextView;

    const/high16 v8, 0x40e00000    # 7.0f

    invoke-direct {p0, v8}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v9

    const/high16 v10, 0x40000000    # 2.0f

    invoke-direct {p0, v10}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v11

    invoke-direct {p0, v8}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v8

    invoke-direct {p0, v10}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v10

    invoke-virtual {v2, v9, v11, v8, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 218
    iget-object v2, p0, Lcom/termux/app/ux/UxAutomationDrawer;->qlBadge:Landroid/widget/TextView;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v2, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 220
    new-instance v2, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v2, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/termux/app/ux/UxAutomationDrawer;->qlSubtitle:Landroid/widget/TextView;

    .line 221
    iget-object v2, p0, Lcom/termux/app/ux/UxAutomationDrawer;->qlSubtitle:Landroid/widget/TextView;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 222
    iget-object v2, p0, Lcom/termux/app/ux/UxAutomationDrawer;->qlSubtitle:Landroid/widget/TextView;

    iget v3, p0, Lcom/termux/app/ux/UxAutomationDrawer;->textDim:I

    const/16 v6, 0xcc

    invoke-direct {p0, v3, v6}, Lcom/termux/app/ux/UxAutomationDrawer;->withAlpha(II)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 223
    iget-object v2, p0, Lcom/termux/app/ux/UxAutomationDrawer;->qlSubtitle:Landroid/widget/TextView;

    const/high16 v3, 0x40400000    # 3.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v3

    invoke-virtual {v2, v1, v3, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 224
    iget-object v1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->qlSubtitle:Landroid/widget/TextView;

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 225
    iget-object v1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->qlSubtitle:Landroid/widget/TextView;

    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 226
    iget-object v1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->qlSubtitle:Landroid/widget/TextView;

    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 228
    new-instance v1, Lcom/termux/app/ux/UxAutomationDrawer$2;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxAutomationDrawer$2;-><init>(Lcom/termux/app/ux/UxAutomationDrawer;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 234
    invoke-direct {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->refreshQinglong()V

    .line 235
    return-object v0
.end method

.method private refreshOpenCode()V
    .locals 5

    .line 347
    iget-object v0, p0, Lcom/termux/app/ux/UxAutomationDrawer;->ocBadge:Landroid/widget/TextView;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/termux/app/ux/UxAutomationDrawer;->ocSubtitle:Landroid/widget/TextView;

    if-nez v0, :cond_0

    goto :goto_4

    .line 350
    :cond_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->openCodeInstalled()Z

    move-result v0

    .line 351
    iget-object v1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->ocBadge:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    const-string v2, "\u5df2\u5b89\u88c5"

    goto :goto_0

    :cond_1
    const-string v2, "\u5b89\u88c5"

    :goto_0
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 352
    iget-object v1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->ocBadge:Landroid/widget/TextView;

    const/16 v2, 0xff

    if-eqz v0, :cond_2

    iget v3, p0, Lcom/termux/app/ux/UxAutomationDrawer;->textDim:I

    invoke-direct {p0, v3, v2}, Lcom/termux/app/ux/UxAutomationDrawer;->withAlpha(II)I

    move-result v3

    goto :goto_1

    :cond_2
    const/4 v3, -0x1

    :goto_1
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 353
    iget-object v1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->ocBadge:Landroid/widget/TextView;

    if-eqz v0, :cond_3

    iget v3, p0, Lcom/termux/app/ux/UxAutomationDrawer;->stroke:I

    invoke-direct {p0, v3, v2}, Lcom/termux/app/ux/UxAutomationDrawer;->withAlpha(II)I

    move-result v2

    goto :goto_2

    :cond_3
    iget v2, p0, Lcom/termux/app/ux/UxAutomationDrawer;->accent:I

    :goto_2
    const/high16 v3, 0x42c60000    # 99.0f

    const/4 v4, 0x0

    invoke-direct {p0, v2, v3, v4}, Lcom/termux/app/ux/UxAutomationDrawer;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 354
    iget-object v1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->ocSubtitle:Landroid/widget/TextView;

    if-eqz v0, :cond_4

    const-string v0, "\u5df2\u5b89\u88c5\uff0c\u70b9\u51fb\u53ef\u91cd\u88c5"

    goto :goto_3

    :cond_4
    const-string v0, "\u4e00\u952e\u5b89\u88c5 AI \u7f16\u7a0b\u52a9\u624b"

    :goto_3
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 355
    return-void

    .line 348
    :cond_5
    :goto_4
    return-void
.end method

.method private refreshQinglong()V
    .locals 2

    .line 358
    iget-object v0, p0, Lcom/termux/app/ux/UxAutomationDrawer;->qlBadge:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/termux/app/ux/UxAutomationDrawer;->qlSubtitle:Landroid/widget/TextView;

    if-nez v0, :cond_0

    goto :goto_0

    .line 361
    :cond_0
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->qlUp:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxAutomationDrawer;->paintQinglong(Z)V

    .line 362
    invoke-direct {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->probeQinglong()V

    .line 363
    return-void

    .line 359
    :cond_1
    :goto_0
    return-void
.end method

.method private resolveTheme()V
    .locals 3

    .line 483
    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getResources()Landroid/content/res/Resources;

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

    .line 485
    :goto_0
    if-eqz v0, :cond_1

    const v1, -0xd0b09

    goto :goto_1

    :cond_1
    const v1, -0xeeebe8

    :goto_1
    const-string v2, "termuxActivityDrawerImageTint"

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/UxAutomationDrawer;->themeColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->textMain:I

    .line 486
    if-eqz v0, :cond_2

    const v1, -0x675d4d

    goto :goto_2

    :cond_2
    const v1, -0x948d80

    :goto_2
    const-string v2, "uxTextSecondary"

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/UxAutomationDrawer;->themeColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->textDim:I

    .line 487
    const-string v1, "colorPrimary"

    const v2, -0xc47d0a

    invoke-direct {p0, v1, v2}, Lcom/termux/app/ux/UxAutomationDrawer;->themeColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->accent:I

    .line 488
    if-eqz v0, :cond_3

    const v1, -0xe8e5e1

    goto :goto_3

    :cond_3
    const/4 v1, -0x1

    :goto_3
    const-string v2, "uxSurface"

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/UxAutomationDrawer;->themeColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->surface:I

    .line 489
    if-eqz v0, :cond_4

    const v0, -0xd9d4cd

    goto :goto_4

    :cond_4
    const v0, -0x191714

    :goto_4
    const-string v1, "uxDivider"

    invoke-direct {p0, v1, v0}, Lcom/termux/app/ux/UxAutomationDrawer;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxAutomationDrawer;->stroke:I

    .line 490
    return-void
.end method

.method private round(IFI)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 514
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 515
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 516
    invoke-direct {p0, p2}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 517
    if-eqz p3, :cond_0

    .line 518
    const/high16 p1, 0x3f800000    # 1.0f

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result p1

    const/4 p2, 0x1

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-virtual {v0, p1, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 520
    :cond_0
    return-object v0
.end method

.method private sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 4

    .line 430
    new-instance v0, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 431
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 432
    const/high16 p1, 0x41200000    # 10.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 433
    const-string p1, "sans-serif-medium"

    const/4 v1, 0x0

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 434
    iget p1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->textDim:I

    const/16 v1, 0xa8

    invoke-direct {p0, p1, v1}, Lcom/termux/app/ux/UxAutomationDrawer;->withAlpha(II)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 435
    const/high16 p1, 0x40800000    # 4.0f

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v1

    const/high16 v2, 0x41700000    # 15.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v2

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result p1

    const/high16 v3, 0x40e00000    # 7.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v3

    invoke-virtual {v0, v1, v2, p1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 436
    return-object v0
.end method

.method private tapQinglong()V
    .locals 5

    .line 245
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->qlUp:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 246
    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/termux/app/ux/UxQinglong;->openPanel(Landroid/content/Context;)V

    .line 247
    return-void

    .line 249
    :cond_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->closeDrawer()V

    .line 251
    invoke-static {}, Lcom/termux/app/ux/UxQinglong;->installed()Z

    move-result v0

    const/high16 v1, 0x42c60000    # 99.0f

    const/4 v2, -0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_2

    .line 252
    iget-object v0, p0, Lcom/termux/app/ux/UxAutomationDrawer;->qlBadge:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    .line 253
    iget-object v0, p0, Lcom/termux/app/ux/UxAutomationDrawer;->qlBadge:Landroid/widget/TextView;

    const-string v4, "\u542f\u52a8\u4e2d"

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 254
    iget-object v0, p0, Lcom/termux/app/ux/UxAutomationDrawer;->qlBadge:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 255
    iget-object v0, p0, Lcom/termux/app/ux/UxAutomationDrawer;->qlBadge:Landroid/widget/TextView;

    iget v2, p0, Lcom/termux/app/ux/UxAutomationDrawer;->accent:I

    invoke-direct {p0, v2, v1, v3}, Lcom/termux/app/ux/UxAutomationDrawer;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 257
    :cond_1
    const-string v0, "\u9752\u9f99\u9762\u677f"

    invoke-static {}, Lcom/termux/app/ux/UxQinglong;->runCommand()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxSessionLauncher;->start(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 259
    :cond_2
    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/termux/app/ux/UxQinglong;->extractInstaller(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 260
    if-eqz v0, :cond_3

    .line 261
    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 262
    invoke-direct {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->refreshQinglong()V

    .line 263
    return-void

    .line 265
    :cond_3
    iget-object v0, p0, Lcom/termux/app/ux/UxAutomationDrawer;->qlBadge:Landroid/widget/TextView;

    if-eqz v0, :cond_4

    .line 266
    iget-object v0, p0, Lcom/termux/app/ux/UxAutomationDrawer;->qlBadge:Landroid/widget/TextView;

    const-string v4, "\u90e8\u7f72\u4e2d"

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 267
    iget-object v0, p0, Lcom/termux/app/ux/UxAutomationDrawer;->qlBadge:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 268
    iget-object v0, p0, Lcom/termux/app/ux/UxAutomationDrawer;->qlBadge:Landroid/widget/TextView;

    iget v2, p0, Lcom/termux/app/ux/UxAutomationDrawer;->accent:I

    invoke-direct {p0, v2, v1, v3}, Lcom/termux/app/ux/UxAutomationDrawer;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 270
    :cond_4
    const-string v0, "\u9752\u9f99\u90e8\u7f72"

    invoke-static {}, Lcom/termux/app/ux/UxQinglong;->installCommand()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxSessionLauncher;->start(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 272
    :goto_0
    if-eqz v0, :cond_5

    .line 273
    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 274
    invoke-direct {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->refreshQinglong()V

    .line 275
    return-void

    .line 277
    :cond_5
    new-instance v0, Lcom/termux/app/ux/UxAutomationDrawer$3;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/UxAutomationDrawer$3;-><init>(Lcom/termux/app/ux/UxAutomationDrawer;)V

    const-wide/16 v1, 0x3a98

    invoke-virtual {p0, v0, v1, v2}, Lcom/termux/app/ux/UxAutomationDrawer;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 282
    return-void
.end method

.method private themeColor(Ljava/lang/String;I)I
    .locals 3

    .line 494
    :try_start_0
    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "attr"

    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 495
    if-nez p1, :cond_0

    .line 496
    return p2

    .line 498
    :cond_0
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 499
    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, p1, v0, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 500
    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1c

    if-lt p1, v1, :cond_1

    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1f

    if-gt p1, v1, :cond_1

    .line 502
    iget p1, v0, Landroid/util/TypedValue;->data:I

    return p1

    .line 504
    :cond_1
    iget p1, v0, Landroid/util/TypedValue;->resourceId:I

    if-eqz p1, :cond_2

    .line 505
    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    iget v0, v0, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    .line 509
    :cond_2
    goto :goto_0

    .line 508
    :catchall_0
    move-exception p1

    .line 510
    :goto_0
    return p2
.end method

.method private tile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;
    .locals 7

    .line 441
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 442
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 443
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 444
    iget v2, p0, Lcom/termux/app/ux/UxAutomationDrawer;->accent:I

    const/16 v3, 0x14

    invoke-direct {p0, v2, v3}, Lcom/termux/app/ux/UxAutomationDrawer;->withAlpha(II)I

    move-result v2

    const/high16 v3, 0x41600000    # 14.0f

    invoke-direct {p0, v2, v3, v1}, Lcom/termux/app/ux/UxAutomationDrawer;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 445
    const/high16 v2, 0x41200000    # 10.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v4

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v6

    invoke-virtual {v0, v3, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 446
    invoke-virtual {v0, p4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 448
    new-instance p4, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {p4, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 449
    invoke-virtual {p4, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 450
    const/high16 p1, 0x41500000    # 13.0f

    invoke-virtual {p4, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 451
    sget-object p1, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {p4, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 452
    iget p1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->accent:I

    invoke-virtual {p4, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 453
    const/16 p1, 0x11

    invoke-virtual {p4, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 454
    iget p1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->accent:I

    const/16 v3, 0x1f

    invoke-direct {p0, p1, v3}, Lcom/termux/app/ux/UxAutomationDrawer;->withAlpha(II)I

    move-result p1

    invoke-direct {p0, p1, v2, v1}, Lcom/termux/app/ux/UxAutomationDrawer;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {p4, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 455
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x41f00000    # 30.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v4

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v3

    invoke-direct {p1, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p4, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 457
    new-instance p1, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object p4

    invoke-direct {p1, p4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 458
    const/4 p4, 0x1

    invoke-virtual {p1, p4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 459
    new-instance p4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {p4, v1, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 460
    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v2

    iput v2, p4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 461
    invoke-virtual {v0, p1, p4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 463
    new-instance p4, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {p4, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 464
    invoke-virtual {p4, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 465
    const/high16 p2, 0x41580000    # 13.5f

    invoke-virtual {p4, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 466
    const-string p2, "sans-serif-medium"

    invoke-static {p2, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p2

    invoke-virtual {p4, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 467
    iget p2, p0, Lcom/termux/app/ux/UxAutomationDrawer;->textMain:I

    invoke-virtual {p4, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 468
    invoke-virtual {p1, p4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 470
    new-instance p2, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object p4

    invoke-direct {p2, p4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 471
    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 472
    const/high16 p3, 0x41280000    # 10.5f

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 473
    iget p3, p0, Lcom/termux/app/ux/UxAutomationDrawer;->textDim:I

    const/16 p4, 0xcc

    invoke-direct {p0, p3, p4}, Lcom/termux/app/ux/UxAutomationDrawer;->withAlpha(II)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 474
    const/high16 p3, 0x40000000    # 2.0f

    invoke-direct {p0, p3}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result p3

    invoke-virtual {p2, v1, p3, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 475
    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 477
    return-object v0
.end method

.method private withAlpha(II)I
    .locals 1

    .line 524
    const v0, 0xffffff

    and-int/2addr p1, v0

    shl-int/lit8 p2, p2, 0x18

    or-int/2addr p1, p2

    return p1
.end method


# virtual methods
.method protected onWindowVisibilityChanged(I)V
    .locals 0

    .line 420
    invoke-super {p0, p1}, Landroid/widget/ScrollView;->onWindowVisibilityChanged(I)V

    .line 421
    if-nez p1, :cond_0

    .line 422
    invoke-direct {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->refreshOpenCode()V

    .line 423
    invoke-direct {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->refreshQinglong()V

    .line 425
    :cond_0
    return-void
.end method

.method openCodeInstallScript()Ljava/lang/String;
    .locals 4

    .line 310
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 311
    const-string v1, "set -o pipefail\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 312
    const-string v1, "export LANG=zh_CN.UTF-8\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 313
    const-string v1, "export DEBIAN_FRONTEND=noninteractive\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 314
    const-string v1, "cd ~\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 315
    const-string v1, "echo\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 316
    const-string v2, "echo \'[OpenCode] \u5f00\u59cb\u5b89\u88c5\uff0c\u9996\u6b21\u4f1a\u5148\u914d\u7f6e hope2333 \u8f6f\u4ef6\u6e90\u2026\'\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 317
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 318
    const-string v2, "curl -fsSL https://hope2333.github.io/repo/install.sh | sh -s -- --install opencode"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0xa

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 319
    const-string v2, "rc=$?\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 320
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 321
    const-string v2, "if [ $rc -eq 0 ]; then echo \'[OpenCode] \u5b89\u88c5\u5b8c\u6210\uff0c\u8f93\u5165 opencode \u542f\u52a8\';"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 322
    const-string v2, " else echo \"[OpenCode] \u5b89\u88c5\u5931\u8d25\uff08\u9000\u51fa\u7801 $rc\uff09\"; fi\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 323
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 324
    const-string v1, "echo \'\u6309\u56de\u8f66\u5173\u95ed\u6b64\u6807\u7b7e \u2026\'\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 325
    const-string v1, "read -r _\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 326
    const-string v1, "exit $rc\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 327
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
