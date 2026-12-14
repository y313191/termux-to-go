.class public Lcom/termux/app/ux/UxToolPage;
.super Lcom/termux/app/ux/UxBasePage;
.source "UxToolPage.java"


# instance fields
.field private accent:I

.field private adSkip:Lcom/termux/app/ux/UxAdSkipPanel;

.field private cardBg:I

.field private clicker:Lcom/termux/app/ux/UxAutoClickerPanel;

.field private detailHost:Landroid/widget/FrameLayout;

.field private listContent:Landroid/widget/LinearLayout;

.field private listScroll:Landroid/widget/ScrollView;

.field private pageBg:I

.field private rootView:Lcom/termux/app/ux/UxTouchGuard;

.field private stroke:I

.field private textDim:I

.field private textMain:I


# direct methods
.method public constructor <init>(Lcom/termux/app/ux/UxShellActivity;)V
    .locals 0

    .line 43
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBasePage;-><init>(Lcom/termux/app/ux/UxShellActivity;)V

    .line 44
    return-void
.end method

.method static synthetic access$000(Lcom/termux/app/ux/UxToolPage;)V
    .locals 0

    .line 21
    invoke-direct {p0}, Lcom/termux/app/ux/UxToolPage;->openClicker()V

    return-void
.end method

.method static synthetic access$100(Lcom/termux/app/ux/UxToolPage;)V
    .locals 0

    .line 21
    invoke-direct {p0}, Lcom/termux/app/ux/UxToolPage;->openAdSkip()V

    return-void
.end method

.method static synthetic access$200(Lcom/termux/app/ux/UxToolPage;)V
    .locals 0

    .line 21
    invoke-direct {p0}, Lcom/termux/app/ux/UxToolPage;->closeDetail()V

    return-void
.end method

.method private buildList()V
    .locals 9

    .line 96
    new-instance v0, Landroid/widget/ScrollView;

    iget-object v1, p0, Lcom/termux/app/ux/UxToolPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxToolPage;->listScroll:Landroid/widget/ScrollView;

    .line 97
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->listScroll:Landroid/widget/ScrollView;

    iget v1, p0, Lcom/termux/app/ux/UxToolPage;->pageBg:I

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 98
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->listScroll:Landroid/widget/ScrollView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 99
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->listScroll:Landroid/widget/ScrollView;

    const-string v2, "ux_tools_list"

    invoke-virtual {v0, v2}, Landroid/widget/ScrollView;->setTag(Ljava/lang/Object;)V

    .line 101
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/termux/app/ux/UxToolPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxToolPage;->listContent:Landroid/widget/LinearLayout;

    .line 102
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->listContent:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 103
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->listContent:Landroid/widget/LinearLayout;

    const/high16 v2, 0x41a00000    # 20.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxToolPage;->dp(F)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxToolPage;->dp(F)I

    move-result v2

    const/high16 v4, 0x41f00000    # 30.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxToolPage;->dp(F)I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {v0, v3, v5, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 104
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->listScroll:Landroid/widget/ScrollView;

    iget-object v2, p0, Lcom/termux/app/ux/UxToolPage;->listContent:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/view/ViewGroup$LayoutParams;

    const/4 v4, -0x1

    const/4 v6, -0x2

    invoke-direct {v3, v4, v6}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 106
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/termux/app/ux/UxToolPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 107
    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 108
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 109
    const/4 v2, 0x0

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxToolPage;->dp(F)I

    move-result v2

    const/high16 v3, 0x41900000    # 18.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxToolPage;->dp(F)I

    move-result v3

    const/high16 v4, 0x40800000    # 4.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxToolPage;->dp(F)I

    move-result v7

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxToolPage;->dp(F)I

    move-result v4

    invoke-virtual {v0, v2, v3, v7, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 112
    new-instance v2, Landroid/widget/ImageView;

    iget-object v3, p0, Lcom/termux/app/ux/UxToolPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v3}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 113
    iget-object v3, p0, Lcom/termux/app/ux/UxToolPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v3}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    iget-object v4, p0, Lcom/termux/app/ux/UxToolPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    .line 114
    invoke-virtual {v4}, Lcom/termux/app/ux/UxShellActivity;->getPackageName()Ljava/lang/String;

    move-result-object v4

    .line 113
    const-string v7, "ux_ic_back"

    const-string v8, "drawable"

    invoke-virtual {v3, v7, v8, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    .line 115
    if-eqz v3, :cond_0

    .line 116
    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 118
    :cond_0
    iget v3, p0, Lcom/termux/app/ux/UxToolPage;->textMain:I

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 119
    const/high16 v3, 0x41000000    # 8.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxToolPage;->dp(F)I

    move-result v4

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxToolPage;->dp(F)I

    move-result v7

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxToolPage;->dp(F)I

    move-result v8

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxToolPage;->dp(F)I

    move-result v3

    invoke-virtual {v2, v4, v7, v8, v3}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 120
    iget-object v3, p0, Lcom/termux/app/ux/UxToolPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v3, v5}, Lcom/termux/app/ux/UxTokens;->pill(Landroid/content/Context;Z)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 121
    invoke-virtual {v2, v1}, Landroid/widget/ImageView;->setClickable(Z)V

    .line 122
    const-string v3, "\u8fd4\u56de"

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 123
    new-instance v3, Lcom/termux/app/ux/UxToolPage$1;

    invoke-direct {v3, p0}, Lcom/termux/app/ux/UxToolPage$1;-><init>(Lcom/termux/app/ux/UxToolPage;)V

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 129
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42200000    # 40.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxToolPage;->dp(F)I

    move-result v7

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxToolPage;->dp(F)I

    move-result v4

    invoke-direct {v3, v7, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 130
    const/high16 v4, 0x41200000    # 10.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxToolPage;->dp(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 131
    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 133
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/termux/app/ux/UxToolPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 134
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 135
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v1, v5, v6, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 137
    new-instance v1, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/termux/app/ux/UxToolPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 138
    const-string v3, "\u5de5\u5177"

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 139
    const/high16 v3, 0x41d00000    # 26.0f

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 140
    invoke-static {}, Lcom/termux/app/ux/UxTokens;->titleFace()Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 141
    const v3, -0x43dc28f6    # -0.01f

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 142
    iget v3, p0, Lcom/termux/app/ux/UxToolPage;->textMain:I

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 143
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 145
    new-instance v1, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/termux/app/ux/UxToolPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 146
    const-string v3, "\u81ea\u52a8\u5316\u4e0e\u5c0f\u5de5\u5177"

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 147
    const/high16 v3, 0x41400000    # 12.0f

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 148
    sget v3, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 149
    const/high16 v3, 0x40a00000    # 5.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxToolPage;->dp(F)I

    move-result v3

    invoke-virtual {v1, v5, v3, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 150
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 151
    iget-object v1, p0, Lcom/termux/app/ux/UxToolPage;->listContent:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 153
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->listContent:Landroid/widget/LinearLayout;

    const-string v1, "\u81ea\u52a8\u5316"

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxToolPage;->sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 154
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->listContent:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/termux/app/ux/UxToolPage$2;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxToolPage$2;-><init>(Lcom/termux/app/ux/UxToolPage;)V

    const-string v2, "\u81ea\u52a8\u70b9\u51fb\u5668"

    const-string v3, "\u5f55\u5236\u5c4f\u5e55\u70b9\u51fb\uff0c\u6309\u539f\u8282\u594f\u5faa\u73af\u6267\u884c \u00b7 \u514d root"

    const-string v4, "ux_tool_clicker"

    invoke-direct {p0, v2, v3, v4, v1}, Lcom/termux/app/ux/UxToolPage;->toolCard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 161
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->listContent:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/termux/app/ux/UxToolPage$3;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxToolPage$3;-><init>(Lcom/termux/app/ux/UxToolPage;)V

    const-string v2, "\u8df3\u5f00\u5c4f\u5e7f\u544a"

    const-string v3, "\u6253\u5f00\u5e94\u7528\u65f6\u81ea\u52a8\u8df3\u8fc7\u5f00\u5c4f\u5e7f\u544a \u00b7 \u514d root"

    const-string v4, "ux_tool_adskip"

    invoke-direct {p0, v2, v3, v4, v1}, Lcom/termux/app/ux/UxToolPage;->toolCard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 168
    return-void
.end method

.method private closeDetail()V
    .locals 2

    .line 258
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->detailHost:Landroid/widget/FrameLayout;

    if-nez v0, :cond_0

    .line 259
    return-void

    .line 261
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->clicker:Lcom/termux/app/ux/UxAutoClickerPanel;

    if-eqz v0, :cond_1

    .line 262
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->clicker:Lcom/termux/app/ux/UxAutoClickerPanel;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxAutoClickerPanel;->onHide()V

    .line 264
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->adSkip:Lcom/termux/app/ux/UxAdSkipPanel;

    if-eqz v0, :cond_2

    .line 265
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->adSkip:Lcom/termux/app/ux/UxAdSkipPanel;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxAdSkipPanel;->onHide()V

    .line 269
    :cond_2
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->clicker:Lcom/termux/app/ux/UxAutoClickerPanel;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->clicker:Lcom/termux/app/ux/UxAutoClickerPanel;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxAutoClickerPanel;->getView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    iget-object v1, p0, Lcom/termux/app/ux/UxToolPage;->detailHost:Landroid/widget/FrameLayout;

    if-ne v0, v1, :cond_3

    .line 270
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->detailHost:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxToolPage;->clicker:Lcom/termux/app/ux/UxAutoClickerPanel;

    invoke-virtual {v1}, Lcom/termux/app/ux/UxAutoClickerPanel;->getView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 272
    :cond_3
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->adSkip:Lcom/termux/app/ux/UxAdSkipPanel;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->adSkip:Lcom/termux/app/ux/UxAdSkipPanel;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxAdSkipPanel;->getView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    iget-object v1, p0, Lcom/termux/app/ux/UxToolPage;->detailHost:Landroid/widget/FrameLayout;

    if-ne v0, v1, :cond_4

    .line 273
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->detailHost:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxToolPage;->adSkip:Lcom/termux/app/ux/UxAdSkipPanel;

    invoke-virtual {v1}, Lcom/termux/app/ux/UxAdSkipPanel;->getView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 275
    :cond_4
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->rootView:Lcom/termux/app/ux/UxTouchGuard;

    iget-object v1, p0, Lcom/termux/app/ux/UxToolPage;->detailHost:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxTouchGuard;->removeView(Landroid/view/View;)V

    .line 276
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/termux/app/ux/UxToolPage;->detailHost:Landroid/widget/FrameLayout;

    .line 277
    return-void
.end method

.method private dp(F)I
    .locals 1

    .line 335
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->activity:Lcom/termux/app/ux/UxShellActivity;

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

.method private openAdSkip()V
    .locals 4

    .line 238
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->adSkip:Lcom/termux/app/ux/UxAdSkipPanel;

    if-nez v0, :cond_0

    .line 239
    new-instance v0, Lcom/termux/app/ux/UxAdSkipPanel;

    iget-object v1, p0, Lcom/termux/app/ux/UxToolPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    new-instance v2, Lcom/termux/app/ux/UxToolPage$5;

    invoke-direct {v2, p0}, Lcom/termux/app/ux/UxToolPage$5;-><init>(Lcom/termux/app/ux/UxToolPage;)V

    invoke-direct {v0, v1, v2}, Lcom/termux/app/ux/UxAdSkipPanel;-><init>(Lcom/termux/app/ux/UxShellActivity;Ljava/lang/Runnable;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxToolPage;->adSkip:Lcom/termux/app/ux/UxAdSkipPanel;

    .line 246
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->detailHost:Landroid/widget/FrameLayout;

    const/4 v1, -0x1

    if-nez v0, :cond_1

    .line 247
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/termux/app/ux/UxToolPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxToolPage;->detailHost:Landroid/widget/FrameLayout;

    .line 248
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->detailHost:Landroid/widget/FrameLayout;

    iget v2, p0, Lcom/termux/app/ux/UxToolPage;->pageBg:I

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 249
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->rootView:Lcom/termux/app/ux/UxTouchGuard;

    iget-object v2, p0, Lcom/termux/app/ux/UxToolPage;->detailHost:Landroid/widget/FrameLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Lcom/termux/app/ux/UxTouchGuard;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 251
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->detailHost:Landroid/widget/FrameLayout;

    const-string v2, "ux_adskip_host"

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setTag(Ljava/lang/Object;)V

    .line 252
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->detailHost:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 253
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->detailHost:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/termux/app/ux/UxToolPage;->adSkip:Lcom/termux/app/ux/UxAdSkipPanel;

    invoke-virtual {v2}, Lcom/termux/app/ux/UxAdSkipPanel;->getView()Landroid/view/View;

    move-result-object v2

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 254
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->adSkip:Lcom/termux/app/ux/UxAdSkipPanel;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxAdSkipPanel;->onShow()V

    .line 255
    return-void
.end method

.method private openClicker()V
    .locals 4

    .line 218
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->detailHost:Landroid/widget/FrameLayout;

    const/4 v1, -0x1

    if-nez v0, :cond_1

    .line 219
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->clicker:Lcom/termux/app/ux/UxAutoClickerPanel;

    if-nez v0, :cond_0

    .line 220
    new-instance v0, Lcom/termux/app/ux/UxAutoClickerPanel;

    iget-object v2, p0, Lcom/termux/app/ux/UxToolPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    new-instance v3, Lcom/termux/app/ux/UxToolPage$4;

    invoke-direct {v3, p0}, Lcom/termux/app/ux/UxToolPage$4;-><init>(Lcom/termux/app/ux/UxToolPage;)V

    invoke-direct {v0, v2, v3}, Lcom/termux/app/ux/UxAutoClickerPanel;-><init>(Lcom/termux/app/ux/UxShellActivity;Ljava/lang/Runnable;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxToolPage;->clicker:Lcom/termux/app/ux/UxAutoClickerPanel;

    .line 227
    :cond_0
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/termux/app/ux/UxToolPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxToolPage;->detailHost:Landroid/widget/FrameLayout;

    .line 228
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->detailHost:Landroid/widget/FrameLayout;

    iget v2, p0, Lcom/termux/app/ux/UxToolPage;->pageBg:I

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 229
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->rootView:Lcom/termux/app/ux/UxTouchGuard;

    iget-object v2, p0, Lcom/termux/app/ux/UxToolPage;->detailHost:Landroid/widget/FrameLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Lcom/termux/app/ux/UxTouchGuard;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 231
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->detailHost:Landroid/widget/FrameLayout;

    const-string v2, "ux_clicker_host"

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setTag(Ljava/lang/Object;)V

    .line 232
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->detailHost:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 233
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->detailHost:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/termux/app/ux/UxToolPage;->clicker:Lcom/termux/app/ux/UxAutoClickerPanel;

    invoke-virtual {v2}, Lcom/termux/app/ux/UxAutoClickerPanel;->getView()Landroid/view/View;

    move-result-object v2

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 234
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->clicker:Lcom/termux/app/ux/UxAutoClickerPanel;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxAutoClickerPanel;->onShow()V

    .line 235
    return-void
.end method

.method private resolveTheme()V
    .locals 2

    .line 282
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->uiMode:I

    .line 284
    const-string v0, "uxBg"

    sget v1, Lcom/termux/app/ux/UxTokens;->BG:I

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxToolPage;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxToolPage;->pageBg:I

    .line 285
    const-string v0, "uxSurface"

    sget v1, Lcom/termux/app/ux/UxTokens;->SURFACE:I

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxToolPage;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxToolPage;->cardBg:I

    .line 286
    const-string v0, "uxDivider"

    sget v1, Lcom/termux/app/ux/UxTokens;->BORDER:I

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxToolPage;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxToolPage;->stroke:I

    .line 287
    const-string v0, "uxText"

    sget v1, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxToolPage;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxToolPage;->textMain:I

    .line 288
    const-string v0, "uxTextSecondary"

    sget v1, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxToolPage;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxToolPage;->textDim:I

    .line 289
    const-string v0, "colorPrimary"

    sget v1, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxToolPage;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxToolPage;->accent:I

    .line 290
    return-void
.end method

.method private round(III)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 325
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 326
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 327
    int-to-float p1, p2

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxToolPage;->dp(F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 328
    if-eqz p3, :cond_0

    .line 329
    const/high16 p1, 0x3f800000    # 1.0f

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxToolPage;->dp(F)I

    move-result p1

    const/4 p2, 0x1

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-virtual {v0, p1, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 331
    :cond_0
    return-object v0
.end method

.method private sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 4

    .line 314
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxToolPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 315
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 316
    const/high16 p1, 0x41400000    # 12.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 317
    sget p1, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 318
    invoke-static {}, Lcom/termux/app/ux/UxTokens;->titleFace()Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 319
    const p1, 0x3d75c28f    # 0.06f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 320
    const/high16 p1, 0x40800000    # 4.0f

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxToolPage;->dp(F)I

    move-result v1

    const/high16 v2, 0x41b00000    # 22.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxToolPage;->dp(F)I

    move-result v2

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxToolPage;->dp(F)I

    move-result p1

    const/high16 v3, 0x41000000    # 8.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxToolPage;->dp(F)I

    move-result v3

    invoke-virtual {v0, v1, v2, p1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 321
    return-object v0
.end method

.method private themeColor(Ljava/lang/String;I)I
    .locals 3

    .line 294
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "attr"

    iget-object v2, p0, Lcom/termux/app/ux/UxToolPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v2}, Lcom/termux/app/ux/UxShellActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 295
    if-nez p1, :cond_0

    .line 296
    return p2

    .line 298
    :cond_0
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 299
    iget-object v1, p0, Lcom/termux/app/ux/UxToolPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v1}, Lcom/termux/app/ux/UxShellActivity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, p1, v0, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 300
    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1c

    if-lt p1, v1, :cond_1

    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1f

    if-gt p1, v1, :cond_1

    .line 302
    iget p1, v0, Landroid/util/TypedValue;->data:I

    return p1

    .line 304
    :cond_1
    iget p1, v0, Landroid/util/TypedValue;->resourceId:I

    if-eqz p1, :cond_2

    .line 305
    iget-object p1, p0, Lcom/termux/app/ux/UxToolPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {p1}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    iget v0, v0, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    .line 309
    :cond_2
    goto :goto_0

    .line 308
    :catchall_0
    move-exception p1

    .line 310
    :goto_0
    return p2
.end method

.method private toolCard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;
    .locals 8

    .line 171
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxToolPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 172
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 173
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 174
    iget-object v2, p0, Lcom/termux/app/ux/UxToolPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v2}, Lcom/termux/app/ux/UxTokens;->cardBg(Landroid/content/Context;)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 175
    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxToolPage;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 176
    const/high16 v3, 0x41800000    # 16.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxToolPage;->dp(F)I

    move-result v4

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxToolPage;->dp(F)I

    move-result v5

    const/high16 v6, 0x41600000    # 14.0f

    invoke-direct {p0, v6}, Lcom/termux/app/ux/UxToolPage;->dp(F)I

    move-result v6

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxToolPage;->dp(F)I

    move-result v7

    invoke-virtual {v0, v4, v5, v6, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 177
    invoke-virtual {v0, p3}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 178
    const/4 p3, 0x1

    invoke-virtual {v0, p3}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 179
    invoke-virtual {v0, p4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 180
    new-instance p4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {p4, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 181
    const/high16 v4, 0x41000000    # 8.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxToolPage;->dp(F)I

    move-result v6

    iput v6, p4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 182
    invoke-virtual {v0, p4}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 184
    new-instance p4, Landroid/widget/LinearLayout;

    iget-object v6, p0, Lcom/termux/app/ux/UxToolPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {p4, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 185
    invoke-virtual {p4, p3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 186
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p3, v1, v5, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p4, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 188
    new-instance p3, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/termux/app/ux/UxToolPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {p3, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 189
    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 190
    const/high16 p1, 0x41880000    # 17.0f

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 191
    invoke-static {}, Lcom/termux/app/ux/UxTokens;->titleFace()Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 192
    iget p1, p0, Lcom/termux/app/ux/UxToolPage;->textMain:I

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 193
    invoke-virtual {p4, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 195
    new-instance p1, Landroid/widget/TextView;

    iget-object p3, p0, Lcom/termux/app/ux/UxToolPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {p1, p3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 196
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 197
    const/high16 p2, 0x41400000    # 12.0f

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 198
    sget p2, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 199
    const/high16 p2, 0x40800000    # 4.0f

    invoke-direct {p0, p2}, Lcom/termux/app/ux/UxToolPage;->dp(F)I

    move-result p2

    invoke-virtual {p1, v1, p2, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 200
    invoke-virtual {p4, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 202
    new-instance p1, Landroid/widget/ImageView;

    iget-object p2, p0, Lcom/termux/app/ux/UxToolPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {p1, p2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 203
    iget-object p2, p0, Lcom/termux/app/ux/UxToolPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {p2}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    iget-object p3, p0, Lcom/termux/app/ux/UxToolPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    .line 204
    invoke-virtual {p3}, Lcom/termux/app/ux/UxShellActivity;->getPackageName()Ljava/lang/String;

    move-result-object p3

    .line 203
    const-string p4, "ux_ic_forward"

    const-string v1, "drawable"

    invoke-virtual {p2, p4, v1, p3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    .line 205
    if-eqz p2, :cond_0

    .line 206
    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 208
    :cond_0
    iget p2, p0, Lcom/termux/app/ux/UxToolPage;->textDim:I

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 209
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxToolPage;->dp(F)I

    move-result p3

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxToolPage;->dp(F)I

    move-result p4

    invoke-direct {p2, p3, p4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 210
    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxToolPage;->dp(F)I

    move-result p3

    iput p3, p2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 211
    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 212
    return-object v0
.end method


# virtual methods
.method public onBackPressed()Z
    .locals 3

    .line 84
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->detailHost:Landroid/widget/FrameLayout;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 85
    invoke-direct {p0}, Lcom/termux/app/ux/UxToolPage;->closeDetail()V

    .line 86
    return v1

    .line 89
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const/4 v2, 0x7

    invoke-virtual {v0, v2}, Lcom/termux/app/ux/UxShellActivity;->switchTo(I)V

    .line 90
    return v1
.end method

.method public onCreate(Landroid/content/Context;Landroid/view/ViewGroup;)V
    .locals 2

    .line 48
    invoke-direct {p0}, Lcom/termux/app/ux/UxToolPage;->resolveTheme()V

    .line 50
    new-instance v0, Lcom/termux/app/ux/UxTouchGuard;

    invoke-direct {v0, p1}, Lcom/termux/app/ux/UxTouchGuard;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxToolPage;->rootView:Lcom/termux/app/ux/UxTouchGuard;

    .line 51
    iget-object p1, p0, Lcom/termux/app/ux/UxToolPage;->rootView:Lcom/termux/app/ux/UxTouchGuard;

    const-string v0, "ux_tool_page"

    invoke-virtual {p1, v0}, Lcom/termux/app/ux/UxTouchGuard;->setTag(Ljava/lang/Object;)V

    .line 52
    iget-object p1, p0, Lcom/termux/app/ux/UxToolPage;->rootView:Lcom/termux/app/ux/UxTouchGuard;

    iget v0, p0, Lcom/termux/app/ux/UxToolPage;->pageBg:I

    invoke-virtual {p1, v0}, Lcom/termux/app/ux/UxTouchGuard;->setBackgroundColor(I)V

    .line 53
    iget-object p1, p0, Lcom/termux/app/ux/UxToolPage;->rootView:Lcom/termux/app/ux/UxTouchGuard;

    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p2, p1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 55
    iget-object p1, p0, Lcom/termux/app/ux/UxToolPage;->rootView:Lcom/termux/app/ux/UxTouchGuard;

    iput-object p1, p0, Lcom/termux/app/ux/UxToolPage;->root:Landroid/view/View;

    .line 57
    invoke-direct {p0}, Lcom/termux/app/ux/UxToolPage;->buildList()V

    .line 58
    iget-object p1, p0, Lcom/termux/app/ux/UxToolPage;->rootView:Lcom/termux/app/ux/UxTouchGuard;

    iget-object p2, p0, Lcom/termux/app/ux/UxToolPage;->listScroll:Landroid/widget/ScrollView;

    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, p2, v0}, Lcom/termux/app/ux/UxTouchGuard;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 59
    return-void
.end method

.method public onHide()V
    .locals 1

    .line 74
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->clicker:Lcom/termux/app/ux/UxAutoClickerPanel;

    if-eqz v0, :cond_0

    .line 75
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->clicker:Lcom/termux/app/ux/UxAutoClickerPanel;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxAutoClickerPanel;->onHide()V

    .line 77
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->adSkip:Lcom/termux/app/ux/UxAdSkipPanel;

    if-eqz v0, :cond_1

    .line 78
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->adSkip:Lcom/termux/app/ux/UxAdSkipPanel;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxAdSkipPanel;->onHide()V

    .line 80
    :cond_1
    return-void
.end method

.method public onShow()V
    .locals 2

    .line 63
    invoke-direct {p0}, Lcom/termux/app/ux/UxToolPage;->resolveTheme()V

    .line 64
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->detailHost:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->clicker:Lcom/termux/app/ux/UxAutoClickerPanel;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->clicker:Lcom/termux/app/ux/UxAutoClickerPanel;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxAutoClickerPanel;->getView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    iget-object v1, p0, Lcom/termux/app/ux/UxToolPage;->detailHost:Landroid/widget/FrameLayout;

    if-ne v0, v1, :cond_0

    .line 65
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->clicker:Lcom/termux/app/ux/UxAutoClickerPanel;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxAutoClickerPanel;->onShow()V

    .line 67
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->detailHost:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->adSkip:Lcom/termux/app/ux/UxAdSkipPanel;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->adSkip:Lcom/termux/app/ux/UxAdSkipPanel;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxAdSkipPanel;->getView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    iget-object v1, p0, Lcom/termux/app/ux/UxToolPage;->detailHost:Landroid/widget/FrameLayout;

    if-ne v0, v1, :cond_1

    .line 68
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->adSkip:Lcom/termux/app/ux/UxAdSkipPanel;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxAdSkipPanel;->onShow()V

    .line 70
    :cond_1
    return-void
.end method
