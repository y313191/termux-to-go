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

.field private signin:Lcom/termux/app/ux/UxSigninPanel;

.field private stroke:I

.field private textDim:I

.field private textMain:I


# direct methods
.method public constructor <init>(Lcom/termux/app/ux/UxShellActivity;)V
    .locals 0

    .line 44
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBasePage;-><init>(Lcom/termux/app/ux/UxShellActivity;)V

    .line 45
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
    invoke-direct {p0}, Lcom/termux/app/ux/UxToolPage;->openSignin()V

    return-void
.end method

.method static synthetic access$300(Lcom/termux/app/ux/UxToolPage;)V
    .locals 0

    .line 21
    invoke-direct {p0}, Lcom/termux/app/ux/UxToolPage;->closeDetail()V

    return-void
.end method

.method private buildList()V
    .locals 8

    .line 101
    new-instance v0, Landroid/widget/ScrollView;

    iget-object v1, p0, Lcom/termux/app/ux/UxToolPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxToolPage;->listScroll:Landroid/widget/ScrollView;

    .line 102
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->listScroll:Landroid/widget/ScrollView;

    iget v1, p0, Lcom/termux/app/ux/UxToolPage;->pageBg:I

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 103
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->listScroll:Landroid/widget/ScrollView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 104
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->listScroll:Landroid/widget/ScrollView;

    const-string v2, "ux_tools_list"

    invoke-virtual {v0, v2}, Landroid/widget/ScrollView;->setTag(Ljava/lang/Object;)V

    .line 106
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/termux/app/ux/UxToolPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxToolPage;->listContent:Landroid/widget/LinearLayout;

    .line 107
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->listContent:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 108
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->listContent:Landroid/widget/LinearLayout;

    const/high16 v2, 0x41800000    # 16.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxToolPage;->dp(F)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxToolPage;->dp(F)I

    move-result v2

    const/high16 v4, 0x41f00000    # 30.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxToolPage;->dp(F)I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {v0, v3, v5, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 109
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->listScroll:Landroid/widget/ScrollView;

    iget-object v2, p0, Lcom/termux/app/ux/UxToolPage;->listContent:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/view/ViewGroup$LayoutParams;

    const/4 v4, -0x1

    const/4 v6, -0x2

    invoke-direct {v3, v4, v6}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 111
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/termux/app/ux/UxToolPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 112
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 113
    const/high16 v2, 0x40800000    # 4.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxToolPage;->dp(F)I

    move-result v3

    const/high16 v4, 0x41b00000    # 22.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxToolPage;->dp(F)I

    move-result v4

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxToolPage;->dp(F)I

    move-result v6

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxToolPage;->dp(F)I

    move-result v7

    invoke-virtual {v0, v3, v4, v6, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 115
    new-instance v3, Landroid/widget/TextView;

    iget-object v4, p0, Lcom/termux/app/ux/UxToolPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v3, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 116
    const-string v4, "\u5de5\u5177"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 117
    const/high16 v4, 0x41c00000    # 24.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 118
    const-string v4, "sans-serif"

    invoke-static {v4, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 119
    iget v1, p0, Lcom/termux/app/ux/UxToolPage;->textMain:I

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 120
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 122
    new-instance v1, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/termux/app/ux/UxToolPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 123
    const-string v3, "\u81ea\u52a8\u5316\u4e0e\u5c0f\u5de5\u5177"

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 124
    const/high16 v3, 0x41480000    # 12.5f

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 125
    iget v3, p0, Lcom/termux/app/ux/UxToolPage;->textDim:I

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 126
    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxToolPage;->dp(F)I

    move-result v2

    invoke-virtual {v1, v5, v2, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 127
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 128
    iget-object v1, p0, Lcom/termux/app/ux/UxToolPage;->listContent:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 130
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->listContent:Landroid/widget/LinearLayout;

    const-string v1, "\u81ea\u52a8\u5316"

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxToolPage;->sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 131
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->listContent:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/termux/app/ux/UxToolPage$1;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxToolPage$1;-><init>(Lcom/termux/app/ux/UxToolPage;)V

    const-string v2, "\u81ea\u52a8\u70b9\u51fb\u5668"

    const-string v3, "\u5f55\u5236\u5c4f\u5e55\u70b9\u51fb\uff0c\u6309\u539f\u8282\u594f\u5faa\u73af\u6267\u884c \u00b7 \u514d root"

    const-string v4, "ux_tool_clicker"

    invoke-direct {p0, v2, v3, v4, v1}, Lcom/termux/app/ux/UxToolPage;->toolCard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 138
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->listContent:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/termux/app/ux/UxToolPage$2;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxToolPage$2;-><init>(Lcom/termux/app/ux/UxToolPage;)V

    const-string v2, "\u8df3\u5f00\u5c4f\u5e7f\u544a"

    const-string v3, "\u6253\u5f00\u5e94\u7528\u65f6\u81ea\u52a8\u8df3\u8fc7\u5f00\u5c4f\u5e7f\u544a \u00b7 \u514d root"

    const-string v4, "ux_tool_adskip"

    invoke-direct {p0, v2, v3, v4, v1}, Lcom/termux/app/ux/UxToolPage;->toolCard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 145
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->listContent:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/termux/app/ux/UxToolPage$3;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxToolPage$3;-><init>(Lcom/termux/app/ux/UxToolPage;)V

    const-string v2, "\u81ea\u52a8\u7b7e\u5230"

    const-string v3, "\u5b9a\u65f6\u8dd1\u811a\u672c\u7b7e\u5230 \u00b7 \u7ed3\u679c\u548c\u65e5\u5fd7\u90fd\u5728\u672c\u673a"

    const-string v4, "ux_tool_signin"

    invoke-direct {p0, v2, v3, v4, v1}, Lcom/termux/app/ux/UxToolPage;->toolCard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 153
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->listContent:Landroid/widget/LinearLayout;

    const-string v1, "\u5c4f\u5e55"

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxToolPage;->sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 154
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->listContent:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lcom/termux/app/ux/UxToolPage;->screenInfoCard()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 155
    return-void
.end method

.method private closeDetail()V
    .locals 2

    .line 302
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->detailHost:Landroid/widget/FrameLayout;

    if-nez v0, :cond_0

    .line 303
    return-void

    .line 305
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->clicker:Lcom/termux/app/ux/UxAutoClickerPanel;

    if-eqz v0, :cond_1

    .line 306
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->clicker:Lcom/termux/app/ux/UxAutoClickerPanel;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxAutoClickerPanel;->onHide()V

    .line 308
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->adSkip:Lcom/termux/app/ux/UxAdSkipPanel;

    if-eqz v0, :cond_2

    .line 309
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->adSkip:Lcom/termux/app/ux/UxAdSkipPanel;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxAdSkipPanel;->onHide()V

    .line 311
    :cond_2
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->signin:Lcom/termux/app/ux/UxSigninPanel;

    if-eqz v0, :cond_3

    .line 312
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->signin:Lcom/termux/app/ux/UxSigninPanel;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxSigninPanel;->onHide()V

    .line 316
    :cond_3
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->clicker:Lcom/termux/app/ux/UxAutoClickerPanel;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->clicker:Lcom/termux/app/ux/UxAutoClickerPanel;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxAutoClickerPanel;->getView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    iget-object v1, p0, Lcom/termux/app/ux/UxToolPage;->detailHost:Landroid/widget/FrameLayout;

    if-ne v0, v1, :cond_4

    .line 317
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->detailHost:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxToolPage;->clicker:Lcom/termux/app/ux/UxAutoClickerPanel;

    invoke-virtual {v1}, Lcom/termux/app/ux/UxAutoClickerPanel;->getView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 319
    :cond_4
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->adSkip:Lcom/termux/app/ux/UxAdSkipPanel;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->adSkip:Lcom/termux/app/ux/UxAdSkipPanel;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxAdSkipPanel;->getView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    iget-object v1, p0, Lcom/termux/app/ux/UxToolPage;->detailHost:Landroid/widget/FrameLayout;

    if-ne v0, v1, :cond_5

    .line 320
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->detailHost:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxToolPage;->adSkip:Lcom/termux/app/ux/UxAdSkipPanel;

    invoke-virtual {v1}, Lcom/termux/app/ux/UxAdSkipPanel;->getView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 322
    :cond_5
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->signin:Lcom/termux/app/ux/UxSigninPanel;

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->signin:Lcom/termux/app/ux/UxSigninPanel;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxSigninPanel;->getView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    iget-object v1, p0, Lcom/termux/app/ux/UxToolPage;->detailHost:Landroid/widget/FrameLayout;

    if-ne v0, v1, :cond_6

    .line 323
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->detailHost:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxToolPage;->signin:Lcom/termux/app/ux/UxSigninPanel;

    invoke-virtual {v1}, Lcom/termux/app/ux/UxSigninPanel;->getView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 325
    :cond_6
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->rootView:Lcom/termux/app/ux/UxTouchGuard;

    iget-object v1, p0, Lcom/termux/app/ux/UxToolPage;->detailHost:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxTouchGuard;->removeView(Landroid/view/View;)V

    .line 326
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/termux/app/ux/UxToolPage;->detailHost:Landroid/widget/FrameLayout;

    .line 327
    return-void
.end method

.method private dp(F)I
    .locals 1

    .line 384
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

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

.method private openAdSkip()V
    .locals 4

    .line 262
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->adSkip:Lcom/termux/app/ux/UxAdSkipPanel;

    if-nez v0, :cond_0

    .line 263
    new-instance v0, Lcom/termux/app/ux/UxAdSkipPanel;

    iget-object v1, p0, Lcom/termux/app/ux/UxToolPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    new-instance v2, Lcom/termux/app/ux/UxToolPage$5;

    invoke-direct {v2, p0}, Lcom/termux/app/ux/UxToolPage$5;-><init>(Lcom/termux/app/ux/UxToolPage;)V

    invoke-direct {v0, v1, v2}, Lcom/termux/app/ux/UxAdSkipPanel;-><init>(Lcom/termux/app/ux/UxShellActivity;Ljava/lang/Runnable;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxToolPage;->adSkip:Lcom/termux/app/ux/UxAdSkipPanel;

    .line 270
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->detailHost:Landroid/widget/FrameLayout;

    const/4 v1, -0x1

    if-nez v0, :cond_1

    .line 271
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/termux/app/ux/UxToolPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxToolPage;->detailHost:Landroid/widget/FrameLayout;

    .line 272
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->detailHost:Landroid/widget/FrameLayout;

    iget v2, p0, Lcom/termux/app/ux/UxToolPage;->pageBg:I

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 273
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->rootView:Lcom/termux/app/ux/UxTouchGuard;

    iget-object v2, p0, Lcom/termux/app/ux/UxToolPage;->detailHost:Landroid/widget/FrameLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Lcom/termux/app/ux/UxTouchGuard;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 275
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->detailHost:Landroid/widget/FrameLayout;

    const-string v2, "ux_adskip_host"

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setTag(Ljava/lang/Object;)V

    .line 276
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->detailHost:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 277
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->detailHost:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/termux/app/ux/UxToolPage;->adSkip:Lcom/termux/app/ux/UxAdSkipPanel;

    invoke-virtual {v2}, Lcom/termux/app/ux/UxAdSkipPanel;->getView()Landroid/view/View;

    move-result-object v2

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 278
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->adSkip:Lcom/termux/app/ux/UxAdSkipPanel;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxAdSkipPanel;->onShow()V

    .line 279
    return-void
.end method

.method private openClicker()V
    .locals 4

    .line 242
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->detailHost:Landroid/widget/FrameLayout;

    const/4 v1, -0x1

    if-nez v0, :cond_1

    .line 243
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->clicker:Lcom/termux/app/ux/UxAutoClickerPanel;

    if-nez v0, :cond_0

    .line 244
    new-instance v0, Lcom/termux/app/ux/UxAutoClickerPanel;

    iget-object v2, p0, Lcom/termux/app/ux/UxToolPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    new-instance v3, Lcom/termux/app/ux/UxToolPage$4;

    invoke-direct {v3, p0}, Lcom/termux/app/ux/UxToolPage$4;-><init>(Lcom/termux/app/ux/UxToolPage;)V

    invoke-direct {v0, v2, v3}, Lcom/termux/app/ux/UxAutoClickerPanel;-><init>(Lcom/termux/app/ux/UxShellActivity;Ljava/lang/Runnable;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxToolPage;->clicker:Lcom/termux/app/ux/UxAutoClickerPanel;

    .line 251
    :cond_0
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/termux/app/ux/UxToolPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxToolPage;->detailHost:Landroid/widget/FrameLayout;

    .line 252
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->detailHost:Landroid/widget/FrameLayout;

    iget v2, p0, Lcom/termux/app/ux/UxToolPage;->pageBg:I

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 253
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->rootView:Lcom/termux/app/ux/UxTouchGuard;

    iget-object v2, p0, Lcom/termux/app/ux/UxToolPage;->detailHost:Landroid/widget/FrameLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Lcom/termux/app/ux/UxTouchGuard;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 255
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->detailHost:Landroid/widget/FrameLayout;

    const-string v2, "ux_clicker_host"

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setTag(Ljava/lang/Object;)V

    .line 256
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->detailHost:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 257
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->detailHost:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/termux/app/ux/UxToolPage;->clicker:Lcom/termux/app/ux/UxAutoClickerPanel;

    invoke-virtual {v2}, Lcom/termux/app/ux/UxAutoClickerPanel;->getView()Landroid/view/View;

    move-result-object v2

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 258
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->clicker:Lcom/termux/app/ux/UxAutoClickerPanel;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxAutoClickerPanel;->onShow()V

    .line 259
    return-void
.end method

.method private openSignin()V
    .locals 4

    .line 282
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->signin:Lcom/termux/app/ux/UxSigninPanel;

    if-nez v0, :cond_0

    .line 283
    new-instance v0, Lcom/termux/app/ux/UxSigninPanel;

    iget-object v1, p0, Lcom/termux/app/ux/UxToolPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    new-instance v2, Lcom/termux/app/ux/UxToolPage$6;

    invoke-direct {v2, p0}, Lcom/termux/app/ux/UxToolPage$6;-><init>(Lcom/termux/app/ux/UxToolPage;)V

    invoke-direct {v0, v1, v2}, Lcom/termux/app/ux/UxSigninPanel;-><init>(Lcom/termux/app/ux/UxShellActivity;Ljava/lang/Runnable;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxToolPage;->signin:Lcom/termux/app/ux/UxSigninPanel;

    .line 290
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->detailHost:Landroid/widget/FrameLayout;

    const/4 v1, -0x1

    if-nez v0, :cond_1

    .line 291
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/termux/app/ux/UxToolPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxToolPage;->detailHost:Landroid/widget/FrameLayout;

    .line 292
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->detailHost:Landroid/widget/FrameLayout;

    iget v2, p0, Lcom/termux/app/ux/UxToolPage;->pageBg:I

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 293
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->rootView:Lcom/termux/app/ux/UxTouchGuard;

    iget-object v2, p0, Lcom/termux/app/ux/UxToolPage;->detailHost:Landroid/widget/FrameLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Lcom/termux/app/ux/UxTouchGuard;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 295
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->detailHost:Landroid/widget/FrameLayout;

    const-string v2, "ux_signin_host"

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setTag(Ljava/lang/Object;)V

    .line 296
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->detailHost:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 297
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->detailHost:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/termux/app/ux/UxToolPage;->signin:Lcom/termux/app/ux/UxSigninPanel;

    invoke-virtual {v2}, Lcom/termux/app/ux/UxSigninPanel;->getView()Landroid/view/View;

    move-result-object v2

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 298
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->signin:Lcom/termux/app/ux/UxSigninPanel;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxSigninPanel;->onShow()V

    .line 299
    return-void
.end method

.method private pxToDp(ILandroid/util/DisplayMetrics;)Ljava/lang/String;
    .locals 0

    .line 236
    int-to-float p1, p1

    iget p2, p2, Landroid/util/DisplayMetrics;->density:F

    div-float/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private resolveTheme()V
    .locals 3

    .line 332
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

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

    .line 334
    :goto_0
    if-eqz v0, :cond_1

    const v1, -0xf1efed

    goto :goto_1

    :cond_1
    const v1, -0xa0908

    :goto_1
    const-string v2, "uxBg"

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/UxToolPage;->themeColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/termux/app/ux/UxToolPage;->pageBg:I

    .line 335
    if-eqz v0, :cond_2

    const v1, -0xe8e5e1

    goto :goto_2

    :cond_2
    const/4 v1, -0x1

    :goto_2
    const-string v2, "uxSurface"

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/UxToolPage;->themeColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/termux/app/ux/UxToolPage;->cardBg:I

    .line 336
    if-eqz v0, :cond_3

    const v1, -0xd9d4cd

    goto :goto_3

    :cond_3
    const v1, -0x191714

    :goto_3
    const-string v2, "uxDivider"

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/UxToolPage;->themeColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/termux/app/ux/UxToolPage;->stroke:I

    .line 337
    if-eqz v0, :cond_4

    const v1, -0xd0b09

    goto :goto_4

    :cond_4
    const v1, -0xeeebe8

    :goto_4
    const-string v2, "uxText"

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/UxToolPage;->themeColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/termux/app/ux/UxToolPage;->textMain:I

    .line 338
    if-eqz v0, :cond_5

    const v0, -0x675d4d

    goto :goto_5

    :cond_5
    const v0, -0x948d80

    :goto_5
    const-string v1, "uxTextSecondary"

    invoke-direct {p0, v1, v0}, Lcom/termux/app/ux/UxToolPage;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxToolPage;->textDim:I

    .line 339
    const-string v0, "colorPrimary"

    const v1, -0xc47d0a

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxToolPage;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxToolPage;->accent:I

    .line 340
    return-void
.end method

.method private round(III)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 374
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 375
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 376
    int-to-float p1, p2

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxToolPage;->dp(F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 377
    if-eqz p3, :cond_0

    .line 378
    const/high16 p1, 0x3f800000    # 1.0f

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxToolPage;->dp(F)I

    move-result p1

    const/4 p2, 0x1

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-virtual {v0, p1, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 380
    :cond_0
    return-object v0
.end method

.method private screenInfoCard()Landroid/view/View;
    .locals 10

    .line 202
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxToolPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 203
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 204
    iget v2, p0, Lcom/termux/app/ux/UxToolPage;->cardBg:I

    const/16 v3, 0x10

    iget v4, p0, Lcom/termux/app/ux/UxToolPage;->stroke:I

    invoke-direct {p0, v2, v3, v4}, Lcom/termux/app/ux/UxToolPage;->round(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 205
    const/high16 v2, 0x41600000    # 14.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxToolPage;->dp(F)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxToolPage;->dp(F)I

    move-result v4

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxToolPage;->dp(F)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxToolPage;->dp(F)I

    move-result v2

    invoke-virtual {v0, v3, v4, v5, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 206
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 207
    const/high16 v3, 0x41000000    # 8.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxToolPage;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 208
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 210
    iget-object v2, p0, Lcom/termux/app/ux/UxToolPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v2}, Lcom/termux/app/ux/UxClickOverlay;->realScreenSize(Landroid/content/Context;)[I

    move-result-object v2

    .line 211
    iget-object v3, p0, Lcom/termux/app/ux/UxToolPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v3}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    .line 212
    iget v4, v3, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v5, v3, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 213
    iget v5, v3, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v6, v3, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 215
    new-instance v6, Landroid/widget/TextView;

    iget-object v7, p0, Lcom/termux/app/ux/UxToolPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v6, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 216
    const-string v7, "\u5c4f\u5e55\u4fe1\u606f"

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 217
    const/high16 v7, 0x41680000    # 14.5f

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 218
    const-string v7, "sans-serif-medium"

    const/4 v8, 0x0

    invoke-static {v7, v8}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 219
    iget v7, p0, Lcom/termux/app/ux/UxToolPage;->textMain:I

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 220
    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 222
    new-instance v6, Landroid/widget/TextView;

    iget-object v7, p0, Lcom/termux/app/ux/UxToolPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v6, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 223
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u5206\u8fa8\u7387 "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    aget v9, v2, v8

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, " \u00d7 "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    aget v1, v2, v1

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n\u53ef\u7528\u533a "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, v3, Landroid/util/DisplayMetrics;->widthPixels:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, v3, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n\u5bc6\u5ea6 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, v3, Landroid/util/DisplayMetrics;->density:F

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u00b7 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, v3, Landroid/util/DisplayMetrics;->densityDpi:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " dpi\n\u53c2\u8003\u5c3a\u5bf8 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 226
    invoke-direct {p0, v4, v3}, Lcom/termux/app/ux/UxToolPage;->pxToDp(ILandroid/util/DisplayMetrics;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-direct {p0, v5, v3}, Lcom/termux/app/ux/UxToolPage;->pxToDp(ILandroid/util/DisplayMetrics;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " dp"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 223
    invoke-virtual {v6, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 227
    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v6, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 228
    iget v1, p0, Lcom/termux/app/ux/UxToolPage;->textDim:I

    invoke-virtual {v6, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 229
    const/high16 v1, 0x40000000    # 2.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxToolPage;->dp(F)I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v6, v1, v2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 230
    const/high16 v1, 0x40c00000    # 6.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxToolPage;->dp(F)I

    move-result v1

    invoke-virtual {v6, v8, v1, v8, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 231
    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 232
    return-object v0
.end method

.method private sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 4

    .line 364
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxToolPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 365
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 366
    const/high16 p1, 0x41400000    # 12.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 367
    iget p1, p0, Lcom/termux/app/ux/UxToolPage;->textDim:I

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 368
    const-string p1, "sans-serif-medium"

    const/4 v1, 0x0

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 369
    const/high16 p1, 0x40800000    # 4.0f

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxToolPage;->dp(F)I

    move-result v1

    const/high16 v2, 0x41a00000    # 20.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxToolPage;->dp(F)I

    move-result v2

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxToolPage;->dp(F)I

    move-result p1

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxToolPage;->dp(F)I

    move-result v3

    invoke-virtual {v0, v1, v2, p1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 370
    return-object v0
.end method

.method private themeColor(Ljava/lang/String;I)I
    .locals 3

    .line 344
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

    .line 345
    if-nez p1, :cond_0

    .line 346
    return p2

    .line 348
    :cond_0
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 349
    iget-object v1, p0, Lcom/termux/app/ux/UxToolPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v1}, Lcom/termux/app/ux/UxShellActivity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, p1, v0, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 350
    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1c

    if-lt p1, v1, :cond_1

    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1f

    if-gt p1, v1, :cond_1

    .line 352
    iget p1, v0, Landroid/util/TypedValue;->data:I

    return p1

    .line 354
    :cond_1
    iget p1, v0, Landroid/util/TypedValue;->resourceId:I

    if-eqz p1, :cond_2

    .line 355
    iget-object p1, p0, Lcom/termux/app/ux/UxToolPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {p1}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    iget v0, v0, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    .line 359
    :cond_2
    goto :goto_0

    .line 358
    :catchall_0
    move-exception p1

    .line 360
    :goto_0
    return p2
.end method

.method private toolCard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;
    .locals 6

    .line 158
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxToolPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 159
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 160
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 161
    iget v3, p0, Lcom/termux/app/ux/UxToolPage;->cardBg:I

    iget v4, p0, Lcom/termux/app/ux/UxToolPage;->stroke:I

    invoke-direct {p0, v3, v2, v4}, Lcom/termux/app/ux/UxToolPage;->round(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 162
    const/high16 v2, 0x41600000    # 14.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxToolPage;->dp(F)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxToolPage;->dp(F)I

    move-result v4

    const/high16 v5, 0x41400000    # 12.0f

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxToolPage;->dp(F)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxToolPage;->dp(F)I

    move-result v2

    invoke-virtual {v0, v3, v4, v5, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 163
    invoke-virtual {v0, p3}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 164
    const/4 p3, 0x1

    invoke-virtual {v0, p3}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 165
    invoke-virtual {v0, p4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 166
    new-instance p4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {p4, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 167
    const/high16 v2, 0x41000000    # 8.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxToolPage;->dp(F)I

    move-result v4

    iput v4, p4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 168
    invoke-virtual {v0, p4}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 170
    new-instance p4, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/termux/app/ux/UxToolPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {p4, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 171
    invoke-virtual {p4, p3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 172
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {p3, v1, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p4, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 174
    new-instance p3, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/termux/app/ux/UxToolPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {p3, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 175
    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 176
    const/high16 p1, 0x41680000    # 14.5f

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 177
    const-string p1, "sans-serif-medium"

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 178
    iget p1, p0, Lcom/termux/app/ux/UxToolPage;->textMain:I

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 179
    invoke-virtual {p4, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 181
    new-instance p1, Landroid/widget/TextView;

    iget-object p3, p0, Lcom/termux/app/ux/UxToolPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {p1, p3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 182
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 183
    const/high16 p2, 0x41380000    # 11.5f

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 184
    iget p2, p0, Lcom/termux/app/ux/UxToolPage;->textDim:I

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 185
    const/high16 p2, 0x40400000    # 3.0f

    invoke-direct {p0, p2}, Lcom/termux/app/ux/UxToolPage;->dp(F)I

    move-result p2

    invoke-virtual {p1, v1, p2, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 186
    invoke-virtual {p4, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 188
    new-instance p1, Landroid/widget/ImageView;

    iget-object p2, p0, Lcom/termux/app/ux/UxToolPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {p1, p2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 189
    iget-object p2, p0, Lcom/termux/app/ux/UxToolPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {p2}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    iget-object p3, p0, Lcom/termux/app/ux/UxToolPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    .line 190
    invoke-virtual {p3}, Lcom/termux/app/ux/UxShellActivity;->getPackageName()Ljava/lang/String;

    move-result-object p3

    .line 189
    const-string p4, "ux_ic_forward"

    const-string v1, "drawable"

    invoke-virtual {p2, p4, v1, p3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    .line 191
    if-eqz p2, :cond_0

    .line 192
    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 194
    :cond_0
    iget p2, p0, Lcom/termux/app/ux/UxToolPage;->textDim:I

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 195
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p3, 0x41800000    # 16.0f

    invoke-direct {p0, p3}, Lcom/termux/app/ux/UxToolPage;->dp(F)I

    move-result p4

    invoke-direct {p0, p3}, Lcom/termux/app/ux/UxToolPage;->dp(F)I

    move-result p3

    invoke-direct {p2, p4, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 196
    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxToolPage;->dp(F)I

    move-result p3

    iput p3, p2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 197
    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 198
    return-object v0
.end method


# virtual methods
.method public onBackPressed()Z
    .locals 1

    .line 91
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->detailHost:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    .line 92
    invoke-direct {p0}, Lcom/termux/app/ux/UxToolPage;->closeDetail()V

    .line 93
    const/4 v0, 0x1

    return v0

    .line 95
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public onCreate(Landroid/content/Context;Landroid/view/ViewGroup;)V
    .locals 2

    .line 49
    invoke-direct {p0}, Lcom/termux/app/ux/UxToolPage;->resolveTheme()V

    .line 51
    new-instance v0, Lcom/termux/app/ux/UxTouchGuard;

    invoke-direct {v0, p1}, Lcom/termux/app/ux/UxTouchGuard;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxToolPage;->rootView:Lcom/termux/app/ux/UxTouchGuard;

    .line 52
    iget-object p1, p0, Lcom/termux/app/ux/UxToolPage;->rootView:Lcom/termux/app/ux/UxTouchGuard;

    const-string v0, "ux_tool_page"

    invoke-virtual {p1, v0}, Lcom/termux/app/ux/UxTouchGuard;->setTag(Ljava/lang/Object;)V

    .line 53
    iget-object p1, p0, Lcom/termux/app/ux/UxToolPage;->rootView:Lcom/termux/app/ux/UxTouchGuard;

    iget v0, p0, Lcom/termux/app/ux/UxToolPage;->pageBg:I

    invoke-virtual {p1, v0}, Lcom/termux/app/ux/UxTouchGuard;->setBackgroundColor(I)V

    .line 54
    iget-object p1, p0, Lcom/termux/app/ux/UxToolPage;->rootView:Lcom/termux/app/ux/UxTouchGuard;

    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p2, p1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 56
    iget-object p1, p0, Lcom/termux/app/ux/UxToolPage;->rootView:Lcom/termux/app/ux/UxTouchGuard;

    iput-object p1, p0, Lcom/termux/app/ux/UxToolPage;->root:Landroid/view/View;

    .line 58
    invoke-direct {p0}, Lcom/termux/app/ux/UxToolPage;->buildList()V

    .line 59
    iget-object p1, p0, Lcom/termux/app/ux/UxToolPage;->rootView:Lcom/termux/app/ux/UxTouchGuard;

    iget-object p2, p0, Lcom/termux/app/ux/UxToolPage;->listScroll:Landroid/widget/ScrollView;

    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, p2, v0}, Lcom/termux/app/ux/UxTouchGuard;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 60
    return-void
.end method

.method public onHide()V
    .locals 1

    .line 78
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->clicker:Lcom/termux/app/ux/UxAutoClickerPanel;

    if-eqz v0, :cond_0

    .line 79
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->clicker:Lcom/termux/app/ux/UxAutoClickerPanel;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxAutoClickerPanel;->onHide()V

    .line 81
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->adSkip:Lcom/termux/app/ux/UxAdSkipPanel;

    if-eqz v0, :cond_1

    .line 82
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->adSkip:Lcom/termux/app/ux/UxAdSkipPanel;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxAdSkipPanel;->onHide()V

    .line 84
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->signin:Lcom/termux/app/ux/UxSigninPanel;

    if-eqz v0, :cond_2

    .line 85
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->signin:Lcom/termux/app/ux/UxSigninPanel;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxSigninPanel;->onHide()V

    .line 87
    :cond_2
    return-void
.end method

.method public onShow()V
    .locals 2

    .line 64
    invoke-direct {p0}, Lcom/termux/app/ux/UxToolPage;->resolveTheme()V

    .line 65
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

    .line 66
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->clicker:Lcom/termux/app/ux/UxAutoClickerPanel;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxAutoClickerPanel;->onShow()V

    .line 68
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

    .line 69
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->adSkip:Lcom/termux/app/ux/UxAdSkipPanel;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxAdSkipPanel;->onShow()V

    .line 71
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->detailHost:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->signin:Lcom/termux/app/ux/UxSigninPanel;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->signin:Lcom/termux/app/ux/UxSigninPanel;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxSigninPanel;->getView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    iget-object v1, p0, Lcom/termux/app/ux/UxToolPage;->detailHost:Landroid/widget/FrameLayout;

    if-ne v0, v1, :cond_2

    .line 72
    iget-object v0, p0, Lcom/termux/app/ux/UxToolPage;->signin:Lcom/termux/app/ux/UxSigninPanel;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxSigninPanel;->onShow()V

    .line 74
    :cond_2
    return-void
.end method
