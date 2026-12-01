.class public Lcom/termux/app/ux/UxSmartPanel;
.super Ljava/lang/Object;
.source "UxSmartPanel.java"

# interfaces
.implements Lcom/termux/app/ux/UxSmartFlow$Ui;


# instance fields
.field private accent:I

.field private final act:Lcom/termux/app/ux/UxShellActivity;

.field private cardBg:I

.field private content:Landroid/widget/LinearLayout;

.field private enableBtn:Landroid/widget/TextView;

.field private enableDot:Landroid/widget/TextView;

.field private enableText:Landroid/widget/TextView;

.field private listBox:Landroid/widget/LinearLayout;

.field private final onBack:Ljava/lang/Runnable;

.field private pageBg:I

.field private recordBtn:Landroid/widget/TextView;

.field private recordHint:Landroid/widget/TextView;

.field private scroll:Landroid/widget/ScrollView;

.field private stopBtn:Landroid/widget/TextView;

.field private stroke:I

.field private final tasks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/termux/app/ux/UxSmartStore$Task;",
            ">;"
        }
    .end annotation
.end field

.field private textDim:I

.field private textMain:I

.field private final ticker:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>(Lcom/termux/app/ux/UxShellActivity;Ljava/lang/Runnable;)V
    .locals 1

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/termux/app/ux/UxSmartPanel;->tasks:Ljava/util/List;

    .line 57
    new-instance v0, Lcom/termux/app/ux/UxSmartPanel$1;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/UxSmartPanel$1;-><init>(Lcom/termux/app/ux/UxSmartPanel;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxSmartPanel;->ticker:Ljava/lang/Runnable;

    .line 68
    iput-object p1, p0, Lcom/termux/app/ux/UxSmartPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    .line 69
    iput-object p2, p0, Lcom/termux/app/ux/UxSmartPanel;->onBack:Ljava/lang/Runnable;

    .line 70
    invoke-direct {p0}, Lcom/termux/app/ux/UxSmartPanel;->build()V

    .line 71
    return-void
.end method

.method static synthetic access$000(Lcom/termux/app/ux/UxSmartPanel;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Lcom/termux/app/ux/UxSmartPanel;->refreshState()V

    return-void
.end method

.method static synthetic access$100(Lcom/termux/app/ux/UxSmartPanel;)Landroid/widget/ScrollView;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/termux/app/ux/UxSmartPanel;->scroll:Landroid/widget/ScrollView;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/termux/app/ux/UxSmartPanel;Lcom/termux/app/ux/UxSmartStore$Task;)V
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSmartPanel;->confirmDelete(Lcom/termux/app/ux/UxSmartStore$Task;)V

    return-void
.end method

.method static synthetic access$1100(Lcom/termux/app/ux/UxSmartPanel;Lcom/termux/app/ux/UxSmartStore$Task;)V
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSmartPanel;->taskMenu(Lcom/termux/app/ux/UxSmartStore$Task;)V

    return-void
.end method

.method static synthetic access$200(Lcom/termux/app/ux/UxSmartPanel;)Ljava/lang/Runnable;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/termux/app/ux/UxSmartPanel;->onBack:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$300(Lcom/termux/app/ux/UxSmartPanel;)Lcom/termux/app/ux/UxShellActivity;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/termux/app/ux/UxSmartPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    return-object p0
.end method

.method static synthetic access$400(Lcom/termux/app/ux/UxSmartPanel;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Lcom/termux/app/ux/UxSmartPanel;->toggleRecord()V

    return-void
.end method

.method static synthetic access$500(Lcom/termux/app/ux/UxSmartPanel;Lcom/termux/app/ux/UxSmartStore$Task;Z)V
    .locals 0

    .line 33
    invoke-direct {p0, p1, p2}, Lcom/termux/app/ux/UxSmartPanel;->runTask(Lcom/termux/app/ux/UxSmartStore$Task;Z)V

    return-void
.end method

.method static synthetic access$600(Lcom/termux/app/ux/UxSmartPanel;Lcom/termux/app/ux/UxSmartStore$Task;)V
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSmartPanel;->showSteps(Lcom/termux/app/ux/UxSmartStore$Task;)V

    return-void
.end method

.method static synthetic access$700(Lcom/termux/app/ux/UxSmartPanel;Lcom/termux/app/ux/UxSmartStore$Task;)V
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSmartPanel;->rename(Lcom/termux/app/ux/UxSmartStore$Task;)V

    return-void
.end method

.method static synthetic access$800(Lcom/termux/app/ux/UxSmartPanel;I)I
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSmartPanel;->nextTimeout(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$900(Lcom/termux/app/ux/UxSmartPanel;Ljava/lang/String;)V
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSmartPanel;->toast(Ljava/lang/String;)V

    return-void
.end method

.method private build()V
    .locals 12

    .line 96
    invoke-direct {p0}, Lcom/termux/app/ux/UxSmartPanel;->resolveTheme()V

    .line 98
    new-instance v0, Landroid/widget/ScrollView;

    iget-object v1, p0, Lcom/termux/app/ux/UxSmartPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxSmartPanel;->scroll:Landroid/widget/ScrollView;

    .line 99
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartPanel;->scroll:Landroid/widget/ScrollView;

    iget v1, p0, Lcom/termux/app/ux/UxSmartPanel;->pageBg:I

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 100
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartPanel;->scroll:Landroid/widget/ScrollView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 101
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartPanel;->scroll:Landroid/widget/ScrollView;

    const-string v2, "ux_smart_panel"

    invoke-virtual {v0, v2}, Landroid/widget/ScrollView;->setTag(Ljava/lang/Object;)V

    .line 103
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/termux/app/ux/UxSmartPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxSmartPanel;->content:Landroid/widget/LinearLayout;

    .line 104
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartPanel;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 105
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartPanel;->content:Landroid/widget/LinearLayout;

    const/high16 v2, 0x41800000    # 16.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxSmartPanel;->dp(F)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxSmartPanel;->dp(F)I

    move-result v2

    const/high16 v4, 0x41f00000    # 30.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxSmartPanel;->dp(F)I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {v0, v3, v5, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 106
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartPanel;->scroll:Landroid/widget/ScrollView;

    iget-object v2, p0, Lcom/termux/app/ux/UxSmartPanel;->content:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/view/ViewGroup$LayoutParams;

    const/4 v4, -0x1

    const/4 v6, -0x2

    invoke-direct {v3, v4, v6}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 108
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/termux/app/ux/UxSmartPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 109
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 110
    const/high16 v2, 0x40800000    # 4.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxSmartPanel;->dp(F)I

    move-result v3

    const/high16 v7, 0x41600000    # 14.0f

    invoke-direct {p0, v7}, Lcom/termux/app/ux/UxSmartPanel;->dp(F)I

    move-result v7

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxSmartPanel;->dp(F)I

    move-result v8

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxSmartPanel;->dp(F)I

    move-result v9

    invoke-virtual {v0, v3, v7, v8, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 112
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v7, p0, Lcom/termux/app/ux/UxSmartPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v3, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 113
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 114
    const/16 v7, 0x10

    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 116
    new-instance v7, Landroid/widget/ImageView;

    iget-object v8, p0, Lcom/termux/app/ux/UxSmartPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v7, v8}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 117
    const-string v8, "\u8fd4\u56de"

    invoke-virtual {v7, v8}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 118
    iget-object v8, p0, Lcom/termux/app/ux/UxSmartPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v8}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    iget-object v9, p0, Lcom/termux/app/ux/UxSmartPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v9}, Lcom/termux/app/ux/UxShellActivity;->getPackageName()Ljava/lang/String;

    move-result-object v9

    const-string v10, "ux_ic_back_circle"

    const-string v11, "drawable"

    invoke-virtual {v8, v10, v11, v9}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v8

    .line 119
    if-eqz v8, :cond_0

    .line 120
    iget-object v9, p0, Lcom/termux/app/ux/UxSmartPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v9}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    invoke-virtual {v9, v8}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v8

    .line 121
    if-eqz v8, :cond_0

    .line 122
    invoke-virtual {v8}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v8

    .line 123
    iget v9, p0, Lcom/termux/app/ux/UxSmartPanel;->accent:I

    invoke-virtual {v8, v9}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 124
    invoke-virtual {v7, v8}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 127
    :cond_0
    new-instance v8, Lcom/termux/app/ux/UxSmartPanel$2;

    invoke-direct {v8, p0}, Lcom/termux/app/ux/UxSmartPanel$2;-><init>(Lcom/termux/app/ux/UxSmartPanel;)V

    invoke-virtual {v7, v8}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 135
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x41d00000    # 26.0f

    invoke-direct {p0, v9}, Lcom/termux/app/ux/UxSmartPanel;->dp(F)I

    move-result v10

    invoke-direct {p0, v9}, Lcom/termux/app/ux/UxSmartPanel;->dp(F)I

    move-result v9

    invoke-direct {v8, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 137
    new-instance v7, Landroid/widget/TextView;

    iget-object v8, p0, Lcom/termux/app/ux/UxSmartPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v7, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 138
    const-string v8, "\u667a\u80fd\u5f55\u5236"

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 139
    const/high16 v8, 0x41c00000    # 24.0f

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 140
    const-string v8, "sans-serif"

    invoke-static {v8, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 141
    iget v8, p0, Lcom/termux/app/ux/UxSmartPanel;->textMain:I

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 142
    const/high16 v8, 0x41000000    # 8.0f

    invoke-direct {p0, v8}, Lcom/termux/app/ux/UxSmartPanel;->dp(F)I

    move-result v8

    invoke-virtual {v7, v8, v5, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 143
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 144
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 146
    new-instance v3, Landroid/widget/TextView;

    iget-object v7, p0, Lcom/termux/app/ux/UxSmartPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v3, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 147
    const-string v7, "\u6309\u63a7\u4ef6\u5f55\u5236 \u00b7 \u7b49\u9875\u9762\u52a0\u8f7d\u518d\u70b9 \u00b7 \u652f\u6301\u6ed1\u52a8"

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 148
    const/high16 v7, 0x41480000    # 12.5f

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 149
    iget v7, p0, Lcom/termux/app/ux/UxSmartPanel;->textDim:I

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 150
    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxSmartPanel;->dp(F)I

    move-result v7

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxSmartPanel;->dp(F)I

    move-result v2

    invoke-virtual {v3, v7, v2, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 151
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 153
    iget-object v2, p0, Lcom/termux/app/ux/UxSmartPanel;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 155
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartPanel;->content:Landroid/widget/LinearLayout;

    const-string v2, "\u6743\u9650"

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxSmartPanel;->sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 156
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartPanel;->content:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lcom/termux/app/ux/UxSmartPanel;->permissionCard()Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 158
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartPanel;->content:Landroid/widget/LinearLayout;

    const-string v2, "\u5f55\u5236"

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxSmartPanel;->sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 159
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartPanel;->content:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lcom/termux/app/ux/UxSmartPanel;->recordCard()Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 161
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartPanel;->content:Landroid/widget/LinearLayout;

    const-string v2, "\u6211\u7684\u4efb\u52a1"

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxSmartPanel;->sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 162
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/termux/app/ux/UxSmartPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxSmartPanel;->listBox:Landroid/widget/LinearLayout;

    .line 163
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartPanel;->listBox:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 164
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartPanel;->listBox:Landroid/widget/LinearLayout;

    const-string v1, "ux_smart_list"

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 165
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartPanel;->content:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxSmartPanel;->listBox:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 167
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartPanel;->content:Landroid/widget/LinearLayout;

    const-string v1, "\u8bf4\u660e"

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxSmartPanel;->sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 168
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartPanel;->content:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lcom/termux/app/ux/UxSmartPanel;->helpCard()Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 169
    return-void
.end method

.method private confirmDelete(Lcom/termux/app/ux/UxSmartStore$Task;)V
    .locals 3

    .line 428
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/termux/app/ux/UxSmartPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 429
    const-string v1, "\u5220\u9664\u4efb\u52a1"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5220\u9664\u300c"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Lcom/termux/app/ux/UxSmartStore$Task;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u300d\uff1f"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 430
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/termux/app/ux/UxSmartPanel$9;

    invoke-direct {v1, p0, p1}, Lcom/termux/app/ux/UxSmartPanel$9;-><init>(Lcom/termux/app/ux/UxSmartPanel;Lcom/termux/app/ux/UxSmartStore$Task;)V

    .line 431
    const-string p1, "\u5220\u9664"

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 438
    const-string v0, "\u53d6\u6d88"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 439
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 440
    return-void
.end method

.method private dp(F)I
    .locals 1

    .line 669
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartPanel;->act:Lcom/termux/app/ux/UxShellActivity;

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

.method private helpCard()Landroid/widget/LinearLayout;
    .locals 5

    .line 277
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxSmartPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 278
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 279
    iget v1, p0, Lcom/termux/app/ux/UxSmartPanel;->cardBg:I

    const/high16 v2, 0x41800000    # 16.0f

    iget v3, p0, Lcom/termux/app/ux/UxSmartPanel;->stroke:I

    invoke-direct {p0, v1, v2, v3}, Lcom/termux/app/ux/UxSmartPanel;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 280
    const/high16 v1, 0x41600000    # 14.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxSmartPanel;->dp(F)I

    move-result v2

    const/high16 v3, 0x41400000    # 12.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxSmartPanel;->dp(F)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxSmartPanel;->dp(F)I

    move-result v1

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxSmartPanel;->dp(F)I

    move-result v3

    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 282
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/termux/app/ux/UxSmartPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 283
    const-string v2, "\u00b7 \u6bcf\u4e2a\u6b65\u9aa4\u8bb0\u5f55\u7684\u662f\u63a7\u4ef6\uff08\u8d44\u6e90 id / \u6587\u5b57 / \u63cf\u8ff0 / \u6240\u5728\u7a97\u53e3\uff09\uff0c\u4e0d\u662f\u5c4f\u5e55\u5750\u6807\uff1b\u9875\u9762\u52a0\u8f7d\u6162\u3001\u6309\u94ae\u632a\u4f4d\u3001\u88ab\u5f39\u7a97\u6321\u4f4f\u65f6\uff0c\u4f1a\u7b49\u63a7\u4ef6\u771f\u6b63\u51fa\u73b0\u518d\u70b9\u3002\n\u00b7 \u65e0\u6cd5\u6309\u63a7\u4ef6\u5b9a\u4f4d\u7684\u754c\u9762\uff08\u90e8\u5206\u6df7\u5408\u6e32\u67d3\u9875\u9762\uff09\uff0c\u5f55\u5236\u65f6\u70b9\u6d6e\u6761\u4e0a\u7684\u300c\u8bb0\u624b\u52bf\u300d\uff0c\u5728\u5c4f\u5e55\u4e0a\u70b9\u4e00\u4e0b\u6216\u5212\u4e00\u4e0b\u5373\u53ef\u8bb0\u4e00\u4e2a\u5750\u6807\u6b65\u9aa4\u6216\u6ed1\u52a8\u6b65\u9aa4\u3002\n\u00b7 \u627e\u4e0d\u5230\u63a7\u4ef6\u65f6\u9ed8\u8ba4\u56de\u9000\u5230\u5f55\u5236\u65f6\u7684\u5750\u6807\uff0c\u53ef\u5728\u4efb\u52a1\u83dc\u5355\u91cc\u5173\u6389\uff0c\u6539\u6210\u76f4\u63a5\u505c\u6b62\u3002"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 288
    const/high16 v2, 0x41380000    # 11.5f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 289
    iget v2, p0, Lcom/termux/app/ux/UxSmartPanel;->textDim:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 290
    const/high16 v2, 0x40400000    # 3.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxSmartPanel;->dp(F)I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2, v3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 291
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 292
    return-object v0
.end method

.method private nextTimeout(I)I
    .locals 1

    .line 372
    const/16 v0, 0x1770

    if-ge p1, v0, :cond_0

    .line 373
    return v0

    .line 375
    :cond_0
    const/16 v0, 0x2710

    if-ge p1, v0, :cond_1

    .line 376
    return v0

    .line 378
    :cond_1
    const/16 v0, 0x3a98

    if-ge p1, v0, :cond_2

    .line 379
    return v0

    .line 381
    :cond_2
    const/16 p1, 0xbb8

    return p1
.end method

.method private permissionCard()Landroid/widget/LinearLayout;
    .locals 8

    .line 172
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxSmartPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 173
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 174
    iget v2, p0, Lcom/termux/app/ux/UxSmartPanel;->cardBg:I

    const/high16 v3, 0x41800000    # 16.0f

    iget v4, p0, Lcom/termux/app/ux/UxSmartPanel;->stroke:I

    invoke-direct {p0, v2, v3, v4}, Lcom/termux/app/ux/UxSmartPanel;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 175
    const/high16 v2, 0x41600000    # 14.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxSmartPanel;->dp(F)I

    move-result v3

    const/high16 v4, 0x41400000    # 12.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxSmartPanel;->dp(F)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxSmartPanel;->dp(F)I

    move-result v6

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxSmartPanel;->dp(F)I

    move-result v4

    invoke-virtual {v0, v3, v5, v6, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 177
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/termux/app/ux/UxSmartPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 178
    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 179
    const/16 v5, 0x10

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 180
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 182
    new-instance v5, Landroid/widget/TextView;

    iget-object v6, p0, Lcom/termux/app/ux/UxSmartPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v5, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v5, p0, Lcom/termux/app/ux/UxSmartPanel;->enableDot:Landroid/widget/TextView;

    .line 183
    iget-object v5, p0, Lcom/termux/app/ux/UxSmartPanel;->enableDot:Landroid/widget/TextView;

    const-string v6, "\u25cf"

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 184
    iget-object v5, p0, Lcom/termux/app/ux/UxSmartPanel;->enableDot:Landroid/widget/TextView;

    const/high16 v6, 0x41500000    # 13.0f

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 185
    iget-object v5, p0, Lcom/termux/app/ux/UxSmartPanel;->enableDot:Landroid/widget/TextView;

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 187
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v6, p0, Lcom/termux/app/ux/UxSmartPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v5, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 188
    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 189
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v1, v4, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 190
    const/high16 v6, 0x41000000    # 8.0f

    invoke-direct {p0, v6}, Lcom/termux/app/ux/UxSmartPanel;->dp(F)I

    move-result v6

    iput v6, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 191
    invoke-virtual {v3, v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 193
    new-instance v1, Landroid/widget/TextView;

    iget-object v6, p0, Lcom/termux/app/ux/UxSmartPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/termux/app/ux/UxSmartPanel;->enableText:Landroid/widget/TextView;

    .line 194
    iget-object v1, p0, Lcom/termux/app/ux/UxSmartPanel;->enableText:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 195
    iget-object v1, p0, Lcom/termux/app/ux/UxSmartPanel;->enableText:Landroid/widget/TextView;

    iget v2, p0, Lcom/termux/app/ux/UxSmartPanel;->textMain:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 196
    iget-object v1, p0, Lcom/termux/app/ux/UxSmartPanel;->enableText:Landroid/widget/TextView;

    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 198
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/termux/app/ux/UxSmartPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 199
    const-string v2, "\u548c\u81ea\u52a8\u70b9\u51fb\u5668\u5171\u7528\u540c\u4e00\u4e2a\u65e0\u969c\u788d\u670d\u52a1"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 200
    const/high16 v2, 0x41380000    # 11.5f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 201
    iget v2, p0, Lcom/termux/app/ux/UxSmartPanel;->textDim:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 202
    const/high16 v2, 0x40000000    # 2.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxSmartPanel;->dp(F)I

    move-result v2

    invoke-virtual {v1, v4, v2, v4, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 203
    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 205
    iget v1, p0, Lcom/termux/app/ux/UxSmartPanel;->accent:I

    const/4 v2, -0x1

    const-string v4, "\u53bb\u5f00\u542f"

    invoke-direct {p0, v4, v1, v2}, Lcom/termux/app/ux/UxSmartPanel;->pill(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lcom/termux/app/ux/UxSmartPanel;->enableBtn:Landroid/widget/TextView;

    .line 206
    iget-object v1, p0, Lcom/termux/app/ux/UxSmartPanel;->enableBtn:Landroid/widget/TextView;

    new-instance v2, Lcom/termux/app/ux/UxSmartPanel$3;

    invoke-direct {v2, p0}, Lcom/termux/app/ux/UxSmartPanel$3;-><init>(Lcom/termux/app/ux/UxSmartPanel;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 212
    iget-object v1, p0, Lcom/termux/app/ux/UxSmartPanel;->enableBtn:Landroid/widget/TextView;

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 213
    return-object v0
.end method

.method private pill(Ljava/lang/String;II)Landroid/widget/TextView;
    .locals 2

    .line 639
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxSmartPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 640
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 641
    const/high16 p1, 0x41480000    # 12.5f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 642
    const-string p1, "sans-serif-medium"

    const/4 v1, 0x0

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 643
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 644
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 645
    const/high16 p1, 0x41400000    # 12.0f

    invoke-direct {p0, p2, p1, v1}, Lcom/termux/app/ux/UxSmartPanel;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 646
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSmartPanel;->dp(F)I

    move-result p2

    const/high16 p3, 0x40c00000    # 6.0f

    invoke-direct {p0, p3}, Lcom/termux/app/ux/UxSmartPanel;->dp(F)I

    move-result v1

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSmartPanel;->dp(F)I

    move-result p1

    invoke-direct {p0, p3}, Lcom/termux/app/ux/UxSmartPanel;->dp(F)I

    move-result p3

    invoke-virtual {v0, p2, v1, p1, p3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 647
    return-object v0
.end method

.method private recordCard()Landroid/widget/LinearLayout;
    .locals 10

    .line 217
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxSmartPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 218
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 219
    iget v1, p0, Lcom/termux/app/ux/UxSmartPanel;->cardBg:I

    const/high16 v2, 0x41900000    # 18.0f

    iget v3, p0, Lcom/termux/app/ux/UxSmartPanel;->stroke:I

    invoke-direct {p0, v1, v2, v3}, Lcom/termux/app/ux/UxSmartPanel;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 220
    const/high16 v1, 0x41600000    # 14.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxSmartPanel;->dp(F)I

    move-result v2

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxSmartPanel;->dp(F)I

    move-result v3

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxSmartPanel;->dp(F)I

    move-result v1

    const/high16 v4, 0x41400000    # 12.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxSmartPanel;->dp(F)I

    move-result v5

    invoke-virtual {v0, v2, v3, v1, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 221
    const-string v1, "ux_smart_record_card"

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 223
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/termux/app/ux/UxSmartPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 224
    const-string v2, "\u5f55\u5236\u65b0\u4efb\u52a1"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 225
    const/high16 v2, 0x41780000    # 15.5f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 226
    const-string v2, "sans-serif-medium"

    const/4 v3, 0x0

    invoke-static {v2, v3}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 227
    iget v2, p0, Lcom/termux/app/ux/UxSmartPanel;->textMain:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 228
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 230
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/termux/app/ux/UxSmartPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/termux/app/ux/UxSmartPanel;->recordHint:Landroid/widget/TextView;

    .line 231
    iget-object v1, p0, Lcom/termux/app/ux/UxSmartPanel;->recordHint:Landroid/widget/TextView;

    const-string v2, "\u70b9\u5f00\u59cb\u540e\u5207\u5230\u76ee\u6807 App\uff0c\u6b63\u5e38\u70b9\u4e00\u904d\u8981\u505a\u7684\u64cd\u4f5c\uff0c\u56de\u6765\u70b9\u300c\u5b8c\u6210\u300d\u3002\u5f55\u5236\u65f6\u4e0d\u4f1a\u6321\u4f4f\u5c4f\u5e55\uff0c\u4e5f\u4e0d\u4f1a\u5403\u6389\u4f60\u7684\u70b9\u51fb\u3002"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 233
    iget-object v1, p0, Lcom/termux/app/ux/UxSmartPanel;->recordHint:Landroid/widget/TextView;

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 234
    iget-object v1, p0, Lcom/termux/app/ux/UxSmartPanel;->recordHint:Landroid/widget/TextView;

    iget v2, p0, Lcom/termux/app/ux/UxSmartPanel;->textDim:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 235
    iget-object v1, p0, Lcom/termux/app/ux/UxSmartPanel;->recordHint:Landroid/widget/TextView;

    const/high16 v2, 0x40000000    # 2.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxSmartPanel;->dp(F)I

    move-result v2

    int-to-float v2, v2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2, v4}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 236
    iget-object v1, p0, Lcom/termux/app/ux/UxSmartPanel;->recordHint:Landroid/widget/TextView;

    const/high16 v2, 0x40c00000    # 6.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxSmartPanel;->dp(F)I

    move-result v2

    const/high16 v5, 0x41200000    # 10.0f

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxSmartPanel;->dp(F)I

    move-result v6

    invoke-virtual {v1, v3, v2, v3, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 237
    iget-object v1, p0, Lcom/termux/app/ux/UxSmartPanel;->recordHint:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 239
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/termux/app/ux/UxSmartPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 240
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 241
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 243
    iget v2, p0, Lcom/termux/app/ux/UxSmartPanel;->accent:I

    const/4 v6, -0x1

    const-string v7, "\u5f00\u59cb\u5f55\u5236"

    invoke-direct {p0, v7, v2, v6}, Lcom/termux/app/ux/UxSmartPanel;->pill(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Lcom/termux/app/ux/UxSmartPanel;->recordBtn:Landroid/widget/TextView;

    .line 244
    iget-object v2, p0, Lcom/termux/app/ux/UxSmartPanel;->recordBtn:Landroid/widget/TextView;

    const/high16 v6, 0x41580000    # 13.5f

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 245
    iget-object v2, p0, Lcom/termux/app/ux/UxSmartPanel;->recordBtn:Landroid/widget/TextView;

    const/16 v6, 0x11

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 246
    iget-object v2, p0, Lcom/termux/app/ux/UxSmartPanel;->recordBtn:Landroid/widget/TextView;

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxSmartPanel;->dp(F)I

    move-result v7

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxSmartPanel;->dp(F)I

    move-result v8

    invoke-virtual {v2, v3, v7, v3, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 247
    iget-object v2, p0, Lcom/termux/app/ux/UxSmartPanel;->recordBtn:Landroid/widget/TextView;

    new-instance v7, Lcom/termux/app/ux/UxSmartPanel$4;

    invoke-direct {v7, p0}, Lcom/termux/app/ux/UxSmartPanel$4;-><init>(Lcom/termux/app/ux/UxSmartPanel;)V

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 253
    iget-object v2, p0, Lcom/termux/app/ux/UxSmartPanel;->recordBtn:Landroid/widget/TextView;

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    invoke-direct {v7, v3, v8, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 255
    const v2, 0x14e5484d

    const v7, -0x1ab7b3

    const-string v9, "\u505c\u6b62\u4efb\u52a1"

    invoke-direct {p0, v9, v2, v7}, Lcom/termux/app/ux/UxSmartPanel;->pill(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Lcom/termux/app/ux/UxSmartPanel;->stopBtn:Landroid/widget/TextView;

    .line 256
    iget-object v2, p0, Lcom/termux/app/ux/UxSmartPanel;->stopBtn:Landroid/widget/TextView;

    const/high16 v7, 0x41500000    # 13.0f

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 257
    iget-object v2, p0, Lcom/termux/app/ux/UxSmartPanel;->stopBtn:Landroid/widget/TextView;

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 258
    iget-object v2, p0, Lcom/termux/app/ux/UxSmartPanel;->stopBtn:Landroid/widget/TextView;

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxSmartPanel;->dp(F)I

    move-result v6

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxSmartPanel;->dp(F)I

    move-result v5

    invoke-virtual {v2, v3, v6, v3, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 259
    iget-object v2, p0, Lcom/termux/app/ux/UxSmartPanel;->stopBtn:Landroid/widget/TextView;

    const/16 v5, 0x8

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 260
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v3, v8, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 261
    const/high16 v3, 0x41000000    # 8.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxSmartPanel;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 262
    iget-object v3, p0, Lcom/termux/app/ux/UxSmartPanel;->stopBtn:Landroid/widget/TextView;

    new-instance v4, Lcom/termux/app/ux/UxSmartPanel$5;

    invoke-direct {v4, p0}, Lcom/termux/app/ux/UxSmartPanel$5;-><init>(Lcom/termux/app/ux/UxSmartPanel;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 272
    iget-object v3, p0, Lcom/termux/app/ux/UxSmartPanel;->stopBtn:Landroid/widget/TextView;

    invoke-virtual {v1, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 273
    return-object v0
.end method

.method private refreshState()V
    .locals 8

    .line 538
    invoke-static {}, Lcom/termux/app/ux/UxClickService;->get()Lcom/termux/app/ux/UxClickService;

    move-result-object v0

    .line 539
    iget-object v1, p0, Lcom/termux/app/ux/UxSmartPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v1}, Lcom/termux/app/ux/UxClickService;->isEnabled(Landroid/content/Context;)Z

    move-result v1

    .line 540
    iget-object v2, p0, Lcom/termux/app/ux/UxSmartPanel;->enableDot:Landroid/widget/TextView;

    const v3, -0xdd3aa2

    if-eqz v2, :cond_1

    .line 541
    iget-object v2, p0, Lcom/termux/app/ux/UxSmartPanel;->enableDot:Landroid/widget/TextView;

    if-eqz v1, :cond_0

    const v4, -0xdd3aa2

    goto :goto_0

    :cond_0
    const v4, -0x1ab7b3

    :goto_0
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 543
    :cond_1
    iget-object v2, p0, Lcom/termux/app/ux/UxSmartPanel;->enableText:Landroid/widget/TextView;

    if-eqz v2, :cond_3

    .line 544
    iget-object v2, p0, Lcom/termux/app/ux/UxSmartPanel;->enableText:Landroid/widget/TextView;

    if-eqz v1, :cond_2

    const-string v4, "\u65e0\u969c\u788d\u670d\u52a1\u5df2\u8fde\u63a5"

    goto :goto_1

    :cond_2
    const-string v4, "\u65e0\u969c\u788d\u670d\u52a1\u672a\u5f00\u542f"

    :goto_1
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 546
    :cond_3
    iget-object v2, p0, Lcom/termux/app/ux/UxSmartPanel;->enableBtn:Landroid/widget/TextView;

    const/16 v4, 0x8

    const/4 v5, 0x0

    if-eqz v2, :cond_5

    .line 547
    iget-object v2, p0, Lcom/termux/app/ux/UxSmartPanel;->enableBtn:Landroid/widget/TextView;

    if-eqz v1, :cond_4

    const/16 v1, 0x8

    goto :goto_2

    :cond_4
    const/4 v1, 0x0

    :goto_2
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 549
    :cond_5
    const/4 v1, 0x1

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Lcom/termux/app/ux/UxClickService;->smart()Lcom/termux/app/ux/UxSmartFlow;

    move-result-object v2

    if-eqz v2, :cond_6

    invoke-virtual {v0}, Lcom/termux/app/ux/UxClickService;->smart()Lcom/termux/app/ux/UxSmartFlow;

    move-result-object v2

    invoke-virtual {v2}, Lcom/termux/app/ux/UxSmartFlow;->isRecording()Z

    move-result v2

    if-eqz v2, :cond_6

    const/4 v2, 0x1

    goto :goto_3

    :cond_6
    const/4 v2, 0x0

    .line 550
    :goto_3
    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lcom/termux/app/ux/UxClickService;->smart()Lcom/termux/app/ux/UxSmartFlow;

    move-result-object v6

    if-eqz v6, :cond_7

    invoke-virtual {v0}, Lcom/termux/app/ux/UxClickService;->smart()Lcom/termux/app/ux/UxSmartFlow;

    move-result-object v0

    invoke-virtual {v0}, Lcom/termux/app/ux/UxSmartFlow;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_7

    goto :goto_4

    :cond_7
    const/4 v1, 0x0

    .line 551
    :goto_4
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartPanel;->recordBtn:Landroid/widget/TextView;

    if-eqz v0, :cond_a

    .line 552
    const/high16 v0, 0x41400000    # 12.0f

    if-eqz v2, :cond_8

    .line 553
    iget-object v6, p0, Lcom/termux/app/ux/UxSmartPanel;->recordBtn:Landroid/widget/TextView;

    const-string v7, "\u5b8c\u6210\u5e76\u4fdd\u5b58"

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 554
    iget-object v6, p0, Lcom/termux/app/ux/UxSmartPanel;->recordBtn:Landroid/widget/TextView;

    invoke-direct {p0, v3, v0, v5}, Lcom/termux/app/ux/UxSmartPanel;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_5

    .line 556
    :cond_8
    iget-object v3, p0, Lcom/termux/app/ux/UxSmartPanel;->recordBtn:Landroid/widget/TextView;

    const-string v6, "\u5f00\u59cb\u5f55\u5236"

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 557
    iget-object v3, p0, Lcom/termux/app/ux/UxSmartPanel;->recordBtn:Landroid/widget/TextView;

    iget v6, p0, Lcom/termux/app/ux/UxSmartPanel;->accent:I

    invoke-direct {p0, v6, v0, v5}, Lcom/termux/app/ux/UxSmartPanel;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 559
    :goto_5
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartPanel;->recordBtn:Landroid/widget/TextView;

    xor-int/lit8 v3, v1, 0x1

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 560
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartPanel;->recordBtn:Landroid/widget/TextView;

    if-eqz v1, :cond_9

    const/high16 v3, 0x3f000000    # 0.5f

    goto :goto_6

    :cond_9
    const/high16 v3, 0x3f800000    # 1.0f

    :goto_6
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setAlpha(F)V

    .line 562
    :cond_a
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartPanel;->recordHint:Landroid/widget/TextView;

    if-eqz v0, :cond_c

    .line 563
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartPanel;->recordHint:Landroid/widget/TextView;

    if-eqz v2, :cond_b

    .line 564
    const-string v2, "\u5f55\u5236\u4e2d\uff1a\u6d6e\u6761\u4e0a\u53ef\u4ee5\u300c\u8bb0\u624b\u52bf\u300d/\u300c\u7b49 2s\u300d\uff0c\u4e5f\u53ef\u4ee5\u76f4\u63a5\u5207\u56de\u672c\u9875\u70b9\u300c\u5b8c\u6210\u5e76\u4fdd\u5b58\u300d\u3002"

    goto :goto_7

    .line 565
    :cond_b
    const-string v2, "\u70b9\u5f00\u59cb\u540e\u5207\u5230\u76ee\u6807 App\uff0c\u6b63\u5e38\u70b9\u4e00\u904d\u8981\u505a\u7684\u64cd\u4f5c\uff0c\u56de\u6765\u70b9\u300c\u5b8c\u6210\u300d\u3002\u5f55\u5236\u65f6\u4e0d\u4f1a\u6321\u4f4f\u5c4f\u5e55\uff0c\u4e5f\u4e0d\u4f1a\u5403\u6389\u4f60\u7684\u70b9\u51fb\u3002"

    .line 563
    :goto_7
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 568
    :cond_c
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartPanel;->stopBtn:Landroid/widget/TextView;

    if-eqz v0, :cond_e

    .line 569
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartPanel;->stopBtn:Landroid/widget/TextView;

    if-eqz v1, :cond_d

    const/4 v4, 0x0

    :cond_d
    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 571
    :cond_e
    return-void
.end method

.method private rename(Lcom/termux/app/ux/UxSmartStore$Task;)V
    .locals 3

    .line 404
    new-instance v0, Landroid/widget/EditText;

    iget-object v1, p0, Lcom/termux/app/ux/UxSmartPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 405
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setInputType(I)V

    .line 406
    iget-object v1, p1, Lcom/termux/app/ux/UxSmartStore$Task;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 407
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-interface {v1}, Landroid/text/Editable;->length()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSelection(I)V

    .line 408
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/termux/app/ux/UxSmartPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 409
    const-string v2, "\u91cd\u547d\u540d"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 410
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/termux/app/ux/UxSmartPanel$8;

    invoke-direct {v2, p0, v0, p1}, Lcom/termux/app/ux/UxSmartPanel$8;-><init>(Lcom/termux/app/ux/UxSmartPanel;Landroid/widget/EditText;Lcom/termux/app/ux/UxSmartStore$Task;)V

    .line 411
    const-string p1, "\u4fdd\u5b58"

    invoke-virtual {v1, p1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 423
    const-string v0, "\u53d6\u6d88"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 424
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 425
    return-void
.end method

.method private resolveTheme()V
    .locals 3

    .line 597
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartPanel;->act:Lcom/termux/app/ux/UxShellActivity;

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

    .line 599
    :goto_0
    if-eqz v0, :cond_1

    const v1, -0xf1efed

    goto :goto_1

    :cond_1
    const v1, -0xa0908

    :goto_1
    const-string v2, "uxBg"

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/UxSmartPanel;->themeColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/termux/app/ux/UxSmartPanel;->pageBg:I

    .line 600
    if-eqz v0, :cond_2

    const v1, -0xe8e5e1

    goto :goto_2

    :cond_2
    const/4 v1, -0x1

    :goto_2
    const-string v2, "uxSurface"

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/UxSmartPanel;->themeColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/termux/app/ux/UxSmartPanel;->cardBg:I

    .line 601
    if-eqz v0, :cond_3

    const v1, -0xd9d4cd

    goto :goto_3

    :cond_3
    const v1, -0x191714

    :goto_3
    const-string v2, "uxDivider"

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/UxSmartPanel;->themeColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/termux/app/ux/UxSmartPanel;->stroke:I

    .line 602
    if-eqz v0, :cond_4

    const v1, -0xd0b09

    goto :goto_4

    :cond_4
    const v1, -0xeeebe8

    :goto_4
    const-string v2, "uxText"

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/UxSmartPanel;->themeColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/termux/app/ux/UxSmartPanel;->textMain:I

    .line 603
    if-eqz v0, :cond_5

    const v0, -0x675d4d

    goto :goto_5

    :cond_5
    const v0, -0x948d80

    :goto_5
    const-string v1, "uxTextSecondary"

    invoke-direct {p0, v1, v0}, Lcom/termux/app/ux/UxSmartPanel;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxSmartPanel;->textDim:I

    .line 604
    const-string v0, "colorPrimary"

    const v1, -0xc47d0a

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxSmartPanel;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxSmartPanel;->accent:I

    .line 605
    return-void
.end method

.method private round(IFI)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 651
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 652
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 653
    invoke-direct {p0, p2}, Lcom/termux/app/ux/UxSmartPanel;->dp(F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 654
    if-eqz p3, :cond_0

    .line 655
    const/high16 p1, 0x3f800000    # 1.0f

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSmartPanel;->dp(F)I

    move-result p1

    const/4 p2, 0x1

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-virtual {v0, p1, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 657
    :cond_0
    return-object v0
.end method

.method private runTask(Lcom/termux/app/ux/UxSmartStore$Task;Z)V
    .locals 2

    .line 313
    invoke-static {}, Lcom/termux/app/ux/UxClickService;->get()Lcom/termux/app/ux/UxClickService;

    move-result-object v0

    .line 314
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/termux/app/ux/UxClickService;->smart()Lcom/termux/app/ux/UxSmartFlow;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 318
    :cond_0
    invoke-virtual {v0}, Lcom/termux/app/ux/UxClickService;->smart()Lcom/termux/app/ux/UxSmartFlow;

    move-result-object v0

    xor-int/lit8 p2, p2, 0x1

    invoke-virtual {v0, p1, p2}, Lcom/termux/app/ux/UxSmartFlow;->play(Lcom/termux/app/ux/UxSmartStore$Task;I)Z

    .line 319
    invoke-direct {p0}, Lcom/termux/app/ux/UxSmartPanel;->refreshState()V

    .line 320
    return-void

    .line 315
    :cond_1
    :goto_0
    const-string p1, "\u65e0\u969c\u788d\u670d\u52a1\u8fd8\u6ca1\u8fde\u4e0a\uff0c\u5148\u70b9\u300c\u53bb\u5f00\u542f\u300d"

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSmartPanel;->toast(Ljava/lang/String;)V

    .line 316
    return-void
.end method

.method private sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 4

    .line 629
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxSmartPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 630
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 631
    const/high16 p1, 0x41400000    # 12.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 632
    iget p1, p0, Lcom/termux/app/ux/UxSmartPanel;->textDim:I

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 633
    const-string p1, "sans-serif-medium"

    const/4 v1, 0x0

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 634
    const/high16 p1, 0x40800000    # 4.0f

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSmartPanel;->dp(F)I

    move-result v1

    const/high16 v2, 0x41900000    # 18.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxSmartPanel;->dp(F)I

    move-result v2

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSmartPanel;->dp(F)I

    move-result p1

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxSmartPanel;->dp(F)I

    move-result v3

    invoke-virtual {v0, v1, v2, p1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 635
    return-object v0
.end method

.method private showSteps(Lcom/termux/app/ux/UxSmartStore$Task;)V
    .locals 7

    .line 385
    iget-object v0, p1, Lcom/termux/app/ux/UxSmartStore$Task;->steps:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    .line 386
    const/4 v1, 0x0

    :goto_0
    iget-object v2, p1, Lcom/termux/app/ux/UxSmartStore$Task;->steps:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 387
    iget-object v2, p1, Lcom/termux/app/ux/UxSmartStore$Task;->steps:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/termux/app/ux/UxSmartStore$Step;

    .line 388
    invoke-virtual {v2}, Lcom/termux/app/ux/UxSmartStore$Step;->selector()Ljava/lang/String;

    move-result-object v3

    .line 389
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v5, v1, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, ". "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v2}, Lcom/termux/app/ux/UxSmartStore$Step;->describe()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\n     "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    :cond_0
    const-string v3, ""

    :goto_1
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    .line 386
    move v1, v5

    goto :goto_0

    .line 391
    :cond_1
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/termux/app/ux/UxSmartPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u6b65\u9aa4\uff08"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object p1, p1, Lcom/termux/app/ux/UxSmartStore$Task;->steps:Ljava/util/List;

    .line 392
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, "\uff09"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v1, Lcom/termux/app/ux/UxSmartPanel$7;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxSmartPanel$7;-><init>(Lcom/termux/app/ux/UxSmartPanel;)V

    .line 393
    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 399
    const-string v0, "\u5173\u95ed"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 400
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 401
    return-void
.end method

.method private taskCard(Lcom/termux/app/ux/UxSmartStore$Task;Z)Landroid/view/View;
    .locals 11

    .line 469
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxSmartPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 470
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 471
    iget v2, p0, Lcom/termux/app/ux/UxSmartPanel;->cardBg:I

    const/high16 v3, 0x41800000    # 16.0f

    iget v4, p0, Lcom/termux/app/ux/UxSmartPanel;->stroke:I

    invoke-direct {p0, v2, v3, v4}, Lcom/termux/app/ux/UxSmartPanel;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 472
    const/high16 v2, 0x41600000    # 14.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxSmartPanel;->dp(F)I

    move-result v3

    const/high16 v4, 0x41400000    # 12.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxSmartPanel;->dp(F)I

    move-result v5

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxSmartPanel;->dp(F)I

    move-result v6

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxSmartPanel;->dp(F)I

    move-result v7

    invoke-virtual {v0, v3, v5, v6, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 473
    const-string v3, "ux_smart_task"

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 474
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v6, -0x2

    invoke-direct {v3, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 475
    const/high16 v7, 0x41000000    # 8.0f

    invoke-direct {p0, v7}, Lcom/termux/app/ux/UxSmartPanel;->dp(F)I

    move-result v8

    iput v8, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 476
    const/4 v8, 0x0

    if-eqz p2, :cond_0

    .line 477
    iput v8, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 479
    :cond_0
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 481
    new-instance p2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/termux/app/ux/UxSmartPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {p2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 482
    invoke-virtual {p2, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 483
    const/16 v3, 0x10

    invoke-virtual {p2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 484
    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 486
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v9, p0, Lcom/termux/app/ux/UxSmartPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v3, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 487
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 488
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v9, v8, v6, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 489
    invoke-virtual {p2, v3, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 491
    new-instance v9, Landroid/widget/TextView;

    iget-object v10, p0, Lcom/termux/app/ux/UxSmartPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v9, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 492
    iget-object v10, p1, Lcom/termux/app/ux/UxSmartStore$Task;->name:Ljava/lang/String;

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 493
    const/high16 v10, 0x41700000    # 15.0f

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 494
    const-string v10, "sans-serif-medium"

    invoke-static {v10, v8}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 495
    iget v10, p0, Lcom/termux/app/ux/UxSmartPanel;->textMain:I

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 496
    invoke-virtual {v9, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 497
    sget-object v10, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 498
    invoke-virtual {v3, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 500
    new-instance v9, Landroid/widget/TextView;

    iget-object v10, p0, Lcom/termux/app/ux/UxSmartPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v9, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 501
    invoke-virtual {p1}, Lcom/termux/app/ux/UxSmartStore$Task;->summary()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 502
    const/high16 v10, 0x41380000    # 11.5f

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 503
    iget v10, p0, Lcom/termux/app/ux/UxSmartPanel;->textDim:I

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 504
    const/high16 v10, 0x40400000    # 3.0f

    invoke-direct {p0, v10}, Lcom/termux/app/ux/UxSmartPanel;->dp(F)I

    move-result v10

    invoke-virtual {v9, v8, v10, v8, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 505
    invoke-virtual {v9, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 506
    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v9, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 507
    invoke-virtual {v3, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 509
    const-string v1, "\u8fd0\u884c"

    iget v3, p0, Lcom/termux/app/ux/UxSmartPanel;->accent:I

    invoke-direct {p0, v1, v3, v5}, Lcom/termux/app/ux/UxSmartPanel;->pill(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    .line 510
    const/high16 v3, 0x41480000    # 12.5f

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 511
    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxSmartPanel;->dp(F)I

    move-result v3

    const/high16 v5, 0x40c00000    # 6.0f

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxSmartPanel;->dp(F)I

    move-result v8

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxSmartPanel;->dp(F)I

    move-result v9

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxSmartPanel;->dp(F)I

    move-result v5

    invoke-virtual {v1, v3, v8, v9, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 512
    new-instance v3, Lcom/termux/app/ux/UxSmartPanel$10;

    invoke-direct {v3, p0, p1}, Lcom/termux/app/ux/UxSmartPanel$10;-><init>(Lcom/termux/app/ux/UxSmartPanel;Lcom/termux/app/ux/UxSmartStore$Task;)V

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 518
    invoke-virtual {p2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 520
    iget v1, p0, Lcom/termux/app/ux/UxSmartPanel;->textMain:I

    const/16 v3, 0x14

    invoke-direct {p0, v1, v3}, Lcom/termux/app/ux/UxSmartPanel;->withAlpha(II)I

    move-result v1

    iget v3, p0, Lcom/termux/app/ux/UxSmartPanel;->textMain:I

    const-string v5, "\u22ef"

    invoke-direct {p0, v5, v1, v3}, Lcom/termux/app/ux/UxSmartPanel;->pill(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    .line 521
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 522
    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxSmartPanel;->dp(F)I

    move-result v2

    const/high16 v3, 0x40800000    # 4.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxSmartPanel;->dp(F)I

    move-result v5

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxSmartPanel;->dp(F)I

    move-result v4

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxSmartPanel;->dp(F)I

    move-result v3

    invoke-virtual {v1, v2, v5, v4, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 523
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 524
    invoke-direct {p0, v7}, Lcom/termux/app/ux/UxSmartPanel;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 525
    new-instance v3, Lcom/termux/app/ux/UxSmartPanel$11;

    invoke-direct {v3, p0, p1}, Lcom/termux/app/ux/UxSmartPanel$11;-><init>(Lcom/termux/app/ux/UxSmartPanel;Lcom/termux/app/ux/UxSmartStore$Task;)V

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 531
    invoke-virtual {p2, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 532
    return-object v0
.end method

.method private taskMenu(Lcom/termux/app/ux/UxSmartStore$Task;)V
    .locals 8

    .line 323
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u67e5\u770b\u6b65\u9aa4\uff08"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p1, Lcom/termux/app/ux/UxSmartStore$Task;->steps:Ljava/util/List;

    .line 326
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\uff09"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5143\u7d20\u7b49\u5f85\u8d85\u65f6\uff08"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p1, Lcom/termux/app/ux/UxSmartStore$Task;->timeout:I

    int-to-float v1, v1

    const/high16 v2, 0x447a0000    # 1000.0f

    div-float/2addr v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "s\uff09"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u627e\u4e0d\u5230\u65f6\u6309\u5750\u6807\u70b9\u51fb\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 329
    iget-boolean v1, p1, Lcom/termux/app/ux/UxSmartStore$Task;->fallbackCoord:Z

    if-eqz v1, :cond_0

    const-string v1, "\u5f00"

    goto :goto_0

    :cond_0
    const-string v1, "\u5173"

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "\u5220\u9664\u4efb\u52a1"

    const-string v1, "\u8fd0\u884c\u4e00\u6b21"

    const-string v2, "\u5faa\u73af\u8fd0\u884c\uff08\u70b9\u505c\u6b62\u7ed3\u675f\uff09"

    const-string v4, "\u91cd\u547d\u540d"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v0

    .line 332
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/termux/app/ux/UxSmartPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v2, p1, Lcom/termux/app/ux/UxSmartStore$Task;->name:Ljava/lang/String;

    .line 333
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/termux/app/ux/UxSmartPanel$6;

    invoke-direct {v2, p0, p1}, Lcom/termux/app/ux/UxSmartPanel$6;-><init>(Lcom/termux/app/ux/UxSmartPanel;Lcom/termux/app/ux/UxSmartStore$Task;)V

    .line 334
    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 368
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 369
    return-void
.end method

.method private themeColor(Ljava/lang/String;I)I
    .locals 3

    .line 609
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "attr"

    iget-object v2, p0, Lcom/termux/app/ux/UxSmartPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v2}, Lcom/termux/app/ux/UxShellActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 610
    if-nez p1, :cond_0

    .line 611
    return p2

    .line 613
    :cond_0
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 614
    iget-object v1, p0, Lcom/termux/app/ux/UxSmartPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v1}, Lcom/termux/app/ux/UxShellActivity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, p1, v0, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 615
    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1c

    if-lt p1, v1, :cond_1

    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1f

    if-gt p1, v1, :cond_1

    .line 617
    iget p1, v0, Landroid/util/TypedValue;->data:I

    return p1

    .line 619
    :cond_1
    iget p1, v0, Landroid/util/TypedValue;->resourceId:I

    if-eqz p1, :cond_2

    .line 620
    iget-object p1, p0, Lcom/termux/app/ux/UxSmartPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {p1}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    iget v0, v0, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    .line 624
    :cond_2
    goto :goto_0

    .line 623
    :catchall_0
    move-exception p1

    .line 625
    :goto_0
    return p2
.end method

.method private toast(Ljava/lang/String;)V
    .locals 2

    .line 665
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 666
    return-void
.end method

.method private toggleRecord()V
    .locals 2

    .line 298
    invoke-static {}, Lcom/termux/app/ux/UxClickService;->get()Lcom/termux/app/ux/UxClickService;

    move-result-object v0

    .line 299
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/termux/app/ux/UxClickService;->smart()Lcom/termux/app/ux/UxSmartFlow;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 303
    :cond_0
    invoke-virtual {v0}, Lcom/termux/app/ux/UxClickService;->smart()Lcom/termux/app/ux/UxSmartFlow;

    move-result-object v0

    .line 304
    invoke-virtual {v0}, Lcom/termux/app/ux/UxSmartFlow;->isRecording()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 305
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxSmartFlow;->stopRecording(Z)V

    goto :goto_0

    .line 307
    :cond_1
    invoke-virtual {v0}, Lcom/termux/app/ux/UxSmartFlow;->startRecording()Z

    .line 309
    :goto_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxSmartPanel;->refreshState()V

    .line 310
    return-void

    .line 300
    :cond_2
    :goto_1
    const-string v0, "\u65e0\u969c\u788d\u670d\u52a1\u8fd8\u6ca1\u8fde\u4e0a\uff0c\u5148\u70b9\u300c\u53bb\u5f00\u542f\u300d"

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxSmartPanel;->toast(Ljava/lang/String;)V

    .line 301
    return-void
.end method

.method private withAlpha(II)I
    .locals 1

    .line 661
    const v0, 0xffffff

    and-int/2addr p1, v0

    and-int/lit16 p2, p2, 0xff

    shl-int/lit8 p2, p2, 0x18

    or-int/2addr p1, p2

    return p1
.end method


# virtual methods
.method public getView()Landroid/view/View;
    .locals 1

    .line 74
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartPanel;->scroll:Landroid/widget/ScrollView;

    return-object v0
.end method

.method public onHide()V
    .locals 2

    .line 87
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartPanel;->scroll:Landroid/widget/ScrollView;

    if-eqz v0, :cond_0

    .line 88
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartPanel;->scroll:Landroid/widget/ScrollView;

    iget-object v1, p0, Lcom/termux/app/ux/UxSmartPanel;->ticker:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 90
    :cond_0
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/termux/app/ux/UxSmartFlow;->bindUi(Lcom/termux/app/ux/UxSmartFlow$Ui;)V

    .line 91
    return-void
.end method

.method public onPlayStateChanged(ZLjava/lang/String;)V
    .locals 1

    .line 588
    invoke-direct {p0}, Lcom/termux/app/ux/UxSmartPanel;->refreshState()V

    .line 589
    if-nez p1, :cond_0

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_0

    .line 590
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u4efb\u52a1\u7ed3\u675f\uff1a"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSmartPanel;->toast(Ljava/lang/String;)V

    .line 592
    :cond_0
    return-void
.end method

.method public onRecordStateChanged(Z)V
    .locals 0

    .line 583
    invoke-direct {p0}, Lcom/termux/app/ux/UxSmartPanel;->refreshState()V

    .line 584
    return-void
.end method

.method public onShow()V
    .locals 4

    .line 78
    invoke-static {p0}, Lcom/termux/app/ux/UxSmartFlow;->bindUi(Lcom/termux/app/ux/UxSmartFlow$Ui;)V

    .line 79
    invoke-virtual {p0}, Lcom/termux/app/ux/UxSmartPanel;->reload()V

    .line 80
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartPanel;->scroll:Landroid/widget/ScrollView;

    if-eqz v0, :cond_0

    .line 81
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartPanel;->scroll:Landroid/widget/ScrollView;

    iget-object v1, p0, Lcom/termux/app/ux/UxSmartPanel;->ticker:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 82
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartPanel;->scroll:Landroid/widget/ScrollView;

    iget-object v1, p0, Lcom/termux/app/ux/UxSmartPanel;->ticker:Ljava/lang/Runnable;

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/widget/ScrollView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 84
    :cond_0
    return-void
.end method

.method public onTasksChanged()V
    .locals 0

    .line 577
    invoke-virtual {p0}, Lcom/termux/app/ux/UxSmartPanel;->reload()V

    .line 578
    invoke-direct {p0}, Lcom/termux/app/ux/UxSmartPanel;->refreshState()V

    .line 579
    return-void
.end method

.method public reload()V
    .locals 6

    .line 445
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartPanel;->listBox:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    .line 446
    return-void

    .line 448
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartPanel;->tasks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 449
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartPanel;->tasks:Ljava/util/List;

    iget-object v1, p0, Lcom/termux/app/ux/UxSmartPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v1}, Lcom/termux/app/ux/UxSmartStore;->load(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 450
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartPanel;->listBox:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 451
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartPanel;->tasks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 452
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxSmartPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 453
    const-string v1, "\u8fd8\u6ca1\u6709\u4efb\u52a1\u3002\u70b9\u4e0a\u9762\u7684\u300c\u5f00\u59cb\u5f55\u5236\u300d\uff0c\u53bb\u76ee\u6807 App \u91cc\u505a\u4e00\u904d\u8981\u91cd\u590d\u7684\u64cd\u4f5c\u3002"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 454
    const/high16 v1, 0x41480000    # 12.5f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 455
    iget v1, p0, Lcom/termux/app/ux/UxSmartPanel;->textDim:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 456
    const/high16 v1, 0x40400000    # 3.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxSmartPanel;->dp(F)I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 457
    const/high16 v1, 0x41600000    # 14.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxSmartPanel;->dp(F)I

    move-result v2

    const/high16 v3, 0x41800000    # 16.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxSmartPanel;->dp(F)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxSmartPanel;->dp(F)I

    move-result v1

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxSmartPanel;->dp(F)I

    move-result v5

    invoke-virtual {v0, v2, v4, v1, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 458
    iget v1, p0, Lcom/termux/app/ux/UxSmartPanel;->cardBg:I

    iget v2, p0, Lcom/termux/app/ux/UxSmartPanel;->stroke:I

    invoke-direct {p0, v1, v3, v2}, Lcom/termux/app/ux/UxSmartPanel;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 459
    iget-object v1, p0, Lcom/termux/app/ux/UxSmartPanel;->listBox:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 460
    return-void

    .line 462
    :cond_1
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lcom/termux/app/ux/UxSmartPanel;->tasks:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 463
    iget-object v2, p0, Lcom/termux/app/ux/UxSmartPanel;->tasks:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/termux/app/ux/UxSmartStore$Task;

    iget-object v3, p0, Lcom/termux/app/ux/UxSmartPanel;->tasks:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x1

    sub-int/2addr v3, v4

    if-ne v1, v3, :cond_2

    goto :goto_1

    :cond_2
    const/4 v4, 0x0

    :goto_1
    invoke-direct {p0, v2, v4}, Lcom/termux/app/ux/UxSmartPanel;->taskCard(Lcom/termux/app/ux/UxSmartStore$Task;Z)Landroid/view/View;

    move-result-object v2

    .line 464
    iget-object v3, p0, Lcom/termux/app/ux/UxSmartPanel;->listBox:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 462
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 466
    :cond_3
    return-void
.end method
