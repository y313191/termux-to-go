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

.field private stroke:I

.field private surface:I

.field private textDim:I

.field private textMain:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 53
    invoke-direct {p0, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 54
    invoke-direct {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->init()V

    .line 55
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 58
    invoke-direct {p0, p1, p2}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 59
    invoke-direct {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->init()V

    .line 60
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 63
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 64
    invoke-direct {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->init()V

    .line 65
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
    invoke-direct {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->refreshOpenCode()V

    return-void
.end method

.method private closeDrawer()V
    .locals 1

    .line 219
    :try_start_0
    invoke-static {}, Lcom/termux/app/TermuxActivity;->getLastInstance()Lcom/termux/app/TermuxActivity;

    move-result-object v0

    .line 220
    if-nez v0, :cond_0

    .line 221
    return-void

    .line 223
    :cond_0
    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->getDrawer()Landroidx/drawerlayout/widget/DrawerLayout;

    move-result-object v0

    .line 224
    if-eqz v0, :cond_1

    .line 225
    invoke-virtual {v0}, Landroidx/drawerlayout/widget/DrawerLayout;->closeDrawers()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 228
    :cond_1
    goto :goto_0

    .line 227
    :catchall_0
    move-exception v0

    .line 229
    :goto_0
    return-void
.end method

.method private dp(F)I
    .locals 1

    .line 361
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

    .line 70
    invoke-direct {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->resolveTheme()V

    .line 71
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/termux/app/ux/UxAutomationDrawer;->setVerticalScrollBarEnabled(Z)V

    .line 72
    invoke-virtual {p0, v0}, Lcom/termux/app/ux/UxAutomationDrawer;->setFillViewport(Z)V

    .line 74
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->content:Landroid/widget/LinearLayout;

    .line 75
    iget-object v1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->content:Landroid/widget/LinearLayout;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 76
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

    .line 77
    iget-object v1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->content:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/view/ViewGroup$LayoutParams;

    const/4 v4, -0x1

    const/4 v6, -0x2

    invoke-direct {v3, v4, v6}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v1, v3}, Lcom/termux/app/ux/UxAutomationDrawer;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 80
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v1, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 81
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 82
    const/16 v3, 0x10

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 83
    iget-object v3, p0, Lcom/termux/app/ux/UxAutomationDrawer;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 85
    new-instance v3, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-direct {v3, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 86
    const-string v7, "\u81ea\u52a8\u5316"

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 87
    const/high16 v7, 0x41700000    # 15.0f

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 88
    const-string v7, "sans-serif-medium"

    invoke-static {v7, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 89
    iget v2, p0, Lcom/termux/app/ux/UxAutomationDrawer;->textMain:I

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 90
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v2, v0, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 93
    const-string v1, "AI \u5de5\u5177"

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxAutomationDrawer;->sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    .line 94
    iget-object v2, p0, Lcom/termux/app/ux/UxAutomationDrawer;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 96
    invoke-direct {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->openCodeCard()Landroid/view/View;

    move-result-object v1

    .line 97
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 98
    iget-object v3, p0, Lcom/termux/app/ux/UxAutomationDrawer;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 101
    new-instance v1, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 102
    const-string v2, "\u66f4\u591a\u81ea\u52a8\u5316\u80fd\u529b\u5efa\u8bbe\u4e2d"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 103
    const/high16 v2, 0x41200000    # 10.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 104
    iget v2, p0, Lcom/termux/app/ux/UxAutomationDrawer;->textDim:I

    const/16 v3, 0x80

    invoke-direct {p0, v2, v3}, Lcom/termux/app/ux/UxAutomationDrawer;->withAlpha(II)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 105
    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v2

    const/high16 v3, 0x41600000    # 14.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v3

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v4

    invoke-virtual {v1, v2, v3, v4, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 106
    iget-object v0, p0, Lcom/termux/app/ux/UxAutomationDrawer;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 107
    return-void
.end method

.method private installOpenCode()V
    .locals 4

    .line 172
    invoke-direct {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->closeDrawer()V

    .line 173
    iget-object v0, p0, Lcom/termux/app/ux/UxAutomationDrawer;->ocBadge:Landroid/widget/TextView;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 174
    iget-object v0, p0, Lcom/termux/app/ux/UxAutomationDrawer;->ocBadge:Landroid/widget/TextView;

    const-string v2, "\u5b89\u88c5\u4e2d"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 175
    iget-object v0, p0, Lcom/termux/app/ux/UxAutomationDrawer;->ocBadge:Landroid/widget/TextView;

    const/4 v2, -0x1

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 176
    iget-object v0, p0, Lcom/termux/app/ux/UxAutomationDrawer;->ocBadge:Landroid/widget/TextView;

    iget v2, p0, Lcom/termux/app/ux/UxAutomationDrawer;->accent:I

    const/high16 v3, 0x42c60000    # 99.0f

    invoke-direct {p0, v2, v3, v1}, Lcom/termux/app/ux/UxAutomationDrawer;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 178
    :cond_0
    const-string v0, "opencode"

    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->openCodeInstallScript()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/termux/app/ux/UxSessionLauncher;->start(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 179
    if-eqz v0, :cond_1

    .line 180
    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 181
    invoke-direct {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->refreshOpenCode()V

    .line 182
    return-void

    .line 185
    :cond_1
    new-instance v0, Lcom/termux/app/ux/UxAutomationDrawer$2;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/UxAutomationDrawer$2;-><init>(Lcom/termux/app/ux/UxAutomationDrawer;)V

    const-wide/16 v1, 0x4e20

    invoke-virtual {p0, v0, v1, v2}, Lcom/termux/app/ux/UxAutomationDrawer;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 190
    return-void
.end method

.method private openCodeCard()Landroid/view/View;
    .locals 12

    .line 111
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 112
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 113
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 114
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

    .line 115
    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 116
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 118
    iget v5, p0, Lcom/termux/app/ux/UxAutomationDrawer;->surface:I

    const/16 v6, 0xe6

    invoke-direct {p0, v5, v6}, Lcom/termux/app/ux/UxAutomationDrawer;->withAlpha(II)I

    move-result v5

    const/high16 v6, 0x41700000    # 15.0f

    iget v7, p0, Lcom/termux/app/ux/UxAutomationDrawer;->stroke:I

    invoke-direct {p0, v5, v6, v7}, Lcom/termux/app/ux/UxAutomationDrawer;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    .line 119
    new-instance v6, Landroid/graphics/drawable/RippleDrawable;

    iget v7, p0, Lcom/termux/app/ux/UxAutomationDrawer;->accent:I

    .line 120
    const/16 v8, 0x33

    invoke-direct {p0, v7, v8}, Lcom/termux/app/ux/UxAutomationDrawer;->withAlpha(II)I

    move-result v7

    invoke-static {v7}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v7

    const/4 v8, 0x0

    invoke-direct {v6, v7, v5, v8}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 119
    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 122
    new-instance v5, Lcom/termux/app/ux/UxOpenCodeIcon;

    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v5, v6}, Lcom/termux/app/ux/UxOpenCodeIcon;-><init>(Landroid/content/Context;)V

    .line 123
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x42180000    # 38.0f

    invoke-direct {p0, v7}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v8

    invoke-direct {p0, v7}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v7

    invoke-direct {v6, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 125
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v5, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 126
    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 127
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v6, v1, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 128
    const/high16 v9, 0x41300000    # 11.0f

    invoke-direct {p0, v9}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v9

    iput v9, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 129
    invoke-virtual {v0, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 132
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-direct {v6, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 133
    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 134
    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 135
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 137
    new-instance v2, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-direct {v2, v9}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 138
    const-string v9, "OpenCode"

    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 139
    const/high16 v9, 0x41580000    # 13.5f

    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 140
    const-string v9, "sans-serif-medium"

    invoke-static {v9, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v10

    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 141
    iget v10, p0, Lcom/termux/app/ux/UxAutomationDrawer;->textMain:I

    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 142
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v1, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v2, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 144
    new-instance v2, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-direct {v2, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/termux/app/ux/UxAutomationDrawer;->ocBadge:Landroid/widget/TextView;

    .line 145
    iget-object v2, p0, Lcom/termux/app/ux/UxAutomationDrawer;->ocBadge:Landroid/widget/TextView;

    const/high16 v8, 0x41180000    # 9.5f

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 146
    iget-object v2, p0, Lcom/termux/app/ux/UxAutomationDrawer;->ocBadge:Landroid/widget/TextView;

    invoke-static {v9, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v8

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 147
    iget-object v2, p0, Lcom/termux/app/ux/UxAutomationDrawer;->ocBadge:Landroid/widget/TextView;

    const/16 v8, 0x11

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 148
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

    .line 149
    iget-object v2, p0, Lcom/termux/app/ux/UxAutomationDrawer;->ocBadge:Landroid/widget/TextView;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v2, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 151
    new-instance v2, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v2, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/termux/app/ux/UxAutomationDrawer;->ocSubtitle:Landroid/widget/TextView;

    .line 152
    iget-object v2, p0, Lcom/termux/app/ux/UxAutomationDrawer;->ocSubtitle:Landroid/widget/TextView;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 153
    iget-object v2, p0, Lcom/termux/app/ux/UxAutomationDrawer;->ocSubtitle:Landroid/widget/TextView;

    iget v3, p0, Lcom/termux/app/ux/UxAutomationDrawer;->textDim:I

    const/16 v6, 0xcc

    invoke-direct {p0, v3, v6}, Lcom/termux/app/ux/UxAutomationDrawer;->withAlpha(II)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 154
    iget-object v2, p0, Lcom/termux/app/ux/UxAutomationDrawer;->ocSubtitle:Landroid/widget/TextView;

    const/high16 v3, 0x40400000    # 3.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v3

    invoke-virtual {v2, v1, v3, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 155
    iget-object v1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->ocSubtitle:Landroid/widget/TextView;

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 156
    iget-object v1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->ocSubtitle:Landroid/widget/TextView;

    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 157
    iget-object v1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->ocSubtitle:Landroid/widget/TextView;

    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 159
    new-instance v1, Lcom/termux/app/ux/UxAutomationDrawer$1;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxAutomationDrawer$1;-><init>(Lcom/termux/app/ux/UxAutomationDrawer;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 165
    invoke-direct {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->refreshOpenCode()V

    .line 166
    return-object v0
.end method

.method private openCodeInstalled()Z
    .locals 2

    .line 246
    :try_start_0
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/data/com.termux/files/usr/bin/opencode"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    .line 247
    :catchall_0
    move-exception v0

    .line 248
    const/4 v0, 0x0

    return v0
.end method

.method private refreshOpenCode()V
    .locals 5

    .line 234
    iget-object v0, p0, Lcom/termux/app/ux/UxAutomationDrawer;->ocBadge:Landroid/widget/TextView;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/termux/app/ux/UxAutomationDrawer;->ocSubtitle:Landroid/widget/TextView;

    if-nez v0, :cond_0

    goto :goto_4

    .line 237
    :cond_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->openCodeInstalled()Z

    move-result v0

    .line 238
    iget-object v1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->ocBadge:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    const-string v2, "\u5df2\u5b89\u88c5"

    goto :goto_0

    :cond_1
    const-string v2, "\u5b89\u88c5"

    :goto_0
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 239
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

    .line 240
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

    .line 241
    iget-object v1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->ocSubtitle:Landroid/widget/TextView;

    if-eqz v0, :cond_4

    const-string v0, "\u5df2\u5b89\u88c5\uff0c\u70b9\u51fb\u53ef\u91cd\u88c5"

    goto :goto_3

    :cond_4
    const-string v0, "\u4e00\u952e\u5b89\u88c5 AI \u7f16\u7a0b\u52a9\u624b"

    :goto_3
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 242
    return-void

    .line 235
    :cond_5
    :goto_4
    return-void
.end method

.method private resolveTheme()V
    .locals 3

    .line 316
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

    .line 318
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

    .line 319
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

    .line 320
    const-string v1, "colorPrimary"

    const v2, -0xc47d0a

    invoke-direct {p0, v1, v2}, Lcom/termux/app/ux/UxAutomationDrawer;->themeColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->accent:I

    .line 321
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

    .line 322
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

    .line 323
    return-void
.end method

.method private round(IFI)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 347
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 348
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 349
    invoke-direct {p0, p2}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 350
    if-eqz p3, :cond_0

    .line 351
    const/high16 p1, 0x3f800000    # 1.0f

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result p1

    const/4 p2, 0x1

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-virtual {v0, p1, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 353
    :cond_0
    return-object v0
.end method

.method private sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 4

    .line 263
    new-instance v0, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 264
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 265
    const/high16 p1, 0x41200000    # 10.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 266
    const-string p1, "sans-serif-medium"

    const/4 v1, 0x0

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 267
    iget p1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->textDim:I

    const/16 v1, 0xa8

    invoke-direct {p0, p1, v1}, Lcom/termux/app/ux/UxAutomationDrawer;->withAlpha(II)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 268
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

    .line 269
    return-object v0
.end method

.method private themeColor(Ljava/lang/String;I)I
    .locals 3

    .line 327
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

    .line 328
    if-nez p1, :cond_0

    .line 329
    return p2

    .line 331
    :cond_0
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 332
    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, p1, v0, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 333
    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1c

    if-lt p1, v1, :cond_1

    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1f

    if-gt p1, v1, :cond_1

    .line 335
    iget p1, v0, Landroid/util/TypedValue;->data:I

    return p1

    .line 337
    :cond_1
    iget p1, v0, Landroid/util/TypedValue;->resourceId:I

    if-eqz p1, :cond_2

    .line 338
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

    .line 342
    :cond_2
    goto :goto_0

    .line 341
    :catchall_0
    move-exception p1

    .line 343
    :goto_0
    return p2
.end method

.method private tile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;
    .locals 7

    .line 274
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 275
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 276
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 277
    iget v2, p0, Lcom/termux/app/ux/UxAutomationDrawer;->accent:I

    const/16 v3, 0x14

    invoke-direct {p0, v2, v3}, Lcom/termux/app/ux/UxAutomationDrawer;->withAlpha(II)I

    move-result v2

    const/high16 v3, 0x41600000    # 14.0f

    invoke-direct {p0, v2, v3, v1}, Lcom/termux/app/ux/UxAutomationDrawer;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 278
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

    .line 279
    invoke-virtual {v0, p4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 281
    new-instance p4, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {p4, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 282
    invoke-virtual {p4, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 283
    const/high16 p1, 0x41500000    # 13.0f

    invoke-virtual {p4, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 284
    sget-object p1, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {p4, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 285
    iget p1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->accent:I

    invoke-virtual {p4, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 286
    const/16 p1, 0x11

    invoke-virtual {p4, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 287
    iget p1, p0, Lcom/termux/app/ux/UxAutomationDrawer;->accent:I

    const/16 v3, 0x1f

    invoke-direct {p0, p1, v3}, Lcom/termux/app/ux/UxAutomationDrawer;->withAlpha(II)I

    move-result p1

    invoke-direct {p0, p1, v2, v1}, Lcom/termux/app/ux/UxAutomationDrawer;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {p4, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 288
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x41f00000    # 30.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v4

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v3

    invoke-direct {p1, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p4, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 290
    new-instance p1, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object p4

    invoke-direct {p1, p4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 291
    const/4 p4, 0x1

    invoke-virtual {p1, p4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 292
    new-instance p4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {p4, v1, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 293
    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result v2

    iput v2, p4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 294
    invoke-virtual {v0, p1, p4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 296
    new-instance p4, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {p4, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 297
    invoke-virtual {p4, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 298
    const/high16 p2, 0x41580000    # 13.5f

    invoke-virtual {p4, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 299
    const-string p2, "sans-serif-medium"

    invoke-static {p2, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p2

    invoke-virtual {p4, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 300
    iget p2, p0, Lcom/termux/app/ux/UxAutomationDrawer;->textMain:I

    invoke-virtual {p4, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 301
    invoke-virtual {p1, p4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 303
    new-instance p2, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->getContext()Landroid/content/Context;

    move-result-object p4

    invoke-direct {p2, p4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 304
    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 305
    const/high16 p3, 0x41280000    # 10.5f

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 306
    iget p3, p0, Lcom/termux/app/ux/UxAutomationDrawer;->textDim:I

    const/16 p4, 0xcc

    invoke-direct {p0, p3, p4}, Lcom/termux/app/ux/UxAutomationDrawer;->withAlpha(II)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 307
    const/high16 p3, 0x40000000    # 2.0f

    invoke-direct {p0, p3}, Lcom/termux/app/ux/UxAutomationDrawer;->dp(F)I

    move-result p3

    invoke-virtual {p2, v1, p3, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 308
    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 310
    return-object v0
.end method

.method private withAlpha(II)I
    .locals 1

    .line 357
    const v0, 0xffffff

    and-int/2addr p1, v0

    shl-int/lit8 p2, p2, 0x18

    or-int/2addr p1, p2

    return p1
.end method


# virtual methods
.method protected onWindowVisibilityChanged(I)V
    .locals 0

    .line 254
    invoke-super {p0, p1}, Landroid/widget/ScrollView;->onWindowVisibilityChanged(I)V

    .line 255
    if-nez p1, :cond_0

    .line 256
    invoke-direct {p0}, Lcom/termux/app/ux/UxAutomationDrawer;->refreshOpenCode()V

    .line 258
    :cond_0
    return-void
.end method

.method openCodeInstallScript()Ljava/lang/String;
    .locals 4

    .line 197
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 198
    const-string v1, "set -o pipefail\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 199
    const-string v1, "export LANG=zh_CN.UTF-8\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 200
    const-string v1, "export DEBIAN_FRONTEND=noninteractive\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 201
    const-string v1, "cd ~\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 202
    const-string v1, "echo\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 203
    const-string v2, "echo \'[OpenCode] \u5f00\u59cb\u5b89\u88c5\uff0c\u9996\u6b21\u4f1a\u5148\u914d\u7f6e hope2333 \u8f6f\u4ef6\u6e90\u2026\'\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 204
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 205
    const-string v2, "curl -fsSL https://hope2333.github.io/repo/install.sh | sh -s -- --install opencode"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0xa

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 206
    const-string v2, "rc=$?\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 207
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 208
    const-string v2, "if [ $rc -eq 0 ]; then echo \'[OpenCode] \u5b89\u88c5\u5b8c\u6210\uff0c\u8f93\u5165 opencode \u542f\u52a8\';"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 209
    const-string v2, " else echo \"[OpenCode] \u5b89\u88c5\u5931\u8d25\uff08\u9000\u51fa\u7801 $rc\uff09\"; fi\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 210
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 211
    const-string v1, "echo \'\u6309\u56de\u8f66\u5173\u95ed\u6b64\u6807\u7b7e \u2026\'\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 212
    const-string v1, "read -r _\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 213
    const-string v1, "exit $rc\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 214
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
