.class final Lcom/termux/app/ux/UxPermissionGuide$Guide;
.super Landroid/widget/FrameLayout;
.source "UxPermissionGuide.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/UxPermissionGuide;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Guide"
.end annotation


# instance fields
.field private final act:Landroid/app/Activity;

.field private final bars:[Landroid/view/View;

.field private final cAccent:I

.field private final cBg:I

.field private final cCard:I

.field private final cDim:I

.field private final cOk:I

.field private final cStroke:I

.field private final cText:I

.field private final dark:Z

.field private finished:Z

.field private final main:Landroid/os/Handler;

.field private progressOuter:Landroid/widget/LinearLayout;

.field private progressText:Landroid/widget/TextView;

.field private final rows:[Lcom/termux/app/ux/UxPermissionGuide$Row;

.field private final ticker:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 2

    .line 192
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 175
    const/4 v0, 0x5

    new-array v0, v0, [Lcom/termux/app/ux/UxPermissionGuide$Row;

    iput-object v0, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->rows:[Lcom/termux/app/ux/UxPermissionGuide$Row;

    .line 176
    const/4 v0, 0x2

    new-array v0, v0, [Landroid/view/View;

    iput-object v0, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->bars:[Landroid/view/View;

    .line 181
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->main:Landroid/os/Handler;

    .line 182
    new-instance v0, Lcom/termux/app/ux/UxPermissionGuide$Guide$1;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/UxPermissionGuide$Guide$1;-><init>(Lcom/termux/app/ux/UxPermissionGuide$Guide;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->ticker:Ljava/lang/Runnable;

    .line 193
    iput-object p1, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->act:Landroid/app/Activity;

    .line 194
    const-string p1, "ux_guide"

    invoke-virtual {p0, p1}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->setTag(Ljava/lang/Object;)V

    .line 195
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->setClickable(Z)V

    .line 196
    invoke-virtual {p0, p1}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->setFocusable(Z)V

    .line 198
    invoke-virtual {p0}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v0, v0, 0x30

    const/16 v1, 0x20

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->dark:Z

    .line 200
    iget-boolean p1, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->dark:Z

    if-eqz p1, :cond_1

    const p1, -0xf1efed

    goto :goto_1

    :cond_1
    const p1, -0xa0907

    :goto_1
    iput p1, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->cBg:I

    .line 201
    iget-boolean p1, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->dark:Z

    if-eqz p1, :cond_2

    const p1, -0xe5e2de

    goto :goto_2

    :cond_2
    const/4 p1, -0x1

    :goto_2
    iput p1, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->cCard:I

    .line 202
    iget-boolean p1, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->dark:Z

    if-eqz p1, :cond_3

    const p1, -0xd5d0ca

    goto :goto_3

    :cond_3
    const p1, -0x191611

    :goto_3
    iput p1, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->cStroke:I

    .line 203
    iget-boolean p1, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->dark:Z

    if-eqz p1, :cond_4

    const p1, -0x13110e

    goto :goto_4

    :cond_4
    const p1, -0xeeebe6

    :goto_4
    iput p1, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->cText:I

    .line 204
    iget-boolean p1, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->dark:Z

    if-eqz p1, :cond_5

    const p1, -0x675f54

    goto :goto_5

    :cond_5
    const p1, -0x938b80

    :goto_5
    iput p1, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->cDim:I

    .line 205
    const-string p1, "uxAccent"

    const v0, -0xc28101

    invoke-direct {p0, p1, v0}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->themeColor(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->cAccent:I

    .line 206
    iget-boolean p1, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->dark:Z

    if-eqz p1, :cond_6

    const p1, -0xca2f81

    goto :goto_6

    :cond_6
    const p1, -0xe95cb6

    :goto_6
    iput p1, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->cOk:I

    .line 208
    invoke-direct {p0}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->build()V

    .line 209
    return-void
.end method

.method static synthetic access$100(Lcom/termux/app/ux/UxPermissionGuide$Guide;)V
    .locals 0

    .line 163
    invoke-direct {p0}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->refresh()V

    return-void
.end method

.method static synthetic access$1500(Lcom/termux/app/ux/UxPermissionGuide$Guide;)V
    .locals 0

    .line 163
    invoke-direct {p0}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->finishGuide()V

    return-void
.end method

.method static synthetic access$200(Lcom/termux/app/ux/UxPermissionGuide$Guide;)Z
    .locals 0

    .line 163
    iget-boolean p0, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->finished:Z

    return p0
.end method

.method static synthetic access$300(Lcom/termux/app/ux/UxPermissionGuide$Guide;)Landroid/os/Handler;
    .locals 0

    .line 163
    iget-object p0, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$400(Lcom/termux/app/ux/UxPermissionGuide$Guide;)V
    .locals 0

    .line 163
    invoke-direct {p0}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->onDone()V

    return-void
.end method

.method static synthetic access$500(Lcom/termux/app/ux/UxPermissionGuide$Guide;)V
    .locals 0

    .line 163
    invoke-direct {p0}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->onSkip()V

    return-void
.end method

.method static synthetic access$600(Lcom/termux/app/ux/UxPermissionGuide$Guide;I)Z
    .locals 0

    .line 163
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->isOk(I)Z

    move-result p0

    return p0
.end method

.method static synthetic access$700(Lcom/termux/app/ux/UxPermissionGuide$Guide;I)Ljava/lang/String;
    .locals 0

    .line 163
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->titleOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$800(Lcom/termux/app/ux/UxPermissionGuide$Guide;Ljava/lang/String;)V
    .locals 0

    .line 163
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->toast(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$900(Lcom/termux/app/ux/UxPermissionGuide$Guide;I)V
    .locals 0

    .line 163
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->open(I)V

    return-void
.end method

.method private addRow(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;Z)Lcom/termux/app/ux/UxPermissionGuide$Row;
    .locals 10

    .line 419
    new-instance v0, Lcom/termux/app/ux/UxPermissionGuide$Row;

    invoke-direct {v0}, Lcom/termux/app/ux/UxPermissionGuide$Row;-><init>()V

    .line 421
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    const/4 v2, -0x1

    const/4 v3, 0x1

    const/high16 v4, 0x41800000    # 16.0f

    if-lez v1, :cond_0

    .line 422
    new-instance v1, Landroid/view/View;

    iget-object v5, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->act:Landroid/app/Activity;

    invoke-direct {v1, v5}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 423
    iget v5, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->cStroke:I

    const/16 v6, 0xcc

    invoke-static {v5, v6}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->withAlpha(II)I

    move-result v5

    invoke-virtual {v1, v5}, Landroid/view/View;->setBackgroundColor(I)V

    .line 424
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const v6, 0x3f333333    # 0.7f

    invoke-direct {p0, v6}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->dp(F)I

    move-result v6

    invoke-static {v3, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    invoke-direct {v5, v2, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 425
    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->dp(F)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 426
    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->dp(F)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 427
    invoke-virtual {p1, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 430
    :cond_0
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v5, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->act:Landroid/app/Activity;

    invoke-direct {v1, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 431
    const/4 v5, 0x0

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 432
    const/16 v6, 0x10

    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 433
    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->dp(F)I

    move-result v6

    const/high16 v7, 0x41880000    # 17.0f

    invoke-direct {p0, v7}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->dp(F)I

    move-result v8

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->dp(F)I

    move-result v4

    invoke-direct {p0, v7}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->dp(F)I

    move-result v7

    invoke-virtual {v1, v6, v8, v4, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 434
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 435
    invoke-direct {p0}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->pressable()Landroid/graphics/drawable/StateListDrawable;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 436
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v4, v2, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 437
    iput-object v1, v0, Lcom/termux/app/ux/UxPermissionGuide$Row;->box:Landroid/widget/LinearLayout;

    .line 439
    new-instance p1, Lcom/termux/app/ux/UxPermissionGuide$IconView;

    iget-object v4, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->act:Landroid/app/Activity;

    iget v7, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->cAccent:I

    invoke-direct {p1, v4, p2, v7}, Lcom/termux/app/ux/UxPermissionGuide$IconView;-><init>(Landroid/content/Context;II)V

    .line 440
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x42200000    # 40.0f

    invoke-direct {p0, v7}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->dp(F)I

    move-result v8

    invoke-direct {p0, v7}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->dp(F)I

    move-result v7

    invoke-direct {v4, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 441
    invoke-virtual {v1, p1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 443
    new-instance p1, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->act:Landroid/app/Activity;

    invoke-direct {p1, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 444
    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 445
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v4, v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 446
    const/high16 v8, 0x41500000    # 13.0f

    invoke-direct {p0, v8}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->dp(F)I

    move-result v8

    const/high16 v9, 0x41200000    # 10.0f

    invoke-direct {p0, v9}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->dp(F)I

    move-result v9

    invoke-virtual {v4, v8, v5, v9, v5}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 447
    invoke-virtual {v1, p1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 449
    new-instance v4, Landroid/widget/TextView;

    iget-object v5, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->act:Landroid/app/Activity;

    invoke-direct {v4, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 450
    if-eqz p5, :cond_1

    goto :goto_0

    :cond_1
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v5, " \u00b7 \u53ef\u9009"

    invoke-virtual {p3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    :goto_0
    invoke-virtual {v4, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 451
    iget p3, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->cText:I

    invoke-virtual {v4, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 452
    const/high16 p3, 0x41680000    # 14.5f

    invoke-virtual {v4, p3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 453
    const-string p3, "sans-serif"

    invoke-static {p3, v3}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p3

    invoke-virtual {v4, p3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 454
    invoke-virtual {p1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 456
    new-instance p3, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->act:Landroid/app/Activity;

    invoke-direct {p3, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 457
    invoke-virtual {p3, p4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 458
    iget p4, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->cDim:I

    invoke-virtual {p3, p4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 459
    const/high16 p4, 0x41380000    # 11.5f

    invoke-virtual {p3, p4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 460
    const/high16 v3, 0x40000000    # 2.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {p3, v3, v7}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 461
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v2, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 462
    const/high16 v2, 0x40400000    # 3.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->dp(F)I

    move-result v2

    iput v2, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 463
    invoke-virtual {p1, p3, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 465
    new-instance p1, Landroid/widget/TextView;

    iget-object p3, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->act:Landroid/app/Activity;

    invoke-direct {p1, p3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 466
    invoke-virtual {p1, p4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 467
    const/16 p3, 0x11

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setGravity(I)V

    .line 468
    const/high16 p3, 0x41300000    # 11.0f

    invoke-direct {p0, p3}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->dp(F)I

    move-result p4

    const/high16 v2, 0x40a00000    # 5.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->dp(F)I

    move-result v3

    invoke-direct {p0, p3}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->dp(F)I

    move-result p3

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->dp(F)I

    move-result v2

    invoke-virtual {p1, p4, v3, p3, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 469
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p3, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, p1, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 470
    iput-object p1, v0, Lcom/termux/app/ux/UxPermissionGuide$Row;->state:Landroid/widget/TextView;

    .line 471
    iput p2, v0, Lcom/termux/app/ux/UxPermissionGuide$Row;->type:I

    .line 472
    iput-boolean p5, v0, Lcom/termux/app/ux/UxPermissionGuide$Row;->essential:Z

    .line 474
    new-instance p1, Lcom/termux/app/ux/UxPermissionGuide$Guide$4;

    invoke-direct {p1, p0, p2}, Lcom/termux/app/ux/UxPermissionGuide$Guide$4;-><init>(Lcom/termux/app/ux/UxPermissionGuide$Guide;I)V

    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 483
    return-object v0
.end method

.method private applyState(Landroid/widget/TextView;ZZ)V
    .locals 2

    .line 606
    if-nez p1, :cond_0

    .line 607
    return-void

    .line 609
    :cond_0
    new-instance p3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 610
    const/high16 v0, 0x41100000    # 9.0f

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->dp(F)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p3, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 611
    if-eqz p2, :cond_2

    .line 612
    const-string p2, "\u5df2\u5f00\u542f"

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 613
    iget p2, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->cOk:I

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 614
    iget p2, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->cOk:I

    iget-boolean v0, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->dark:Z

    if-eqz v0, :cond_1

    const/16 v0, 0x22

    goto :goto_0

    :cond_1
    const/16 v0, 0x16

    :goto_0
    invoke-static {p2, v0}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->withAlpha(II)I

    move-result p2

    invoke-virtual {p3, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    goto :goto_2

    .line 616
    :cond_2
    const-string p2, "\u53bb\u5f00\u542f"

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 617
    iget p2, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->cAccent:I

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 618
    iget p2, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->cAccent:I

    iget-boolean v0, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->dark:Z

    if-eqz v0, :cond_3

    const/16 v0, 0x1e

    goto :goto_1

    :cond_3
    const/16 v0, 0x12

    :goto_1
    invoke-static {p2, v0}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->withAlpha(II)I

    move-result p2

    invoke-virtual {p3, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 619
    const p2, 0x3f4ccccd    # 0.8f

    invoke-direct {p0, p2}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->dp(F)I

    move-result p2

    const/4 v0, 0x1

    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    iget v0, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->cAccent:I

    const/16 v1, 0x50

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->withAlpha(II)I

    move-result v0

    invoke-virtual {p3, p2, v0}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 621
    :goto_2
    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 622
    return-void
.end method

.method private static blend(IIF)I
    .locals 4

    .line 521
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    int-to-float v0, v0

    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result v1

    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v2

    sub-int/2addr v1, v2

    int-to-float v1, v1

    mul-float v1, v1, p2

    add-float/2addr v0, v1

    float-to-int v0, v0

    .line 522
    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v1

    int-to-float v1, v1

    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v2

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v3

    sub-int/2addr v2, v3

    int-to-float v2, v2

    mul-float v2, v2, p2

    add-float/2addr v1, v2

    float-to-int v1, v1

    .line 523
    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result v2

    int-to-float v2, v2

    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result p1

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    sub-int/2addr p1, p0

    int-to-float p0, p1

    mul-float p0, p0, p2

    add-float/2addr v2, p0

    float-to-int p0, v2

    .line 524
    invoke-static {v0, v1, p0}, Landroid/graphics/Color;->rgb(III)I

    move-result p0

    return p0
.end method

.method private build()V
    .locals 20

    .line 245
    move-object/from16 v0, p0

    iget v1, v0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->cBg:I

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->setBackgroundColor(I)V

    .line 247
    new-instance v6, Landroid/widget/LinearLayout;

    iget-object v1, v0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->act:Landroid/app/Activity;

    invoke-direct {v6, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 248
    const/4 v7, 0x1

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 249
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v8, -0x1

    invoke-direct {v1, v8, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v6, v1}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 251
    new-instance v1, Landroid/widget/ScrollView;

    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 252
    const/4 v9, 0x0

    invoke-virtual {v1, v9}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 253
    invoke-virtual {v1, v7}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 255
    new-instance v10, Landroid/widget/LinearLayout;

    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->act:Landroid/app/Activity;

    invoke-direct {v10, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 256
    invoke-virtual {v10, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 257
    const/high16 v11, 0x41b00000    # 22.0f

    invoke-direct {v0, v11}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->dp(F)I

    move-result v2

    invoke-direct {v0}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->statusBar()I

    move-result v3

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-direct {v0, v4}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->dp(F)I

    move-result v5

    add-int/2addr v3, v5

    invoke-direct {v0, v11}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->dp(F)I

    move-result v5

    const/high16 v12, 0x41200000    # 10.0f

    invoke-direct {v0, v12}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->dp(F)I

    move-result v13

    invoke-virtual {v10, v2, v3, v5, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 258
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v13, -0x2

    invoke-direct {v2, v8, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v10, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 259
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v2, v8, v9, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 263
    new-instance v1, Landroid/view/View;

    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v8, v9, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v10, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 266
    new-instance v1, Landroid/widget/FrameLayout;

    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 267
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    .line 268
    const/high16 v3, 0x42780000    # 62.0f

    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->dp(F)I

    move-result v5

    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->dp(F)I

    move-result v3

    invoke-direct {v2, v5, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 269
    const v3, 0x800003

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 270
    invoke-virtual {v10, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 272
    new-instance v2, Landroid/view/View;

    iget-object v3, v0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->act:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 273
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    sget-object v5, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    iget v15, v0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->cAccent:I

    .line 275
    iget-boolean v12, v0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->dark:Z

    if-eqz v12, :cond_0

    const/16 v12, 0x38

    goto :goto_0

    :cond_0
    const/16 v12, 0x26

    :goto_0
    invoke-static {v15, v12}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->withAlpha(II)I

    move-result v12

    iget v15, v0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->cAccent:I

    const/16 v11, 0x8

    invoke-static {v15, v11}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->withAlpha(II)I

    move-result v11

    filled-new-array {v12, v11}, [I

    move-result-object v11

    invoke-direct {v3, v5, v11}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 276
    invoke-virtual {v3, v7}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 277
    invoke-virtual {v2, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 278
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v8, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 280
    new-instance v2, Lcom/termux/app/ux/UxPermissionGuide$IconView;

    iget-object v3, v0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->act:Landroid/app/Activity;

    const/4 v5, 0x5

    iget v11, v0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->cAccent:I

    invoke-direct {v2, v3, v5, v11}, Lcom/termux/app/ux/UxPermissionGuide$IconView;-><init>(Landroid/content/Context;II)V

    .line 281
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v5, 0x41f00000    # 30.0f

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->dp(F)I

    move-result v11

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->dp(F)I

    move-result v5

    invoke-direct {v3, v11, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 282
    const/16 v11, 0x11

    iput v11, v3, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 283
    invoke-virtual {v1, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 285
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 286
    const-string v2, "\u5148\u5f00\u542f\u51e0\u4e2a\u6743\u9650"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 287
    iget v2, v0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->cText:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 288
    const/high16 v2, 0x41c80000    # 25.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 289
    const-string v12, "sans-serif"

    invoke-static {v12, v7}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 290
    const v2, -0x43dc28f6    # -0.01f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 291
    const/16 v2, 0x14

    invoke-direct {v0, v2}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->topLp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v10, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 293
    new-instance v1, Landroid/widget/TextView;

    iget-object v3, v0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->act:Landroid/app/Activity;

    invoke-direct {v1, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 294
    const-string v3, "\u6587\u4ef6\u670d\u52a1\u3001\u7ec8\u7aef\u4f1a\u8bdd\u3001\u540e\u53f0\u4efb\u52a1\u4e0e\u81ea\u52a8\u70b9\u51fb\u9700\u8981\u4e0b\u9762\u8fd9\u4e9b\u6388\u6743\u3002\n\u968f\u65f6\u53ef\u4ee5\u5728\u7cfb\u7edf\u8bbe\u7f6e\u91cc\u6539\u56de\u6765\u3002"

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 295
    iget v3, v0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->cDim:I

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 296
    const/high16 v3, 0x41580000    # 13.5f

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 297
    const/high16 v3, 0x40800000    # 4.0f

    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->dp(F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v1, v5, v14}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 298
    const/16 v5, 0x9

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->topLp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v10, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 301
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v5, v0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->act:Landroid/app/Activity;

    invoke-direct {v1, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 302
    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 303
    const/16 v5, 0x10

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 304
    invoke-direct {v0, v2}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->topLp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v10, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 306
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v5, v0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->act:Landroid/app/Activity;

    invoke-direct {v2, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->progressOuter:Landroid/widget/LinearLayout;

    .line 307
    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->progressOuter:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 308
    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->progressOuter:Landroid/widget/LinearLayout;

    iget v5, v0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->cStroke:I

    const/4 v15, 0x4

    invoke-direct {v0, v5, v15}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->round(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 309
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v4}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->dp(F)I

    move-result v4

    invoke-direct {v2, v9, v4, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 310
    iget-object v4, v0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->progressOuter:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 312
    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->bars:[Landroid/view/View;

    new-instance v4, Landroid/view/View;

    iget-object v5, v0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->act:Landroid/app/Activity;

    invoke-direct {v4, v5}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    aput-object v4, v2, v9

    .line 313
    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->bars:[Landroid/view/View;

    aget-object v2, v2, v9

    iget v4, v0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->cAccent:I

    invoke-direct {v0, v4, v15}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->round(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 314
    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->bars:[Landroid/view/View;

    new-instance v4, Landroid/view/View;

    iget-object v5, v0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->act:Landroid/app/Activity;

    invoke-direct {v4, v5}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    aput-object v4, v2, v7

    .line 315
    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->progressOuter:Landroid/widget/LinearLayout;

    iget-object v4, v0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->bars:[Landroid/view/View;

    aget-object v4, v4, v9

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v17, 0x4

    const/4 v15, 0x0

    invoke-direct {v5, v9, v8, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 316
    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->progressOuter:Landroid/widget/LinearLayout;

    iget-object v4, v0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->bars:[Landroid/view/View;

    aget-object v4, v4, v7

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v9, v8, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 318
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, v0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->act:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->progressText:Landroid/widget/TextView;

    .line 319
    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->progressText:Landroid/widget/TextView;

    iget v3, v0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->cDim:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 320
    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->progressText:Landroid/widget/TextView;

    const/high16 v3, 0x41400000    # 12.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 321
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 322
    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->dp(F)I

    move-result v4

    invoke-virtual {v2, v4, v9, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 323
    iget-object v4, v0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->progressText:Landroid/widget/TextView;

    invoke-virtual {v1, v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 326
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 327
    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 328
    iget v2, v0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->cCard:I

    const/16 v4, 0x16

    iget v5, v0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->cStroke:I

    invoke-direct {v0, v2, v4, v5}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->round(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 329
    const/16 v2, 0x12

    invoke-direct {v0, v2}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->topLp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v10, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 331
    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->rows:[Lcom/termux/app/ux/UxPermissionGuide$Row;

    const-string v4, "\u8bfb\u53d6\u76f8\u518c\u3001\u6587\u6863\u4e0e Download \u91cc\u7684\u6587\u4ef6"

    const/4 v5, 0x1

    move-object/from16 v18, v2

    const/4 v2, 0x0

    const/high16 v19, 0x41400000    # 12.0f

    const-string v3, "\u6587\u4ef6\u4e0e\u5b58\u50a8"

    const/high16 v14, 0x41400000    # 12.0f

    invoke-direct/range {v0 .. v5}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->addRow(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;Z)Lcom/termux/app/ux/UxPermissionGuide$Row;

    move-result-object v2

    aput-object v2, v18, v9

    .line 333
    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->rows:[Lcom/termux/app/ux/UxPermissionGuide$Row;

    const-string v4, "\u524d\u53f0\u670d\u52a1\u4e0e\u7ec8\u7aef\u4f1a\u8bdd\u7684\u5e38\u9a7b\u901a\u77e5"

    move-object v3, v2

    const/4 v2, 0x1

    move-object/from16 v18, v3

    const-string v3, "\u901a\u77e5"

    invoke-direct/range {v0 .. v5}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->addRow(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;Z)Lcom/termux/app/ux/UxPermissionGuide$Row;

    move-result-object v2

    aput-object v2, v18, v7

    .line 335
    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->rows:[Lcom/termux/app/ux/UxPermissionGuide$Row;

    const-string v4, "\u5173\u6389\u7535\u6c60\u4f18\u5316\uff0c\u670d\u52a1\u4e0d\u88ab\u7cfb\u7edf\u4f11\u7720\u6253\u65ad"

    move-object v3, v2

    const/4 v2, 0x2

    move-object/from16 v18, v3

    const-string v3, "\u540e\u53f0\u8fd0\u884c"

    invoke-direct/range {v0 .. v5}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->addRow(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;Z)Lcom/termux/app/ux/UxPermissionGuide$Row;

    move-result-object v2

    const/4 v3, 0x2

    aput-object v2, v18, v3

    .line 337
    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->rows:[Lcom/termux/app/ux/UxPermissionGuide$Row;

    const-string v4, "\u5728\u5176\u4ed6\u5e94\u7528\u4e0a\u5c42\u663e\u793a\u6d6e\u5c42\u4e0e\u8fdc\u7a0b\u753b\u9762"

    const/4 v5, 0x0

    move-object v3, v2

    const/4 v2, 0x3

    move-object/from16 v18, v3

    const-string v3, "\u60ac\u6d6e\u7a97"

    invoke-direct/range {v0 .. v5}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->addRow(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;Z)Lcom/termux/app/ux/UxPermissionGuide$Row;

    move-result-object v2

    const/4 v3, 0x3

    aput-object v2, v18, v3

    .line 339
    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->rows:[Lcom/termux/app/ux/UxPermissionGuide$Row;

    const-string v4, "\u5f00\u542f\u65e0\u969c\u788d\u670d\u52a1\uff0c\u7528\u4e8e\u6a21\u62df\u70b9\u51fb\u4e0e\u60ac\u6d6e\u63a7\u5236"

    move-object v3, v2

    const/4 v2, 0x4

    move-object/from16 v18, v3

    const-string v3, "\u81ea\u52a8\u70b9\u51fb"

    invoke-direct/range {v0 .. v5}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->addRow(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;Z)Lcom/termux/app/ux/UxPermissionGuide$Row;

    move-result-object v1

    aput-object v1, v18, v17

    .line 342
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, v0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 343
    const-string v2, "\u6388\u6743\u540e\u56de\u5230\u8fd9\u91cc\u4f1a\u81ea\u52a8\u6253\u52fe"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 344
    const/high16 v2, 0x41380000    # 11.5f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 345
    invoke-virtual {v1, v11}, Landroid/widget/TextView;->setGravity(I)V

    .line 346
    iget v3, v0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->cDim:I

    const/16 v4, 0xcc

    invoke-static {v3, v4}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->withAlpha(II)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 347
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v8, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 348
    const/high16 v4, 0x41600000    # 14.0f

    invoke-direct {v0, v4}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->dp(F)I

    move-result v5

    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 349
    invoke-virtual {v10, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 351
    new-instance v1, Landroid/view/View;

    iget-object v3, v0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->act:Landroid/app/Activity;

    invoke-direct {v1, v3}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const v5, 0x3f866666    # 1.05f

    invoke-direct {v3, v8, v9, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v10, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 354
    new-instance v1, Landroid/view/View;

    iget-object v3, v0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->act:Landroid/app/Activity;

    invoke-direct {v1, v3}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 355
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    sget-object v5, Landroid/graphics/drawable/GradientDrawable$Orientation;->BOTTOM_TOP:Landroid/graphics/drawable/GradientDrawable$Orientation;

    iget v10, v0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->cBg:I

    iget v4, v0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->cBg:I

    .line 357
    invoke-static {v4, v9}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->withAlpha(II)I

    move-result v4

    filled-new-array {v10, v4}, [I

    move-result-object v4

    invoke-direct {v3, v5, v4}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 358
    invoke-virtual {v1, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 359
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x41900000    # 18.0f

    invoke-direct {v0, v4}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->dp(F)I

    move-result v4

    invoke-direct {v3, v8, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 361
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v3, v0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->act:Landroid/app/Activity;

    invoke-direct {v1, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 362
    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 363
    iget v3, v0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->cBg:I

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 364
    const/high16 v3, 0x41b00000    # 22.0f

    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->dp(F)I

    move-result v4

    const/high16 v5, 0x41200000    # 10.0f

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->dp(F)I

    move-result v10

    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->dp(F)I

    move-result v3

    invoke-direct {v0}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->navBar()I

    move-result v16

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->dp(F)I

    move-result v18

    add-int v5, v16, v18

    invoke-virtual {v1, v4, v10, v3, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 365
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v8, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 368
    new-instance v3, Landroid/widget/TextView;

    iget-object v4, v0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->act:Landroid/app/Activity;

    invoke-direct {v3, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 369
    const-string v4, "\u5f00\u59cb\u4f7f\u7528"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 370
    const/high16 v4, 0x41780000    # 15.5f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 371
    invoke-virtual {v3, v11}, Landroid/widget/TextView;->setGravity(I)V

    .line 372
    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 373
    invoke-static {v12, v7}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 374
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    sget-object v5, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    iget v6, v0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->cAccent:I

    iget v7, v0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->cAccent:I

    .line 376
    const v10, 0x3e6147ae    # 0.22f

    invoke-static {v7, v8, v10}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->blend(IIF)I

    move-result v7

    filled-new-array {v6, v7}, [I

    move-result-object v6

    invoke-direct {v4, v5, v6}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 377
    const/high16 v5, 0x41800000    # 16.0f

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->dp(F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 378
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 379
    new-instance v4, Lcom/termux/app/ux/UxPermissionGuide$Guide$2;

    invoke-direct {v4, v0}, Lcom/termux/app/ux/UxPermissionGuide$Guide$2;-><init>(Lcom/termux/app/ux/UxPermissionGuide$Guide;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 384
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42500000    # 52.0f

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->dp(F)I

    move-result v5

    invoke-direct {v4, v8, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 386
    new-instance v3, Landroid/widget/TextView;

    iget-object v4, v0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->act:Landroid/app/Activity;

    invoke-direct {v3, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 387
    const-string v4, "\u7a0d\u540e\u518d\u8bf4"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 388
    const/high16 v4, 0x41500000    # 13.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 389
    invoke-virtual {v3, v11}, Landroid/widget/TextView;->setGravity(I)V

    .line 390
    iget v4, v0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->cDim:I

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 391
    invoke-direct {v0, v14}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->dp(F)I

    move-result v4

    const/high16 v5, 0x41200000    # 10.0f

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->dp(F)I

    move-result v5

    invoke-virtual {v3, v9, v4, v9, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 392
    new-instance v4, Lcom/termux/app/ux/UxPermissionGuide$Guide$3;

    invoke-direct {v4, v0}, Lcom/termux/app/ux/UxPermissionGuide$Guide$3;-><init>(Lcom/termux/app/ux/UxPermissionGuide$Guide;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 397
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v8, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 399
    new-instance v3, Landroid/widget/TextView;

    iget-object v4, v0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->act:Landroid/app/Activity;

    invoke-direct {v3, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 400
    const-string v4, "\u8fd9\u4e9b\u6743\u9650\u53ea\u7528\u4e8e\u672c\u673a\u529f\u80fd\uff0c\u4e0d\u4f1a\u4e0a\u4f20\u4efb\u4f55\u6570\u636e"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 401
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 402
    invoke-virtual {v3, v11}, Landroid/widget/TextView;->setGravity(I)V

    .line 403
    iget v2, v0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->cDim:I

    const/16 v4, 0xb0

    invoke-static {v2, v4}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->withAlpha(II)I

    move-result v2

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 404
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v8, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 406
    invoke-virtual {v0, v15}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->setAlpha(F)V

    .line 407
    const/high16 v1, 0x41600000    # 14.0f

    invoke-direct {v0, v1}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->setTranslationY(F)V

    .line 408
    invoke-virtual {v0}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1, v15}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const-wide/16 v2, 0x118

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 409
    return-void
.end method

.method private doneCount()I
    .locals 3

    .line 555
    nop

    .line 556
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->rows:[Lcom/termux/app/ux/UxPermissionGuide$Row;

    array-length v2, v2

    if-ge v0, v2, :cond_1

    .line 557
    iget-object v2, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->rows:[Lcom/termux/app/ux/UxPermissionGuide$Row;

    aget-object v2, v2, v0

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->rows:[Lcom/termux/app/ux/UxPermissionGuide$Row;

    aget-object v2, v2, v0

    iget v2, v2, Lcom/termux/app/ux/UxPermissionGuide$Row;->type:I

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->isOk(I)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 558
    add-int/lit8 v1, v1, 0x1

    .line 556
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 561
    :cond_1
    return v1
.end method

.method private dp(F)I
    .locals 1

    .line 229
    invoke-virtual {p0}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float p1, p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private finishGuide()V
    .locals 4

    .line 741
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->finished:Z

    .line 743
    :try_start_0
    iget-object v1, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->act:Landroid/app/Activity;

    const-string v2, "ux_guide"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "done"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 745
    goto :goto_0

    .line 744
    :catchall_0
    move-exception v0

    .line 746
    :goto_0
    iget-object v0, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->ticker:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 747
    invoke-virtual {p0}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xb4

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lcom/termux/app/ux/UxPermissionGuide$Guide$6;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxPermissionGuide$Guide$6;-><init>(Lcom/termux/app/ux/UxPermissionGuide$Guide;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 754
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 755
    return-void
.end method

.method private isOk(I)Z
    .locals 0

    .line 540
    packed-switch p1, :pswitch_data_0

    .line 550
    iget-object p1, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->act:Landroid/app/Activity;

    invoke-static {p1}, Lcom/termux/app/ux/UxPermissionGuide;->access$1400(Landroid/content/Context;)Z

    move-result p1

    return p1

    .line 548
    :pswitch_0
    iget-object p1, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->act:Landroid/app/Activity;

    invoke-static {p1}, Lcom/termux/app/ux/UxPermissionGuide;->access$1300(Landroid/content/Context;)Z

    move-result p1

    return p1

    .line 546
    :pswitch_1
    iget-object p1, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->act:Landroid/app/Activity;

    invoke-static {p1}, Lcom/termux/app/ux/UxPermissionGuide;->access$1200(Landroid/content/Context;)Z

    move-result p1

    return p1

    .line 544
    :pswitch_2
    iget-object p1, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->act:Landroid/app/Activity;

    invoke-static {p1}, Lcom/termux/app/ux/UxPermissionGuide;->access$1100(Landroid/content/Context;)Z

    move-result p1

    return p1

    .line 542
    :pswitch_3
    iget-object p1, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->act:Landroid/app/Activity;

    invoke-static {p1}, Lcom/termux/app/ux/UxPermissionGuide;->access$1000(Landroid/content/Context;)Z

    move-result p1

    return p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private navBar()I
    .locals 4

    .line 238
    invoke-virtual {p0}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "dimen"

    const-string v2, "android"

    const-string v3, "navigation_bar_height"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 239
    if-lez v0, :cond_0

    invoke-virtual {p0}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    goto :goto_0

    :cond_0
    const/high16 v0, 0x42400000    # 48.0f

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->dp(F)I

    move-result v0

    :goto_0
    return v0
.end method

.method private onDone()V
    .locals 4

    .line 718
    invoke-direct {p0}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->doneCount()I

    move-result v0

    .line 719
    iget-object v1, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->rows:[Lcom/termux/app/ux/UxPermissionGuide$Row;

    array-length v1, v1

    if-lt v0, v1, :cond_0

    .line 720
    invoke-direct {p0}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->finishGuide()V

    .line 721
    return-void

    .line 723
    :cond_0
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u8fd8\u6709 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->rows:[Lcom/termux/app/ux/UxPermissionGuide$Row;

    array-length v3, v3

    sub-int/2addr v3, v0

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u9879\u672a\u5f00\u542f"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 724
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 725
    const-string v1, "\u8df3\u8fc7\u7684\u8bdd\uff0c\u6587\u4ef6\u670d\u52a1\u53ef\u80fd\u8bfb\u4e0d\u5230\u624b\u673a\u91cc\u7684\u6587\u4ef6\uff0c\u540e\u53f0\u4efb\u52a1\u53ef\u80fd\u88ab\u7cfb\u7edf\u6e05\u7406\uff0c\u81ea\u52a8\u70b9\u51fb\u5668\u4e5f\u65e0\u6cd5\u4f7f\u7528\u3002"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/termux/app/ux/UxPermissionGuide$Guide$5;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxPermissionGuide$Guide$5;-><init>(Lcom/termux/app/ux/UxPermissionGuide$Guide;)V

    .line 727
    const-string v2, "\u4ecd\u7136\u5f00\u59cb"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 732
    const-string v1, "\u7ee7\u7eed\u8bbe\u7f6e"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 733
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 734
    return-void
.end method

.method private onSkip()V
    .locals 0

    .line 737
    invoke-direct {p0}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->finishGuide()V

    .line 738
    return-void
.end method

.method private open(I)V
    .locals 0

    .line 628
    packed-switch p1, :pswitch_data_0

    .line 642
    :try_start_0
    iget-object p1, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->act:Landroid/app/Activity;

    goto :goto_0

    .line 639
    :pswitch_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->openOverlay()V

    .line 640
    goto :goto_1

    .line 636
    :pswitch_1
    invoke-direct {p0}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->openBattery()V

    .line 637
    goto :goto_1

    .line 633
    :pswitch_2
    invoke-direct {p0}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->openNotif()V

    .line 634
    goto :goto_1

    .line 630
    :pswitch_3
    invoke-direct {p0}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->openStorage()V

    .line 631
    goto :goto_1

    .line 645
    :catchall_0
    move-exception p1

    goto :goto_2

    .line 642
    :goto_0
    invoke-static {p1}, Lcom/termux/app/ux/UxClickService;->openSettings(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 647
    :goto_1
    goto :goto_3

    .line 646
    :goto_2
    const-string p1, "\u6253\u4e0d\u5f00\u7cfb\u7edf\u8bbe\u7f6e\uff0c\u8bf7\u624b\u52a8\u5230\u8bbe\u7f6e\u91cc\u5f00\u542f"

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->toast(Ljava/lang/String;)V

    .line 648
    :goto_3
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private openBattery()V
    .locals 3

    .line 692
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-ge v0, v1, :cond_0

    .line 693
    return-void

    .line 695
    :cond_0
    new-instance v0, Landroid/content/Intent;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "package:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->act:Landroid/app/Activity;

    .line 696
    invoke-virtual {v2}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const-string v2, "android.settings.REQUEST_IGNORE_BATTERY_OPTIMIZATIONS"

    invoke-direct {v0, v2, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 698
    :try_start_0
    iget-object v1, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->act:Landroid/app/Activity;

    invoke-virtual {v1, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 701
    goto :goto_0

    .line 699
    :catchall_0
    move-exception v0

    .line 700
    iget-object v0, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->act:Landroid/app/Activity;

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.IGNORE_BATTERY_OPTIMIZATION_SETTINGS"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 702
    :goto_0
    return-void
.end method

.method private openNotif()V
    .locals 4

    .line 674
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->act:Landroid/app/Activity;

    .line 675
    const-string v1, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {v0, v1}, Landroid/app/Activity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_0

    .line 677
    iget-object v0, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->act:Landroid/app/Activity;

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    const v2, 0x9a01

    invoke-virtual {v0, v1, v2}, Landroid/app/Activity;->requestPermissions([Ljava/lang/String;I)V

    .line 679
    return-void

    .line 681
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.APP_NOTIFICATION_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->act:Landroid/app/Activity;

    .line 682
    invoke-virtual {v1}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "android.provider.extra.APP_PACKAGE"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 683
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v1, v2, :cond_1

    .line 684
    iget-object v1, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->act:Landroid/app/Activity;

    invoke-virtual {v1, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 686
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->act:Landroid/app/Activity;

    new-instance v1, Landroid/content/Intent;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "package:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->act:Landroid/app/Activity;

    .line 687
    invoke-virtual {v3}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    const-string v3, "android.settings.APPLICATION_DETAILS_SETTINGS"

    invoke-direct {v1, v3, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 686
    invoke-virtual {v0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 689
    :goto_0
    return-void
.end method

.method private openOverlay()V
    .locals 6

    .line 705
    const-string v0, "package:"

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x17

    if-ge v1, v2, :cond_0

    .line 706
    return-void

    .line 709
    :cond_0
    :try_start_0
    iget-object v1, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->act:Landroid/app/Activity;

    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.settings.action.MANAGE_OVERLAY_PERMISSION"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->act:Landroid/app/Activity;

    .line 710
    invoke-virtual {v5}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 709
    invoke-virtual {v1, v2}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 714
    goto :goto_0

    .line 711
    :catchall_0
    move-exception v1

    .line 712
    iget-object v1, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->act:Landroid/app/Activity;

    new-instance v2, Landroid/content/Intent;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->act:Landroid/app/Activity;

    .line 713
    invoke-virtual {v3}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    const-string v3, "android.settings.APPLICATION_DETAILS_SETTINGS"

    invoke-direct {v2, v3, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 712
    invoke-virtual {v1, v2}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 715
    :goto_0
    return-void
.end method

.method private openStorage()V
    .locals 4

    .line 651
    iget-object v0, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    .line 652
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const-string v2, "package:"

    const/16 v3, 0x1e

    if-lt v1, v3, :cond_0

    if-lt v0, v3, :cond_0

    .line 653
    new-instance v0, Landroid/content/Intent;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->act:Landroid/app/Activity;

    .line 654
    invoke-virtual {v2}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const-string v2, "android.settings.MANAGE_APP_ALL_FILES_ACCESS_PERMISSION"

    invoke-direct {v0, v2, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 656
    :try_start_0
    iget-object v1, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->act:Landroid/app/Activity;

    invoke-virtual {v1, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 657
    return-void

    .line 658
    :catchall_0
    move-exception v0

    .line 660
    iget-object v0, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->act:Landroid/app/Activity;

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.MANAGE_ALL_FILES_ACCESS_PERMISSION"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 661
    return-void

    .line 663
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_1

    .line 664
    iget-object v0, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->act:Landroid/app/Activity;

    const-string v1, "android.permission.WRITE_EXTERNAL_STORAGE"

    const-string v2, "android.permission.READ_EXTERNAL_STORAGE"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const v2, 0x9a02

    invoke-virtual {v0, v1, v2}, Landroid/app/Activity;->requestPermissions([Ljava/lang/String;I)V

    goto :goto_0

    .line 668
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->act:Landroid/app/Activity;

    new-instance v1, Landroid/content/Intent;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->act:Landroid/app/Activity;

    .line 669
    invoke-virtual {v3}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    const-string v3, "android.settings.APPLICATION_DETAILS_SETTINGS"

    invoke-direct {v1, v3, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 668
    invoke-virtual {v0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 671
    :goto_0
    return-void
.end method

.method private pressable()Landroid/graphics/drawable/StateListDrawable;
    .locals 4

    .line 528
    new-instance v0, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    .line 530
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 531
    iget v2, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->cAccent:I

    iget-boolean v3, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->dark:Z

    if-eqz v3, :cond_0

    const/16 v3, 0x14

    goto :goto_0

    :cond_0
    const/16 v3, 0xc

    :goto_0
    invoke-static {v2, v3}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->withAlpha(II)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 532
    const v2, 0x10100a7

    filled-new-array {v2}, [I

    move-result-object v2

    invoke-virtual {v0, v2, v1}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 533
    const/4 v1, 0x0

    new-array v1, v1, [I

    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 534
    return-object v0
.end method

.method private refresh()V
    .locals 7

    .line 565
    nop

    .line 566
    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    iget-object v3, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->rows:[Lcom/termux/app/ux/UxPermissionGuide$Row;

    array-length v3, v3

    if-ge v1, v3, :cond_2

    .line 567
    iget-object v3, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->rows:[Lcom/termux/app/ux/UxPermissionGuide$Row;

    aget-object v3, v3, v1

    .line 568
    if-nez v3, :cond_0

    .line 569
    goto :goto_1

    .line 571
    :cond_0
    iget v4, v3, Lcom/termux/app/ux/UxPermissionGuide$Row;->type:I

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->isOk(I)Z

    move-result v4

    .line 572
    if-eqz v4, :cond_1

    .line 573
    add-int/lit8 v2, v2, 0x1

    .line 575
    :cond_1
    iput-boolean v4, v3, Lcom/termux/app/ux/UxPermissionGuide$Row;->ok:Z

    .line 576
    iget-object v5, v3, Lcom/termux/app/ux/UxPermissionGuide$Row;->state:Landroid/widget/TextView;

    iget-boolean v3, v3, Lcom/termux/app/ux/UxPermissionGuide$Row;->essential:Z

    invoke-direct {p0, v5, v4, v3}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->applyState(Landroid/widget/TextView;ZZ)V

    .line 566
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 578
    :cond_2
    iget-object v1, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->progressText:Landroid/widget/TextView;

    if-eqz v1, :cond_3

    .line 579
    iget-object v1, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->progressText:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " / "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->rows:[Lcom/termux/app/ux/UxPermissionGuide$Row;

    array-length v4, v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 581
    :cond_3
    iget-object v1, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->progressOuter:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_6

    iget-object v1, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->bars:[Landroid/view/View;

    aget-object v1, v1, v0

    if-eqz v1, :cond_6

    .line 582
    iget-object v1, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->bars:[Landroid/view/View;

    aget-object v1, v1, v0

    .line 583
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout$LayoutParams;

    .line 584
    iget-object v3, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->bars:[Landroid/view/View;

    const/4 v4, 0x1

    aget-object v3, v3, v4

    .line 585
    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout$LayoutParams;

    .line 586
    nop

    .line 587
    iget-object v5, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->rows:[Lcom/termux/app/ux/UxPermissionGuide$Row;

    array-length v5, v5

    sub-int/2addr v5, v2

    .line 588
    if-nez v2, :cond_4

    .line 589
    nop

    .line 590
    nop

    .line 591
    iget-object v2, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->bars:[Landroid/view/View;

    aget-object v2, v2, v0

    const/4 v5, 0x4

    invoke-virtual {v2, v5}, Landroid/view/View;->setVisibility(I)V

    const/4 v2, 0x1

    const/4 v5, 0x0

    goto :goto_2

    .line 593
    :cond_4
    iget-object v6, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->bars:[Landroid/view/View;

    aget-object v6, v6, v0

    invoke-virtual {v6, v0}, Landroid/view/View;->setVisibility(I)V

    .line 595
    :goto_2
    if-nez v5, :cond_5

    .line 596
    const/4 v5, 0x0

    .line 598
    :cond_5
    int-to-float v2, v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 599
    invoke-static {v0, v5}, Ljava/lang/Math;->max(II)I

    move-result v2

    int-to-float v2, v2

    iput v2, v3, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 600
    iget-object v2, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->bars:[Landroid/view/View;

    aget-object v0, v2, v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 601
    iget-object v0, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->bars:[Landroid/view/View;

    aget-object v0, v0, v4

    invoke-virtual {v0, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 603
    :cond_6
    return-void
.end method

.method private round(II)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 504
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 505
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 506
    int-to-float p1, p2

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->dp(F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 507
    return-object v0
.end method

.method private round(III)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 511
    invoke-direct {p0, p1, p2}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->round(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    .line 512
    const p2, 0x3f4ccccd    # 0.8f

    invoke-direct {p0, p2}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->dp(F)I

    move-result p2

    const/4 v0, 0x1

    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    invoke-virtual {p1, p2, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 513
    return-object p1
.end method

.method private statusBar()I
    .locals 4

    .line 233
    invoke-virtual {p0}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "dimen"

    const-string v2, "android"

    const-string v3, "status_bar_height"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 234
    if-lez v0, :cond_0

    invoke-virtual {p0}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    goto :goto_0

    :cond_0
    const/high16 v0, 0x41c00000    # 24.0f

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->dp(F)I

    move-result v0

    :goto_0
    return v0
.end method

.method private themeColor(Ljava/lang/String;I)I
    .locals 3

    .line 213
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "attr"

    iget-object v2, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->act:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 214
    if-nez p1, :cond_0

    .line 215
    return p2

    .line 217
    :cond_0
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 218
    iget-object v1, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->act:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, p1, v0, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result p1

    if-eqz p1, :cond_1

    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1c

    if-lt p1, v1, :cond_1

    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1f

    if-gt p1, v1, :cond_1

    .line 221
    iget p1, v0, Landroid/util/TypedValue;->data:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    .line 224
    :cond_1
    goto :goto_0

    .line 223
    :catchall_0
    move-exception p1

    .line 225
    :goto_0
    return p2
.end method

.method private titleOf(I)Ljava/lang/String;
    .locals 0

    .line 487
    packed-switch p1, :pswitch_data_0

    .line 497
    const-string p1, "\u81ea\u52a8\u70b9\u51fb"

    return-object p1

    .line 495
    :pswitch_0
    const-string p1, "\u60ac\u6d6e\u7a97"

    return-object p1

    .line 493
    :pswitch_1
    const-string p1, "\u540e\u53f0\u8fd0\u884c"

    return-object p1

    .line 491
    :pswitch_2
    const-string p1, "\u901a\u77e5"

    return-object p1

    .line 489
    :pswitch_3
    const-string p1, "\u6587\u4ef6\u4e0e\u5b58\u50a8"

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private toast(Ljava/lang/String;)V
    .locals 2

    .line 758
    iget-object v0, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->act:Landroid/app/Activity;

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 759
    return-void
.end method

.method private topLp(I)Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    .line 412
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 413
    int-to-float p1, p1

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->dp(F)I

    move-result p1

    iput p1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 414
    return-object v0
.end method

.method private static withAlpha(II)I
    .locals 1

    .line 517
    const v0, 0xffffff

    and-int/2addr p0, v0

    and-int/lit16 p1, p1, 0xff

    shl-int/lit8 p1, p1, 0x18

    or-int/2addr p0, p1

    return p0
.end method


# virtual methods
.method protected onAttachedToWindow()V
    .locals 4

    .line 763
    invoke-super {p0}, Landroid/widget/FrameLayout;->onAttachedToWindow()V

    .line 764
    invoke-direct {p0}, Lcom/termux/app/ux/UxPermissionGuide$Guide;->refresh()V

    .line 765
    iget-object v0, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->ticker:Ljava/lang/Runnable;

    const-wide/16 v2, 0x190

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 766
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .line 770
    iget-object v0, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/termux/app/ux/UxPermissionGuide$Guide;->ticker:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 771
    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V

    .line 772
    return-void
.end method
