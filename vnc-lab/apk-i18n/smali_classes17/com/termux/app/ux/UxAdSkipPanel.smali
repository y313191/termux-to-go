.class public Lcom/termux/app/ux/UxAdSkipPanel;
.super Ljava/lang/Object;
.source "UxAdSkipPanel.java"


# instance fields
.field private accent:I

.field private final act:Lcom/termux/app/ux/UxShellActivity;

.field private blacklistVal:Landroid/widget/TextView;

.field private cachedLabel:Ljava/lang/String;

.field private cachedPkg:Ljava/lang/String;

.field private cardBg:I

.field private cfg:Lcom/termux/app/ux/UxAdSkipStore$Config;

.field private content:Landroid/widget/LinearLayout;

.field private countVal:Landroid/widget/TextView;

.field private dot:Landroid/widget/TextView;

.field private enableBtn:Landroid/widget/TextView;

.field private intervalVal:Landroid/widget/TextView;

.field private lastAppVal:Landroid/widget/TextView;

.field private lastPkgVal:Landroid/widget/TextView;

.field private lastTimeVal:Landroid/widget/TextView;

.field private final onBack:Ljava/lang/Runnable;

.field private pageBg:I

.field private scroll:Landroid/widget/ScrollView;

.field private status:Landroid/widget/TextView;

.field private stroke:I

.field private switchBtn:Landroid/widget/TextView;

.field private textDim:I

.field private textMain:I

.field private final ticker:Ljava/lang/Runnable;

.field private windowVal:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Lcom/termux/app/ux/UxShellActivity;Ljava/lang/Runnable;)V
    .locals 1

    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 65
    new-instance v0, Lcom/termux/app/ux/UxAdSkipPanel$1;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/UxAdSkipPanel$1;-><init>(Lcom/termux/app/ux/UxAdSkipPanel;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxAdSkipPanel;->ticker:Ljava/lang/Runnable;

    .line 76
    iput-object p1, p0, Lcom/termux/app/ux/UxAdSkipPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    .line 77
    iput-object p2, p0, Lcom/termux/app/ux/UxAdSkipPanel;->onBack:Ljava/lang/Runnable;

    .line 78
    invoke-direct {p0}, Lcom/termux/app/ux/UxAdSkipPanel;->build()V

    .line 79
    return-void
.end method

.method static synthetic access$000(Lcom/termux/app/ux/UxAdSkipPanel;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Lcom/termux/app/ux/UxAdSkipPanel;->refresh()V

    return-void
.end method

.method static synthetic access$100(Lcom/termux/app/ux/UxAdSkipPanel;)Landroid/widget/ScrollView;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/termux/app/ux/UxAdSkipPanel;->scroll:Landroid/widget/ScrollView;

    return-object p0
.end method

.method static synthetic access$200(Lcom/termux/app/ux/UxAdSkipPanel;)Ljava/lang/Runnable;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/termux/app/ux/UxAdSkipPanel;->onBack:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$300(Lcom/termux/app/ux/UxAdSkipPanel;)Lcom/termux/app/ux/UxShellActivity;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/termux/app/ux/UxAdSkipPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    return-object p0
.end method

.method static synthetic access$400(Lcom/termux/app/ux/UxAdSkipPanel;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Lcom/termux/app/ux/UxAdSkipPanel;->toggleSwitch()V

    return-void
.end method

.method static synthetic access$500(Lcom/termux/app/ux/UxAdSkipPanel;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Lcom/termux/app/ux/UxAdSkipPanel;->editWindow()V

    return-void
.end method

.method static synthetic access$600(Lcom/termux/app/ux/UxAdSkipPanel;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Lcom/termux/app/ux/UxAdSkipPanel;->editInterval()V

    return-void
.end method

.method static synthetic access$700(Lcom/termux/app/ux/UxAdSkipPanel;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Lcom/termux/app/ux/UxAdSkipPanel;->editBlacklist()V

    return-void
.end method

.method static synthetic access$800(Lcom/termux/app/ux/UxAdSkipPanel;)Lcom/termux/app/ux/UxAdSkipStore$Config;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/termux/app/ux/UxAdSkipPanel;->cfg:Lcom/termux/app/ux/UxAdSkipStore$Config;

    return-object p0
.end method

.method static synthetic access$900(Lcom/termux/app/ux/UxAdSkipPanel;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Lcom/termux/app/ux/UxAdSkipPanel;->save()V

    return-void
.end method

.method private addSettingRow(Landroid/widget/LinearLayout;Landroid/view/View;I)V
    .locals 3

    .line 268
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 269
    iput p3, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 270
    invoke-virtual {p2, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 271
    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 272
    return-void
.end method

.method private bigButton(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 4

    .line 632
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxAdSkipPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 633
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 634
    const/high16 p1, 0x41700000    # 15.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 635
    const-string p1, "sans-serif-medium"

    const/4 v1, 0x0

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 636
    const/4 p1, -0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 637
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 638
    iget-object p1, p0, Lcom/termux/app/ux/UxAdSkipPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    sget v2, Lcom/termux/app/ux/UxTokens;->INK:I

    const/16 v3, 0x3e7

    invoke-static {p1, v2, v3}, Lcom/termux/app/ux/UxTokens;->solid(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 639
    const/high16 p1, 0x41300000    # 11.0f

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxAdSkipPanel;->dp(F)I

    move-result v2

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxAdSkipPanel;->dp(F)I

    move-result p1

    invoke-virtual {v0, v1, v2, v1, p1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 640
    return-object v0
.end method

.method private build()V
    .locals 9

    .line 102
    invoke-direct {p0}, Lcom/termux/app/ux/UxAdSkipPanel;->resolveTheme()V

    .line 103
    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxAdSkipStore;->load(Landroid/content/Context;)Lcom/termux/app/ux/UxAdSkipStore$Config;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/app/ux/UxAdSkipPanel;->cfg:Lcom/termux/app/ux/UxAdSkipStore$Config;

    .line 105
    new-instance v0, Landroid/widget/ScrollView;

    iget-object v1, p0, Lcom/termux/app/ux/UxAdSkipPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxAdSkipPanel;->scroll:Landroid/widget/ScrollView;

    .line 106
    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipPanel;->scroll:Landroid/widget/ScrollView;

    iget v1, p0, Lcom/termux/app/ux/UxAdSkipPanel;->pageBg:I

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 107
    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipPanel;->scroll:Landroid/widget/ScrollView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 108
    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipPanel;->scroll:Landroid/widget/ScrollView;

    const-string v2, "ux_adskip_panel"

    invoke-virtual {v0, v2}, Landroid/widget/ScrollView;->setTag(Ljava/lang/Object;)V

    .line 110
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/termux/app/ux/UxAdSkipPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxAdSkipPanel;->content:Landroid/widget/LinearLayout;

    .line 111
    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipPanel;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 112
    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipPanel;->content:Landroid/widget/LinearLayout;

    const/high16 v2, 0x41800000    # 16.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxAdSkipPanel;->dp(F)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxAdSkipPanel;->dp(F)I

    move-result v2

    const/high16 v4, 0x41f00000    # 30.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxAdSkipPanel;->dp(F)I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {v0, v3, v5, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 113
    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipPanel;->scroll:Landroid/widget/ScrollView;

    iget-object v2, p0, Lcom/termux/app/ux/UxAdSkipPanel;->content:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/view/ViewGroup$LayoutParams;

    const/4 v4, -0x1

    const/4 v6, -0x2

    invoke-direct {v3, v4, v6}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 115
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/termux/app/ux/UxAdSkipPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 116
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 117
    const/high16 v1, 0x40800000    # 4.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxAdSkipPanel;->dp(F)I

    move-result v2

    const/high16 v3, 0x41600000    # 14.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxAdSkipPanel;->dp(F)I

    move-result v3

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxAdSkipPanel;->dp(F)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxAdSkipPanel;->dp(F)I

    move-result v1

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 119
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/termux/app/ux/UxAdSkipPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 120
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 121
    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 123
    new-instance v2, Landroid/widget/ImageView;

    iget-object v3, p0, Lcom/termux/app/ux/UxAdSkipPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v3}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 124
    const-string v3, "\u8fd4\u56de"

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 125
    iget-object v3, p0, Lcom/termux/app/ux/UxAdSkipPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v3}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    iget-object v4, p0, Lcom/termux/app/ux/UxAdSkipPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    .line 126
    invoke-virtual {v4}, Lcom/termux/app/ux/UxShellActivity;->getPackageName()Ljava/lang/String;

    move-result-object v4

    .line 125
    const-string v7, "ux_ic_back_circle"

    const-string v8, "drawable"

    invoke-virtual {v3, v7, v8, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    .line 127
    if-eqz v3, :cond_0

    .line 128
    iget-object v4, p0, Lcom/termux/app/ux/UxAdSkipPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v4}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    .line 129
    if-eqz v3, :cond_0

    .line 130
    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v3

    .line 131
    iget v4, p0, Lcom/termux/app/ux/UxAdSkipPanel;->accent:I

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 132
    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 135
    :cond_0
    new-instance v3, Lcom/termux/app/ux/UxAdSkipPanel$2;

    invoke-direct {v3, p0}, Lcom/termux/app/ux/UxAdSkipPanel$2;-><init>(Lcom/termux/app/ux/UxAdSkipPanel;)V

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 143
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x41d00000    # 26.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxAdSkipPanel;->dp(F)I

    move-result v7

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxAdSkipPanel;->dp(F)I

    move-result v8

    invoke-direct {v3, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 145
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/termux/app/ux/UxAdSkipPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 146
    const-string v3, "\u8df3\u5f00\u5c4f\u5e7f\u544a"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 147
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 148
    invoke-static {}, Lcom/termux/app/ux/UxTokens;->titleFace()Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 149
    const v3, -0x43dc28f6    # -0.01f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 150
    iget v3, p0, Lcom/termux/app/ux/UxAdSkipPanel;->textMain:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 151
    const/high16 v3, 0x41000000    # 8.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxAdSkipPanel;->dp(F)I

    move-result v3

    invoke-virtual {v2, v3, v5, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 152
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 153
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 155
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/termux/app/ux/UxAdSkipPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 156
    const-string v2, "\u6253\u5f00\u5e94\u7528\u65f6\u81ea\u52a8\u8df3\u8fc7\u5f00\u5c4f\u5e7f\u544a"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 157
    const/high16 v2, 0x41480000    # 12.5f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 158
    iget v2, p0, Lcom/termux/app/ux/UxAdSkipPanel;->textDim:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 159
    const/high16 v2, 0x42080000    # 34.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxAdSkipPanel;->dp(F)I

    move-result v2

    const/high16 v3, 0x40400000    # 3.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxAdSkipPanel;->dp(F)I

    move-result v3

    invoke-virtual {v1, v2, v3, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 160
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 161
    iget-object v1, p0, Lcom/termux/app/ux/UxAdSkipPanel;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 163
    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipPanel;->content:Landroid/widget/LinearLayout;

    const-string v1, "\u6743\u9650"

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxAdSkipPanel;->sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 164
    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipPanel;->content:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lcom/termux/app/ux/UxAdSkipPanel;->buildAccessCard()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 166
    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipPanel;->content:Landroid/widget/LinearLayout;

    const-string v1, "\u5f00\u5173"

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxAdSkipPanel;->sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 167
    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipPanel;->content:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lcom/termux/app/ux/UxAdSkipPanel;->buildSwitchCard()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 169
    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipPanel;->content:Landroid/widget/LinearLayout;

    const-string v1, "\u8bc6\u522b\u8bbe\u7f6e"

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxAdSkipPanel;->sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 170
    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipPanel;->content:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lcom/termux/app/ux/UxAdSkipPanel;->buildSettingsCard()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 172
    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipPanel;->content:Landroid/widget/LinearLayout;

    const-string v1, "\u7edf\u8ba1"

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxAdSkipPanel;->sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 173
    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipPanel;->content:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lcom/termux/app/ux/UxAdSkipPanel;->buildStatsCard()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 174
    return-void
.end method

.method private buildAccessCard()Landroid/view/View;
    .locals 7

    .line 177
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxAdSkipPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 178
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 179
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 180
    iget-object v2, p0, Lcom/termux/app/ux/UxAdSkipPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v2}, Lcom/termux/app/ux/UxTokens;->cardBg(Landroid/content/Context;)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 181
    const/high16 v2, 0x41600000    # 14.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxAdSkipPanel;->dp(F)I

    move-result v3

    const/high16 v4, 0x41400000    # 12.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxAdSkipPanel;->dp(F)I

    move-result v5

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxAdSkipPanel;->dp(F)I

    move-result v6

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxAdSkipPanel;->dp(F)I

    move-result v4

    invoke-virtual {v0, v3, v5, v6, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 183
    new-instance v3, Landroid/widget/TextView;

    iget-object v4, p0, Lcom/termux/app/ux/UxAdSkipPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v3, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/termux/app/ux/UxAdSkipPanel;->dot:Landroid/widget/TextView;

    .line 184
    iget-object v3, p0, Lcom/termux/app/ux/UxAdSkipPanel;->dot:Landroid/widget/TextView;

    const-string v4, "\u25cf"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 185
    iget-object v3, p0, Lcom/termux/app/ux/UxAdSkipPanel;->dot:Landroid/widget/TextView;

    const/high16 v4, 0x41500000    # 13.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 186
    iget-object v3, p0, Lcom/termux/app/ux/UxAdSkipPanel;->dot:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 188
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/termux/app/ux/UxAdSkipPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 189
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 190
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v4, v1, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 191
    const/high16 v1, 0x41000000    # 8.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxAdSkipPanel;->dp(F)I

    move-result v1

    iput v1, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 192
    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 194
    new-instance v1, Landroid/widget/TextView;

    iget-object v4, p0, Lcom/termux/app/ux/UxAdSkipPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/termux/app/ux/UxAdSkipPanel;->status:Landroid/widget/TextView;

    .line 195
    iget-object v1, p0, Lcom/termux/app/ux/UxAdSkipPanel;->status:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 196
    iget-object v1, p0, Lcom/termux/app/ux/UxAdSkipPanel;->status:Landroid/widget/TextView;

    iget v2, p0, Lcom/termux/app/ux/UxAdSkipPanel;->textMain:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 197
    iget-object v1, p0, Lcom/termux/app/ux/UxAdSkipPanel;->status:Landroid/widget/TextView;

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 199
    iget v1, p0, Lcom/termux/app/ux/UxAdSkipPanel;->accent:I

    const/4 v2, -0x1

    const-string v3, "\u53bb\u5f00\u542f"

    invoke-direct {p0, v3, v1, v2}, Lcom/termux/app/ux/UxAdSkipPanel;->pill(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lcom/termux/app/ux/UxAdSkipPanel;->enableBtn:Landroid/widget/TextView;

    .line 200
    iget-object v1, p0, Lcom/termux/app/ux/UxAdSkipPanel;->enableBtn:Landroid/widget/TextView;

    const-string v2, "ux_adskip_enable"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 201
    iget-object v1, p0, Lcom/termux/app/ux/UxAdSkipPanel;->enableBtn:Landroid/widget/TextView;

    new-instance v2, Lcom/termux/app/ux/UxAdSkipPanel$3;

    invoke-direct {v2, p0}, Lcom/termux/app/ux/UxAdSkipPanel$3;-><init>(Lcom/termux/app/ux/UxAdSkipPanel;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 207
    iget-object v1, p0, Lcom/termux/app/ux/UxAdSkipPanel;->enableBtn:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 208
    return-object v0
.end method

.method private buildSettingsCard()Landroid/view/View;
    .locals 5

    .line 241
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxAdSkipPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 242
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 243
    iget-object v1, p0, Lcom/termux/app/ux/UxAdSkipPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v1}, Lcom/termux/app/ux/UxTokens;->cardBg(Landroid/content/Context;)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 244
    const/high16 v1, 0x41600000    # 14.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxAdSkipPanel;->dp(F)I

    move-result v2

    const/high16 v3, 0x41200000    # 10.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxAdSkipPanel;->dp(F)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxAdSkipPanel;->dp(F)I

    move-result v1

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxAdSkipPanel;->dp(F)I

    move-result v3

    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 245
    new-instance v1, Lcom/termux/app/ux/UxAdSkipPanel$5;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxAdSkipPanel$5;-><init>(Lcom/termux/app/ux/UxAdSkipPanel;)V

    const-string v2, "\u626b\u63cf\u65f6\u957f"

    const-string v3, "\u5f00\u5c4f\u540e\u6301\u7eed\u5bfb\u627e\u6309\u94ae\u7684\u65f6\u95f4"

    invoke-direct {p0, v2, v3, v1}, Lcom/termux/app/ux/UxAdSkipPanel;->row(Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {p0, v0, v1, v2}, Lcom/termux/app/ux/UxAdSkipPanel;->addSettingRow(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 251
    new-instance v1, Lcom/termux/app/ux/UxAdSkipPanel$6;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxAdSkipPanel$6;-><init>(Lcom/termux/app/ux/UxAdSkipPanel;)V

    const-string v2, "\u626b\u63cf\u95f4\u9694"

    const-string v3, "\u4e24\u6b21\u626b\u63cf\u4e4b\u95f4\u7684\u7b49\u5f85\u65f6\u95f4"

    invoke-direct {p0, v2, v3, v1}, Lcom/termux/app/ux/UxAdSkipPanel;->row(Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v1

    .line 256
    const/high16 v2, 0x41000000    # 8.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxAdSkipPanel;->dp(F)I

    move-result v3

    .line 251
    invoke-direct {p0, v0, v1, v3}, Lcom/termux/app/ux/UxAdSkipPanel;->addSettingRow(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 257
    new-instance v1, Lcom/termux/app/ux/UxAdSkipPanel$7;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxAdSkipPanel$7;-><init>(Lcom/termux/app/ux/UxAdSkipPanel;)V

    const-string v3, "\u6392\u9664\u5e94\u7528"

    const-string v4, "\u5305\u540d\u7528\u9017\u53f7\u5206\u9694\uff0c\u4e0d\u8df3\u8fc7\u8fd9\u4e9b\u5e94\u7528"

    invoke-direct {p0, v3, v4, v1}, Lcom/termux/app/ux/UxAdSkipPanel;->row(Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v1

    .line 262
    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxAdSkipPanel;->dp(F)I

    move-result v2

    .line 257
    invoke-direct {p0, v0, v1, v2}, Lcom/termux/app/ux/UxAdSkipPanel;->addSettingRow(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 263
    return-object v0
.end method

.method private buildStatsCard()Landroid/view/View;
    .locals 12

    .line 281
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxAdSkipPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 282
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 283
    iget-object v2, p0, Lcom/termux/app/ux/UxAdSkipPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v2}, Lcom/termux/app/ux/UxTokens;->cardBg(Landroid/content/Context;)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 284
    const/high16 v2, 0x41600000    # 14.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxAdSkipPanel;->dp(F)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxAdSkipPanel;->dp(F)I

    move-result v4

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxAdSkipPanel;->dp(F)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxAdSkipPanel;->dp(F)I

    move-result v6

    invoke-virtual {v0, v3, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 286
    new-instance v3, Landroid/widget/TextView;

    iget-object v4, p0, Lcom/termux/app/ux/UxAdSkipPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v3, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 287
    const-string v4, "\u5df2\u8df3\u8fc7\u6b21\u6570"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 288
    const/high16 v4, 0x41400000    # 12.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 289
    iget v5, p0, Lcom/termux/app/ux/UxAdSkipPanel;->textDim:I

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 290
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 292
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v5, p0, Lcom/termux/app/ux/UxAdSkipPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v3, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 293
    const/4 v5, 0x0

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 294
    const/16 v6, 0x50

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 295
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x1

    const/4 v8, -0x2

    invoke-direct {v6, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 297
    new-instance v6, Landroid/widget/TextView;

    iget-object v9, p0, Lcom/termux/app/ux/UxAdSkipPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v6, v9}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v6, p0, Lcom/termux/app/ux/UxAdSkipPanel;->countVal:Landroid/widget/TextView;

    .line 298
    iget-object v6, p0, Lcom/termux/app/ux/UxAdSkipPanel;->countVal:Landroid/widget/TextView;

    const-string v9, "0"

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 299
    iget-object v6, p0, Lcom/termux/app/ux/UxAdSkipPanel;->countVal:Landroid/widget/TextView;

    const/high16 v9, 0x42200000    # 40.0f

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 300
    iget-object v6, p0, Lcom/termux/app/ux/UxAdSkipPanel;->countVal:Landroid/widget/TextView;

    invoke-static {}, Lcom/termux/app/ux/UxTokens;->figureFace()Landroid/graphics/Typeface;

    move-result-object v9

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 301
    iget-object v6, p0, Lcom/termux/app/ux/UxAdSkipPanel;->countVal:Landroid/widget/TextView;

    sget v9, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 302
    iget-object v6, p0, Lcom/termux/app/ux/UxAdSkipPanel;->countVal:Landroid/widget/TextView;

    const v9, 0x3c23d70a    # 0.01f

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 303
    iget-object v6, p0, Lcom/termux/app/ux/UxAdSkipPanel;->countVal:Landroid/widget/TextView;

    invoke-static {v6}, Lcom/termux/app/ux/UxTokens;->tabular(Landroid/widget/TextView;)V

    .line 304
    iget-object v6, p0, Lcom/termux/app/ux/UxAdSkipPanel;->countVal:Landroid/widget/TextView;

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 306
    new-instance v6, Landroid/widget/TextView;

    iget-object v9, p0, Lcom/termux/app/ux/UxAdSkipPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v6, v9}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 307
    const-string v9, " \u6b21"

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 308
    const/high16 v9, 0x41480000    # 12.5f

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 309
    iget v9, p0, Lcom/termux/app/ux/UxAdSkipPanel;->textDim:I

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 310
    const/high16 v9, 0x40800000    # 4.0f

    invoke-direct {p0, v9}, Lcom/termux/app/ux/UxAdSkipPanel;->dp(F)I

    move-result v10

    invoke-virtual {v6, v5, v5, v5, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 311
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 313
    new-instance v3, Landroid/view/View;

    iget-object v6, p0, Lcom/termux/app/ux/UxAdSkipPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v3, v6}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 314
    iget v6, p0, Lcom/termux/app/ux/UxAdSkipPanel;->stroke:I

    invoke-virtual {v3, v6}, Landroid/view/View;->setBackgroundColor(I)V

    .line 315
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v7, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 316
    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxAdSkipPanel;->dp(F)I

    move-result v2

    iput v2, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 317
    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxAdSkipPanel;->dp(F)I

    move-result v2

    iput v2, v6, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 318
    invoke-virtual {v0, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 320
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/termux/app/ux/UxAdSkipPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 321
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 322
    const/16 v3, 0x10

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 323
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 325
    new-instance v3, Landroid/widget/TextView;

    iget-object v6, p0, Lcom/termux/app/ux/UxAdSkipPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v3, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 326
    const-string v6, "\u6700\u8fd1\u8df3\u8fc7"

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 327
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 328
    iget v4, p0, Lcom/termux/app/ux/UxAdSkipPanel;->textDim:I

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 329
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v4, v5, v8, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 331
    new-instance v3, Landroid/widget/TextView;

    iget-object v4, p0, Lcom/termux/app/ux/UxAdSkipPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v3, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/termux/app/ux/UxAdSkipPanel;->lastTimeVal:Landroid/widget/TextView;

    .line 332
    iget-object v3, p0, Lcom/termux/app/ux/UxAdSkipPanel;->lastTimeVal:Landroid/widget/TextView;

    const/high16 v4, 0x41300000    # 11.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 333
    iget-object v3, p0, Lcom/termux/app/ux/UxAdSkipPanel;->lastTimeVal:Landroid/widget/TextView;

    iget v4, p0, Lcom/termux/app/ux/UxAdSkipPanel;->textDim:I

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 334
    iget-object v3, p0, Lcom/termux/app/ux/UxAdSkipPanel;->lastTimeVal:Landroid/widget/TextView;

    sget v4, Lcom/termux/app/ux/UxTokens;->SURFACE_2:I

    const/16 v6, 0xa

    invoke-direct {p0, v4, v6, v5}, Lcom/termux/app/ux/UxAdSkipPanel;->round(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 335
    iget-object v3, p0, Lcom/termux/app/ux/UxAdSkipPanel;->lastTimeVal:Landroid/widget/TextView;

    const/high16 v4, 0x41000000    # 8.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxAdSkipPanel;->dp(F)I

    move-result v6

    const/high16 v10, 0x40400000    # 3.0f

    invoke-direct {p0, v10}, Lcom/termux/app/ux/UxAdSkipPanel;->dp(F)I

    move-result v11

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxAdSkipPanel;->dp(F)I

    move-result v4

    invoke-direct {p0, v10}, Lcom/termux/app/ux/UxAdSkipPanel;->dp(F)I

    move-result v10

    invoke-virtual {v3, v6, v11, v4, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 336
    iget-object v3, p0, Lcom/termux/app/ux/UxAdSkipPanel;->lastTimeVal:Landroid/widget/TextView;

    const/16 v4, 0x8

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 337
    iget-object v3, p0, Lcom/termux/app/ux/UxAdSkipPanel;->lastTimeVal:Landroid/widget/TextView;

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 339
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/termux/app/ux/UxAdSkipPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/termux/app/ux/UxAdSkipPanel;->lastAppVal:Landroid/widget/TextView;

    .line 340
    iget-object v2, p0, Lcom/termux/app/ux/UxAdSkipPanel;->lastAppVal:Landroid/widget/TextView;

    const-string v3, "\u6682\u65e0\u8bb0\u5f55"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 341
    iget-object v2, p0, Lcom/termux/app/ux/UxAdSkipPanel;->lastAppVal:Landroid/widget/TextView;

    const/high16 v3, 0x41700000    # 15.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 342
    iget-object v2, p0, Lcom/termux/app/ux/UxAdSkipPanel;->lastAppVal:Landroid/widget/TextView;

    const-string v3, "sans-serif-medium"

    invoke-static {v3, v5}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 343
    iget-object v2, p0, Lcom/termux/app/ux/UxAdSkipPanel;->lastAppVal:Landroid/widget/TextView;

    iget v3, p0, Lcom/termux/app/ux/UxAdSkipPanel;->textMain:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 344
    iget-object v2, p0, Lcom/termux/app/ux/UxAdSkipPanel;->lastAppVal:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 345
    iget-object v2, p0, Lcom/termux/app/ux/UxAdSkipPanel;->lastAppVal:Landroid/widget/TextView;

    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 346
    iget-object v2, p0, Lcom/termux/app/ux/UxAdSkipPanel;->lastAppVal:Landroid/widget/TextView;

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setMinWidth(I)V

    .line 347
    iget-object v2, p0, Lcom/termux/app/ux/UxAdSkipPanel;->lastAppVal:Landroid/widget/TextView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 349
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/termux/app/ux/UxAdSkipPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/termux/app/ux/UxAdSkipPanel;->lastPkgVal:Landroid/widget/TextView;

    .line 350
    iget-object v2, p0, Lcom/termux/app/ux/UxAdSkipPanel;->lastPkgVal:Landroid/widget/TextView;

    const-string v3, "\u8df3\u8fc7\u7684\u8f6f\u4ef6\u4f1a\u663e\u793a\u5728\u8fd9\u91cc"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 351
    iget-object v2, p0, Lcom/termux/app/ux/UxAdSkipPanel;->lastPkgVal:Landroid/widget/TextView;

    const/high16 v3, 0x41380000    # 11.5f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 352
    iget-object v2, p0, Lcom/termux/app/ux/UxAdSkipPanel;->lastPkgVal:Landroid/widget/TextView;

    iget v3, p0, Lcom/termux/app/ux/UxAdSkipPanel;->textDim:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 353
    iget-object v2, p0, Lcom/termux/app/ux/UxAdSkipPanel;->lastPkgVal:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 354
    iget-object v1, p0, Lcom/termux/app/ux/UxAdSkipPanel;->lastPkgVal:Landroid/widget/TextView;

    sget-object v2, Landroid/text/TextUtils$TruncateAt;->MIDDLE:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 355
    iget-object v1, p0, Lcom/termux/app/ux/UxAdSkipPanel;->lastPkgVal:Landroid/widget/TextView;

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setMinWidth(I)V

    .line 356
    iget-object v1, p0, Lcom/termux/app/ux/UxAdSkipPanel;->lastPkgVal:Landroid/widget/TextView;

    new-instance v2, Lcom/termux/app/ux/UxAdSkipPanel$8;

    invoke-direct {v2, p0}, Lcom/termux/app/ux/UxAdSkipPanel$8;-><init>(Lcom/termux/app/ux/UxAdSkipPanel;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 367
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 368
    invoke-direct {p0, v9}, Lcom/termux/app/ux/UxAdSkipPanel;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 369
    iget-object v2, p0, Lcom/termux/app/ux/UxAdSkipPanel;->lastPkgVal:Landroid/widget/TextView;

    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 370
    return-object v0
.end method

.method private buildSwitchCard()Landroid/view/View;
    .locals 6

    .line 212
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxAdSkipPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 213
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 214
    iget-object v1, p0, Lcom/termux/app/ux/UxAdSkipPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v1}, Lcom/termux/app/ux/UxTokens;->cardBg(Landroid/content/Context;)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 215
    const/high16 v1, 0x41600000    # 14.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxAdSkipPanel;->dp(F)I

    move-result v2

    const/high16 v3, 0x41400000    # 12.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxAdSkipPanel;->dp(F)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxAdSkipPanel;->dp(F)I

    move-result v1

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxAdSkipPanel;->dp(F)I

    move-result v5

    invoke-virtual {v0, v2, v4, v1, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 217
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/termux/app/ux/UxAdSkipPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 218
    const-string v2, "\u8bc6\u522b\u5f00\u5c4f\u9875\u7684\u8df3\u8fc7\u6309\u94ae\u5e76\u81ea\u52a8\u70b9\u51fb\u3002\u4e0e\u81ea\u52a8\u70b9\u51fb\u5668\u5171\u7528\u65e0\u969c\u788d\u670d\u52a1\uff0c\u4e24\u8005\u8fd0\u884c\u65f6\u4e92\u4e0d\u5e72\u6270\u3002"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 220
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 221
    iget v2, p0, Lcom/termux/app/ux/UxAdSkipPanel;->textDim:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 222
    const/high16 v2, 0x40000000    # 2.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxAdSkipPanel;->dp(F)I

    move-result v2

    int-to-float v2, v2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2, v4}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 223
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 225
    const-string v1, "\u5f00\u542f"

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxAdSkipPanel;->bigButton(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lcom/termux/app/ux/UxAdSkipPanel;->switchBtn:Landroid/widget/TextView;

    .line 226
    iget-object v1, p0, Lcom/termux/app/ux/UxAdSkipPanel;->switchBtn:Landroid/widget/TextView;

    const-string v2, "ux_adskip_switch"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 227
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v4, -0x2

    invoke-direct {v1, v2, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 228
    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxAdSkipPanel;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 229
    iget-object v2, p0, Lcom/termux/app/ux/UxAdSkipPanel;->switchBtn:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 230
    iget-object v1, p0, Lcom/termux/app/ux/UxAdSkipPanel;->switchBtn:Landroid/widget/TextView;

    new-instance v2, Lcom/termux/app/ux/UxAdSkipPanel$4;

    invoke-direct {v2, p0}, Lcom/termux/app/ux/UxAdSkipPanel$4;-><init>(Lcom/termux/app/ux/UxAdSkipPanel;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 236
    iget-object v1, p0, Lcom/termux/app/ux/UxAdSkipPanel;->switchBtn:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 237
    return-object v0
.end method

.method private dp(F)I
    .locals 1

    .line 658
    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipPanel;->act:Lcom/termux/app/ux/UxShellActivity;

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

.method private editBlacklist()V
    .locals 3

    .line 490
    new-instance v0, Landroid/widget/EditText;

    iget-object v1, p0, Lcom/termux/app/ux/UxAdSkipPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 491
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setInputType(I)V

    .line 492
    iget-object v1, p0, Lcom/termux/app/ux/UxAdSkipPanel;->cfg:Lcom/termux/app/ux/UxAdSkipStore$Config;

    iget-object v1, v1, Lcom/termux/app/ux/UxAdSkipStore$Config;->blacklist:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 493
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/termux/app/ux/UxAdSkipPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 494
    const-string v2, "\u6392\u9664\u5e94\u7528"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 495
    const-string v2, "\u8f93\u5165\u5305\u540d\uff0c\u7528\u9017\u53f7\u6216\u7a7a\u683c\u5206\u9694\uff1b\u8fd9\u4e9b\u5e94\u7528\u4e0d\u4f1a\u88ab\u70b9\u51fb\u3002"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 496
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/termux/app/ux/UxAdSkipPanel$12;

    invoke-direct {v2, p0, v0}, Lcom/termux/app/ux/UxAdSkipPanel$12;-><init>(Lcom/termux/app/ux/UxAdSkipPanel;Landroid/widget/EditText;)V

    .line 497
    const-string v0, "\u4fdd\u5b58"

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 505
    const-string v1, "\u53d6\u6d88"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 506
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 507
    return-void
.end method

.method private editInterval()V
    .locals 3

    .line 466
    new-instance v0, Landroid/widget/EditText;

    iget-object v1, p0, Lcom/termux/app/ux/UxAdSkipPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 467
    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setInputType(I)V

    .line 468
    iget-object v1, p0, Lcom/termux/app/ux/UxAdSkipPanel;->cfg:Lcom/termux/app/ux/UxAdSkipStore$Config;

    iget v1, v1, Lcom/termux/app/ux/UxAdSkipStore$Config;->scanIntervalMs:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 469
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/termux/app/ux/UxAdSkipPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 470
    const-string v2, "\u626b\u63cf\u95f4\u9694\uff08\u6beb\u79d2\uff09"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 471
    const-string v2, "\u4e24\u6b21\u626b\u63cf\u4e4b\u95f4\u7684\u7b49\u5f85\u65f6\u95f4\uff0c150 - 3000\u3002\u95f4\u9694\u8d8a\u5927\u8d8a\u7701\u7535\u3002"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 472
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/termux/app/ux/UxAdSkipPanel$11;

    invoke-direct {v2, p0, v0}, Lcom/termux/app/ux/UxAdSkipPanel$11;-><init>(Lcom/termux/app/ux/UxAdSkipPanel;Landroid/widget/EditText;)V

    .line 473
    const-string v0, "\u4fdd\u5b58"

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 485
    const-string v1, "\u53d6\u6d88"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 486
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 487
    return-void
.end method

.method private editWindow()V
    .locals 3

    .line 442
    new-instance v0, Landroid/widget/EditText;

    iget-object v1, p0, Lcom/termux/app/ux/UxAdSkipPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 443
    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setInputType(I)V

    .line 444
    iget-object v1, p0, Lcom/termux/app/ux/UxAdSkipPanel;->cfg:Lcom/termux/app/ux/UxAdSkipStore$Config;

    iget v1, v1, Lcom/termux/app/ux/UxAdSkipStore$Config;->scanWindowMs:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 445
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/termux/app/ux/UxAdSkipPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 446
    const-string v2, "\u626b\u63cf\u65f6\u957f\uff08\u6beb\u79d2\uff09"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 447
    const-string v2, "\u5f00\u5c4f\u9875\u6253\u5f00\u540e\u6301\u7eed\u5bfb\u627e\u8df3\u8fc7\u6309\u94ae\u7684\u65f6\u95f4\uff0c1000 - 30000\u3002"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 448
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/termux/app/ux/UxAdSkipPanel$10;

    invoke-direct {v2, p0, v0}, Lcom/termux/app/ux/UxAdSkipPanel$10;-><init>(Lcom/termux/app/ux/UxAdSkipPanel;Landroid/widget/EditText;)V

    .line 449
    const-string v0, "\u4fdd\u5b58"

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 461
    const-string v1, "\u53d6\u6d88"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 462
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 463
    return-void
.end method

.method private pill(Ljava/lang/String;II)Landroid/widget/TextView;
    .locals 2

    .line 620
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxAdSkipPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 621
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 622
    const/high16 p1, 0x41480000    # 12.5f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 623
    const-string p1, "sans-serif-medium"

    const/4 v1, 0x0

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 624
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 625
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 626
    const/16 p1, 0x3e7

    invoke-direct {p0, p2, p1, v1}, Lcom/termux/app/ux/UxAdSkipPanel;->round(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 627
    const/high16 p1, 0x41200000    # 10.0f

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxAdSkipPanel;->dp(F)I

    move-result p2

    const/high16 p3, 0x40e00000    # 7.0f

    invoke-direct {p0, p3}, Lcom/termux/app/ux/UxAdSkipPanel;->dp(F)I

    move-result v1

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxAdSkipPanel;->dp(F)I

    move-result p1

    invoke-direct {p0, p3}, Lcom/termux/app/ux/UxAdSkipPanel;->dp(F)I

    move-result p3

    invoke-virtual {v0, p2, v1, p1, p3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 628
    return-object v0
.end method

.method private refresh()V
    .locals 7

    .line 518
    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickService;->isEnabled(Landroid/content/Context;)Z

    move-result v0

    .line 519
    iget-object v1, p0, Lcom/termux/app/ux/UxAdSkipPanel;->dot:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    const v2, -0x94cb

    goto :goto_0

    :cond_0
    sget v2, Lcom/termux/app/ux/UxTokens;->MUTED:I

    :goto_0
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 520
    iget-object v1, p0, Lcom/termux/app/ux/UxAdSkipPanel;->status:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    const-string v2, "\u65e0\u969c\u788d\u670d\u52a1 \u00b7 \u5df2\u5f00\u542f"

    goto :goto_1

    :cond_1
    const-string v2, "\u65e0\u969c\u788d\u670d\u52a1 \u00b7 \u672a\u5f00\u542f"

    :goto_1
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 521
    iget-object v1, p0, Lcom/termux/app/ux/UxAdSkipPanel;->enableBtn:Landroid/widget/TextView;

    const/16 v2, 0x8

    const/4 v3, 0x0

    if-eqz v0, :cond_2

    move v4, v2

    goto :goto_2

    :cond_2
    move v4, v3

    :goto_2
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 523
    iget-object v1, p0, Lcom/termux/app/ux/UxAdSkipPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v1}, Lcom/termux/app/ux/UxAdSkipStore;->load(Landroid/content/Context;)Lcom/termux/app/ux/UxAdSkipStore$Config;

    move-result-object v1

    iput-object v1, p0, Lcom/termux/app/ux/UxAdSkipPanel;->cfg:Lcom/termux/app/ux/UxAdSkipStore$Config;

    .line 524
    iget-object v1, p0, Lcom/termux/app/ux/UxAdSkipPanel;->cfg:Lcom/termux/app/ux/UxAdSkipStore$Config;

    iget-boolean v1, v1, Lcom/termux/app/ux/UxAdSkipStore$Config;->enabled:Z

    const/4 v4, 0x1

    if-eqz v1, :cond_3

    if-eqz v0, :cond_3

    move v0, v4

    goto :goto_3

    :cond_3
    move v0, v3

    .line 525
    :goto_3
    iget-object v1, p0, Lcom/termux/app/ux/UxAdSkipPanel;->switchBtn:Landroid/widget/TextView;

    if-eqz v0, :cond_4

    const-string v5, "\u5173\u95ed\u81ea\u52a8\u8df3\u5e7f\u544a"

    goto :goto_4

    :cond_4
    const-string v5, "\u5f00\u542f\u81ea\u52a8\u8df3\u5e7f\u544a"

    :goto_4
    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 526
    iget-object v1, p0, Lcom/termux/app/ux/UxAdSkipPanel;->switchBtn:Landroid/widget/TextView;

    if-eqz v0, :cond_5

    sget v5, Lcom/termux/app/ux/UxTokens;->INK:I

    goto :goto_5

    :cond_5
    sget v5, Lcom/termux/app/ux/UxTokens;->ON_INK:I

    :goto_5
    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 527
    iget-object v1, p0, Lcom/termux/app/ux/UxAdSkipPanel;->switchBtn:Landroid/widget/TextView;

    const/16 v5, 0x3e7

    if-eqz v0, :cond_6

    .line 528
    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v0, v5}, Lcom/termux/app/ux/UxTokens;->outline(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    goto :goto_6

    .line 529
    :cond_6
    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    sget v6, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-static {v0, v6, v5}, Lcom/termux/app/ux/UxTokens;->solid(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    .line 527
    :goto_6
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 531
    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipPanel;->windowVal:Landroid/widget/TextView;

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget-object v5, p0, Lcom/termux/app/ux/UxAdSkipPanel;->cfg:Lcom/termux/app/ux/UxAdSkipStore$Config;

    iget v5, v5, Lcom/termux/app/ux/UxAdSkipStore$Config;->scanWindowMs:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    const-string v6, "%d \u6beb\u79d2"

    invoke-static {v1, v6, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 532
    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipPanel;->intervalVal:Landroid/widget/TextView;

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget-object v5, p0, Lcom/termux/app/ux/UxAdSkipPanel;->cfg:Lcom/termux/app/ux/UxAdSkipStore$Config;

    iget v5, v5, Lcom/termux/app/ux/UxAdSkipStore$Config;->scanIntervalMs:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v1, v6, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 533
    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipPanel;->blacklistVal:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxAdSkipPanel;->cfg:Lcom/termux/app/ux/UxAdSkipStore$Config;

    iget-object v1, v1, Lcom/termux/app/ux/UxAdSkipStore$Config;->blacklist:Ljava/lang/String;

    if-eqz v1, :cond_8

    iget-object v1, p0, Lcom/termux/app/ux/UxAdSkipPanel;->cfg:Lcom/termux/app/ux/UxAdSkipStore$Config;

    iget-object v1, v1, Lcom/termux/app/ux/UxAdSkipStore$Config;->blacklist:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_7

    goto :goto_7

    .line 534
    :cond_7
    iget-object v1, p0, Lcom/termux/app/ux/UxAdSkipPanel;->cfg:Lcom/termux/app/ux/UxAdSkipStore$Config;

    iget-object v1, v1, Lcom/termux/app/ux/UxAdSkipStore$Config;->blacklist:Ljava/lang/String;

    goto :goto_8

    :cond_8
    :goto_7
    const-string v1, "\u65e0"

    .line 533
    :goto_8
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 536
    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipPanel;->countVal:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxAdSkipPanel;->cfg:Lcom/termux/app/ux/UxAdSkipStore$Config;

    iget v1, v1, Lcom/termux/app/ux/UxAdSkipStore$Config;->skippedCount:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 537
    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipPanel;->cfg:Lcom/termux/app/ux/UxAdSkipStore$Config;

    iget-wide v0, v0, Lcom/termux/app/ux/UxAdSkipStore$Config;->lastSkipAt:J

    const-wide/16 v5, 0x0

    cmp-long v0, v0, v5

    if-lez v0, :cond_9

    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipPanel;->cfg:Lcom/termux/app/ux/UxAdSkipStore$Config;

    iget-object v0, v0, Lcom/termux/app/ux/UxAdSkipStore$Config;->lastSkipPkg:Ljava/lang/String;

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipPanel;->cfg:Lcom/termux/app/ux/UxAdSkipStore$Config;

    iget-object v0, v0, Lcom/termux/app/ux/UxAdSkipStore$Config;->lastSkipPkg:Ljava/lang/String;

    .line 538
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_9

    goto :goto_9

    :cond_9
    move v4, v3

    .line 539
    :goto_9
    if-eqz v4, :cond_a

    .line 540
    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipPanel;->lastAppVal:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxAdSkipPanel;->cfg:Lcom/termux/app/ux/UxAdSkipStore$Config;

    iget-object v1, v1, Lcom/termux/app/ux/UxAdSkipStore$Config;->lastSkipPkg:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxAdSkipPanel;->resolveAppLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 541
    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipPanel;->lastPkgVal:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxAdSkipPanel;->cfg:Lcom/termux/app/ux/UxAdSkipStore$Config;

    iget-object v1, v1, Lcom/termux/app/ux/UxAdSkipStore$Config;->lastSkipPkg:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 542
    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipPanel;->lastTimeVal:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 543
    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipPanel;->lastTimeVal:Landroid/widget/TextView;

    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v2, "MM-dd HH:mm"

    sget-object v3, Ljava/util/Locale;->CHINA:Ljava/util/Locale;

    invoke-direct {v1, v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v2, Ljava/util/Date;

    iget-object v3, p0, Lcom/termux/app/ux/UxAdSkipPanel;->cfg:Lcom/termux/app/ux/UxAdSkipStore$Config;

    iget-wide v3, v3, Lcom/termux/app/ux/UxAdSkipStore$Config;->lastSkipAt:J

    invoke-direct {v2, v3, v4}, Ljava/util/Date;-><init>(J)V

    .line 544
    invoke-virtual {v1, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    .line 543
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_a

    .line 546
    :cond_a
    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipPanel;->lastAppVal:Landroid/widget/TextView;

    const-string v1, "\u6682\u65e0\u8bb0\u5f55"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 547
    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipPanel;->lastPkgVal:Landroid/widget/TextView;

    const-string v1, "\u8df3\u8fc7\u7684\u8f6f\u4ef6\u4f1a\u663e\u793a\u5728\u8fd9\u91cc"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 548
    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipPanel;->lastTimeVal:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 550
    :goto_a
    return-void
.end method

.method private resolveAppLabel(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 557
    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipPanel;->cachedPkg:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 558
    iget-object p1, p0, Lcom/termux/app/ux/UxAdSkipPanel;->cachedLabel:Ljava/lang/String;

    return-object p1

    .line 560
    :cond_0
    nop

    .line 562
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxShellActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 563
    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    .line 564
    iget-object v1, p0, Lcom/termux/app/ux/UxAdSkipPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v1}, Lcom/termux/app/ux/UxShellActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object v0

    .line 565
    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-lez v1, :cond_1

    .line 566
    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 569
    :cond_1
    move-object v0, p1

    :goto_0
    goto :goto_1

    .line 568
    :catchall_0
    move-exception v0

    move-object v0, p1

    .line 570
    :goto_1
    iput-object p1, p0, Lcom/termux/app/ux/UxAdSkipPanel;->cachedPkg:Ljava/lang/String;

    .line 571
    iput-object v0, p0, Lcom/termux/app/ux/UxAdSkipPanel;->cachedLabel:Ljava/lang/String;

    .line 572
    return-object v0
.end method

.method private resolveTheme()V
    .locals 2

    .line 578
    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->uiMode:I

    .line 580
    const-string v0, "uxBg"

    sget v1, Lcom/termux/app/ux/UxTokens;->BG:I

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxAdSkipPanel;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxAdSkipPanel;->pageBg:I

    .line 581
    const-string v0, "uxSurface"

    sget v1, Lcom/termux/app/ux/UxTokens;->SURFACE:I

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxAdSkipPanel;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxAdSkipPanel;->cardBg:I

    .line 582
    const-string v0, "uxDivider"

    sget v1, Lcom/termux/app/ux/UxTokens;->BORDER:I

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxAdSkipPanel;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxAdSkipPanel;->stroke:I

    .line 583
    const-string v0, "uxText"

    sget v1, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxAdSkipPanel;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxAdSkipPanel;->textMain:I

    .line 584
    const-string v0, "uxTextSecondary"

    sget v1, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxAdSkipPanel;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxAdSkipPanel;->textDim:I

    .line 585
    const-string v0, "colorPrimary"

    sget v1, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxAdSkipPanel;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxAdSkipPanel;->accent:I

    .line 586
    return-void
.end method

.method private round(III)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 644
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 645
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 646
    int-to-float p1, p2

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxAdSkipPanel;->dp(F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 647
    if-eqz p3, :cond_0

    .line 648
    const/high16 p1, 0x3f800000    # 1.0f

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxAdSkipPanel;->dp(F)I

    move-result p1

    const/4 p2, 0x1

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-virtual {v0, p1, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 650
    :cond_0
    return-object v0
.end method

.method private row(Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;
    .locals 6

    .line 374
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxAdSkipPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 375
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 376
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 377
    sget v2, Lcom/termux/app/ux/UxTokens;->SURFACE_2:I

    const/16 v3, 0xa

    invoke-direct {p0, v2, v3, v1}, Lcom/termux/app/ux/UxAdSkipPanel;->round(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 378
    const/high16 v2, 0x41400000    # 12.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxAdSkipPanel;->dp(F)I

    move-result v3

    const/high16 v4, 0x41200000    # 10.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxAdSkipPanel;->dp(F)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxAdSkipPanel;->dp(F)I

    move-result v2

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxAdSkipPanel;->dp(F)I

    move-result v4

    invoke-virtual {v0, v3, v5, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 379
    invoke-virtual {v0, p3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 381
    new-instance p3, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/termux/app/ux/UxAdSkipPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {p3, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 382
    const/4 v2, 0x1

    invoke-virtual {p3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 383
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v3, v1, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p3, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 385
    new-instance v3, Landroid/widget/TextView;

    iget-object v4, p0, Lcom/termux/app/ux/UxAdSkipPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v3, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 386
    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 387
    const/high16 v4, 0x41680000    # 14.5f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 388
    iget v4, p0, Lcom/termux/app/ux/UxAdSkipPanel;->textMain:I

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 389
    invoke-virtual {p3, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 391
    new-instance v3, Landroid/widget/TextView;

    iget-object v4, p0, Lcom/termux/app/ux/UxAdSkipPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v3, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 392
    invoke-virtual {v3, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 393
    const/high16 p2, 0x41300000    # 11.0f

    invoke-virtual {v3, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 394
    iget p2, p0, Lcom/termux/app/ux/UxAdSkipPanel;->textDim:I

    invoke-virtual {v3, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 395
    const/high16 p2, 0x40000000    # 2.0f

    invoke-direct {p0, p2}, Lcom/termux/app/ux/UxAdSkipPanel;->dp(F)I

    move-result p2

    invoke-virtual {v3, v1, p2, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 396
    invoke-virtual {p3, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 398
    new-instance p2, Landroid/widget/TextView;

    iget-object p3, p0, Lcom/termux/app/ux/UxAdSkipPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {p2, p3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 399
    const/high16 p3, 0x41480000    # 12.5f

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 400
    sget p3, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 401
    invoke-virtual {p2, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 402
    sget-object p3, Landroid/text/TextUtils$TruncateAt;->MIDDLE:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 403
    const/high16 p3, 0x42f00000    # 120.0f

    invoke-direct {p0, p3}, Lcom/termux/app/ux/UxAdSkipPanel;->dp(F)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setMaxWidth(I)V

    .line 404
    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setMinWidth(I)V

    .line 405
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "value_"

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 406
    const-string p3, "\u626b\u63cf\u65f6\u957f"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_0

    .line 407
    iput-object p2, p0, Lcom/termux/app/ux/UxAdSkipPanel;->windowVal:Landroid/widget/TextView;

    goto :goto_0

    .line 408
    :cond_0
    const-string p3, "\u626b\u63cf\u95f4\u9694"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 409
    iput-object p2, p0, Lcom/termux/app/ux/UxAdSkipPanel;->intervalVal:Landroid/widget/TextView;

    goto :goto_0

    .line 411
    :cond_1
    iput-object p2, p0, Lcom/termux/app/ux/UxAdSkipPanel;->blacklistVal:Landroid/widget/TextView;

    .line 413
    :goto_0
    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 414
    return-object v0
.end method

.method private save()V
    .locals 2

    .line 510
    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    iget-object v1, p0, Lcom/termux/app/ux/UxAdSkipPanel;->cfg:Lcom/termux/app/ux/UxAdSkipStore$Config;

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxAdSkipStore;->save(Landroid/content/Context;Lcom/termux/app/ux/UxAdSkipStore$Config;)V

    .line 511
    invoke-static {}, Lcom/termux/app/ux/UxClickService;->get()Lcom/termux/app/ux/UxClickService;

    move-result-object v0

    .line 512
    if-eqz v0, :cond_0

    .line 513
    invoke-virtual {v0}, Lcom/termux/app/ux/UxClickService;->reloadAdSkip()V

    .line 515
    :cond_0
    return-void
.end method

.method private sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 4

    .line 610
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxAdSkipPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 611
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 612
    const/high16 p1, 0x41400000    # 12.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 613
    iget p1, p0, Lcom/termux/app/ux/UxAdSkipPanel;->textDim:I

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 614
    const-string p1, "sans-serif-medium"

    const/4 v1, 0x0

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 615
    const/high16 p1, 0x40800000    # 4.0f

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxAdSkipPanel;->dp(F)I

    move-result v1

    const/high16 v2, 0x41600000    # 14.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxAdSkipPanel;->dp(F)I

    move-result v2

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxAdSkipPanel;->dp(F)I

    move-result p1

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxAdSkipPanel;->dp(F)I

    move-result v3

    invoke-virtual {v0, v1, v2, p1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 616
    return-object v0
.end method

.method private themeColor(Ljava/lang/String;I)I
    .locals 3

    .line 590
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "attr"

    iget-object v2, p0, Lcom/termux/app/ux/UxAdSkipPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v2}, Lcom/termux/app/ux/UxShellActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 591
    if-nez p1, :cond_0

    .line 592
    return p2

    .line 594
    :cond_0
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 595
    iget-object v1, p0, Lcom/termux/app/ux/UxAdSkipPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v1}, Lcom/termux/app/ux/UxShellActivity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, p1, v0, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 596
    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1c

    if-lt p1, v1, :cond_1

    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1f

    if-gt p1, v1, :cond_1

    .line 598
    iget p1, v0, Landroid/util/TypedValue;->data:I

    return p1

    .line 600
    :cond_1
    iget p1, v0, Landroid/util/TypedValue;->resourceId:I

    if-eqz p1, :cond_2

    .line 601
    iget-object p1, p0, Lcom/termux/app/ux/UxAdSkipPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {p1}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    iget v0, v0, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    .line 605
    :cond_2
    goto :goto_0

    .line 604
    :catchall_0
    move-exception p1

    .line 606
    :goto_0
    return p2
.end method

.method private toggleSwitch()V
    .locals 3

    .line 420
    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickService;->isEnabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/termux/app/ux/UxClickService;->get()Lcom/termux/app/ux/UxClickService;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 436
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipPanel;->cfg:Lcom/termux/app/ux/UxAdSkipStore$Config;

    iget-object v1, p0, Lcom/termux/app/ux/UxAdSkipPanel;->cfg:Lcom/termux/app/ux/UxAdSkipStore$Config;

    iget-boolean v1, v1, Lcom/termux/app/ux/UxAdSkipStore$Config;->enabled:Z

    xor-int/lit8 v1, v1, 0x1

    iput-boolean v1, v0, Lcom/termux/app/ux/UxAdSkipStore$Config;->enabled:Z

    .line 437
    invoke-direct {p0}, Lcom/termux/app/ux/UxAdSkipPanel;->save()V

    .line 438
    invoke-direct {p0}, Lcom/termux/app/ux/UxAdSkipPanel;->refresh()V

    .line 439
    return-void

    .line 421
    :cond_1
    :goto_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/termux/app/ux/UxAdSkipPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 422
    const-string v1, "\u5148\u5f00\u542f\u65e0\u969c\u788d\u670d\u52a1"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 423
    const-string v1, "\u8df3\u5f00\u5c4f\u5e7f\u544a\u9700\u8981\u300c\u65e0\u969c\u788d\u300d\u6743\u9650\u6765\u8bfb\u53d6\u7a97\u53e3\u5e76\u6a21\u62df\u70b9\u51fb\u3002\n\n\u53bb\u8bbe\u7f6e\u91cc\u627e\u5230\u300c\u5df2\u4e0b\u8f7d\u7684\u670d\u52a1 / \u5df2\u5b89\u88c5\u7684\u5e94\u7528 \u2192 Termux\u300d\u6253\u5f00\uff0c\u518d\u56de\u5230\u8fd9\u91cc\u5f00\u542f\u5f00\u5173\u3002"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/termux/app/ux/UxAdSkipPanel$9;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxAdSkipPanel$9;-><init>(Lcom/termux/app/ux/UxAdSkipPanel;)V

    .line 426
    const-string v2, "\u53bb\u5f00\u542f"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 432
    const-string v1, "\u53d6\u6d88"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 433
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 434
    return-void
.end method

.method private withAlpha(II)I
    .locals 1

    .line 654
    const v0, 0xffffff

    and-int/2addr p1, v0

    shl-int/lit8 p2, p2, 0x18

    or-int/2addr p1, p2

    return p1
.end method


# virtual methods
.method public getView()Landroid/view/View;
    .locals 1

    .line 82
    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipPanel;->scroll:Landroid/widget/ScrollView;

    return-object v0
.end method

.method public onHide()V
    .locals 2

    .line 94
    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipPanel;->scroll:Landroid/widget/ScrollView;

    if-eqz v0, :cond_0

    .line 95
    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipPanel;->scroll:Landroid/widget/ScrollView;

    iget-object v1, p0, Lcom/termux/app/ux/UxAdSkipPanel;->ticker:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 97
    :cond_0
    return-void
.end method

.method public onShow()V
    .locals 4

    .line 86
    invoke-direct {p0}, Lcom/termux/app/ux/UxAdSkipPanel;->refresh()V

    .line 87
    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipPanel;->scroll:Landroid/widget/ScrollView;

    if-eqz v0, :cond_0

    .line 88
    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipPanel;->scroll:Landroid/widget/ScrollView;

    iget-object v1, p0, Lcom/termux/app/ux/UxAdSkipPanel;->ticker:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 89
    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipPanel;->scroll:Landroid/widget/ScrollView;

    iget-object v1, p0, Lcom/termux/app/ux/UxAdSkipPanel;->ticker:Ljava/lang/Runnable;

    const-wide/16 v2, 0x5dc

    invoke-virtual {v0, v1, v2, v3}, Landroid/widget/ScrollView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 91
    :cond_0
    return-void
.end method
