.class public Lcom/termux/app/ux/UxRemotePage;
.super Lcom/termux/app/ux/UxBasePage;
.source "UxRemotePage.java"


# static fields
.field private static final TAB_SSH:I = 0x1

.field private static final TAB_VNC:I


# instance fields
.field private accent:I

.field private body:Landroid/widget/FrameLayout;

.field private cardBg:I

.field private headerView:Landroid/view/View;

.field private inputBg:I

.field private mode:I

.field private pageBg:I

.field private pageRoot:Landroid/widget/LinearLayout;

.field private segmentsView:Landroid/view/View;

.field private ssh:Lcom/termux/app/ux/UxSshView;

.field private stroke:I

.field private final tabs:[Landroid/widget/TextView;

.field private textDim:I

.field private textMain:I

.field private vnc:Lcom/termux/app/ux/UxVncPage;


# direct methods
.method public constructor <init>(Lcom/termux/app/ux/UxShellActivity;)V
    .locals 0

    .line 48
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBasePage;-><init>(Lcom/termux/app/ux/UxShellActivity;)V

    .line 33
    const/4 p1, 0x2

    new-array p1, p1, [Landroid/widget/TextView;

    iput-object p1, p0, Lcom/termux/app/ux/UxRemotePage;->tabs:[Landroid/widget/TextView;

    .line 34
    const/4 p1, 0x0

    iput p1, p0, Lcom/termux/app/ux/UxRemotePage;->mode:I

    .line 49
    return-void
.end method

.method static synthetic access$000(Lcom/termux/app/ux/UxRemotePage;I)V
    .locals 0

    .line 24
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxRemotePage;->setMode(I)V

    return-void
.end method

.method private addHeader(Landroid/content/Context;)V
    .locals 7

    .line 79
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 80
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 81
    const/high16 v2, 0x40800000    # 4.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxRemotePage;->dp(F)I

    move-result v3

    const/high16 v4, 0x41b00000    # 22.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxRemotePage;->dp(F)I

    move-result v4

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxRemotePage;->dp(F)I

    move-result v5

    const/high16 v6, 0x40000000    # 2.0f

    invoke-direct {p0, v6}, Lcom/termux/app/ux/UxRemotePage;->dp(F)I

    move-result v6

    invoke-virtual {v0, v3, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 83
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 84
    const-string v4, "\u8fdc\u7a0b"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 85
    const/high16 v4, 0x41c00000    # 24.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 86
    const-string v4, "sans-serif"

    invoke-static {v4, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 87
    iget v1, p0, Lcom/termux/app/ux/UxRemotePage;->textMain:I

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 88
    const/4 v1, 0x0

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 89
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 91
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 92
    const-string p1, "\u8fde\u63a5\u684c\u9762\u4e0e\u4e3b\u673a"

    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 93
    const/high16 p1, 0x41480000    # 12.5f

    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 94
    iget p1, p0, Lcom/termux/app/ux/UxRemotePage;->textDim:I

    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 95
    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxRemotePage;->dp(F)I

    move-result p1

    invoke-virtual {v3, v1, p1, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 96
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 98
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {p1, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 99
    const/high16 v1, 0x41800000    # 16.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxRemotePage;->dp(F)I

    move-result v2

    iput v2, p1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 100
    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxRemotePage;->dp(F)I

    move-result v1

    iput v1, p1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 101
    iget-object v1, p0, Lcom/termux/app/ux/UxRemotePage;->pageRoot:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 102
    iput-object v0, p0, Lcom/termux/app/ux/UxRemotePage;->headerView:Landroid/view/View;

    .line 103
    return-void
.end method

.method private addSegments(Landroid/content/Context;)V
    .locals 8

    .line 106
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 107
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 108
    const/high16 v2, 0x40800000    # 4.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxRemotePage;->dp(F)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxRemotePage;->dp(F)I

    move-result v4

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxRemotePage;->dp(F)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxRemotePage;->dp(F)I

    move-result v2

    invoke-virtual {v0, v3, v4, v5, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 109
    iget v2, p0, Lcom/termux/app/ux/UxRemotePage;->inputBg:I

    const/16 v3, 0x10

    invoke-direct {p0, v2, v3, v1, v1}, Lcom/termux/app/ux/UxRemotePage;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 110
    const-string v2, "ux_remote_segments"

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 112
    const-string v2, "VNC"

    const-string v3, "SSH"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    .line 113
    const/4 v3, 0x0

    :goto_0
    const/4 v4, 0x2

    if-ge v3, v4, :cond_0

    .line 114
    nop

    .line 115
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 116
    aget-object v5, v2, v3

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 117
    const/high16 v5, 0x41500000    # 13.0f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 118
    const/16 v5, 0x11

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 119
    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 120
    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 121
    new-instance v5, Lcom/termux/app/ux/UxRemotePage$1;

    invoke-direct {v5, p0, v3}, Lcom/termux/app/ux/UxRemotePage$1;-><init>(Lcom/termux/app/ux/UxRemotePage;I)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 126
    iget-object v5, p0, Lcom/termux/app/ux/UxRemotePage;->tabs:[Landroid/widget/TextView;

    aput-object v4, v5, v3

    .line 127
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42100000    # 36.0f

    invoke-direct {p0, v6}, Lcom/termux/app/ux/UxRemotePage;->dp(F)I

    move-result v6

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v5, v1, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 128
    const/high16 v6, 0x40000000    # 2.0f

    invoke-direct {p0, v6}, Lcom/termux/app/ux/UxRemotePage;->dp(F)I

    move-result v7

    invoke-direct {p0, v6}, Lcom/termux/app/ux/UxRemotePage;->dp(F)I

    move-result v6

    invoke-virtual {v5, v7, v1, v6, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 129
    invoke-virtual {v0, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 113
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 132
    :cond_0
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {p1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 133
    const/high16 v2, 0x41800000    # 16.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxRemotePage;->dp(F)I

    move-result v3

    const/high16 v4, 0x41000000    # 8.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxRemotePage;->dp(F)I

    move-result v4

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxRemotePage;->dp(F)I

    move-result v2

    invoke-virtual {p1, v3, v4, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 134
    iget-object v1, p0, Lcom/termux/app/ux/UxRemotePage;->pageRoot:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 135
    iput-object v0, p0, Lcom/termux/app/ux/UxRemotePage;->segmentsView:Landroid/view/View;

    .line 136
    return-void
.end method

.method private dp(F)I
    .locals 1

    .line 287
    iget-object v0, p0, Lcom/termux/app/ux/UxRemotePage;->activity:Lcom/termux/app/ux/UxShellActivity;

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

.method private renderTabs()V
    .locals 7

    .line 152
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lcom/termux/app/ux/UxRemotePage;->tabs:[Landroid/widget/TextView;

    array-length v2, v2

    if-ge v1, v2, :cond_4

    .line 153
    iget-object v2, p0, Lcom/termux/app/ux/UxRemotePage;->tabs:[Landroid/widget/TextView;

    aget-object v2, v2, v1

    .line 154
    if-nez v2, :cond_0

    .line 155
    goto :goto_4

    .line 157
    :cond_0
    iget v3, p0, Lcom/termux/app/ux/UxRemotePage;->mode:I

    const/4 v4, 0x1

    if-ne v1, v3, :cond_1

    const/4 v3, 0x1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    .line 158
    :goto_1
    if-eqz v3, :cond_2

    iget v5, p0, Lcom/termux/app/ux/UxRemotePage;->accent:I

    goto :goto_2

    :cond_2
    iget v5, p0, Lcom/termux/app/ux/UxRemotePage;->textDim:I

    :goto_2
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 159
    const-string v5, "sans-serif"

    invoke-static {v5, v3}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 161
    if-eqz v3, :cond_3

    .line 162
    iget v3, p0, Lcom/termux/app/ux/UxRemotePage;->cardBg:I

    const/16 v5, 0xc

    iget v6, p0, Lcom/termux/app/ux/UxRemotePage;->stroke:I

    invoke-direct {p0, v3, v5, v4, v6}, Lcom/termux/app/ux/UxRemotePage;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    goto :goto_3

    .line 164
    :cond_3
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 165
    invoke-virtual {v3, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 166
    const/high16 v4, 0x41300000    # 11.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxRemotePage;->dp(F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 168
    :goto_3
    new-instance v4, Landroid/graphics/drawable/RippleDrawable;

    iget v5, p0, Lcom/termux/app/ux/UxRemotePage;->accent:I

    const v6, 0xffffff

    and-int/2addr v5, v6

    const/high16 v6, 0x22000000

    or-int/2addr v5, v6

    .line 169
    invoke-static {v5}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v5

    const/4 v6, 0x0

    invoke-direct {v4, v5, v3, v6}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 168
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 152
    :goto_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 171
    :cond_4
    return-void
.end method

.method private resolveTheme()V
    .locals 3

    .line 244
    iget-object v0, p0, Lcom/termux/app/ux/UxRemotePage;->activity:Lcom/termux/app/ux/UxShellActivity;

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

    .line 246
    :goto_0
    if-eqz v0, :cond_1

    const v1, -0xf1efed

    goto :goto_1

    :cond_1
    const v1, -0xa0908

    :goto_1
    const-string v2, "uxBg"

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/UxRemotePage;->themeColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/termux/app/ux/UxRemotePage;->pageBg:I

    .line 247
    if-eqz v0, :cond_2

    const v1, -0xe8e5e1

    goto :goto_2

    :cond_2
    const/4 v1, -0x1

    :goto_2
    const-string v2, "uxSurface"

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/UxRemotePage;->themeColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/termux/app/ux/UxRemotePage;->cardBg:I

    .line 248
    if-eqz v0, :cond_3

    const v1, -0xd9d4cd

    goto :goto_3

    :cond_3
    const v1, -0x191714

    :goto_3
    const-string v2, "uxDivider"

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/UxRemotePage;->themeColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/termux/app/ux/UxRemotePage;->stroke:I

    .line 249
    if-eqz v0, :cond_4

    const v1, -0xd0b09

    goto :goto_4

    :cond_4
    const v1, -0xeeebe8

    :goto_4
    const-string v2, "uxText"

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/UxRemotePage;->themeColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/termux/app/ux/UxRemotePage;->textMain:I

    .line 250
    if-eqz v0, :cond_5

    const v1, -0x675d4d

    goto :goto_5

    :cond_5
    const v1, -0x948d80

    :goto_5
    const-string v2, "uxTextSecondary"

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/UxRemotePage;->themeColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/termux/app/ux/UxRemotePage;->textDim:I

    .line 251
    if-eqz v0, :cond_6

    const v0, -0xe1dcd6

    goto :goto_6

    :cond_6
    const v0, -0xe0c0a

    :goto_6
    const-string v1, "uxInputBg"

    invoke-direct {p0, v1, v0}, Lcom/termux/app/ux/UxRemotePage;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxRemotePage;->inputBg:I

    .line 252
    const-string v0, "colorPrimary"

    const v1, -0xc47d0a

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxRemotePage;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxRemotePage;->accent:I

    .line 253
    return-void
.end method

.method private round(IIII)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 277
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 278
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 279
    int-to-float p1, p2

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxRemotePage;->dp(F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 280
    if-lez p3, :cond_0

    .line 281
    int-to-float p1, p3

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxRemotePage;->dp(F)I

    move-result p1

    invoke-virtual {v0, p1, p4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 283
    :cond_0
    return-object v0
.end method

.method private setMode(I)V
    .locals 4

    .line 174
    iget v0, p0, Lcom/termux/app/ux/UxRemotePage;->mode:I

    if-ne p1, v0, :cond_0

    .line 175
    return-void

    .line 177
    :cond_0
    iget v0, p0, Lcom/termux/app/ux/UxRemotePage;->mode:I

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/termux/app/ux/UxRemotePage;->vnc:Lcom/termux/app/ux/UxVncPage;

    if-eqz v0, :cond_1

    .line 178
    iget-object v0, p0, Lcom/termux/app/ux/UxRemotePage;->vnc:Lcom/termux/app/ux/UxVncPage;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxVncPage;->onHide()V

    goto :goto_0

    .line 179
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxRemotePage;->ssh:Lcom/termux/app/ux/UxSshView;

    if-eqz v0, :cond_2

    .line 180
    iget-object v0, p0, Lcom/termux/app/ux/UxRemotePage;->ssh:Lcom/termux/app/ux/UxSshView;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxSshView;->onHide()V

    .line 182
    :cond_2
    :goto_0
    iput p1, p0, Lcom/termux/app/ux/UxRemotePage;->mode:I

    .line 183
    iget-object v0, p0, Lcom/termux/app/ux/UxRemotePage;->vnc:Lcom/termux/app/ux/UxVncPage;

    const/4 v1, 0x0

    const/16 v2, 0x8

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/termux/app/ux/UxRemotePage;->vnc:Lcom/termux/app/ux/UxVncPage;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxVncPage;->getView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 184
    iget-object v0, p0, Lcom/termux/app/ux/UxRemotePage;->vnc:Lcom/termux/app/ux/UxVncPage;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxVncPage;->getView()Landroid/view/View;

    move-result-object v0

    if-nez p1, :cond_3

    const/4 v3, 0x0

    goto :goto_1

    :cond_3
    const/16 v3, 0x8

    :goto_1
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 186
    :cond_4
    iget-object v0, p0, Lcom/termux/app/ux/UxRemotePage;->ssh:Lcom/termux/app/ux/UxSshView;

    const/4 v3, 0x1

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/termux/app/ux/UxRemotePage;->ssh:Lcom/termux/app/ux/UxSshView;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxSshView;->getView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 187
    iget-object v0, p0, Lcom/termux/app/ux/UxRemotePage;->ssh:Lcom/termux/app/ux/UxSshView;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxSshView;->getView()Landroid/view/View;

    move-result-object v0

    if-ne p1, v3, :cond_5

    goto :goto_2

    :cond_5
    const/16 v1, 0x8

    :goto_2
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 189
    :cond_6
    if-nez p1, :cond_7

    iget-object v0, p0, Lcom/termux/app/ux/UxRemotePage;->vnc:Lcom/termux/app/ux/UxVncPage;

    if-eqz v0, :cond_7

    .line 190
    iget-object p1, p0, Lcom/termux/app/ux/UxRemotePage;->vnc:Lcom/termux/app/ux/UxVncPage;

    invoke-virtual {p1}, Lcom/termux/app/ux/UxVncPage;->onShow()V

    goto :goto_3

    .line 191
    :cond_7
    if-ne p1, v3, :cond_8

    iget-object p1, p0, Lcom/termux/app/ux/UxRemotePage;->ssh:Lcom/termux/app/ux/UxSshView;

    if-eqz p1, :cond_8

    .line 192
    iget-object p1, p0, Lcom/termux/app/ux/UxRemotePage;->ssh:Lcom/termux/app/ux/UxSshView;

    invoke-virtual {p1}, Lcom/termux/app/ux/UxSshView;->onShow()V

    .line 194
    :cond_8
    :goto_3
    invoke-direct {p0}, Lcom/termux/app/ux/UxRemotePage;->renderTabs()V

    .line 195
    return-void
.end method

.method private themeColor(Ljava/lang/String;I)I
    .locals 3

    .line 257
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxRemotePage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "attr"

    iget-object v2, p0, Lcom/termux/app/ux/UxRemotePage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v2}, Lcom/termux/app/ux/UxShellActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 258
    if-nez p1, :cond_0

    .line 259
    return p2

    .line 261
    :cond_0
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 262
    iget-object v1, p0, Lcom/termux/app/ux/UxRemotePage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v1}, Lcom/termux/app/ux/UxShellActivity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, p1, v0, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 263
    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1c

    if-lt p1, v1, :cond_1

    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1f

    if-gt p1, v1, :cond_1

    .line 265
    iget p1, v0, Landroid/util/TypedValue;->data:I

    return p1

    .line 267
    :cond_1
    iget p1, v0, Landroid/util/TypedValue;->resourceId:I

    if-eqz p1, :cond_2

    .line 268
    iget-object p1, p0, Lcom/termux/app/ux/UxRemotePage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {p1}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    iget v0, v0, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    .line 272
    :cond_2
    goto :goto_0

    .line 271
    :catchall_0
    move-exception p1

    .line 273
    :goto_0
    return p2
.end method


# virtual methods
.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 1

    .line 228
    iget v0, p0, Lcom/termux/app/ux/UxRemotePage;->mode:I

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/UxRemotePage;->vnc:Lcom/termux/app/ux/UxVncPage;

    if-eqz v0, :cond_0

    .line 229
    iget-object v0, p0, Lcom/termux/app/ux/UxRemotePage;->vnc:Lcom/termux/app/ux/UxVncPage;

    invoke-virtual {v0, p1}, Lcom/termux/app/ux/UxVncPage;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    return p1

    .line 231
    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public onBackPressed()Z
    .locals 1

    .line 217
    iget v0, p0, Lcom/termux/app/ux/UxRemotePage;->mode:I

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/UxRemotePage;->vnc:Lcom/termux/app/ux/UxVncPage;

    if-eqz v0, :cond_0

    .line 218
    iget-object v0, p0, Lcom/termux/app/ux/UxRemotePage;->vnc:Lcom/termux/app/ux/UxVncPage;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxVncPage;->onBackPressed()Z

    move-result v0

    return v0

    .line 220
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxRemotePage;->ssh:Lcom/termux/app/ux/UxSshView;

    if-eqz v0, :cond_1

    .line 221
    iget-object v0, p0, Lcom/termux/app/ux/UxRemotePage;->ssh:Lcom/termux/app/ux/UxSshView;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxSshView;->onBackPressed()Z

    move-result v0

    return v0

    .line 223
    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public onCreate(Landroid/content/Context;Landroid/view/ViewGroup;)V
    .locals 5

    .line 53
    invoke-direct {p0}, Lcom/termux/app/ux/UxRemotePage;->resolveTheme()V

    .line 55
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxRemotePage;->pageRoot:Landroid/widget/LinearLayout;

    .line 56
    iget-object v0, p0, Lcom/termux/app/ux/UxRemotePage;->pageRoot:Landroid/widget/LinearLayout;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 57
    iget-object v0, p0, Lcom/termux/app/ux/UxRemotePage;->pageRoot:Landroid/widget/LinearLayout;

    iget v1, p0, Lcom/termux/app/ux/UxRemotePage;->pageBg:I

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 58
    iget-object v0, p0, Lcom/termux/app/ux/UxRemotePage;->pageRoot:Landroid/widget/LinearLayout;

    const-string v1, "ux_remote_page"

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 59
    iget-object v0, p0, Lcom/termux/app/ux/UxRemotePage;->pageRoot:Landroid/widget/LinearLayout;

    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p2, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 61
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxRemotePage;->addHeader(Landroid/content/Context;)V

    .line 62
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxRemotePage;->addSegments(Landroid/content/Context;)V

    .line 64
    new-instance p2, Landroid/widget/FrameLayout;

    invoke-direct {p2, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/termux/app/ux/UxRemotePage;->body:Landroid/widget/FrameLayout;

    .line 65
    iget-object p2, p0, Lcom/termux/app/ux/UxRemotePage;->pageRoot:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/termux/app/ux/UxRemotePage;->body:Landroid/widget/FrameLayout;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v1, v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 67
    new-instance p2, Lcom/termux/app/ux/UxVncPage;

    iget-object v0, p0, Lcom/termux/app/ux/UxRemotePage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {p2, v0}, Lcom/termux/app/ux/UxVncPage;-><init>(Lcom/termux/app/ux/UxShellActivity;)V

    iput-object p2, p0, Lcom/termux/app/ux/UxRemotePage;->vnc:Lcom/termux/app/ux/UxVncPage;

    .line 68
    iget-object p2, p0, Lcom/termux/app/ux/UxRemotePage;->vnc:Lcom/termux/app/ux/UxVncPage;

    iget-object v0, p0, Lcom/termux/app/ux/UxRemotePage;->body:Landroid/widget/FrameLayout;

    invoke-virtual {p2, p1, v0}, Lcom/termux/app/ux/UxVncPage;->onCreate(Landroid/content/Context;Landroid/view/ViewGroup;)V

    .line 70
    new-instance p1, Lcom/termux/app/ux/UxSshView;

    iget-object p2, p0, Lcom/termux/app/ux/UxRemotePage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {p1, p2}, Lcom/termux/app/ux/UxSshView;-><init>(Lcom/termux/app/ux/UxShellActivity;)V

    iput-object p1, p0, Lcom/termux/app/ux/UxRemotePage;->ssh:Lcom/termux/app/ux/UxSshView;

    .line 71
    iget-object p1, p0, Lcom/termux/app/ux/UxRemotePage;->body:Landroid/widget/FrameLayout;

    iget-object p2, p0, Lcom/termux/app/ux/UxRemotePage;->ssh:Lcom/termux/app/ux/UxSshView;

    invoke-virtual {p2}, Lcom/termux/app/ux/UxSshView;->getView()Landroid/view/View;

    move-result-object p2

    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, p2, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 72
    iget-object p1, p0, Lcom/termux/app/ux/UxRemotePage;->ssh:Lcom/termux/app/ux/UxSshView;

    invoke-virtual {p1}, Lcom/termux/app/ux/UxSshView;->getView()Landroid/view/View;

    move-result-object p1

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    .line 74
    iget-object p1, p0, Lcom/termux/app/ux/UxRemotePage;->pageRoot:Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/termux/app/ux/UxRemotePage;->root:Landroid/view/View;

    .line 75
    invoke-direct {p0}, Lcom/termux/app/ux/UxRemotePage;->renderTabs()V

    .line 76
    return-void
.end method

.method public onHide()V
    .locals 1

    .line 208
    iget v0, p0, Lcom/termux/app/ux/UxRemotePage;->mode:I

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/UxRemotePage;->vnc:Lcom/termux/app/ux/UxVncPage;

    if-eqz v0, :cond_0

    .line 209
    iget-object v0, p0, Lcom/termux/app/ux/UxRemotePage;->vnc:Lcom/termux/app/ux/UxVncPage;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxVncPage;->onHide()V

    goto :goto_0

    .line 210
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxRemotePage;->ssh:Lcom/termux/app/ux/UxSshView;

    if-eqz v0, :cond_1

    .line 211
    iget-object v0, p0, Lcom/termux/app/ux/UxRemotePage;->ssh:Lcom/termux/app/ux/UxSshView;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxSshView;->onHide()V

    .line 213
    :cond_1
    :goto_0
    return-void
.end method

.method public onSessionsChanged()V
    .locals 1

    .line 236
    iget-object v0, p0, Lcom/termux/app/ux/UxRemotePage;->vnc:Lcom/termux/app/ux/UxVncPage;

    if-eqz v0, :cond_0

    .line 237
    iget-object v0, p0, Lcom/termux/app/ux/UxRemotePage;->vnc:Lcom/termux/app/ux/UxVncPage;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxVncPage;->onSessionsChanged()V

    .line 239
    :cond_0
    return-void
.end method

.method public onShow()V
    .locals 1

    .line 199
    iget v0, p0, Lcom/termux/app/ux/UxRemotePage;->mode:I

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/UxRemotePage;->vnc:Lcom/termux/app/ux/UxVncPage;

    if-eqz v0, :cond_0

    .line 200
    iget-object v0, p0, Lcom/termux/app/ux/UxRemotePage;->vnc:Lcom/termux/app/ux/UxVncPage;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxVncPage;->onShow()V

    goto :goto_0

    .line 201
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxRemotePage;->ssh:Lcom/termux/app/ux/UxSshView;

    if-eqz v0, :cond_1

    .line 202
    iget-object v0, p0, Lcom/termux/app/ux/UxRemotePage;->ssh:Lcom/termux/app/ux/UxSshView;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxSshView;->onShow()V

    .line 204
    :cond_1
    :goto_0
    return-void
.end method

.method public setVncFullscreen(Z)V
    .locals 4

    .line 143
    iget-object v0, p0, Lcom/termux/app/ux/UxRemotePage;->headerView:Landroid/view/View;

    const/16 v1, 0x8

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    .line 144
    iget-object v0, p0, Lcom/termux/app/ux/UxRemotePage;->headerView:Landroid/view/View;

    if-eqz p1, :cond_0

    const/16 v3, 0x8

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 146
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxRemotePage;->segmentsView:Landroid/view/View;

    if-eqz v0, :cond_3

    .line 147
    iget-object v0, p0, Lcom/termux/app/ux/UxRemotePage;->segmentsView:Landroid/view/View;

    if-eqz p1, :cond_2

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    :goto_1
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 149
    :cond_3
    return-void
.end method
