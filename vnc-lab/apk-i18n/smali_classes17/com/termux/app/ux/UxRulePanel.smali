.class public Lcom/termux/app/ux/UxRulePanel;
.super Ljava/lang/Object;
.source "UxRulePanel.java"


# instance fields
.field private accent:I

.field private final act:Lcom/termux/app/ux/UxShellActivity;

.field private cardBg:I

.field private cfg:Lcom/termux/app/ux/UxRuleStore$Config;

.field private content:Landroid/widget/LinearLayout;

.field private final onBack:Ljava/lang/Runnable;

.field private pageBg:I

.field private ruleList:Landroid/widget/LinearLayout;

.field private scroll:Landroid/widget/ScrollView;

.field private stroke:I

.field private switchBtn:Landroid/widget/TextView;

.field private textDim:I

.field private textMain:I


# direct methods
.method public constructor <init>(Lcom/termux/app/ux/UxShellActivity;Ljava/lang/Runnable;)V
    .locals 0

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    iput-object p1, p0, Lcom/termux/app/ux/UxRulePanel;->act:Lcom/termux/app/ux/UxShellActivity;

    .line 51
    iput-object p2, p0, Lcom/termux/app/ux/UxRulePanel;->onBack:Ljava/lang/Runnable;

    .line 52
    invoke-direct {p0}, Lcom/termux/app/ux/UxRulePanel;->build()V

    .line 53
    return-void
.end method

.method static synthetic access$000(Lcom/termux/app/ux/UxRulePanel;)Ljava/lang/Runnable;
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/termux/app/ux/UxRulePanel;->onBack:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$100(Lcom/termux/app/ux/UxRulePanel;Lcom/termux/app/ux/UxRuleStore$Rule;)V
    .locals 0

    .line 31
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxRulePanel;->editRule(Lcom/termux/app/ux/UxRuleStore$Rule;)V

    return-void
.end method

.method static synthetic access$200(Lcom/termux/app/ux/UxRulePanel;)Lcom/termux/app/ux/UxRuleStore$Config;
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/termux/app/ux/UxRulePanel;->cfg:Lcom/termux/app/ux/UxRuleStore$Config;

    return-object p0
.end method

.method static synthetic access$300(Lcom/termux/app/ux/UxRulePanel;)V
    .locals 0

    .line 31
    invoke-direct {p0}, Lcom/termux/app/ux/UxRulePanel;->save()V

    return-void
.end method

.method static synthetic access$400(Lcom/termux/app/ux/UxRulePanel;)V
    .locals 0

    .line 31
    invoke-direct {p0}, Lcom/termux/app/ux/UxRulePanel;->refresh()V

    return-void
.end method

.method static synthetic access$500(Landroid/widget/EditText;I)I
    .locals 0

    .line 31
    invoke-static {p0, p1}, Lcom/termux/app/ux/UxRulePanel;->num(Landroid/widget/EditText;I)I

    move-result p0

    return p0
.end method

.method private actionName(Lcom/termux/app/ux/UxRuleStore$Rule;)Ljava/lang/String;
    .locals 4

    .line 440
    iget v0, p1, Lcom/termux/app/ux/UxRuleStore$Rule;->action:I

    const/4 v1, 0x1

    const-string v2, ")"

    const-string v3, ","

    if-ne v0, v1, :cond_0

    .line 441
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u6ed1\u52a8 ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p1, Lcom/termux/app/ux/UxRuleStore$Rule;->x1:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p1, Lcom/termux/app/ux/UxRuleStore$Rule;->y1:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ") \u2192 ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p1, Lcom/termux/app/ux/UxRuleStore$Rule;->x2:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget p1, p1, Lcom/termux/app/ux/UxRuleStore$Rule;->y2:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 443
    :cond_0
    iget v0, p1, Lcom/termux/app/ux/UxRuleStore$Rule;->action:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 444
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u957f\u6309 ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p1, Lcom/termux/app/ux/UxRuleStore$Rule;->x1:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p1, Lcom/termux/app/ux/UxRuleStore$Rule;->y1:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ") "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget p1, p1, Lcom/termux/app/ux/UxRuleStore$Rule;->durationMs:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "ms"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 446
    :cond_1
    iget v0, p1, Lcom/termux/app/ux/UxRuleStore$Rule;->action:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_2

    .line 447
    const-string p1, "\u70b9\u51fb\u5339\u914d\u63a7\u4ef6"

    return-object p1

    .line 449
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u70b9\u51fb ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p1, Lcom/termux/app/ux/UxRuleStore$Rule;->x1:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget p1, p1, Lcom/termux/app/ux/UxRuleStore$Rule;->y1:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private bigButton(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 3

    .line 507
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxRulePanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 508
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 509
    const/high16 p1, 0x41700000    # 15.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 510
    const-string p1, "sans-serif-medium"

    const/4 v1, 0x0

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 511
    const/4 p1, -0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 512
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 513
    iget p1, p0, Lcom/termux/app/ux/UxRulePanel;->accent:I

    const/16 v2, 0xe

    invoke-direct {p0, p1, v2, v1}, Lcom/termux/app/ux/UxRulePanel;->round(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 514
    const/high16 p1, 0x41300000    # 11.0f

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxRulePanel;->dp(F)I

    move-result v2

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxRulePanel;->dp(F)I

    move-result p1

    invoke-virtual {v0, v1, v2, v1, p1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 515
    return-object v0
.end method

.method private build()V
    .locals 12

    .line 69
    invoke-direct {p0}, Lcom/termux/app/ux/UxRulePanel;->resolveTheme()V

    .line 70
    iget-object v0, p0, Lcom/termux/app/ux/UxRulePanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxRuleStore;->load(Landroid/content/Context;)Lcom/termux/app/ux/UxRuleStore$Config;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/app/ux/UxRulePanel;->cfg:Lcom/termux/app/ux/UxRuleStore$Config;

    .line 72
    new-instance v0, Landroid/widget/ScrollView;

    iget-object v1, p0, Lcom/termux/app/ux/UxRulePanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxRulePanel;->scroll:Landroid/widget/ScrollView;

    .line 73
    iget-object v0, p0, Lcom/termux/app/ux/UxRulePanel;->scroll:Landroid/widget/ScrollView;

    iget v1, p0, Lcom/termux/app/ux/UxRulePanel;->pageBg:I

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 74
    iget-object v0, p0, Lcom/termux/app/ux/UxRulePanel;->scroll:Landroid/widget/ScrollView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 75
    iget-object v0, p0, Lcom/termux/app/ux/UxRulePanel;->scroll:Landroid/widget/ScrollView;

    const-string v2, "ux_rules_panel"

    invoke-virtual {v0, v2}, Landroid/widget/ScrollView;->setTag(Ljava/lang/Object;)V

    .line 77
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/termux/app/ux/UxRulePanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxRulePanel;->content:Landroid/widget/LinearLayout;

    .line 78
    iget-object v0, p0, Lcom/termux/app/ux/UxRulePanel;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 79
    iget-object v0, p0, Lcom/termux/app/ux/UxRulePanel;->content:Landroid/widget/LinearLayout;

    const/high16 v2, 0x41800000    # 16.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxRulePanel;->dp(F)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxRulePanel;->dp(F)I

    move-result v2

    const/high16 v4, 0x41f00000    # 30.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxRulePanel;->dp(F)I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {v0, v3, v5, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 80
    iget-object v0, p0, Lcom/termux/app/ux/UxRulePanel;->scroll:Landroid/widget/ScrollView;

    iget-object v2, p0, Lcom/termux/app/ux/UxRulePanel;->content:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/view/ViewGroup$LayoutParams;

    const/4 v4, -0x1

    const/4 v6, -0x2

    invoke-direct {v3, v4, v6}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 82
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/termux/app/ux/UxRulePanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 83
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 84
    const/high16 v2, 0x40800000    # 4.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxRulePanel;->dp(F)I

    move-result v3

    const/high16 v7, 0x41600000    # 14.0f

    invoke-direct {p0, v7}, Lcom/termux/app/ux/UxRulePanel;->dp(F)I

    move-result v7

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxRulePanel;->dp(F)I

    move-result v8

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxRulePanel;->dp(F)I

    move-result v9

    invoke-virtual {v0, v3, v7, v8, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 86
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v7, p0, Lcom/termux/app/ux/UxRulePanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v3, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 87
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 88
    const/16 v7, 0x10

    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 90
    new-instance v7, Landroid/widget/ImageView;

    iget-object v8, p0, Lcom/termux/app/ux/UxRulePanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v7, v8}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 91
    const-string v8, "\u8fd4\u56de"

    invoke-virtual {v7, v8}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 92
    iget-object v8, p0, Lcom/termux/app/ux/UxRulePanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v8}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    iget-object v9, p0, Lcom/termux/app/ux/UxRulePanel;->act:Lcom/termux/app/ux/UxShellActivity;

    .line 93
    invoke-virtual {v9}, Lcom/termux/app/ux/UxShellActivity;->getPackageName()Ljava/lang/String;

    move-result-object v9

    .line 92
    const-string v10, "ux_ic_back_circle"

    const-string v11, "drawable"

    invoke-virtual {v8, v10, v11, v9}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v8

    .line 94
    if-eqz v8, :cond_0

    .line 95
    iget-object v9, p0, Lcom/termux/app/ux/UxRulePanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v9}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    invoke-virtual {v9, v8}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v8

    .line 96
    if-eqz v8, :cond_0

    .line 97
    invoke-virtual {v8}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v8

    .line 98
    iget v9, p0, Lcom/termux/app/ux/UxRulePanel;->accent:I

    invoke-virtual {v8, v9}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 99
    invoke-virtual {v7, v8}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 102
    :cond_0
    new-instance v8, Lcom/termux/app/ux/UxRulePanel$1;

    invoke-direct {v8, p0}, Lcom/termux/app/ux/UxRulePanel$1;-><init>(Lcom/termux/app/ux/UxRulePanel;)V

    invoke-virtual {v7, v8}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 110
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x41d00000    # 26.0f

    invoke-direct {p0, v9}, Lcom/termux/app/ux/UxRulePanel;->dp(F)I

    move-result v10

    invoke-direct {p0, v9}, Lcom/termux/app/ux/UxRulePanel;->dp(F)I

    move-result v9

    invoke-direct {v8, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 112
    new-instance v7, Landroid/widget/TextView;

    iget-object v8, p0, Lcom/termux/app/ux/UxRulePanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v7, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 113
    const-string v8, "\u6761\u4ef6\u52a8\u4f5c"

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 114
    const/high16 v8, 0x41c00000    # 24.0f

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 115
    const-string v8, "sans-serif"

    invoke-static {v8, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 116
    iget v8, p0, Lcom/termux/app/ux/UxRulePanel;->textMain:I

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 117
    const/high16 v8, 0x41000000    # 8.0f

    invoke-direct {p0, v8}, Lcom/termux/app/ux/UxRulePanel;->dp(F)I

    move-result v8

    invoke-virtual {v7, v8, v5, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 118
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 119
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 121
    new-instance v3, Landroid/widget/TextView;

    iget-object v7, p0, Lcom/termux/app/ux/UxRulePanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v3, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 122
    const-string v7, "\u8bc6\u522b\u5230\u6307\u5b9a\u6587\u5b57\u6216\u63a7\u4ef6\u65f6\u6267\u884c\u52a8\u4f5c"

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 123
    const/high16 v7, 0x41480000    # 12.5f

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 124
    iget v7, p0, Lcom/termux/app/ux/UxRulePanel;->textDim:I

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 125
    const/high16 v7, 0x42080000    # 34.0f

    invoke-direct {p0, v7}, Lcom/termux/app/ux/UxRulePanel;->dp(F)I

    move-result v7

    const/high16 v8, 0x40400000    # 3.0f

    invoke-direct {p0, v8}, Lcom/termux/app/ux/UxRulePanel;->dp(F)I

    move-result v8

    invoke-virtual {v3, v7, v8, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 126
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 127
    iget-object v3, p0, Lcom/termux/app/ux/UxRulePanel;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 129
    iget-object v0, p0, Lcom/termux/app/ux/UxRulePanel;->content:Landroid/widget/LinearLayout;

    const-string v3, "\u5f00\u5173"

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxRulePanel;->sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 130
    iget-object v0, p0, Lcom/termux/app/ux/UxRulePanel;->content:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lcom/termux/app/ux/UxRulePanel;->buildSwitchCard()Landroid/view/View;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 132
    iget-object v0, p0, Lcom/termux/app/ux/UxRulePanel;->content:Landroid/widget/LinearLayout;

    const-string v3, "\u89c4\u5219"

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxRulePanel;->sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 133
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/termux/app/ux/UxRulePanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxRulePanel;->ruleList:Landroid/widget/LinearLayout;

    .line 134
    iget-object v0, p0, Lcom/termux/app/ux/UxRulePanel;->ruleList:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 135
    iget-object v0, p0, Lcom/termux/app/ux/UxRulePanel;->ruleList:Landroid/widget/LinearLayout;

    const-string v1, "ux_rule_list"

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 136
    iget-object v0, p0, Lcom/termux/app/ux/UxRulePanel;->content:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxRulePanel;->ruleList:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 138
    const-string v0, "\u6dfb\u52a0\u89c4\u5219"

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxRulePanel;->bigButton(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    .line 139
    const-string v1, "ux_rule_add"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 140
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 141
    const/high16 v3, 0x41200000    # 10.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxRulePanel;->dp(F)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 142
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 143
    new-instance v1, Lcom/termux/app/ux/UxRulePanel$2;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxRulePanel$2;-><init>(Lcom/termux/app/ux/UxRulePanel;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 149
    iget-object v1, p0, Lcom/termux/app/ux/UxRulePanel;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 151
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxRulePanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 152
    const/high16 v1, 0x41380000    # 11.5f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 153
    iget v1, p0, Lcom/termux/app/ux/UxRulePanel;->textDim:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 154
    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxRulePanel;->dp(F)I

    move-result v1

    const/high16 v3, 0x41400000    # 12.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxRulePanel;->dp(F)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxRulePanel;->dp(F)I

    move-result v2

    invoke-virtual {v0, v1, v3, v2, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 155
    const-string v1, "\u5750\u6807\u53ef\u7528\u7cfb\u7edf\u5f00\u53d1\u8005\u9009\u9879\u7684\u300c\u6307\u9488\u4f4d\u7f6e\u300d\u8bfb\u53d6\uff1b\u89c4\u5219\u53ea\u5728\u586b\u5199\u7684\u5305\u540d\u5185\u751f\u6548\u3002"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 156
    iget-object v1, p0, Lcom/termux/app/ux/UxRulePanel;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 157
    return-void
.end method

.method private buildSwitchCard()Landroid/view/View;
    .locals 6

    .line 160
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxRulePanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 161
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 162
    iget v1, p0, Lcom/termux/app/ux/UxRulePanel;->cardBg:I

    const/16 v2, 0x10

    iget v3, p0, Lcom/termux/app/ux/UxRulePanel;->stroke:I

    invoke-direct {p0, v1, v2, v3}, Lcom/termux/app/ux/UxRulePanel;->round(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 163
    const/high16 v1, 0x41600000    # 14.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxRulePanel;->dp(F)I

    move-result v2

    const/high16 v3, 0x41400000    # 12.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxRulePanel;->dp(F)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxRulePanel;->dp(F)I

    move-result v1

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxRulePanel;->dp(F)I

    move-result v5

    invoke-virtual {v0, v2, v4, v1, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 165
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/termux/app/ux/UxRulePanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 166
    const-string v2, "\u5f00\u542f\u540e\u6309\u89c4\u5219\u5339\u914d\u754c\u9762\u6587\u5b57\u3001\u5185\u5bb9\u63cf\u8ff0\u6216\u63a7\u4ef6 ID\uff1b\u4e0e\u81ea\u52a8\u70b9\u51fb\u5668\u5f55\u5236\u4e92\u65a5\u3002"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 167
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 168
    iget v2, p0, Lcom/termux/app/ux/UxRulePanel;->textDim:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 169
    const/high16 v2, 0x40000000    # 2.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxRulePanel;->dp(F)I

    move-result v2

    int-to-float v2, v2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2, v4}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 170
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 172
    const-string v1, "\u5f00\u542f"

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxRulePanel;->bigButton(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    .line 173
    const-string v2, "ux_rule_switch"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 174
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v2, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 175
    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxRulePanel;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 176
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 177
    new-instance v2, Lcom/termux/app/ux/UxRulePanel$3;

    invoke-direct {v2, p0}, Lcom/termux/app/ux/UxRulePanel$3;-><init>(Lcom/termux/app/ux/UxRulePanel;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 185
    iput-object v1, p0, Lcom/termux/app/ux/UxRulePanel;->switchBtn:Landroid/widget/TextView;

    .line 186
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 187
    return-object v0
.end method

.method private dp(F)I
    .locals 1

    .line 533
    iget-object v0, p0, Lcom/termux/app/ux/UxRulePanel;->act:Lcom/termux/app/ux/UxShellActivity;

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

.method private editRule(Lcom/termux/app/ux/UxRuleStore$Rule;)V
    .locals 19

    .line 295
    move-object/from16 v1, p0

    const/4 v0, 0x1

    const/4 v2, 0x0

    if-nez p1, :cond_0

    const/4 v14, 0x1

    goto :goto_0

    :cond_0
    const/4 v14, 0x0

    .line 296
    :goto_0
    if-eqz v14, :cond_1

    new-instance v3, Lcom/termux/app/ux/UxRuleStore$Rule;

    invoke-direct {v3}, Lcom/termux/app/ux/UxRuleStore$Rule;-><init>()V

    goto :goto_1

    :cond_1
    move-object/from16 v3, p1

    .line 298
    :goto_1
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v5, v1, Lcom/termux/app/ux/UxRulePanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v4, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 299
    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 300
    const/high16 v5, 0x41a00000    # 20.0f

    invoke-direct {v1, v5}, Lcom/termux/app/ux/UxRulePanel;->dp(F)I

    move-result v6

    const/high16 v7, 0x41200000    # 10.0f

    invoke-direct {v1, v7}, Lcom/termux/app/ux/UxRulePanel;->dp(F)I

    move-result v7

    invoke-direct {v1, v5}, Lcom/termux/app/ux/UxRulePanel;->dp(F)I

    move-result v5

    const/high16 v8, 0x40800000    # 4.0f

    invoke-direct {v1, v8}, Lcom/termux/app/ux/UxRulePanel;->dp(F)I

    move-result v8

    invoke-virtual {v4, v6, v7, v5, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 302
    const-string v5, "\u5305\u540d\uff0c\u5982 com.tencent.mm"

    iget-object v6, v3, Lcom/termux/app/ux/UxRuleStore$Rule;->pkg:Ljava/lang/String;

    invoke-direct {v1, v5, v6, v2}, Lcom/termux/app/ux/UxRulePanel;->input(Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/EditText;

    move-result-object v5

    .line 303
    const-string v6, "\u76ee\u6807\u5305\u540d"

    invoke-direct {v1, v6}, Lcom/termux/app/ux/UxRulePanel;->label(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 304
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 306
    const-string v6, "\u8981\u8bc6\u522b\u7684\u6587\u5b57 / id"

    iget-object v7, v3, Lcom/termux/app/ux/UxRuleStore$Rule;->keyword:Ljava/lang/String;

    invoke-direct {v1, v6, v7, v2}, Lcom/termux/app/ux/UxRulePanel;->input(Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/EditText;

    move-result-object v6

    .line 307
    const-string v7, "\u5339\u914d\u5185\u5bb9"

    invoke-direct {v1, v7}, Lcom/termux/app/ux/UxRulePanel;->label(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v7

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 308
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 310
    const-string v7, "\u63a7\u4ef6 ID"

    const-string v8, "\u4efb\u610f\u4e00\u9879"

    const-string v9, "\u6587\u5b57 text"

    const-string v10, "\u5185\u5bb9\u63cf\u8ff0"

    filled-new-array {v9, v10, v7, v8}, [Ljava/lang/String;

    move-result-object v7

    invoke-direct {v1, v7}, Lcom/termux/app/ux/UxRulePanel;->spinner([Ljava/lang/String;)Landroid/widget/Spinner;

    move-result-object v7

    .line 311
    iget v8, v3, Lcom/termux/app/ux/UxRuleStore$Rule;->field:I

    invoke-virtual {v7, v8}, Landroid/widget/Spinner;->setSelection(I)V

    .line 312
    const-string v8, "\u5339\u914d\u4f4d\u7f6e"

    invoke-direct {v1, v8}, Lcom/termux/app/ux/UxRulePanel;->label(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v8

    invoke-virtual {v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 313
    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 315
    move-object v8, v6

    new-instance v6, Landroid/widget/CheckBox;

    iget-object v9, v1, Lcom/termux/app/ux/UxRulePanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v6, v9}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    .line 316
    const-string v9, "\u7cbe\u786e\u5339\u914d\uff08\u5426\u5219\u4e3a\u5305\u542b\uff09"

    invoke-virtual {v6, v9}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 317
    const/high16 v9, 0x41500000    # 13.0f

    invoke-virtual {v6, v9}, Landroid/widget/CheckBox;->setTextSize(F)V

    .line 318
    iget v9, v1, Lcom/termux/app/ux/UxRulePanel;->textMain:I

    invoke-virtual {v6, v9}, Landroid/widget/CheckBox;->setTextColor(I)V

    .line 319
    iget-boolean v9, v3, Lcom/termux/app/ux/UxRuleStore$Rule;->exact:Z

    invoke-virtual {v6, v9}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 320
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 322
    const-string v9, "\u957f\u6309"

    const-string v10, "\u70b9\u51fb\u5339\u914d\u5230\u7684\u63a7\u4ef6"

    const-string v11, "\u70b9\u51fb\u5750\u6807"

    const-string v12, "\u6ed1\u52a8"

    filled-new-array {v11, v12, v9, v10}, [Ljava/lang/String;

    move-result-object v9

    invoke-direct {v1, v9}, Lcom/termux/app/ux/UxRulePanel;->spinner([Ljava/lang/String;)Landroid/widget/Spinner;

    move-result-object v9

    .line 323
    iget v10, v3, Lcom/termux/app/ux/UxRuleStore$Rule;->action:I

    invoke-virtual {v9, v10}, Landroid/widget/Spinner;->setSelection(I)V

    .line 324
    const-string v10, "\u6267\u884c\u52a8\u4f5c"

    invoke-direct {v1, v10}, Lcom/termux/app/ux/UxRulePanel;->label(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v10

    invoke-virtual {v4, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 325
    invoke-virtual {v4, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 327
    iget v10, v3, Lcom/termux/app/ux/UxRuleStore$Rule;->x1:I

    invoke-static {v10}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v10

    const-string v11, "\u8d77\u70b9 X"

    invoke-direct {v1, v11, v10, v0}, Lcom/termux/app/ux/UxRulePanel;->input(Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/EditText;

    move-result-object v10

    .line 328
    iget v11, v3, Lcom/termux/app/ux/UxRuleStore$Rule;->y1:I

    invoke-static {v11}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v11

    const-string v12, "\u8d77\u70b9 Y"

    invoke-direct {v1, v12, v11, v0}, Lcom/termux/app/ux/UxRulePanel;->input(Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/EditText;

    move-result-object v11

    .line 329
    new-instance v12, Landroid/widget/LinearLayout;

    iget-object v13, v1, Lcom/termux/app/ux/UxRulePanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v12, v13}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 330
    invoke-virtual {v12, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 331
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v15, -0x2

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-direct {v13, v2, v15, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v12, v10, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 332
    const/high16 v13, 0x41000000    # 8.0f

    invoke-direct {v1, v13}, Lcom/termux/app/ux/UxRulePanel;->dp(F)I

    move-result v13

    invoke-virtual {v11}, Landroid/widget/EditText;->getPaddingTop()I

    move-result v0

    invoke-virtual {v11}, Landroid/widget/EditText;->getPaddingRight()I

    move-result v2

    invoke-virtual {v11}, Landroid/widget/EditText;->getPaddingBottom()I

    move-result v15

    invoke-virtual {v11, v13, v0, v2, v15}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 333
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v13, -0x2

    const/4 v15, 0x0

    invoke-direct {v0, v15, v13, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v12, v11, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 334
    const-string v0, "\u8d77\u70b9\u5750\u6807"

    invoke-direct {v1, v0}, Lcom/termux/app/ux/UxRulePanel;->label(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 335
    invoke-virtual {v4, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 337
    iget v0, v3, Lcom/termux/app/ux/UxRuleStore$Rule;->x2:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    const-string v2, "\u7ec8\u70b9 X"

    const/4 v12, 0x1

    invoke-direct {v1, v2, v0, v12}, Lcom/termux/app/ux/UxRulePanel;->input(Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/EditText;

    move-result-object v0

    .line 338
    iget v2, v3, Lcom/termux/app/ux/UxRuleStore$Rule;->y2:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const-string v13, "\u7ec8\u70b9 Y"

    invoke-direct {v1, v13, v2, v12}, Lcom/termux/app/ux/UxRulePanel;->input(Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/EditText;

    move-result-object v2

    .line 339
    new-instance v12, Landroid/widget/LinearLayout;

    iget-object v13, v1, Lcom/termux/app/ux/UxRulePanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v12, v13}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 340
    const/4 v15, 0x0

    invoke-virtual {v12, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 341
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    move-object/from16 v17, v5

    move-object/from16 v18, v6

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, -0x2

    invoke-direct {v13, v15, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v12, v0, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 342
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v13, v15, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v12, v2, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 343
    const-string v5, "\u7ec8\u70b9\u5750\u6807\uff08\u6ed1\u52a8\u7528\uff09"

    invoke-direct {v1, v5}, Lcom/termux/app/ux/UxRulePanel;->label(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 344
    invoke-virtual {v4, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 346
    iget v5, v3, Lcom/termux/app/ux/UxRuleStore$Rule;->durationMs:I

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    const-string v6, "\u65f6\u957f\u6beb\u79d2"

    const/4 v12, 0x1

    invoke-direct {v1, v6, v5, v12}, Lcom/termux/app/ux/UxRulePanel;->input(Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/EditText;

    move-result-object v5

    .line 347
    iget v6, v3, Lcom/termux/app/ux/UxRuleStore$Rule;->cooldownMs:I

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    const-string v13, "\u51b7\u5374\u6beb\u79d2"

    invoke-direct {v1, v13, v6, v12}, Lcom/termux/app/ux/UxRulePanel;->input(Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/EditText;

    move-result-object v13

    .line 348
    new-instance v6, Landroid/widget/LinearLayout;

    iget-object v12, v1, Lcom/termux/app/ux/UxRulePanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v6, v12}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 349
    const/4 v15, 0x0

    invoke-virtual {v6, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 350
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    move-object/from16 v16, v0

    move-object/from16 p1, v2

    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v2, -0x2

    invoke-direct {v12, v15, v2, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v5, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 351
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v12, v15, v2, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v13, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 352
    const-string v0, "\u52a8\u4f5c\u65f6\u957f / \u89e6\u53d1\u51b7\u5374"

    invoke-direct {v1, v0}, Lcom/termux/app/ux/UxRulePanel;->label(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 353
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 355
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v2, v1, Lcom/termux/app/ux/UxRulePanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 356
    if-eqz v14, :cond_2

    const-string v2, "\u6dfb\u52a0\u89c4\u5219"

    goto :goto_2

    :cond_2
    const-string v2, "\u7f16\u8f91\u89c4\u5219"

    :goto_2
    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 357
    invoke-virtual {v0, v4}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v15

    new-instance v0, Lcom/termux/app/ux/UxRulePanel$7;

    move-object v2, v3

    move-object v12, v5

    move-object v5, v7

    move-object v4, v8

    move-object v7, v9

    move-object v8, v10

    move-object v9, v11

    move-object/from16 v10, v16

    move-object/from16 v3, v17

    move-object/from16 v6, v18

    move-object/from16 v11, p1

    invoke-direct/range {v0 .. v14}, Lcom/termux/app/ux/UxRulePanel$7;-><init>(Lcom/termux/app/ux/UxRulePanel;Lcom/termux/app/ux/UxRuleStore$Rule;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/Spinner;Landroid/widget/CheckBox;Landroid/widget/Spinner;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Z)V

    .line 358
    const-string v1, "\u4fdd\u5b58"

    invoke-virtual {v15, v1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 384
    const-string v1, "\u53d6\u6d88"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 385
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 386
    return-void
.end method

.method private static fieldName(I)Ljava/lang/String;
    .locals 1

    .line 427
    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    .line 428
    const-string p0, "\u5185\u5bb9\u63cf\u8ff0"

    return-object p0

    .line 430
    :cond_0
    const/4 v0, 0x2

    if-ne p0, v0, :cond_1

    .line 431
    const-string p0, "\u63a7\u4ef6ID"

    return-object p0

    .line 433
    :cond_1
    const/4 v0, 0x3

    if-ne p0, v0, :cond_2

    .line 434
    const-string p0, "\u4efb\u610f"

    return-object p0

    .line 436
    :cond_2
    const-string p0, "\u6587\u5b57"

    return-object p0
.end method

.method private input(Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/EditText;
    .locals 2

    .line 391
    new-instance v0, Landroid/widget/EditText;

    iget-object v1, p0, Lcom/termux/app/ux/UxRulePanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 392
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 393
    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 394
    const/high16 p1, 0x41500000    # 13.0f

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setTextSize(F)V

    .line 395
    iget p1, p0, Lcom/termux/app/ux/UxRulePanel;->textMain:I

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setTextColor(I)V

    .line 396
    if-eqz p3, :cond_0

    const/4 p1, 0x2

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setInputType(I)V

    .line 397
    return-object v0
.end method

.method private label(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 3

    .line 401
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxRulePanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 402
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 403
    const/high16 p1, 0x41380000    # 11.5f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 404
    iget p1, p0, Lcom/termux/app/ux/UxRulePanel;->textDim:I

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 405
    const/high16 p1, 0x41000000    # 8.0f

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxRulePanel;->dp(F)I

    move-result p1

    const/high16 v1, 0x40000000    # 2.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxRulePanel;->dp(F)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, p1, v2, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 406
    return-object v0
.end method

.method private static num(Landroid/widget/EditText;I)I
    .locals 0

    .line 420
    :try_start_0
    invoke-virtual {p0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 421
    :catchall_0
    move-exception p0

    .line 422
    return p1
.end method

.method private pill(Ljava/lang/String;II)Landroid/widget/TextView;
    .locals 2

    .line 495
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxRulePanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 496
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 497
    const/high16 p1, 0x41480000    # 12.5f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 498
    const-string p1, "sans-serif-medium"

    const/4 v1, 0x0

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 499
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 500
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 501
    const/16 p1, 0xe

    invoke-direct {p0, p2, p1, v1}, Lcom/termux/app/ux/UxRulePanel;->round(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 502
    const/high16 p1, 0x41200000    # 10.0f

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxRulePanel;->dp(F)I

    move-result p2

    const/high16 p3, 0x40e00000    # 7.0f

    invoke-direct {p0, p3}, Lcom/termux/app/ux/UxRulePanel;->dp(F)I

    move-result v1

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxRulePanel;->dp(F)I

    move-result p1

    invoke-direct {p0, p3}, Lcom/termux/app/ux/UxRulePanel;->dp(F)I

    move-result p3

    invoke-virtual {v0, p2, v1, p1, p3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 503
    return-object v0
.end method

.method private refresh()V
    .locals 7

    .line 201
    iget-object v0, p0, Lcom/termux/app/ux/UxRulePanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxRuleStore;->load(Landroid/content/Context;)Lcom/termux/app/ux/UxRuleStore$Config;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/app/ux/UxRulePanel;->cfg:Lcom/termux/app/ux/UxRuleStore$Config;

    .line 202
    iget-object v0, p0, Lcom/termux/app/ux/UxRulePanel;->cfg:Lcom/termux/app/ux/UxRuleStore$Config;

    iget-boolean v0, v0, Lcom/termux/app/ux/UxRuleStore$Config;->enabled:Z

    .line 203
    iget-object v1, p0, Lcom/termux/app/ux/UxRulePanel;->switchBtn:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    const-string v2, "\u5173\u95ed\u6761\u4ef6\u52a8\u4f5c"

    goto :goto_0

    :cond_0
    const-string v2, "\u5f00\u542f\u6761\u4ef6\u52a8\u4f5c"

    :goto_0
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 204
    iget-object v1, p0, Lcom/termux/app/ux/UxRulePanel;->switchBtn:Landroid/widget/TextView;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 205
    iget-object v1, p0, Lcom/termux/app/ux/UxRulePanel;->switchBtn:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    const v0, -0x23d9da

    const/16 v3, 0xff

    invoke-direct {p0, v0, v3}, Lcom/termux/app/ux/UxRulePanel;->withAlpha(II)I

    move-result v0

    goto :goto_1

    :cond_1
    iget v0, p0, Lcom/termux/app/ux/UxRulePanel;->accent:I

    :goto_1
    const/16 v3, 0xe

    const/4 v4, 0x0

    invoke-direct {p0, v0, v3, v4}, Lcom/termux/app/ux/UxRulePanel;->round(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 207
    iget-object v0, p0, Lcom/termux/app/ux/UxRulePanel;->ruleList:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 208
    iget-object v0, p0, Lcom/termux/app/ux/UxRulePanel;->cfg:Lcom/termux/app/ux/UxRuleStore$Config;

    iget-object v0, v0, Lcom/termux/app/ux/UxRuleStore$Config;->rules:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, -0x2

    if-nez v0, :cond_2

    .line 209
    new-instance v0, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/termux/app/ux/UxRulePanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 210
    const-string v3, "\u8fd8\u6ca1\u6709\u89c4\u5219\uff0c\u70b9\u4e0b\u9762\u7684\u300c\u6dfb\u52a0\u89c4\u5219\u300d\u5f00\u59cb\u3002"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 211
    const/high16 v3, 0x41480000    # 12.5f

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 212
    iget v3, p0, Lcom/termux/app/ux/UxRulePanel;->textDim:I

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 213
    const/high16 v3, 0x41400000    # 12.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxRulePanel;->dp(F)I

    move-result v4

    const/high16 v5, 0x41800000    # 16.0f

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxRulePanel;->dp(F)I

    move-result v6

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxRulePanel;->dp(F)I

    move-result v3

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxRulePanel;->dp(F)I

    move-result v5

    invoke-virtual {v0, v4, v6, v3, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 214
    iget v3, p0, Lcom/termux/app/ux/UxRulePanel;->cardBg:I

    const/16 v4, 0x10

    iget v5, p0, Lcom/termux/app/ux/UxRulePanel;->stroke:I

    invoke-direct {p0, v3, v4, v5}, Lcom/termux/app/ux/UxRulePanel;->round(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 215
    iget-object v3, p0, Lcom/termux/app/ux/UxRulePanel;->ruleList:Landroid/widget/LinearLayout;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 216
    return-void

    .line 218
    :cond_2
    nop

    :goto_2
    iget-object v0, p0, Lcom/termux/app/ux/UxRulePanel;->cfg:Lcom/termux/app/ux/UxRuleStore$Config;

    iget-object v0, v0, Lcom/termux/app/ux/UxRuleStore$Config;->rules:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v4, v0, :cond_3

    .line 219
    iget-object v0, p0, Lcom/termux/app/ux/UxRulePanel;->cfg:Lcom/termux/app/ux/UxRuleStore$Config;

    iget-object v0, v0, Lcom/termux/app/ux/UxRuleStore$Config;->rules:Ljava/util/ArrayList;

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/termux/app/ux/UxRuleStore$Rule;

    .line 220
    iget-object v3, p0, Lcom/termux/app/ux/UxRulePanel;->ruleList:Landroid/widget/LinearLayout;

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxRulePanel;->ruleCard(Lcom/termux/app/ux/UxRuleStore$Rule;)Landroid/view/View;

    move-result-object v0

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 218
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 222
    :cond_3
    return-void
.end method

.method private resolveTheme()V
    .locals 3

    .line 453
    iget-object v0, p0, Lcom/termux/app/ux/UxRulePanel;->act:Lcom/termux/app/ux/UxShellActivity;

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

    .line 455
    :goto_0
    if-eqz v0, :cond_1

    const v1, -0xf1efed

    goto :goto_1

    :cond_1
    const v1, -0xa0908

    :goto_1
    const-string v2, "uxBg"

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/UxRulePanel;->themeColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/termux/app/ux/UxRulePanel;->pageBg:I

    .line 456
    if-eqz v0, :cond_2

    const v1, -0xe8e5e1

    goto :goto_2

    :cond_2
    const/4 v1, -0x1

    :goto_2
    const-string v2, "uxSurface"

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/UxRulePanel;->themeColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/termux/app/ux/UxRulePanel;->cardBg:I

    .line 457
    if-eqz v0, :cond_3

    const v1, -0xd9d4cd

    goto :goto_3

    :cond_3
    const v1, -0x191714

    :goto_3
    const-string v2, "uxDivider"

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/UxRulePanel;->themeColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/termux/app/ux/UxRulePanel;->stroke:I

    .line 458
    if-eqz v0, :cond_4

    const v1, -0xd0b09

    goto :goto_4

    :cond_4
    const v1, -0xeeebe8

    :goto_4
    const-string v2, "uxText"

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/UxRulePanel;->themeColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/termux/app/ux/UxRulePanel;->textMain:I

    .line 459
    if-eqz v0, :cond_5

    const v0, -0x675d4d

    goto :goto_5

    :cond_5
    const v0, -0x948d80

    :goto_5
    const-string v1, "uxTextSecondary"

    invoke-direct {p0, v1, v0}, Lcom/termux/app/ux/UxRulePanel;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxRulePanel;->textDim:I

    .line 460
    const-string v0, "colorPrimary"

    const v1, -0xc47d0a

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxRulePanel;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxRulePanel;->accent:I

    .line 461
    return-void
.end method

.method private round(III)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 519
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 520
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 521
    int-to-float p1, p2

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxRulePanel;->dp(F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 522
    if-eqz p3, :cond_0

    .line 523
    const/high16 p1, 0x3f800000    # 1.0f

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxRulePanel;->dp(F)I

    move-result p1

    const/4 p2, 0x1

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-virtual {v0, p1, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 525
    :cond_0
    return-object v0
.end method

.method private ruleCard(Lcom/termux/app/ux/UxRuleStore$Rule;)Landroid/view/View;
    .locals 8

    .line 225
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxRulePanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 226
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 227
    iget v1, p0, Lcom/termux/app/ux/UxRulePanel;->cardBg:I

    const/16 v2, 0x10

    iget v3, p0, Lcom/termux/app/ux/UxRulePanel;->stroke:I

    invoke-direct {p0, v1, v2, v3}, Lcom/termux/app/ux/UxRulePanel;->round(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 228
    const/high16 v1, 0x41400000    # 12.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxRulePanel;->dp(F)I

    move-result v2

    const/high16 v3, 0x41200000    # 10.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxRulePanel;->dp(F)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxRulePanel;->dp(F)I

    move-result v1

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxRulePanel;->dp(F)I

    move-result v3

    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 229
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 230
    const/high16 v4, 0x41000000    # 8.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxRulePanel;->dp(F)I

    move-result v5

    iput v5, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 231
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 233
    new-instance v1, Landroid/widget/TextView;

    iget-object v5, p0, Lcom/termux/app/ux/UxRulePanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 234
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-boolean v6, p1, Lcom/termux/app/ux/UxRuleStore$Rule;->enabled:Z

    if-eqz v6, :cond_0

    const-string v6, "\u25cf "

    goto :goto_0

    :cond_0
    const-string v6, "\u25cb "

    :goto_0
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, p1, Lcom/termux/app/ux/UxRuleStore$Rule;->pkg:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 235
    const/high16 v5, 0x41600000    # 14.0f

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 236
    const-string v5, "sans-serif-medium"

    const/4 v6, 0x0

    invoke-static {v5, v6}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 237
    iget-boolean v5, p1, Lcom/termux/app/ux/UxRuleStore$Rule;->enabled:Z

    if-eqz v5, :cond_1

    iget v5, p0, Lcom/termux/app/ux/UxRulePanel;->accent:I

    goto :goto_1

    :cond_1
    iget v5, p0, Lcom/termux/app/ux/UxRulePanel;->textDim:I

    :goto_1
    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 238
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 240
    new-instance v1, Landroid/widget/TextView;

    iget-object v5, p0, Lcom/termux/app/ux/UxRulePanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 241
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget v7, p1, Lcom/termux/app/ux/UxRuleStore$Rule;->field:I

    invoke-static {v7}, Lcom/termux/app/ux/UxRulePanel;->fieldName(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-boolean v7, p1, Lcom/termux/app/ux/UxRuleStore$Rule;->exact:Z

    if-eqz v7, :cond_2

    const-string v7, " \u7cbe\u786e= "

    goto :goto_2

    :cond_2
    const-string v7, " \u5305\u542b= "

    :goto_2
    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v7, p1, Lcom/termux/app/ux/UxRuleStore$Rule;->keyword:Ljava/lang/String;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, "\n\u52a8\u4f5c: "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 242
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxRulePanel;->actionName(Lcom/termux/app/ux/UxRuleStore$Rule;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, "\n\u51b7\u5374: "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget v7, p1, Lcom/termux/app/ux/UxRuleStore$Rule;->cooldownMs:I

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, " \u6beb\u79d2"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 241
    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 243
    const/high16 v5, 0x41380000    # 11.5f

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 244
    iget v5, p0, Lcom/termux/app/ux/UxRulePanel;->textDim:I

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 245
    const/high16 v5, 0x40800000    # 4.0f

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxRulePanel;->dp(F)I

    move-result v5

    invoke-virtual {v1, v6, v5, v6, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 246
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 248
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v5, p0, Lcom/termux/app/ux/UxRulePanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 249
    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 250
    const v5, 0x800005

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 251
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 252
    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxRulePanel;->dp(F)I

    move-result v2

    iput v2, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 253
    invoke-virtual {v0, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 255
    iget-boolean v2, p1, Lcom/termux/app/ux/UxRuleStore$Rule;->enabled:Z

    if-eqz v2, :cond_3

    const-string v2, "\u505c\u7528"

    goto :goto_3

    :cond_3
    const-string v2, "\u542f\u7528"

    :goto_3
    iget v5, p0, Lcom/termux/app/ux/UxRulePanel;->accent:I

    const/16 v6, 0x18

    invoke-direct {p0, v5, v6}, Lcom/termux/app/ux/UxRulePanel;->withAlpha(II)I

    move-result v5

    iget v7, p0, Lcom/termux/app/ux/UxRulePanel;->accent:I

    invoke-direct {p0, v2, v5, v7}, Lcom/termux/app/ux/UxRulePanel;->pill(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    .line 256
    new-instance v5, Lcom/termux/app/ux/UxRulePanel$4;

    invoke-direct {v5, p0, p1}, Lcom/termux/app/ux/UxRulePanel$4;-><init>(Lcom/termux/app/ux/UxRulePanel;Lcom/termux/app/ux/UxRuleStore$Rule;)V

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 264
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 266
    iget v2, p0, Lcom/termux/app/ux/UxRulePanel;->accent:I

    invoke-direct {p0, v2, v6}, Lcom/termux/app/ux/UxRulePanel;->withAlpha(II)I

    move-result v2

    iget v5, p0, Lcom/termux/app/ux/UxRulePanel;->accent:I

    const-string v7, "\u7f16\u8f91"

    invoke-direct {p0, v7, v2, v5}, Lcom/termux/app/ux/UxRulePanel;->pill(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    .line 267
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 268
    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxRulePanel;->dp(F)I

    move-result v7

    iput v7, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 269
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 270
    new-instance v5, Lcom/termux/app/ux/UxRulePanel$5;

    invoke-direct {v5, p0, p1}, Lcom/termux/app/ux/UxRulePanel$5;-><init>(Lcom/termux/app/ux/UxRulePanel;Lcom/termux/app/ux/UxRuleStore$Rule;)V

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 276
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 278
    const-string v2, "\u5220\u9664"

    const v5, -0x23d9da

    invoke-direct {p0, v5, v6}, Lcom/termux/app/ux/UxRulePanel;->withAlpha(II)I

    move-result v6

    invoke-direct {p0, v2, v6, v5}, Lcom/termux/app/ux/UxRulePanel;->pill(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    .line 279
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 280
    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxRulePanel;->dp(F)I

    move-result v3

    iput v3, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 281
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 282
    new-instance v3, Lcom/termux/app/ux/UxRulePanel$6;

    invoke-direct {v3, p0, p1}, Lcom/termux/app/ux/UxRulePanel$6;-><init>(Lcom/termux/app/ux/UxRulePanel;Lcom/termux/app/ux/UxRuleStore$Rule;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 290
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 291
    return-object v0
.end method

.method private save()V
    .locals 2

    .line 193
    iget-object v0, p0, Lcom/termux/app/ux/UxRulePanel;->act:Lcom/termux/app/ux/UxShellActivity;

    iget-object v1, p0, Lcom/termux/app/ux/UxRulePanel;->cfg:Lcom/termux/app/ux/UxRuleStore$Config;

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxRuleStore;->save(Landroid/content/Context;Lcom/termux/app/ux/UxRuleStore$Config;)V

    .line 194
    invoke-static {}, Lcom/termux/app/ux/UxClickService;->get()Lcom/termux/app/ux/UxClickService;

    move-result-object v0

    .line 195
    if-eqz v0, :cond_0

    .line 196
    invoke-virtual {v0}, Lcom/termux/app/ux/UxClickService;->reloadRules()V

    .line 198
    :cond_0
    return-void
.end method

.method private sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 4

    .line 485
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxRulePanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 486
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 487
    const/high16 p1, 0x41400000    # 12.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 488
    iget p1, p0, Lcom/termux/app/ux/UxRulePanel;->textDim:I

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 489
    const-string p1, "sans-serif-medium"

    const/4 v1, 0x0

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 490
    const/high16 p1, 0x40800000    # 4.0f

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxRulePanel;->dp(F)I

    move-result v1

    const/high16 v2, 0x41600000    # 14.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxRulePanel;->dp(F)I

    move-result v2

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxRulePanel;->dp(F)I

    move-result p1

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxRulePanel;->dp(F)I

    move-result v3

    invoke-virtual {v0, v1, v2, p1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 491
    return-object v0
.end method

.method private spinner([Ljava/lang/String;)Landroid/widget/Spinner;
    .locals 4

    .line 410
    new-instance v0, Landroid/widget/Spinner;

    iget-object v1, p0, Lcom/termux/app/ux/UxRulePanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/Spinner;-><init>(Landroid/content/Context;)V

    .line 411
    new-instance v1, Landroid/widget/ArrayAdapter;

    iget-object v2, p0, Lcom/termux/app/ux/UxRulePanel;->act:Lcom/termux/app/ux/UxShellActivity;

    const v3, 0x1090008

    invoke-direct {v1, v2, v3, p1}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 413
    const p1, 0x1090009

    invoke-virtual {v1, p1}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 414
    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 415
    return-object v0
.end method

.method private themeColor(Ljava/lang/String;I)I
    .locals 3

    .line 465
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxRulePanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "attr"

    iget-object v2, p0, Lcom/termux/app/ux/UxRulePanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v2}, Lcom/termux/app/ux/UxShellActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 466
    if-nez p1, :cond_0

    .line 467
    return p2

    .line 469
    :cond_0
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 470
    iget-object v1, p0, Lcom/termux/app/ux/UxRulePanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v1}, Lcom/termux/app/ux/UxShellActivity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, p1, v0, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 471
    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1c

    if-lt p1, v1, :cond_1

    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1f

    if-gt p1, v1, :cond_1

    .line 473
    iget p1, v0, Landroid/util/TypedValue;->data:I

    return p1

    .line 475
    :cond_1
    iget p1, v0, Landroid/util/TypedValue;->resourceId:I

    if-eqz p1, :cond_2

    .line 476
    iget-object p1, p0, Lcom/termux/app/ux/UxRulePanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {p1}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    iget v0, v0, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    .line 480
    :cond_2
    goto :goto_0

    .line 479
    :catchall_0
    move-exception p1

    .line 481
    :goto_0
    return p2
.end method

.method private withAlpha(II)I
    .locals 1

    .line 529
    const v0, 0xffffff

    and-int/2addr p1, v0

    shl-int/lit8 p2, p2, 0x18

    or-int/2addr p1, p2

    return p1
.end method


# virtual methods
.method public getView()Landroid/view/View;
    .locals 1

    .line 56
    iget-object v0, p0, Lcom/termux/app/ux/UxRulePanel;->scroll:Landroid/widget/ScrollView;

    return-object v0
.end method

.method public onHide()V
    .locals 0

    .line 64
    return-void
.end method

.method public onShow()V
    .locals 0

    .line 60
    invoke-direct {p0}, Lcom/termux/app/ux/UxRulePanel;->refresh()V

    .line 61
    return-void
.end method
