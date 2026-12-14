.class public Lcom/termux/app/ux/UxMorePage;
.super Lcom/termux/app/ux/UxBasePage;
.source "UxMorePage.java"


# instance fields
.field private pageBg:I

.field private textDim:I

.field private textMain:I


# direct methods
.method public constructor <init>(Lcom/termux/app/ux/UxShellActivity;)V
    .locals 0

    .line 29
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBasePage;-><init>(Lcom/termux/app/ux/UxShellActivity;)V

    .line 30
    return-void
.end method

.method private dp(F)I
    .locals 1

    .line 216
    iget-object v0, p0, Lcom/termux/app/ux/UxMorePage;->activity:Lcom/termux/app/ux/UxShellActivity;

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

.method private entryCard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;
    .locals 11

    .line 121
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxMorePage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 122
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 123
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 124
    iget-object v2, p0, Lcom/termux/app/ux/UxMorePage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v2}, Lcom/termux/app/ux/UxTokens;->cardBg(Landroid/content/Context;)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 125
    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxMorePage;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 126
    const/high16 v3, 0x41800000    # 16.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxMorePage;->dp(F)I

    move-result v4

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxMorePage;->dp(F)I

    move-result v5

    const/high16 v6, 0x41600000    # 14.0f

    invoke-direct {p0, v6}, Lcom/termux/app/ux/UxMorePage;->dp(F)I

    move-result v7

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxMorePage;->dp(F)I

    move-result v8

    invoke-virtual {v0, v4, v5, v7, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 127
    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 128
    invoke-virtual {v0, p4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 129
    new-instance p4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v7, -0x2

    invoke-direct {p4, v5, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 130
    const/high16 v5, 0x41000000    # 8.0f

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxMorePage;->dp(F)I

    move-result v8

    iput v8, p4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 131
    invoke-virtual {v0, p4}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 134
    new-instance p4, Landroid/widget/ImageView;

    iget-object v8, p0, Lcom/termux/app/ux/UxMorePage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {p4, v8}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 135
    iget-object v8, p0, Lcom/termux/app/ux/UxMorePage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v8}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    iget-object v9, p0, Lcom/termux/app/ux/UxMorePage;->activity:Lcom/termux/app/ux/UxShellActivity;

    .line 136
    invoke-virtual {v9}, Lcom/termux/app/ux/UxShellActivity;->getPackageName()Ljava/lang/String;

    move-result-object v9

    .line 135
    const-string v10, "drawable"

    invoke-virtual {v8, p3, v10, v9}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p3

    .line 137
    if-eqz p3, :cond_0

    .line 138
    invoke-virtual {p4, p3}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 140
    :cond_0
    iget p3, p0, Lcom/termux/app/ux/UxMorePage;->textMain:I

    invoke-virtual {p4, p3}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 141
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x41e00000    # 28.0f

    invoke-direct {p0, v8}, Lcom/termux/app/ux/UxMorePage;->dp(F)I

    move-result v9

    invoke-direct {p0, v8}, Lcom/termux/app/ux/UxMorePage;->dp(F)I

    move-result v8

    invoke-direct {p3, v9, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 142
    invoke-direct {p0, v6}, Lcom/termux/app/ux/UxMorePage;->dp(F)I

    move-result v6

    iput v6, p3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 143
    invoke-virtual {v0, p4, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 145
    new-instance p3, Landroid/widget/LinearLayout;

    iget-object p4, p0, Lcom/termux/app/ux/UxMorePage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {p3, p4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 146
    invoke-virtual {p3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 147
    new-instance p4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p4, v1, v7, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p3, p4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 149
    new-instance p4, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/termux/app/ux/UxMorePage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {p4, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 150
    invoke-virtual {p4, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 151
    const/high16 p1, 0x41880000    # 17.0f

    invoke-virtual {p4, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 152
    invoke-static {}, Lcom/termux/app/ux/UxTokens;->titleFace()Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {p4, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 153
    iget p1, p0, Lcom/termux/app/ux/UxMorePage;->textMain:I

    invoke-virtual {p4, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 154
    invoke-virtual {p3, p4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 156
    new-instance p1, Landroid/widget/TextView;

    iget-object p4, p0, Lcom/termux/app/ux/UxMorePage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {p1, p4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 157
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 158
    const/high16 p2, 0x41400000    # 12.0f

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 159
    sget p2, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 160
    const/high16 p2, 0x40800000    # 4.0f

    invoke-direct {p0, p2}, Lcom/termux/app/ux/UxMorePage;->dp(F)I

    move-result p2

    invoke-virtual {p1, v1, p2, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 161
    invoke-virtual {p3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 163
    new-instance p1, Landroid/widget/ImageView;

    iget-object p2, p0, Lcom/termux/app/ux/UxMorePage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {p1, p2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 164
    iget-object p2, p0, Lcom/termux/app/ux/UxMorePage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {p2}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    iget-object p3, p0, Lcom/termux/app/ux/UxMorePage;->activity:Lcom/termux/app/ux/UxShellActivity;

    .line 165
    invoke-virtual {p3}, Lcom/termux/app/ux/UxShellActivity;->getPackageName()Ljava/lang/String;

    move-result-object p3

    .line 164
    const-string p4, "ux_ic_forward"

    invoke-virtual {p2, p4, v10, p3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    .line 166
    if-eqz p2, :cond_1

    .line 167
    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 169
    :cond_1
    iget p2, p0, Lcom/termux/app/ux/UxMorePage;->textDim:I

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 170
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxMorePage;->dp(F)I

    move-result p3

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxMorePage;->dp(F)I

    move-result p4

    invoke-direct {p2, p3, p4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 171
    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxMorePage;->dp(F)I

    move-result p3

    iput p3, p2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 172
    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 174
    return-object v0
.end method

.method private resolveTheme()V
    .locals 2

    .line 189
    const-string v0, "uxBg"

    sget v1, Lcom/termux/app/ux/UxTokens;->BG:I

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxMorePage;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxMorePage;->pageBg:I

    .line 190
    const-string v0, "uxText"

    sget v1, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxMorePage;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxMorePage;->textMain:I

    .line 191
    const-string v0, "uxTextSecondary"

    sget v1, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxMorePage;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxMorePage;->textDim:I

    .line 192
    return-void
.end method

.method private sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 4

    .line 178
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxMorePage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 179
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 180
    const/high16 p1, 0x41400000    # 12.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 181
    sget p1, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 182
    invoke-static {}, Lcom/termux/app/ux/UxTokens;->titleFace()Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 183
    const p1, 0x3d75c28f    # 0.06f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 184
    const/high16 p1, 0x40800000    # 4.0f

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxMorePage;->dp(F)I

    move-result v1

    const/high16 v2, 0x41b00000    # 22.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxMorePage;->dp(F)I

    move-result v2

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxMorePage;->dp(F)I

    move-result p1

    const/high16 v3, 0x41000000    # 8.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxMorePage;->dp(F)I

    move-result v3

    invoke-virtual {v0, v1, v2, p1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 185
    return-object v0
.end method

.method private themeColor(Ljava/lang/String;I)I
    .locals 3

    .line 196
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxMorePage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "attr"

    iget-object v2, p0, Lcom/termux/app/ux/UxMorePage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v2}, Lcom/termux/app/ux/UxShellActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 197
    if-nez p1, :cond_0

    .line 198
    return p2

    .line 200
    :cond_0
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 201
    iget-object v1, p0, Lcom/termux/app/ux/UxMorePage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v1}, Lcom/termux/app/ux/UxShellActivity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, p1, v0, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 202
    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1c

    if-lt p1, v1, :cond_1

    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1f

    if-gt p1, v1, :cond_1

    .line 204
    iget p1, v0, Landroid/util/TypedValue;->data:I

    return p1

    .line 206
    :cond_1
    iget p1, v0, Landroid/util/TypedValue;->resourceId:I

    if-eqz p1, :cond_2

    .line 207
    iget-object p1, p0, Lcom/termux/app/ux/UxMorePage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {p1}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    iget v0, v0, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    .line 211
    :cond_2
    goto :goto_0

    .line 210
    :catchall_0
    move-exception p1

    .line 212
    :goto_0
    return p2
.end method


# virtual methods
.method public onBackPressed()Z
    .locals 2

    .line 116
    iget-object v0, p0, Lcom/termux/app/ux/UxMorePage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxShellActivity;->switchTo(I)V

    .line 117
    const/4 v0, 0x1

    return v0
.end method

.method public onCreate(Landroid/content/Context;Landroid/view/ViewGroup;)V
    .locals 6

    .line 34
    invoke-direct {p0}, Lcom/termux/app/ux/UxMorePage;->resolveTheme()V

    .line 36
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 37
    iget p1, p0, Lcom/termux/app/ux/UxMorePage;->pageBg:I

    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 38
    new-instance p1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {p1, v1, v1}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p2, v0, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 40
    iput-object v0, p0, Lcom/termux/app/ux/UxMorePage;->root:Landroid/view/View;

    .line 42
    new-instance p1, Landroid/widget/ScrollView;

    iget-object p2, p0, Lcom/termux/app/ux/UxMorePage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {p1, p2}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 43
    iget p2, p0, Lcom/termux/app/ux/UxMorePage;->pageBg:I

    invoke-virtual {p1, p2}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 44
    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 45
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 47
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/termux/app/ux/UxMorePage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 48
    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 49
    const/high16 v2, 0x41a00000    # 20.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxMorePage;->dp(F)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxMorePage;->dp(F)I

    move-result v2

    const/high16 v4, 0x41f00000    # 30.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxMorePage;->dp(F)I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {v0, v3, v5, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 50
    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v1, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 53
    new-instance p1, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxMorePage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {p1, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 54
    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 55
    const/high16 p2, 0x40800000    # 4.0f

    invoke-direct {p0, p2}, Lcom/termux/app/ux/UxMorePage;->dp(F)I

    move-result v1

    const/high16 v2, 0x41b00000    # 22.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxMorePage;->dp(F)I

    move-result v2

    invoke-direct {p0, p2}, Lcom/termux/app/ux/UxMorePage;->dp(F)I

    move-result v3

    invoke-direct {p0, p2}, Lcom/termux/app/ux/UxMorePage;->dp(F)I

    move-result p2

    invoke-virtual {p1, v1, v2, v3, p2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 57
    new-instance p2, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxMorePage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {p2, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 58
    const-string v1, "\u66f4\u591a"

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 59
    const/high16 v1, 0x41d00000    # 26.0f

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 60
    invoke-static {}, Lcom/termux/app/ux/UxTokens;->titleFace()Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 61
    const v1, -0x43dc28f6    # -0.01f

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 62
    iget v1, p0, Lcom/termux/app/ux/UxMorePage;->textMain:I

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 63
    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 65
    new-instance p2, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxMorePage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {p2, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 66
    const-string v1, "\u6b21\u8981\u529f\u80fd\u5165\u53e3"

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 67
    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 68
    sget v1, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 69
    const/high16 v1, 0x40a00000    # 5.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxMorePage;->dp(F)I

    move-result v1

    invoke-virtual {p2, v5, v1, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 70
    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 71
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 73
    const-string p1, "\u5e38\u7528"

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxMorePage;->sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 75
    new-instance p1, Lcom/termux/app/ux/UxMorePage$1;

    invoke-direct {p1, p0}, Lcom/termux/app/ux/UxMorePage$1;-><init>(Lcom/termux/app/ux/UxMorePage;)V

    const-string p2, "\u6d4f\u89c8\u5668"

    const-string v1, "\u5185\u7f6e\u6d4f\u89c8\u5668\uff0c\u652f\u6301\u4e66\u7b7e\u3001\u4e0b\u8f7d\u4e0e UA \u5207\u6362"

    const-string v2, "ux_ic_browse"

    invoke-direct {p0, p2, v1, v2, p1}, Lcom/termux/app/ux/UxMorePage;->entryCard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 83
    new-instance p1, Lcom/termux/app/ux/UxMorePage$2;

    invoke-direct {p1, p0}, Lcom/termux/app/ux/UxMorePage$2;-><init>(Lcom/termux/app/ux/UxMorePage;)V

    const-string p2, "\u5de5\u5177"

    const-string v1, "\u81ea\u52a8\u70b9\u51fb\u5668\u3001\u8df3\u5f00\u5c4f\u5e7f\u544a\u7b49\u5c0f\u5de5\u5177"

    const-string v2, "ux_ic_tools"

    invoke-direct {p0, p2, v1, v2, p1}, Lcom/termux/app/ux/UxMorePage;->entryCard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 91
    new-instance p1, Lcom/termux/app/ux/UxMorePage$3;

    invoke-direct {p1, p0}, Lcom/termux/app/ux/UxMorePage$3;-><init>(Lcom/termux/app/ux/UxMorePage;)V

    const-string p2, "\u8bbe\u7f6e"

    const-string v1, "\u8f6f\u4ef6\u73af\u5883\u8bbe\u7f6e\u4ee5\u53caHosts\u548c\u8f6f\u4ef6\u66f4\u65b0\u68c0\u6d4b......"

    const-string v2, "ux_ic_settings"

    invoke-direct {p0, p2, v1, v2, p1}, Lcom/termux/app/ux/UxMorePage;->entryCard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 99
    new-instance p1, Lcom/termux/app/ux/UxMorePage$4;

    invoke-direct {p1, p0}, Lcom/termux/app/ux/UxMorePage$4;-><init>(Lcom/termux/app/ux/UxMorePage;)V

    const-string p2, "OpenVpn Core"

    const-string v1, "\u5185\u5d4copenvpn\u539f\u7248\u6838\u5fc3\u5de5\u5177"

    const-string v2, "ux_ic_vpn"

    invoke-direct {p0, p2, v1, v2, p1}, Lcom/termux/app/ux/UxMorePage;->entryCard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 106
    return-void
.end method

.method public onShow()V
    .locals 0

    .line 110
    invoke-direct {p0}, Lcom/termux/app/ux/UxMorePage;->resolveTheme()V

    .line 111
    return-void
.end method
