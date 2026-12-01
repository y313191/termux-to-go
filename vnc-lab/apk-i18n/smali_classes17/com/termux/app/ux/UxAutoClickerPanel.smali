.class public Lcom/termux/app/ux/UxAutoClickerPanel;
.super Ljava/lang/Object;
.source "UxAutoClickerPanel.java"

# interfaces
.implements Lcom/termux/app/ux/UxClickService$Ui;


# instance fields
.field private accent:I

.field private final act:Lcom/termux/app/ux/UxShellActivity;

.field private cardBg:I

.field private content:Landroid/widget/LinearLayout;

.field private ctlDot:Landroid/widget/TextView;

.field private enableBtn:Landroid/widget/TextView;

.field private listBox:Landroid/widget/LinearLayout;

.field private final onBack:Ljava/lang/Runnable;

.field private overlayDot:Landroid/widget/TextView;

.field private overlayState:Landroid/widget/TextView;

.field private overlayText:Landroid/widget/TextView;

.field private pageBg:I

.field private final scripts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/termux/app/ux/UxClickStore$Script;",
            ">;"
        }
    .end annotation
.end field

.field private scroll:Landroid/widget/ScrollView;

.field private startBtn:Landroid/widget/TextView;

.field private statusDot:Landroid/widget/TextView;

.field private statusText:Landroid/widget/TextView;

.field private stopBtn:Landroid/widget/TextView;

.field private stroke:I

.field private textDim:I

.field private textMain:I

.field private final ticker:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>(Lcom/termux/app/ux/UxShellActivity;Ljava/lang/Runnable;)V
    .locals 1

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->scripts:Ljava/util/List;

    .line 60
    new-instance v0, Lcom/termux/app/ux/UxAutoClickerPanel$1;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/UxAutoClickerPanel$1;-><init>(Lcom/termux/app/ux/UxAutoClickerPanel;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->ticker:Ljava/lang/Runnable;

    .line 71
    iput-object p1, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    .line 72
    iput-object p2, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->onBack:Ljava/lang/Runnable;

    .line 73
    invoke-direct {p0}, Lcom/termux/app/ux/UxAutoClickerPanel;->build()V

    .line 74
    return-void
.end method

.method static synthetic access$000(Lcom/termux/app/ux/UxAutoClickerPanel;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Lcom/termux/app/ux/UxAutoClickerPanel;->refreshState()V

    return-void
.end method

.method static synthetic access$100(Lcom/termux/app/ux/UxAutoClickerPanel;)Landroid/widget/ScrollView;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->scroll:Landroid/widget/ScrollView;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/termux/app/ux/UxAutoClickerPanel;Lcom/termux/app/ux/UxClickStore$Script;)V
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxAutoClickerPanel;->confirmDelete(Lcom/termux/app/ux/UxClickStore$Script;)V

    return-void
.end method

.method static synthetic access$1100(Lcom/termux/app/ux/UxAutoClickerPanel;Lcom/termux/app/ux/UxClickStore$Script;)V
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxAutoClickerPanel;->scriptMenu(Lcom/termux/app/ux/UxClickStore$Script;)V

    return-void
.end method

.method static synthetic access$200(Lcom/termux/app/ux/UxAutoClickerPanel;)Ljava/lang/Runnable;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->onBack:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$300(Lcom/termux/app/ux/UxAutoClickerPanel;)Lcom/termux/app/ux/UxShellActivity;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    return-object p0
.end method

.method static synthetic access$400(Lcom/termux/app/ux/UxAutoClickerPanel;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Lcom/termux/app/ux/UxAutoClickerPanel;->toggleOverlay()V

    return-void
.end method

.method static synthetic access$500(Lcom/termux/app/ux/UxAutoClickerPanel;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Lcom/termux/app/ux/UxAutoClickerPanel;->showGuide()V

    return-void
.end method

.method static synthetic access$600(Lcom/termux/app/ux/UxAutoClickerPanel;)Landroid/widget/LinearLayout;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->listBox:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$700(Lcom/termux/app/ux/UxAutoClickerPanel;F)I
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result p0

    return p0
.end method

.method static synthetic access$800(Lcom/termux/app/ux/UxAutoClickerPanel;Lcom/termux/app/ux/UxClickStore$Script;I)V
    .locals 0

    .line 33
    invoke-direct {p0, p1, p2}, Lcom/termux/app/ux/UxAutoClickerPanel;->playScript(Lcom/termux/app/ux/UxClickStore$Script;I)V

    return-void
.end method

.method static synthetic access$900(Lcom/termux/app/ux/UxAutoClickerPanel;Lcom/termux/app/ux/UxClickStore$Script;)V
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxAutoClickerPanel;->renameScript(Lcom/termux/app/ux/UxClickStore$Script;)V

    return-void
.end method

.method private build()V
    .locals 11

    .line 111
    invoke-direct {p0}, Lcom/termux/app/ux/UxAutoClickerPanel;->resolveTheme()V

    .line 113
    new-instance v0, Landroid/widget/ScrollView;

    iget-object v1, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->scroll:Landroid/widget/ScrollView;

    .line 114
    iget-object v0, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->scroll:Landroid/widget/ScrollView;

    iget v1, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->pageBg:I

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 115
    iget-object v0, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->scroll:Landroid/widget/ScrollView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 116
    iget-object v0, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->scroll:Landroid/widget/ScrollView;

    const-string v2, "ux_clicker_panel"

    invoke-virtual {v0, v2}, Landroid/widget/ScrollView;->setTag(Ljava/lang/Object;)V

    .line 118
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->content:Landroid/widget/LinearLayout;

    .line 119
    iget-object v0, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 120
    iget-object v0, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->content:Landroid/widget/LinearLayout;

    const/high16 v2, 0x41800000    # 16.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result v2

    const/high16 v4, 0x41f00000    # 30.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {v0, v3, v5, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 121
    iget-object v0, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->scroll:Landroid/widget/ScrollView;

    iget-object v2, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->content:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/view/ViewGroup$LayoutParams;

    const/4 v4, -0x1

    const/4 v6, -0x2

    invoke-direct {v3, v4, v6}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 124
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 125
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 126
    const/high16 v2, 0x40800000    # 4.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result v3

    const/high16 v7, 0x41600000    # 14.0f

    invoke-direct {p0, v7}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result v7

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result v8

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result v2

    invoke-virtual {v0, v3, v7, v8, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 128
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 129
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 130
    const/16 v3, 0x10

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 132
    new-instance v3, Landroid/widget/ImageView;

    iget-object v7, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v3, v7}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 133
    const-string v7, "\u8fd4\u56de"

    invoke-virtual {v3, v7}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 134
    iget-object v7, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v7}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    iget-object v8, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v8}, Lcom/termux/app/ux/UxShellActivity;->getPackageName()Ljava/lang/String;

    move-result-object v8

    const-string v9, "ux_ic_back_circle"

    const-string v10, "drawable"

    invoke-virtual {v7, v9, v10, v8}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v7

    .line 135
    if-eqz v7, :cond_0

    .line 136
    iget-object v8, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v8}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    invoke-virtual {v8, v7}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v7

    .line 137
    if-eqz v7, :cond_0

    .line 138
    invoke-virtual {v7}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v7

    .line 139
    iget v8, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->accent:I

    invoke-virtual {v7, v8}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 140
    invoke-virtual {v3, v7}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 143
    :cond_0
    new-instance v7, Lcom/termux/app/ux/UxAutoClickerPanel$2;

    invoke-direct {v7, p0}, Lcom/termux/app/ux/UxAutoClickerPanel$2;-><init>(Lcom/termux/app/ux/UxAutoClickerPanel;)V

    invoke-virtual {v3, v7}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 151
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x41d00000    # 26.0f

    invoke-direct {p0, v8}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result v9

    invoke-direct {p0, v8}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result v8

    invoke-direct {v7, v9, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 153
    new-instance v3, Landroid/widget/TextView;

    iget-object v7, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v3, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 154
    const-string v7, "\u81ea\u52a8\u70b9\u51fb\u5668"

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 155
    const/high16 v7, 0x41c00000    # 24.0f

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 156
    const-string v7, "sans-serif"

    invoke-static {v7, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v7

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 157
    iget v7, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->textMain:I

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 158
    const/high16 v7, 0x41000000    # 8.0f

    invoke-direct {p0, v7}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result v7

    invoke-virtual {v3, v7, v5, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 159
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 160
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 162
    iget-object v2, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 164
    iget-object v0, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->content:Landroid/widget/LinearLayout;

    const-string v2, "\u6743\u9650"

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxAutoClickerPanel;->sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 165
    iget-object v0, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->content:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lcom/termux/app/ux/UxAutoClickerPanel;->buildStatusCard()Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 167
    invoke-direct {p0}, Lcom/termux/app/ux/UxAutoClickerPanel;->buildStartBlock()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 168
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 169
    const/high16 v3, 0x41400000    # 12.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 170
    iget-object v3, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 172
    iget-object v0, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->content:Landroid/widget/LinearLayout;

    const-string v2, "\u6211\u7684\u914d\u7f6e"

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxAutoClickerPanel;->sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 173
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->listBox:Landroid/widget/LinearLayout;

    .line 174
    iget-object v0, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->listBox:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 175
    iget-object v0, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->listBox:Landroid/widget/LinearLayout;

    const-string v1, "ux_clicker_list"

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 176
    iget-object v0, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->content:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->listBox:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 177
    return-void
.end method

.method private buildStartBlock()Landroid/widget/LinearLayout;
    .locals 16

    .line 259
    move-object/from16 v0, p0

    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 260
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 261
    iget v3, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->cardBg:I

    const/high16 v4, 0x41900000    # 18.0f

    iget v5, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->stroke:I

    invoke-direct {v0, v3, v4, v5}, Lcom/termux/app/ux/UxAutoClickerPanel;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 262
    const/high16 v3, 0x41600000    # 14.0f

    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result v4

    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result v5

    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result v3

    const/high16 v6, 0x41400000    # 12.0f

    invoke-direct {v0, v6}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result v7

    invoke-virtual {v1, v4, v5, v3, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 263
    const-string v3, "ux_clicker_controller_card"

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 266
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 267
    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 268
    const/16 v5, 0x10

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 269
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 271
    invoke-direct {v0}, Lcom/termux/app/ux/UxAutoClickerPanel;->controllerBadge()Landroid/widget/LinearLayout;

    move-result-object v7

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x42300000    # 44.0f

    invoke-direct {v0, v9}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result v10

    invoke-direct {v0, v9}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result v9

    invoke-direct {v8, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 273
    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v8, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v7, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 274
    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 275
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v8, v4, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 276
    invoke-direct {v0, v6}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result v11

    iput v11, v8, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 277
    const/high16 v11, 0x41200000    # 10.0f

    invoke-direct {v0, v11}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result v11

    iput v11, v8, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 278
    invoke-virtual {v3, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 280
    new-instance v8, Landroid/widget/TextView;

    iget-object v11, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v8, v11}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 281
    const-string v11, "\u60ac\u6d6e\u63a7\u5236\u5668"

    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 282
    const/high16 v11, 0x41780000    # 15.5f

    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 283
    const-string v11, "sans-serif-medium"

    invoke-static {v11, v4}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v12

    invoke-virtual {v8, v12}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 284
    iget v12, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->textMain:I

    invoke-virtual {v8, v12}, Landroid/widget/TextView;->setTextColor(I)V

    .line 285
    invoke-virtual {v8, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 286
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 288
    new-instance v8, Landroid/widget/LinearLayout;

    iget-object v12, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v8, v12}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 289
    invoke-virtual {v8, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 290
    invoke-virtual {v8, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 291
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x1

    invoke-direct {v12, v13, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 292
    const/high16 v14, 0x40400000    # 3.0f

    invoke-direct {v0, v14}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result v14

    iput v14, v12, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 293
    invoke-virtual {v7, v8, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 295
    new-instance v7, Landroid/widget/TextView;

    iget-object v12, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v7, v12}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v7, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->ctlDot:Landroid/widget/TextView;

    .line 296
    iget-object v7, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->ctlDot:Landroid/widget/TextView;

    const-string v12, "\u25cf"

    invoke-virtual {v7, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 297
    iget-object v7, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->ctlDot:Landroid/widget/TextView;

    const/high16 v12, 0x41100000    # 9.0f

    invoke-virtual {v7, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 298
    iget-object v7, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->ctlDot:Landroid/widget/TextView;

    invoke-virtual {v8, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 300
    new-instance v7, Landroid/widget/TextView;

    iget-object v14, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v7, v14}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v7, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->overlayState:Landroid/widget/TextView;

    .line 301
    iget-object v7, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->overlayState:Landroid/widget/TextView;

    invoke-virtual {v7, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 304
    iget-object v7, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->overlayState:Landroid/widget/TextView;

    invoke-virtual {v7, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 305
    iget-object v7, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->overlayState:Landroid/widget/TextView;

    sget-object v14, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v7, v14}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 306
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 307
    const/high16 v14, 0x40c00000    # 6.0f

    invoke-direct {v0, v14}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result v14

    iput v14, v7, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 308
    iget-object v14, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->overlayState:Landroid/widget/TextView;

    invoke-virtual {v8, v14, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 310
    const-string v7, "\u542f\u52a8"

    iget v8, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->accent:I

    invoke-direct {v0, v7, v8, v13}, Lcom/termux/app/ux/UxAutoClickerPanel;->pill(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v7

    iput-object v7, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->startBtn:Landroid/widget/TextView;

    .line 311
    iget-object v7, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->startBtn:Landroid/widget/TextView;

    const/high16 v8, 0x41500000    # 13.0f

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 312
    iget-object v7, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->startBtn:Landroid/widget/TextView;

    const/high16 v14, 0x41800000    # 16.0f

    invoke-direct {v0, v14}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result v15

    const/high16 v5, 0x41000000    # 8.0f

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result v2

    invoke-direct {v0, v14}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result v14

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result v10

    invoke-virtual {v7, v15, v2, v14, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 313
    iget-object v2, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->startBtn:Landroid/widget/TextView;

    new-instance v7, Lcom/termux/app/ux/UxAutoClickerPanel$5;

    invoke-direct {v7, v0}, Lcom/termux/app/ux/UxAutoClickerPanel$5;-><init>(Lcom/termux/app/ux/UxAutoClickerPanel;)V

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 319
    iget-object v2, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->startBtn:Landroid/widget/TextView;

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 323
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->stopBtn:Landroid/widget/TextView;

    .line 324
    iget-object v2, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->stopBtn:Landroid/widget/TextView;

    const-string v3, "\u505c\u6b62\u5f53\u524d\u4efb\u52a1"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 325
    iget-object v2, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->stopBtn:Landroid/widget/TextView;

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 326
    iget-object v2, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->stopBtn:Landroid/widget/TextView;

    invoke-static {v11, v4}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 327
    iget-object v2, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->stopBtn:Landroid/widget/TextView;

    const v3, -0x1ab7b3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 328
    iget-object v2, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->stopBtn:Landroid/widget/TextView;

    const/16 v7, 0x11

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 329
    iget-object v2, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->stopBtn:Landroid/widget/TextView;

    const/16 v7, 0x14

    invoke-direct {v0, v3, v7}, Lcom/termux/app/ux/UxAutoClickerPanel;->withAlpha(II)I

    move-result v7

    .line 330
    const/16 v8, 0x4d

    invoke-direct {v0, v3, v8}, Lcom/termux/app/ux/UxAutoClickerPanel;->withAlpha(II)I

    move-result v3

    .line 329
    invoke-direct {v0, v7, v6, v3}, Lcom/termux/app/ux/UxAutoClickerPanel;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 331
    iget-object v2, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->stopBtn:Landroid/widget/TextView;

    invoke-direct {v0, v12}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result v3

    invoke-direct {v0, v12}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result v7

    invoke-virtual {v2, v4, v3, v4, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 332
    iget-object v2, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->stopBtn:Landroid/widget/TextView;

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 333
    iget-object v2, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->stopBtn:Landroid/widget/TextView;

    new-instance v3, Lcom/termux/app/ux/UxAutoClickerPanel$6;

    invoke-direct {v3, v0}, Lcom/termux/app/ux/UxAutoClickerPanel$6;-><init>(Lcom/termux/app/ux/UxAutoClickerPanel;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 343
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v13, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 344
    invoke-direct {v0, v6}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 345
    iget-object v3, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->stopBtn:Landroid/widget/TextView;

    invoke-virtual {v1, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 348
    new-instance v2, Landroid/view/View;

    iget-object v3, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v3}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 349
    iget v3, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->textDim:I

    const/16 v7, 0x24

    invoke-direct {v0, v3, v7}, Lcom/termux/app/ux/UxAutoClickerPanel;->withAlpha(II)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundColor(I)V

    .line 350
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v0, v7}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result v8

    const/4 v7, 0x1

    invoke-static {v7, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    invoke-direct {v3, v13, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 351
    invoke-direct {v0, v6}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result v6

    iput v6, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 352
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 354
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 355
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 356
    const/16 v3, 0x10

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 357
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v13, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 358
    invoke-direct {v0, v12}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result v6

    iput v6, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 359
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 361
    new-instance v3, Landroid/widget/TextView;

    iget-object v6, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v3, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 362
    const-string v6, "\u957f\u6309\u62d6\u52a8 \u00b7 \u70b9\u6309\u5c55\u5f00\u83dc\u5355"

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 363
    const/high16 v6, 0x41380000    # 11.5f

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 364
    iget v7, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->textDim:I

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 365
    const/4 v7, 0x1

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 366
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v7, v4, v9, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 368
    new-instance v3, Landroid/widget/TextView;

    iget-object v7, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v3, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 369
    const-string v7, "\u4f7f\u7528\u8bf4\u660e"

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 370
    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 371
    invoke-static {v11, v4}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 372
    iget v6, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->accent:I

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 373
    const v6, 0x800015

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 374
    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result v5

    const/high16 v6, 0x40800000    # 4.0f

    invoke-direct {v0, v6}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result v7

    invoke-direct {v0, v6}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result v6

    invoke-virtual {v3, v5, v7, v4, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 375
    const-string v4, "\u6253\u5f00\u4f7f\u7528\u8bf4\u660e"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 376
    new-instance v4, Lcom/termux/app/ux/UxAutoClickerPanel$7;

    invoke-direct {v4, v0}, Lcom/termux/app/ux/UxAutoClickerPanel$7;-><init>(Lcom/termux/app/ux/UxAutoClickerPanel;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 382
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 383
    return-object v1
.end method

.method private buildStatusCard()Landroid/widget/LinearLayout;
    .locals 16

    .line 180
    move-object/from16 v0, p0

    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 181
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 182
    iget v3, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->cardBg:I

    const/high16 v4, 0x41800000    # 16.0f

    iget v5, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->stroke:I

    invoke-direct {v0, v3, v4, v5}, Lcom/termux/app/ux/UxAutoClickerPanel;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 183
    const/high16 v3, 0x41600000    # 14.0f

    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result v4

    const/high16 v5, 0x41400000    # 12.0f

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result v6

    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result v7

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result v8

    invoke-virtual {v1, v4, v6, v7, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 186
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v6, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v4, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 187
    const/4 v6, 0x0

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 188
    const/16 v7, 0x10

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 189
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 191
    new-instance v8, Landroid/widget/TextView;

    iget-object v9, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v8, v9}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v8, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->statusDot:Landroid/widget/TextView;

    .line 192
    iget-object v8, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->statusDot:Landroid/widget/TextView;

    const-string v9, "\u25cf"

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 193
    iget-object v8, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->statusDot:Landroid/widget/TextView;

    const/high16 v10, 0x41500000    # 13.0f

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 194
    iget-object v8, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->statusDot:Landroid/widget/TextView;

    invoke-virtual {v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 196
    new-instance v8, Landroid/widget/LinearLayout;

    iget-object v11, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v8, v11}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 197
    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 198
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-direct {v11, v6, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 199
    const/high16 v14, 0x41000000    # 8.0f

    invoke-direct {v0, v14}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result v15

    iput v15, v11, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 200
    invoke-virtual {v4, v8, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 202
    new-instance v11, Landroid/widget/TextView;

    iget-object v15, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v11, v15}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v11, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->statusText:Landroid/widget/TextView;

    .line 203
    iget-object v11, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->statusText:Landroid/widget/TextView;

    invoke-virtual {v11, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 204
    iget-object v11, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->statusText:Landroid/widget/TextView;

    iget v15, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->textMain:I

    invoke-virtual {v11, v15}, Landroid/widget/TextView;->setTextColor(I)V

    .line 205
    iget-object v11, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->statusText:Landroid/widget/TextView;

    invoke-virtual {v8, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 207
    iget v8, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->accent:I

    const-string v11, "\u53bb\u5f00\u542f"

    const/4 v15, -0x1

    invoke-direct {v0, v11, v8, v15}, Lcom/termux/app/ux/UxAutoClickerPanel;->pill(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v8

    iput-object v8, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->enableBtn:Landroid/widget/TextView;

    .line 208
    iget-object v8, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->enableBtn:Landroid/widget/TextView;

    new-instance v3, Lcom/termux/app/ux/UxAutoClickerPanel$3;

    invoke-direct {v3, v0}, Lcom/termux/app/ux/UxAutoClickerPanel$3;-><init>(Lcom/termux/app/ux/UxAutoClickerPanel;)V

    invoke-virtual {v8, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 214
    iget-object v3, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->enableBtn:Landroid/widget/TextView;

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 217
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 218
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 219
    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 220
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v15, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 221
    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 222
    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 224
    new-instance v4, Landroid/widget/TextView;

    iget-object v5, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v4, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v4, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->overlayDot:Landroid/widget/TextView;

    .line 225
    iget-object v4, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->overlayDot:Landroid/widget/TextView;

    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 226
    iget-object v4, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->overlayDot:Landroid/widget/TextView;

    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 227
    iget-object v4, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->overlayDot:Landroid/widget/TextView;

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 229
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v5, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v4, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 230
    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 231
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v6, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 232
    invoke-direct {v0, v14}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result v5

    iput v5, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 233
    invoke-virtual {v3, v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 235
    new-instance v2, Landroid/widget/TextView;

    iget-object v5, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->overlayText:Landroid/widget/TextView;

    .line 236
    iget-object v2, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->overlayText:Landroid/widget/TextView;

    const/high16 v5, 0x41600000    # 14.0f

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 237
    iget-object v2, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->overlayText:Landroid/widget/TextView;

    iget v5, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->textMain:I

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 238
    iget-object v2, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->overlayText:Landroid/widget/TextView;

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 240
    iget v2, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->textDim:I

    iget v4, v0, Lcom/termux/app/ux/UxAutoClickerPanel;->textMain:I

    invoke-direct {v0, v11, v2, v4}, Lcom/termux/app/ux/UxAutoClickerPanel;->pill(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    .line 241
    const-string v4, "ux_click_overlay_btn"

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 242
    new-instance v4, Lcom/termux/app/ux/UxAutoClickerPanel$4;

    invoke-direct {v4, v0}, Lcom/termux/app/ux/UxAutoClickerPanel$4;-><init>(Lcom/termux/app/ux/UxAutoClickerPanel;)V

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 248
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 249
    return-object v1
.end method

.method private confirmDelete(Lcom/termux/app/ux/UxClickStore$Script;)V
    .locals 3

    .line 579
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 580
    const-string v1, "\u5220\u9664\u914d\u7f6e"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5220\u9664\u300c"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Lcom/termux/app/ux/UxClickStore$Script;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u300d\uff1f\u70b9\u4f4d\u8bb0\u5f55\u4f1a\u4e00\u8d77\u4e22\u6389\u3002"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 581
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/termux/app/ux/UxAutoClickerPanel$13;

    invoke-direct {v1, p0, p1}, Lcom/termux/app/ux/UxAutoClickerPanel$13;-><init>(Lcom/termux/app/ux/UxAutoClickerPanel;Lcom/termux/app/ux/UxClickStore$Script;)V

    .line 582
    const-string p1, "\u5220\u9664"

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 589
    const-string v0, "\u53d6\u6d88"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 590
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 591
    return-void
.end method

.method private controllerBadge()Landroid/widget/LinearLayout;
    .locals 13

    .line 391
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 392
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 393
    const/16 v2, 0x11

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 394
    const-string v2, "\u60ac\u6d6e\u63a7\u5236\u5668\u7684\u56db\u5bab\u683c\u6309\u94ae"

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 396
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 397
    iget v3, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->accent:I

    const/16 v4, 0x24

    invoke-direct {p0, v3, v4}, Lcom/termux/app/ux/UxAutoClickerPanel;->withAlpha(II)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 398
    const/high16 v3, 0x41600000    # 14.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 399
    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    iget v4, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->accent:I

    const/16 v5, 0x38

    invoke-direct {p0, v4, v5}, Lcom/termux/app/ux/UxAutoClickerPanel;->withAlpha(II)I

    move-result v4

    invoke-virtual {v2, v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 400
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 402
    const/high16 v2, 0x41200000    # 10.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result v2

    .line 403
    const/high16 v3, 0x40800000    # 4.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result v3

    .line 404
    iget v4, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->accent:I

    const v5, -0x7f675d4d

    iget v6, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->accent:I

    const v7, -0xa46c6

    filled-new-array {v7, v4, v5, v6}, [I

    move-result-object v4

    .line 405
    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_0
    const/4 v7, 0x2

    if-ge v6, v7, :cond_3

    .line 406
    new-instance v8, Landroid/widget/LinearLayout;

    iget-object v9, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v8, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 407
    invoke-virtual {v8, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 408
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x2

    invoke-direct {v9, v10, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 409
    if-ne v6, v1, :cond_0

    .line 410
    iput v3, v9, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 412
    :cond_0
    invoke-virtual {v0, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 413
    const/4 v9, 0x0

    :goto_1
    if-ge v9, v7, :cond_2

    .line 414
    new-instance v10, Landroid/view/View;

    iget-object v11, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v10, v11}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 415
    mul-int/lit8 v11, v6, 0x2

    add-int/2addr v11, v9

    aget v11, v4, v11

    const/high16 v12, 0x40200000    # 2.5f

    invoke-direct {p0, v11, v12, v5}, Lcom/termux/app/ux/UxAutoClickerPanel;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 416
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 417
    if-ne v9, v1, :cond_1

    .line 418
    iput v3, v11, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 420
    :cond_1
    invoke-virtual {v8, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 413
    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    .line 405
    :cond_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 423
    :cond_3
    return-object v0
.end method

.method private dp(F)I
    .locals 1

    .line 852
    iget-object v0, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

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

.method private pill(Ljava/lang/String;II)Landroid/widget/TextView;
    .locals 2

    .line 819
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 820
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 821
    const/high16 p1, 0x41480000    # 12.5f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 822
    const-string p1, "sans-serif-medium"

    const/4 v1, 0x0

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 823
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 824
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 825
    const/high16 p1, 0x41600000    # 14.0f

    invoke-direct {p0, p2, p1, v1}, Lcom/termux/app/ux/UxAutoClickerPanel;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 826
    const/high16 p1, 0x41200000    # 10.0f

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result p2

    const/high16 p3, 0x40e00000    # 7.0f

    invoke-direct {p0, p3}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result v1

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result p1

    invoke-direct {p0, p3}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result p3

    invoke-virtual {v0, p2, v1, p1, p3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 827
    return-object v0
.end method

.method private playScript(Lcom/termux/app/ux/UxClickStore$Script;I)V
    .locals 2

    .line 513
    invoke-static {}, Lcom/termux/app/ux/UxClickService;->get()Lcom/termux/app/ux/UxClickService;

    move-result-object v0

    .line 514
    iget-object v1, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v1}, Lcom/termux/app/ux/UxClickService;->isEnabled(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_3

    if-nez v0, :cond_0

    goto :goto_1

    .line 520
    :cond_0
    invoke-virtual {v0}, Lcom/termux/app/ux/UxClickService;->isOverlayVisible()Z

    move-result v1

    if-nez v1, :cond_2

    invoke-virtual {v0}, Lcom/termux/app/ux/UxClickService;->showOverlay()Z

    move-result v1

    if-nez v1, :cond_2

    .line 521
    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object p2, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {p1, p2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 522
    const-string p2, "\u60ac\u6d6e\u5c42\u65e0\u6cd5\u663e\u793a"

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u539f\u56e0\uff1a"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    .line 523
    invoke-virtual {v0}, Lcom/termux/app/ux/UxClickService;->getOverlayError()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_1

    const-string v0, "\u672a\u77e5\u9519\u8bef"

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Lcom/termux/app/ux/UxClickService;->getOverlayError()Ljava/lang/String;

    move-result-object v0

    :goto_0
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "\n\n\u5148\u5141\u8bb8 Termux\u300c\u663e\u793a\u5728\u5176\u4ed6\u5e94\u7528\u4e0a\u5c42\u300d\uff0c\u518d\u8fd0\u884c\u914d\u7f6e\u3002"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 525
    const-string p2, "\u77e5\u9053\u4e86"

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 526
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 527
    return-void

    .line 529
    :cond_2
    invoke-virtual {v0, p1, p2}, Lcom/termux/app/ux/UxClickService;->play(Lcom/termux/app/ux/UxClickStore$Script;I)V

    .line 530
    invoke-direct {p0}, Lcom/termux/app/ux/UxAutoClickerPanel;->refreshState()V

    .line 531
    return-void

    .line 515
    :cond_3
    :goto_1
    invoke-direct {p0}, Lcom/termux/app/ux/UxAutoClickerPanel;->toggleOverlay()V

    .line 516
    return-void
.end method

.method private refreshState()V
    .locals 9

    .line 698
    iget-object v0, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickService;->isEnabled(Landroid/content/Context;)Z

    move-result v0

    .line 699
    invoke-static {}, Lcom/termux/app/ux/UxClickService;->get()Lcom/termux/app/ux/UxClickService;

    move-result-object v1

    .line 700
    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_0

    if-eqz v1, :cond_0

    const/4 v4, 0x1

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    .line 702
    :goto_0
    iget-object v5, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->statusDot:Landroid/widget/TextView;

    const v6, -0x1fcecf

    const v7, -0xd057b1

    if-eqz v5, :cond_2

    .line 703
    iget-object v5, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->statusDot:Landroid/widget/TextView;

    if-eqz v4, :cond_1

    const v8, -0xd057b1

    goto :goto_1

    :cond_1
    const v8, -0x1fcecf

    :goto_1
    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 705
    :cond_2
    iget-object v5, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->statusText:Landroid/widget/TextView;

    if-eqz v5, :cond_5

    .line 706
    iget-object v5, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->statusText:Landroid/widget/TextView;

    if-eqz v4, :cond_3

    const-string v0, "\u65e0\u969c\u788d\u670d\u52a1\u5df2\u5f00\u542f"

    goto :goto_2

    .line 707
    :cond_3
    if-eqz v0, :cond_4

    const-string v0, "\u65e0\u969c\u788d\u670d\u52a1\u672a\u5c31\u7eea"

    goto :goto_2

    :cond_4
    const-string v0, "\u65e0\u969c\u788d\u670d\u52a1\u672a\u5f00\u542f"

    .line 706
    :goto_2
    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 709
    :cond_5
    iget-object v0, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->enableBtn:Landroid/widget/TextView;

    const/16 v5, 0x8

    if-eqz v0, :cond_7

    .line 710
    iget-object v0, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->enableBtn:Landroid/widget/TextView;

    if-eqz v4, :cond_6

    const/16 v4, 0x8

    goto :goto_3

    :cond_6
    const/4 v4, 0x0

    :goto_3
    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 713
    :cond_7
    iget-object v0, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickOverlay;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v0

    .line 714
    iget-object v4, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->overlayDot:Landroid/widget/TextView;

    if-eqz v4, :cond_9

    .line 715
    iget-object v4, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->overlayDot:Landroid/widget/TextView;

    if-eqz v0, :cond_8

    const v6, -0xd057b1

    :cond_8
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 717
    :cond_9
    iget-object v4, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->overlayText:Landroid/widget/TextView;

    if-eqz v4, :cond_b

    .line 718
    iget-object v4, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->overlayText:Landroid/widget/TextView;

    if-eqz v0, :cond_a

    const-string v6, "\u60ac\u6d6e\u7a97\u6743\u9650\u5df2\u5f00\u542f"

    goto :goto_4

    :cond_a
    const-string v6, "\u7f3a\u5c11\u60ac\u6d6e\u7a97\u6743\u9650"

    :goto_4
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 720
    :cond_b
    nop

    .line 721
    iget-object v4, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->content:Landroid/widget/LinearLayout;

    if-eqz v4, :cond_c

    .line 722
    iget-object v4, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->content:Landroid/widget/LinearLayout;

    const-string v6, "ux_click_overlay_btn"

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v4

    goto :goto_5

    .line 721
    :cond_c
    const/4 v4, 0x0

    .line 724
    :goto_5
    if-eqz v4, :cond_e

    .line 725
    if-eqz v0, :cond_d

    const/16 v0, 0x8

    goto :goto_6

    :cond_d
    const/4 v0, 0x0

    :goto_6
    invoke-virtual {v4, v0}, Landroid/view/View;->setVisibility(I)V

    .line 730
    :cond_e
    if-eqz v1, :cond_f

    invoke-virtual {v1}, Lcom/termux/app/ux/UxClickService;->isOverlayVisible()Z

    move-result v0

    if-eqz v0, :cond_f

    const/4 v0, 0x1

    goto :goto_7

    :cond_f
    const/4 v0, 0x0

    .line 731
    :goto_7
    if-eqz v1, :cond_10

    invoke-virtual {v1}, Lcom/termux/app/ux/UxClickService;->isRunning()Z

    move-result v4

    if-eqz v4, :cond_10

    goto :goto_8

    :cond_10
    const/4 v2, 0x0

    .line 732
    :goto_8
    if-nez v1, :cond_11

    const/4 v1, 0x0

    goto :goto_9

    :cond_11
    invoke-virtual {v1}, Lcom/termux/app/ux/UxClickService;->getMode()I

    move-result v1

    .line 733
    :goto_9
    iget-object v4, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->startBtn:Landroid/widget/TextView;

    if-eqz v4, :cond_15

    .line 734
    iget-object v4, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->startBtn:Landroid/widget/TextView;

    if-eqz v0, :cond_12

    const-string v6, "\u5173\u95ed"

    goto :goto_a

    :cond_12
    const-string v6, "\u542f\u52a8"

    :goto_a
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 737
    iget-object v4, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->startBtn:Landroid/widget/TextView;

    if-eqz v0, :cond_13

    iget v6, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->textMain:I

    const/16 v8, 0x14

    invoke-direct {p0, v6, v8}, Lcom/termux/app/ux/UxAutoClickerPanel;->withAlpha(II)I

    move-result v6

    goto :goto_b

    :cond_13
    iget v6, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->accent:I

    :goto_b
    const/high16 v8, 0x41600000    # 14.0f

    invoke-direct {p0, v6, v8, v3}, Lcom/termux/app/ux/UxAutoClickerPanel;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 738
    iget-object v4, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->startBtn:Landroid/widget/TextView;

    if-eqz v0, :cond_14

    iget v6, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->textMain:I

    goto :goto_c

    :cond_14
    const/4 v6, -0x1

    :goto_c
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 742
    :cond_15
    iget-object v4, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->stopBtn:Landroid/widget/TextView;

    if-eqz v4, :cond_17

    .line 743
    iget-object v4, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->stopBtn:Landroid/widget/TextView;

    if-eqz v2, :cond_16

    goto :goto_d

    :cond_16
    const/16 v3, 0x8

    :goto_d
    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 745
    :cond_17
    iget-object v3, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->overlayState:Landroid/widget/TextView;

    if-eqz v3, :cond_1c

    .line 746
    if-nez v0, :cond_18

    .line 747
    iget-object v1, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->overlayState:Landroid/widget/TextView;

    const-string v3, "\u672a\u542f\u52a8"

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_f

    .line 748
    :cond_18
    if-eqz v2, :cond_1a

    .line 749
    iget-object v3, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->overlayState:Landroid/widget/TextView;

    if-nez v1, :cond_19

    .line 750
    const-string v1, "\u8fd0\u884c\u4e2d \u00b7 \u5355\u70b9\u6a21\u5f0f"

    goto :goto_e

    :cond_19
    const-string v1, "\u8fd0\u884c\u4e2d \u00b7 \u591a\u70b9\u6a21\u5f0f"

    .line 749
    :goto_e
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_f

    .line 752
    :cond_1a
    iget-object v1, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->overlayState:Landroid/widget/TextView;

    const-string v3, "\u5df2\u542f\u52a8 \u00b7 \u5f85\u547d"

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 754
    :goto_f
    iget-object v1, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->overlayState:Landroid/widget/TextView;

    if-eqz v2, :cond_1b

    const v3, -0xd057b1

    goto :goto_10

    :cond_1b
    iget v3, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->textDim:I

    :goto_10
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 756
    :cond_1c
    iget-object v1, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->ctlDot:Landroid/widget/TextView;

    if-eqz v1, :cond_1f

    .line 757
    iget-object v1, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->ctlDot:Landroid/widget/TextView;

    if-eqz v2, :cond_1d

    goto :goto_11

    .line 758
    :cond_1d
    if-eqz v0, :cond_1e

    iget v7, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->accent:I

    goto :goto_11

    :cond_1e
    iget v0, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->textDim:I

    const/16 v2, 0x59

    invoke-direct {p0, v0, v2}, Lcom/termux/app/ux/UxAutoClickerPanel;->withAlpha(II)I

    move-result v7

    .line 757
    :goto_11
    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 760
    :cond_1f
    return-void
.end method

.method private renameScript(Lcom/termux/app/ux/UxClickStore$Script;)V
    .locals 3

    .line 555
    new-instance v0, Landroid/widget/EditText;

    iget-object v1, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 556
    iget-object v1, p1, Lcom/termux/app/ux/UxClickStore$Script;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 557
    iget-object v1, p1, Lcom/termux/app/ux/UxClickStore$Script;->name:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSelection(I)V

    .line 558
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setInputType(I)V

    .line 559
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 560
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 561
    const-string v2, "\u91cd\u547d\u540d\u914d\u7f6e"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 562
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/termux/app/ux/UxAutoClickerPanel$12;

    invoke-direct {v2, p0, v0, p1}, Lcom/termux/app/ux/UxAutoClickerPanel$12;-><init>(Lcom/termux/app/ux/UxAutoClickerPanel;Landroid/widget/EditText;Lcom/termux/app/ux/UxClickStore$Script;)V

    .line 563
    const-string p1, "\u4fdd\u5b58"

    invoke-virtual {v1, p1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 574
    const-string v0, "\u53d6\u6d88"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 575
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 576
    return-void
.end method

.method private resolveTheme()V
    .locals 3

    .line 777
    iget-object v0, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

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

    .line 779
    :goto_0
    if-eqz v0, :cond_1

    const v1, -0xf1efed

    goto :goto_1

    :cond_1
    const v1, -0xa0908

    :goto_1
    const-string v2, "uxBg"

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/UxAutoClickerPanel;->themeColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->pageBg:I

    .line 780
    if-eqz v0, :cond_2

    const v1, -0xe8e5e1

    goto :goto_2

    :cond_2
    const/4 v1, -0x1

    :goto_2
    const-string v2, "uxSurface"

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/UxAutoClickerPanel;->themeColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->cardBg:I

    .line 781
    if-eqz v0, :cond_3

    const v1, -0xd9d4cd

    goto :goto_3

    :cond_3
    const v1, -0x191714

    :goto_3
    const-string v2, "uxDivider"

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/UxAutoClickerPanel;->themeColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->stroke:I

    .line 782
    if-eqz v0, :cond_4

    const v1, -0xd0b09

    goto :goto_4

    :cond_4
    const v1, -0xeeebe8

    :goto_4
    const-string v2, "uxText"

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/UxAutoClickerPanel;->themeColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->textMain:I

    .line 783
    if-eqz v0, :cond_5

    const v0, -0x675d4d

    goto :goto_5

    :cond_5
    const v0, -0x948d80

    :goto_5
    const-string v1, "uxTextSecondary"

    invoke-direct {p0, v1, v0}, Lcom/termux/app/ux/UxAutoClickerPanel;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->textDim:I

    .line 784
    const-string v0, "colorPrimary"

    const v1, -0xc47d0a

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxAutoClickerPanel;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->accent:I

    .line 785
    return-void
.end method

.method private round(IFI)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 831
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 832
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 833
    invoke-direct {p0, p2}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 834
    if-eqz p3, :cond_0

    .line 835
    const/high16 p1, 0x3f800000    # 1.0f

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result p1

    const/4 p2, 0x1

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-virtual {v0, p1, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 837
    :cond_0
    return-object v0
.end method

.method private scriptCard(Lcom/termux/app/ux/UxClickStore$Script;Z)Landroid/view/View;
    .locals 12

    .line 623
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 624
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 625
    iget v2, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->cardBg:I

    const/high16 v3, 0x41800000    # 16.0f

    iget v4, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->stroke:I

    invoke-direct {p0, v2, v3, v4}, Lcom/termux/app/ux/UxAutoClickerPanel;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 626
    const/high16 v2, 0x41600000    # 14.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result v2

    const/high16 v3, 0x41400000    # 12.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result v4

    const/high16 v5, 0x41200000    # 10.0f

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result v5

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result v3

    invoke-virtual {v0, v2, v4, v5, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 627
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 628
    const/high16 v5, 0x41000000    # 8.0f

    const/4 v6, 0x0

    if-eqz p2, :cond_0

    const/4 p2, 0x0

    goto :goto_0

    :cond_0
    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result p2

    :goto_0
    iput p2, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 629
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 631
    new-instance p2, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {p2, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 632
    invoke-virtual {p2, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 633
    const/16 v2, 0x10

    invoke-virtual {p2, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 634
    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 636
    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v8, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v7, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 637
    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 638
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v1, v6, v4, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p2, v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 640
    new-instance v1, Landroid/widget/TextView;

    iget-object v8, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 641
    iget-object v8, p1, Lcom/termux/app/ux/UxClickStore$Script;->name:Ljava/lang/String;

    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 642
    const/high16 v8, 0x41680000    # 14.5f

    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 643
    iget v8, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->textMain:I

    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 644
    const-string v8, "sans-serif-medium"

    invoke-static {v8, v6}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v8

    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 645
    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 647
    new-instance v1, Landroid/widget/TextView;

    iget-object v8, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 648
    invoke-virtual {p1}, Lcom/termux/app/ux/UxClickStore$Script;->swipes()I

    move-result v8

    .line 649
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v10, p1, Lcom/termux/app/ux/UxClickStore$Script;->points:Ljava/util/List;

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " \u6b65"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    if-lez v8, :cond_1

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "\uff08\u542b "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v10, " \u6ed1\u52a8\uff09"

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    goto :goto_1

    :cond_1
    const-string v8, ""

    :goto_1
    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " \u00b7 \u6bcf\u8f6e\u7ea6 "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    .line 650
    invoke-virtual {p1}, Lcom/termux/app/ux/UxClickStore$Script;->duration()I

    move-result v9

    invoke-direct {p0, v9}, Lcom/termux/app/ux/UxAutoClickerPanel;->seconds(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 649
    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 651
    const/high16 v8, 0x41380000    # 11.5f

    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 652
    iget v8, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->textDim:I

    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 653
    const/high16 v8, 0x40000000    # 2.0f

    invoke-direct {p0, v8}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result v8

    invoke-virtual {v1, v6, v8, v6, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 654
    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 656
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v7, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 657
    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 658
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 659
    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result v2

    invoke-virtual {v1, v2, v6, v6, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 660
    invoke-virtual {p2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 662
    iget p2, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->accent:I

    const/16 v2, 0x22

    invoke-direct {p0, p2, v2}, Lcom/termux/app/ux/UxAutoClickerPanel;->withAlpha(II)I

    move-result p2

    iget v2, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->accent:I

    const-string v5, "\u25b6 \u4e00\u6b21"

    invoke-direct {p0, v5, p2, v2}, Lcom/termux/app/ux/UxAutoClickerPanel;->pill(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p2

    .line 663
    new-instance v2, Lcom/termux/app/ux/UxAutoClickerPanel$14;

    invoke-direct {v2, p0, p1}, Lcom/termux/app/ux/UxAutoClickerPanel$14;-><init>(Lcom/termux/app/ux/UxAutoClickerPanel;Lcom/termux/app/ux/UxClickStore$Script;)V

    invoke-virtual {p2, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 669
    invoke-virtual {v1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 671
    const-string p2, "\u221e \u5faa\u73af"

    iget v2, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->accent:I

    invoke-direct {p0, p2, v2, v3}, Lcom/termux/app/ux/UxAutoClickerPanel;->pill(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p2

    .line 672
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 673
    const/high16 v3, 0x40c00000    # 6.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result v5

    iput v5, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 674
    invoke-virtual {p2, v2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 675
    new-instance v2, Lcom/termux/app/ux/UxAutoClickerPanel$15;

    invoke-direct {v2, p0, p1}, Lcom/termux/app/ux/UxAutoClickerPanel$15;-><init>(Lcom/termux/app/ux/UxAutoClickerPanel;Lcom/termux/app/ux/UxClickStore$Script;)V

    invoke-virtual {p2, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 681
    invoke-virtual {v1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 683
    iget p2, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->textDim:I

    const/16 v2, 0x1e

    invoke-direct {p0, p2, v2}, Lcom/termux/app/ux/UxAutoClickerPanel;->withAlpha(II)I

    move-result p2

    iget v2, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->textDim:I

    const-string v5, "\u22ef"

    invoke-direct {p0, v5, p2, v2}, Lcom/termux/app/ux/UxAutoClickerPanel;->pill(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p2

    .line 684
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 685
    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 686
    invoke-virtual {p2, v2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 687
    new-instance v2, Lcom/termux/app/ux/UxAutoClickerPanel$16;

    invoke-direct {v2, p0, p1}, Lcom/termux/app/ux/UxAutoClickerPanel$16;-><init>(Lcom/termux/app/ux/UxAutoClickerPanel;Lcom/termux/app/ux/UxClickStore$Script;)V

    invoke-virtual {p2, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 693
    invoke-virtual {v1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 694
    return-object v0
.end method

.method private scriptMenu(Lcom/termux/app/ux/UxClickStore$Script;)V
    .locals 4

    .line 534
    const-string v0, "\u91cd\u547d\u540d"

    const-string v1, "\u5220\u9664"

    const-string v2, "\u8fd0\u884c\u4e00\u6b21"

    const-string v3, "\u65e0\u9650\u5faa\u73af"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 535
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v2, p1, Lcom/termux/app/ux/UxClickStore$Script;->name:Ljava/lang/String;

    .line 536
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/termux/app/ux/UxAutoClickerPanel$11;

    invoke-direct {v2, p0, p1}, Lcom/termux/app/ux/UxAutoClickerPanel$11;-><init>(Lcom/termux/app/ux/UxAutoClickerPanel;Lcom/termux/app/ux/UxClickStore$Script;)V

    .line 537
    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 551
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 552
    return-void
.end method

.method private scrollToList()V
    .locals 2

    .line 501
    iget-object v0, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->scroll:Landroid/widget/ScrollView;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->listBox:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    goto :goto_0

    .line 504
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->scroll:Landroid/widget/ScrollView;

    new-instance v1, Lcom/termux/app/ux/UxAutoClickerPanel$10;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxAutoClickerPanel$10;-><init>(Lcom/termux/app/ux/UxAutoClickerPanel;)V

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    .line 510
    return-void

    .line 502
    :cond_1
    :goto_0
    return-void
.end method

.method private seconds(I)Ljava/lang/String;
    .locals 3

    .line 845
    const/16 v0, 0x3e8

    if-ge p1, v0, :cond_0

    .line 846
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " \u6beb\u79d2"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 848
    :cond_0
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    int-to-float p1, p1

    const/high16 v1, 0x447a0000    # 1000.0f

    div-float/2addr p1, v1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string p1, "%.1f \u79d2"

    invoke-static {v0, p1, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 4

    .line 809
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 810
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 811
    const/high16 p1, 0x41400000    # 12.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 812
    iget p1, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->textDim:I

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 813
    const-string p1, "sans-serif-medium"

    const/4 v1, 0x0

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 814
    const/high16 p1, 0x40800000    # 4.0f

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result v1

    const/high16 v2, 0x41600000    # 14.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result v2

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result p1

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result v3

    invoke-virtual {v0, v1, v2, p1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 815
    return-object v0
.end method

.method private showGuide()V
    .locals 3

    .line 482
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 483
    const-string v1, "\u60ac\u6d6e\u63a7\u5236\u5668\u600e\u4e48\u7528"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 484
    const-string v1, "1. \u70b9\u300c\u542f\u52a8\u300d\uff0c\u5c4f\u5e55\u8fb9\u7f18\u4f1a\u51fa\u73b0\u4e00\u4e2a\u56db\u5bab\u683c\u5706\u89d2\u6309\u94ae\u3002\n2. \u957f\u6309\u53ef\u628a\u5b83\u62d6\u5230\u4efb\u4f55\u4f4d\u7f6e\uff0c\u677e\u624b\u540e\u81ea\u52a8\u8d34\u8fb9\u3002\n3. \u70b9\u4e00\u4e0b\u5c55\u5f00\u83dc\u5355\uff1a\u5207\u300c\u5355\u70b9 / \u591a\u70b9\u300d\u3001\u8c03\u95f4\u9694\u4e0e\u5faa\u73af\u3001\u5f00\u59cb\u6216\u505c\u6b62\u3002\n\n\u5355\u70b9\u6a21\u5f0f\uff1a\u5c4f\u5e55\u4e0a\u6709\u4e2a\u84dd\u8272\u5706\u5708\uff0c\u628a\u5b83\u62d6\u5230\u8981\u70b9\u7684\u4f4d\u7f6e\uff0c\u56de\u83dc\u5355\u70b9\u300c\u5f00\u59cb\u300d\u5c31\u4f1a\u6309\u95f4\u9694\u4e00\u76f4\u70b9\u3002\n\n\u591a\u70b9\u6a21\u5f0f\uff1a\u5728\u83dc\u5355\u91cc\u70b9\u300c\u5f55\u5236\u65b0\u914d\u7f6e\u300d\uff0c\u6309\u63d0\u793a\u628a\u4e00\u4e32\u64cd\u4f5c\u505a\u4e00\u904d\uff0c\u518d\u56de\u5230\u300c\u6211\u7684\u914d\u7f6e\u300d\u91cc\u56de\u653e\u3002\u5f55\u5236\u65f6\u70b9\u4e00\u4e0b\u662f\u70b9\u51fb\uff0c\u6309\u4f4f\u5212\u4e00\u4e0b\u662f\u6ed1\u52a8\uff0c\u6ed1\u52a8\u7684\u65b9\u5411\u548c\u65f6\u957f\u90fd\u4f1a\u6309\u4f60\u7684\u624b\u52bf\u56de\u653e\u3002\n\n\u8981\u6309\u63a7\u4ef6\u5f55\u5236\uff08\u9875\u9762\u52a0\u8f7d\u6162\u3001\u6309\u94ae\u4f1a\u632a\u4f4d\u3001\u53ef\u80fd\u88ab\u5f39\u7a97\u906e\u4f4f\uff09\uff0c\u7528\u5de5\u5177\u9875\u7684\u300c\u667a\u80fd\u5f55\u5236\u300d\uff0c\u4e24\u8005\u4e92\u4e0d\u5f71\u54cd\u3002\n\n\u83dc\u5355\u91cc\u7684\u300c\u70b9\u51fb\u6807\u8bb0\u300d\u53ef\u4ee5\u6536\u8d77\u84dd\u8272\u5706\u5708\uff0c\u4e0d\u9700\u8981\u65f6\u773c\u4e0d\u89c1\u4e3a\u51c0\u3002"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 495
    const-string v1, "\u77e5\u9053\u4e86"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 496
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 497
    return-void
.end method

.method private stopWatching()V
    .locals 2

    .line 102
    iget-object v0, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->scroll:Landroid/widget/ScrollView;

    if-eqz v0, :cond_0

    .line 103
    iget-object v0, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->scroll:Landroid/widget/ScrollView;

    iget-object v1, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->ticker:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 105
    :cond_0
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/termux/app/ux/UxClickService;->bindUi(Lcom/termux/app/ux/UxClickService$Ui;)V

    .line 106
    return-void
.end method

.method private themeColor(Ljava/lang/String;I)I
    .locals 3

    .line 789
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "attr"

    iget-object v2, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v2}, Lcom/termux/app/ux/UxShellActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 790
    if-nez p1, :cond_0

    .line 791
    return p2

    .line 793
    :cond_0
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 794
    iget-object v1, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v1}, Lcom/termux/app/ux/UxShellActivity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, p1, v0, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 795
    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1c

    if-lt p1, v1, :cond_1

    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1f

    if-gt p1, v1, :cond_1

    .line 797
    iget p1, v0, Landroid/util/TypedValue;->data:I

    return p1

    .line 799
    :cond_1
    iget p1, v0, Landroid/util/TypedValue;->resourceId:I

    if-eqz p1, :cond_2

    .line 800
    iget-object p1, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {p1}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    iget v0, v0, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    .line 804
    :cond_2
    goto :goto_0

    .line 803
    :catchall_0
    move-exception p1

    .line 805
    :goto_0
    return p2
.end method

.method private toggleOverlay()V
    .locals 5

    .line 429
    invoke-static {}, Lcom/termux/app/ux/UxClickService;->get()Lcom/termux/app/ux/UxClickService;

    move-result-object v0

    .line 430
    iget-object v1, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v1}, Lcom/termux/app/ux/UxClickService;->isEnabled(Landroid/content/Context;)Z

    move-result v1

    const-string v2, "\u53d6\u6d88"

    const-string v3, "\u53bb\u8bbe\u7f6e"

    const/4 v4, 0x0

    if-eqz v1, :cond_5

    if-nez v0, :cond_0

    goto/16 :goto_0

    .line 446
    :cond_0
    invoke-virtual {v0}, Lcom/termux/app/ux/UxClickService;->isOverlayVisible()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 447
    invoke-virtual {v0}, Lcom/termux/app/ux/UxClickService;->hideOverlay()V

    .line 448
    invoke-direct {p0}, Lcom/termux/app/ux/UxAutoClickerPanel;->refreshState()V

    .line 449
    return-void

    .line 451
    :cond_1
    iget-object v1, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v1}, Lcom/termux/app/ux/UxClickOverlay;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 452
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 453
    const-string v1, "\u9700\u8981\u60ac\u6d6e\u7a97\u6743\u9650"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 454
    const-string v1, "\u60ac\u6d6e\u6309\u94ae\u548c\u83dc\u5355\u9700\u8981\u300c\u663e\u793a\u5728\u5176\u4ed6\u5e94\u7528\u4e0a\u5c42\u300d\u6743\u9650\u3002\n\n\u5728\u7cfb\u7edf\u8bbe\u7f6e\u91cc\u5141\u8bb8 Termux \u663e\u793a\u5728\u5176\u4ed6\u5e94\u7528\u4e0a\u5c42\uff0c\u7136\u540e\u56de\u5230\u8fd9\u91cc\u70b9\u300c\u542f\u52a8\u300d\u3002"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/termux/app/ux/UxAutoClickerPanel$9;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxAutoClickerPanel$9;-><init>(Lcom/termux/app/ux/UxAutoClickerPanel;)V

    .line 456
    invoke-virtual {v0, v3, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 462
    invoke-virtual {v0, v2, v4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 463
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 464
    return-void

    .line 466
    :cond_2
    invoke-virtual {v0}, Lcom/termux/app/ux/UxClickService;->showOverlay()Z

    move-result v1

    if-nez v1, :cond_4

    .line 467
    invoke-virtual {v0}, Lcom/termux/app/ux/UxClickService;->getOverlayError()Ljava/lang/String;

    move-result-object v0

    .line 468
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 469
    const-string v2, "\u60ac\u6d6e\u5c42\u65e0\u6cd5\u663e\u793a"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u539f\u56e0\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 470
    if-nez v0, :cond_3

    const-string v0, "\u672a\u77e5\u9519\u8bef"

    :cond_3
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\n\n\u5982\u679c\u786e\u5b9e\u662f\u6743\u9650\u95ee\u9898\uff0c\u8bf7\u5728\u7cfb\u7edf\u8bbe\u7f6e\u91cc\u5141\u8bb8 Termux\u300c\u663e\u793a\u5728\u5176\u4ed6\u5e94\u7528\u4e0a\u5c42\u300d\uff0c\u7136\u540e\u518d\u8bd5\u4e00\u6b21\u3002"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 473
    const-string v1, "\u77e5\u9053\u4e86"

    invoke-virtual {v0, v1, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 474
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 475
    return-void

    .line 477
    :cond_4
    invoke-direct {p0}, Lcom/termux/app/ux/UxAutoClickerPanel;->refreshState()V

    .line 478
    return-void

    .line 431
    :cond_5
    :goto_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 432
    const-string v1, "\u5148\u5f00\u542f\u65e0\u969c\u788d\u670d\u52a1"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 433
    const-string v1, "\u81ea\u52a8\u70b9\u51fb\u9700\u8981\u300c\u65e0\u969c\u788d\u300d\u6743\u9650\u6765\u6a21\u62df\u89e6\u6478\u3002\n\n\u53bb\u8bbe\u7f6e\u91cc\u627e\u5230\u300c\u5df2\u4e0b\u8f7d\u7684\u670d\u52a1 / \u5df2\u5b89\u88c5\u7684\u5e94\u7528 \u2192 Termux\u300d\u5e76\u6253\u5f00\uff0c\u518d\u56de\u5230\u8fd9\u91cc\u5c31\u80fd\u4f7f\u7528\u4e86\u3002"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/termux/app/ux/UxAutoClickerPanel$8;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxAutoClickerPanel$8;-><init>(Lcom/termux/app/ux/UxAutoClickerPanel;)V

    .line 436
    invoke-virtual {v0, v3, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 442
    invoke-virtual {v0, v2, v4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 443
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 444
    return-void
.end method

.method private withAlpha(II)I
    .locals 1

    .line 841
    const v0, 0xffffff

    and-int/2addr p1, v0

    shl-int/lit8 p2, p2, 0x18

    or-int/2addr p1, p2

    return p1
.end method


# virtual methods
.method public getView()Landroid/view/View;
    .locals 1

    .line 77
    iget-object v0, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->scroll:Landroid/widget/ScrollView;

    return-object v0
.end method

.method public onBackPressed()Z
    .locals 1

    .line 97
    invoke-direct {p0}, Lcom/termux/app/ux/UxAutoClickerPanel;->stopWatching()V

    .line 98
    const/4 v0, 0x0

    return v0
.end method

.method public onHide()V
    .locals 2

    .line 90
    iget-object v0, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->scroll:Landroid/widget/ScrollView;

    if-eqz v0, :cond_0

    .line 91
    iget-object v0, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->scroll:Landroid/widget/ScrollView;

    iget-object v1, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->ticker:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 93
    :cond_0
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/termux/app/ux/UxClickService;->bindUi(Lcom/termux/app/ux/UxClickService$Ui;)V

    .line 94
    return-void
.end method

.method public onPlayStateChanged(Z)V
    .locals 0

    .line 771
    invoke-direct {p0}, Lcom/termux/app/ux/UxAutoClickerPanel;->refreshState()V

    .line 772
    return-void
.end method

.method public onScriptsChanged()V
    .locals 0

    .line 766
    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutoClickerPanel;->reload()V

    .line 767
    return-void
.end method

.method public onShow()V
    .locals 4

    .line 81
    invoke-static {p0}, Lcom/termux/app/ux/UxClickService;->bindUi(Lcom/termux/app/ux/UxClickService$Ui;)V

    .line 82
    invoke-virtual {p0}, Lcom/termux/app/ux/UxAutoClickerPanel;->reload()V

    .line 83
    iget-object v0, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->scroll:Landroid/widget/ScrollView;

    if-eqz v0, :cond_0

    .line 84
    iget-object v0, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->scroll:Landroid/widget/ScrollView;

    iget-object v1, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->ticker:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 85
    iget-object v0, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->scroll:Landroid/widget/ScrollView;

    iget-object v1, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->ticker:Ljava/lang/Runnable;

    const-wide/16 v2, 0x4b0

    invoke-virtual {v0, v1, v2, v3}, Landroid/widget/ScrollView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 87
    :cond_0
    return-void
.end method

.method public reload()V
    .locals 6

    .line 596
    iget-object v0, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->scripts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 597
    iget-object v0, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->scripts:Ljava/util/List;

    iget-object v1, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v1}, Lcom/termux/app/ux/UxClickStore;->load(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 598
    iget-object v0, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->listBox:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    .line 599
    return-void

    .line 601
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->listBox:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 602
    iget-object v0, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->scripts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 603
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 604
    const-string v1, "\u8fd8\u6ca1\u6709\u914d\u7f6e\u3002\u542f\u52a8\u60ac\u6d6e\u63a7\u5236\u5668\u540e\u5728\u83dc\u5355\u91cc\u70b9\u300c\u5f55\u5236\u65b0\u914d\u7f6e\u300d\u3002"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 605
    const/high16 v1, 0x41480000    # 12.5f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 606
    iget v1, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->textDim:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 607
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 608
    iget v1, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->cardBg:I

    const/high16 v2, 0x41800000    # 16.0f

    iget v3, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->stroke:I

    invoke-direct {p0, v1, v2, v3}, Lcom/termux/app/ux/UxAutoClickerPanel;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 609
    const/high16 v1, 0x41600000    # 14.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result v2

    const/high16 v3, 0x41a00000    # 20.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result v1

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result v3

    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 610
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 611
    const/high16 v2, 0x41000000    # 8.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxAutoClickerPanel;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 612
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 613
    iget-object v1, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->listBox:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 614
    goto :goto_2

    .line 615
    :cond_1
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->scripts:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 616
    iget-object v2, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->listBox:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->scripts:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/termux/app/ux/UxClickStore$Script;

    iget-object v4, p0, Lcom/termux/app/ux/UxAutoClickerPanel;->scripts:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    const/4 v5, 0x1

    sub-int/2addr v4, v5

    if-ne v1, v4, :cond_2

    goto :goto_1

    :cond_2
    const/4 v5, 0x0

    :goto_1
    invoke-direct {p0, v3, v5}, Lcom/termux/app/ux/UxAutoClickerPanel;->scriptCard(Lcom/termux/app/ux/UxClickStore$Script;Z)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 615
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 619
    :cond_3
    :goto_2
    invoke-direct {p0}, Lcom/termux/app/ux/UxAutoClickerPanel;->refreshState()V

    .line 620
    return-void
.end method
