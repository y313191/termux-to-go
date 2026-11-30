.class public final Lcom/termux/app/ux/HomeDashboardView;
.super Landroid/widget/LinearLayout;
.source "HomeDashboardView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/termux/app/ux/HomeDashboardView$Ring;
    }
.end annotation


# static fields
.field private static final REFRESH_MS:J = 0x3e8L


# instance fields
.field private cardBg:I

.field private cpuLabel:Landroid/widget/TextView;

.field private cpuRing:Lcom/termux/app/ux/HomeDashboardView$Ring;

.field private final handler:Landroid/os/Handler;

.field private logBudget:I

.field private memLabel:Landroid/widget/TextView;

.field private memRing:Lcom/termux/app/ux/HomeDashboardView$Ring;

.field private prevIdle:J

.field private prevTisSum:[D

.field private prevTisWeighted:[D

.field private prevTotal:J

.field private running:Z

.field private smoothedCpu:F

.field private storageLabel:Landroid/widget/TextView;

.field private storageRing:Lcom/termux/app/ux/HomeDashboardView$Ring;

.field private stroke:I

.field private textDim:I

.field private textMain:I

.field private final tick:Ljava/lang/Runnable;

.field private tickCount:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 147
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 37
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/termux/app/ux/HomeDashboardView;->handler:Landroid/os/Handler;

    .line 38
    new-instance p1, Lcom/termux/app/ux/HomeDashboardView$1;

    invoke-direct {p1, p0}, Lcom/termux/app/ux/HomeDashboardView$1;-><init>(Lcom/termux/app/ux/HomeDashboardView;)V

    iput-object p1, p0, Lcom/termux/app/ux/HomeDashboardView;->tick:Ljava/lang/Runnable;

    .line 56
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/termux/app/ux/HomeDashboardView;->prevTotal:J

    .line 57
    iput-wide v0, p0, Lcom/termux/app/ux/HomeDashboardView;->prevIdle:J

    .line 58
    const/high16 p1, -0x40800000    # -1.0f

    iput p1, p0, Lcom/termux/app/ux/HomeDashboardView;->smoothedCpu:F

    .line 62
    const/16 p1, 0x3c

    iput p1, p0, Lcom/termux/app/ux/HomeDashboardView;->logBudget:I

    .line 148
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/termux/app/ux/HomeDashboardView;->setOrientation(I)V

    .line 149
    invoke-direct {p0}, Lcom/termux/app/ux/HomeDashboardView;->resolveTheme()V

    .line 150
    invoke-direct {p0}, Lcom/termux/app/ux/HomeDashboardView;->buildUi()V

    .line 151
    return-void
.end method

.method static synthetic access$000(Lcom/termux/app/ux/HomeDashboardView;)Z
    .locals 0

    .line 33
    iget-boolean p0, p0, Lcom/termux/app/ux/HomeDashboardView;->running:Z

    return p0
.end method

.method static synthetic access$100(Lcom/termux/app/ux/HomeDashboardView;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Lcom/termux/app/ux/HomeDashboardView;->sample()V

    return-void
.end method

.method static synthetic access$200(Lcom/termux/app/ux/HomeDashboardView;Ljava/lang/String;)V
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Lcom/termux/app/ux/HomeDashboardView;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$300(Lcom/termux/app/ux/HomeDashboardView;)Landroid/os/Handler;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/termux/app/ux/HomeDashboardView;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method private buildUi()V
    .locals 5

    .line 193
    invoke-virtual {p0}, Lcom/termux/app/ux/HomeDashboardView;->removeAllViews()V

    .line 194
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 195
    iget v1, p0, Lcom/termux/app/ux/HomeDashboardView;->cardBg:I

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 196
    const/16 v1, 0x10

    invoke-direct {p0, v1}, Lcom/termux/app/ux/HomeDashboardView;->dp(I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 197
    const/4 v2, 0x1

    invoke-direct {p0, v2}, Lcom/termux/app/ux/HomeDashboardView;->dp(I)I

    move-result v2

    iget v3, p0, Lcom/termux/app/ux/HomeDashboardView;->stroke:I

    invoke-virtual {v0, v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 198
    invoke-virtual {p0, v0}, Lcom/termux/app/ux/HomeDashboardView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 199
    const/16 v0, 0x8

    invoke-direct {p0, v0}, Lcom/termux/app/ux/HomeDashboardView;->dp(I)I

    move-result v2

    invoke-direct {p0, v1}, Lcom/termux/app/ux/HomeDashboardView;->dp(I)I

    move-result v3

    invoke-direct {p0, v0}, Lcom/termux/app/ux/HomeDashboardView;->dp(I)I

    move-result v0

    const/16 v4, 0xe

    invoke-direct {p0, v4}, Lcom/termux/app/ux/HomeDashboardView;->dp(I)I

    move-result v4

    invoke-virtual {p0, v2, v3, v0, v4}, Lcom/termux/app/ux/HomeDashboardView;->setPadding(IIII)V

    .line 201
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/termux/app/ux/HomeDashboardView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 202
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 203
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 205
    iget v1, p0, Lcom/termux/app/ux/HomeDashboardView;->textDim:I

    const v2, 0xffffff

    and-int/2addr v1, v2

    const/high16 v2, 0x33000000

    or-int/2addr v1, v2

    .line 207
    new-instance v2, Lcom/termux/app/ux/HomeDashboardView$Ring;

    invoke-virtual {p0}, Lcom/termux/app/ux/HomeDashboardView;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/termux/app/ux/HomeDashboardView$Ring;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/termux/app/ux/HomeDashboardView;->storageRing:Lcom/termux/app/ux/HomeDashboardView$Ring;

    .line 208
    iget-object v2, p0, Lcom/termux/app/ux/HomeDashboardView;->storageRing:Lcom/termux/app/ux/HomeDashboardView$Ring;

    const v3, -0xc28101

    iget v4, p0, Lcom/termux/app/ux/HomeDashboardView;->textMain:I

    invoke-virtual {v2, v3, v1, v4}, Lcom/termux/app/ux/HomeDashboardView$Ring;->setColors(III)V

    .line 209
    new-instance v2, Lcom/termux/app/ux/HomeDashboardView$Ring;

    invoke-virtual {p0}, Lcom/termux/app/ux/HomeDashboardView;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/termux/app/ux/HomeDashboardView$Ring;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/termux/app/ux/HomeDashboardView;->memRing:Lcom/termux/app/ux/HomeDashboardView$Ring;

    .line 210
    iget-object v2, p0, Lcom/termux/app/ux/HomeDashboardView;->memRing:Lcom/termux/app/ux/HomeDashboardView$Ring;

    const/16 v3, -0x60bd

    iget v4, p0, Lcom/termux/app/ux/HomeDashboardView;->textMain:I

    invoke-virtual {v2, v3, v1, v4}, Lcom/termux/app/ux/HomeDashboardView$Ring;->setColors(III)V

    .line 211
    new-instance v2, Lcom/termux/app/ux/HomeDashboardView$Ring;

    invoke-virtual {p0}, Lcom/termux/app/ux/HomeDashboardView;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/termux/app/ux/HomeDashboardView$Ring;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/termux/app/ux/HomeDashboardView;->cpuRing:Lcom/termux/app/ux/HomeDashboardView$Ring;

    .line 212
    iget-object v2, p0, Lcom/termux/app/ux/HomeDashboardView;->cpuRing:Lcom/termux/app/ux/HomeDashboardView$Ring;

    const v3, -0xd9395a

    iget v4, p0, Lcom/termux/app/ux/HomeDashboardView;->textMain:I

    invoke-virtual {v2, v3, v1, v4}, Lcom/termux/app/ux/HomeDashboardView$Ring;->setColors(III)V

    .line 214
    iget-object v1, p0, Lcom/termux/app/ux/HomeDashboardView;->storageRing:Lcom/termux/app/ux/HomeDashboardView$Ring;

    const-string v2, "\u5b58\u50a8 --"

    invoke-direct {p0, v0, v1, v2}, Lcom/termux/app/ux/HomeDashboardView;->column(Landroid/widget/LinearLayout;Lcom/termux/app/ux/HomeDashboardView$Ring;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lcom/termux/app/ux/HomeDashboardView;->storageLabel:Landroid/widget/TextView;

    .line 215
    iget-object v1, p0, Lcom/termux/app/ux/HomeDashboardView;->memRing:Lcom/termux/app/ux/HomeDashboardView$Ring;

    const-string v2, "\u5185\u5b58 --"

    invoke-direct {p0, v0, v1, v2}, Lcom/termux/app/ux/HomeDashboardView;->column(Landroid/widget/LinearLayout;Lcom/termux/app/ux/HomeDashboardView$Ring;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lcom/termux/app/ux/HomeDashboardView;->memLabel:Landroid/widget/TextView;

    .line 216
    iget-object v1, p0, Lcom/termux/app/ux/HomeDashboardView;->cpuRing:Lcom/termux/app/ux/HomeDashboardView$Ring;

    const-string v2, "CPU --"

    invoke-direct {p0, v0, v1, v2}, Lcom/termux/app/ux/HomeDashboardView;->column(Landroid/widget/LinearLayout;Lcom/termux/app/ux/HomeDashboardView$Ring;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lcom/termux/app/ux/HomeDashboardView;->cpuLabel:Landroid/widget/TextView;

    .line 218
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v1}, Lcom/termux/app/ux/HomeDashboardView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 219
    return-void
.end method

.method private column(Landroid/widget/LinearLayout;Lcom/termux/app/ux/HomeDashboardView$Ring;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 5

    .line 222
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/termux/app/ux/HomeDashboardView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 223
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 224
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 225
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v3, 0x54

    invoke-direct {p0, v3}, Lcom/termux/app/ux/HomeDashboardView;->dp(I)I

    move-result v4

    invoke-direct {p0, v3}, Lcom/termux/app/ux/HomeDashboardView;->dp(I)I

    move-result v3

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p2, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 226
    new-instance p2, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/termux/app/ux/HomeDashboardView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {p2, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 227
    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 228
    const/high16 p3, 0x41400000    # 12.0f

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 229
    iget p3, p0, Lcom/termux/app/ux/HomeDashboardView;->textDim:I

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 230
    const/16 p3, 0x11

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setGravity(I)V

    .line 231
    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 232
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {p3, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 233
    const/16 v1, 0x8

    invoke-direct {p0, v1}, Lcom/termux/app/ux/HomeDashboardView;->dp(I)I

    move-result v1

    iput v1, p3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 234
    invoke-virtual {v0, p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 235
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {p3, v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p1, v0, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 236
    return-object p2
.end method

.method private dp(I)I
    .locals 1

    .line 189
    int-to-float p1, p1

    invoke-virtual {p0}, Lcom/termux/app/ux/HomeDashboardView;->getResources()Landroid/content/res/Resources;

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

.method private gb(J)Ljava/lang/String;
    .locals 6

    .line 529
    long-to-double p1, p1

    const-wide/high16 v0, 0x4090000000000000L    # 1024.0

    div-double/2addr p1, v0

    div-double/2addr p1, v0

    div-double/2addr p1, v0

    .line 530
    const-wide/high16 v0, 0x4059000000000000L    # 100.0

    const-string v2, "%.0f"

    const/4 v3, 0x0

    const/4 v4, 0x1

    cmpl-double v5, p1, v0

    if-ltz v5, :cond_0

    .line 531
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    new-array p2, v4, [Ljava/lang/Object;

    aput-object p1, p2, v3

    invoke-static {v0, v2, p2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 533
    :cond_0
    const-wide/high16 v0, 0x4024000000000000L    # 10.0

    cmpl-double v5, p1, v0

    if-ltz v5, :cond_1

    .line 534
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    new-array p2, v4, [Ljava/lang/Object;

    aput-object p1, p2, v3

    invoke-static {v0, v2, p2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 536
    :cond_1
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    new-array p2, v4, [Ljava/lang/Object;

    aput-object p1, p2, v3

    const-string p1, "%.1f"

    invoke-static {v0, p1, p2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public static install(Landroid/view/View;)V
    .locals 5

    .line 102
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 103
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "ux_home_dashboard"

    const-string v3, "id"

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v2, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 104
    if-nez v1, :cond_0

    .line 105
    return-void

    .line 107
    :cond_0
    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    .line 108
    instance-of v1, p0, Landroid/view/ViewGroup;

    if-nez v1, :cond_1

    .line 109
    return-void

    .line 111
    :cond_1
    check-cast p0, Landroid/view/ViewGroup;

    .line 112
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-lez v1, :cond_2

    .line 113
    return-void

    .line 115
    :cond_2
    new-instance v1, Lcom/termux/app/ux/HomeDashboardView;

    invoke-direct {v1, v0}, Lcom/termux/app/ux/HomeDashboardView;-><init>(Landroid/content/Context;)V

    .line 116
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v0, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 119
    const-string p0, "install ok, start loop"

    invoke-direct {v1, p0}, Lcom/termux/app/ux/HomeDashboardView;->log(Ljava/lang/String;)V

    .line 120
    invoke-direct {v1}, Lcom/termux/app/ux/HomeDashboardView;->start()V

    .line 121
    invoke-direct {v1}, Lcom/termux/app/ux/HomeDashboardView;->playEnter()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 123
    goto :goto_0

    .line 122
    :catchall_0
    move-exception p0

    .line 124
    :goto_0
    return-void
.end method

.method private log(Ljava/lang/String;)V
    .locals 7

    .line 67
    :try_start_0
    iget v0, p0, Lcom/termux/app/ux/HomeDashboardView;->logBudget:I

    if-gtz v0, :cond_0

    .line 68
    return-void

    .line 70
    :cond_0
    iget v0, p0, Lcom/termux/app/ux/HomeDashboardView;->logBudget:I

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    iput v0, p0, Lcom/termux/app/ux/HomeDashboardView;->logBudget:I

    .line 71
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lcom/termux/app/ux/HomeDashboardView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "dash.log"

    invoke-direct {v0, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 72
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/32 v4, 0x18000

    cmp-long v6, v2, v4

    if-lez v6, :cond_1

    .line 74
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 76
    :cond_1
    new-instance v2, Ljava/io/FileWriter;

    invoke-direct {v2, v0, v1}, Ljava/io/FileWriter;-><init>(Ljava/io/File;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 78
    :try_start_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v3, "HH:mm:ss"

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v1, v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v3, Ljava/util/Date;

    invoke-direct {v3}, Ljava/util/Date;-><init>()V

    .line 79
    invoke-virtual {v1, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\n"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 78
    invoke-virtual {v2, p1}, Ljava/io/FileWriter;->write(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 81
    :try_start_2
    invoke-virtual {v2}, Ljava/io/FileWriter;->close()V

    .line 82
    nop

    .line 84
    goto :goto_0

    .line 81
    :catchall_0
    move-exception p1

    invoke-virtual {v2}, Ljava/io/FileWriter;->close()V

    .line 82
    throw p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 83
    :catchall_1
    move-exception p1

    .line 85
    :goto_0
    return-void
.end method

.method private playEnter()V
    .locals 3

    .line 129
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0, v0}, Lcom/termux/app/ux/HomeDashboardView;->setAlpha(F)V

    .line 130
    const v1, 0x3f7851ec    # 0.97f

    invoke-virtual {p0, v1}, Lcom/termux/app/ux/HomeDashboardView;->setScaleX(F)V

    .line 131
    invoke-virtual {p0, v1}, Lcom/termux/app/ux/HomeDashboardView;->setScaleY(F)V

    .line 132
    const/16 v1, 0xa

    invoke-direct {p0, v1}, Lcom/termux/app/ux/HomeDashboardView;->dp(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p0, v1}, Lcom/termux/app/ux/HomeDashboardView;->setTranslationY(F)V

    .line 133
    invoke-virtual {p0}, Lcom/termux/app/ux/HomeDashboardView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    .line 134
    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    .line 135
    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    .line 136
    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    .line 137
    invoke-virtual {v1, v0}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 138
    const-wide/16 v1, 0x50

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 139
    const-wide/16 v1, 0x1a4

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    const v2, 0x3fb33333    # 1.4f

    invoke-direct {v1, v2}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    .line 140
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 141
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 143
    goto :goto_0

    .line 142
    :catchall_0
    move-exception v0

    .line 144
    :goto_0
    return-void
.end method

.method private readFreqUsage(Z)F
    .locals 16

    .line 469
    move-object/from16 v0, p0

    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Runtime;->availableProcessors()I

    move-result v1

    .line 470
    nop

    .line 471
    nop

    .line 472
    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_0
    if-ge v4, v1, :cond_5

    .line 473
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "/sys/devices/system/cpu/cpu"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "/cpufreq/"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 474
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "scaling_cur_freq"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v0, v8}, Lcom/termux/app/ux/HomeDashboardView;->readLong(Ljava/lang/String;)J

    move-result-wide v8

    .line 475
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "cpuinfo_max_freq"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v0, v10}, Lcom/termux/app/ux/HomeDashboardView;->readLong(Ljava/lang/String;)J

    move-result-wide v10

    .line 476
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v12, "cpuinfo_min_freq"

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v0, v7}, Lcom/termux/app/ux/HomeDashboardView;->readLong(Ljava/lang/String;)J

    move-result-wide v12

    .line 477
    const-wide/16 v14, 0x0

    cmp-long v7, v8, v14

    if-lez v7, :cond_4

    cmp-long v7, v10, v14

    if-lez v7, :cond_4

    cmp-long v7, v10, v12

    if-gtz v7, :cond_0

    .line 478
    goto :goto_2

    .line 480
    :cond_0
    cmp-long v7, v12, v14

    if-gez v7, :cond_1

    .line 481
    move-wide v12, v14

    .line 483
    :cond_1
    sub-long/2addr v8, v12

    long-to-float v7, v8

    const/high16 v8, 0x3f800000    # 1.0f

    mul-float v7, v7, v8

    sub-long/2addr v10, v12

    long-to-float v9, v10

    div-float/2addr v7, v9

    .line 484
    cmpg-float v9, v7, v2

    if-gez v9, :cond_2

    .line 485
    const/4 v7, 0x0

    .line 487
    :cond_2
    cmpl-float v9, v7, v8

    if-lez v9, :cond_3

    .line 488
    goto :goto_1

    .line 487
    :cond_3
    move v8, v7

    .line 490
    :goto_1
    add-float/2addr v6, v8

    .line 491
    add-int/lit8 v5, v5, 0x1

    .line 472
    :cond_4
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_0

    .line 493
    :cond_5
    if-nez v5, :cond_7

    .line 494
    if-eqz p1, :cond_6

    .line 495
    const-string v1, "cpu(freq) no readable core"

    invoke-direct {v0, v1}, Lcom/termux/app/ux/HomeDashboardView;->log(Ljava/lang/String;)V

    .line 497
    :cond_6
    const/high16 v1, -0x40800000    # -1.0f

    return v1

    .line 499
    :cond_7
    int-to-float v1, v5

    div-float/2addr v6, v1

    .line 500
    if-eqz p1, :cond_8

    .line 501
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "cpu(freq) cores="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " usage="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 502
    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Object;

    aput-object v4, v5, v3

    const-string v3, "%.3f"

    invoke-static {v2, v3, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 501
    invoke-direct {v0, v1}, Lcom/termux/app/ux/HomeDashboardView;->log(Ljava/lang/String;)V

    .line 504
    :cond_8
    return v6
.end method

.method private readLong(Ljava/lang/String;)J
    .locals 5

    .line 508
    nop

    .line 510
    const-wide/16 v0, -0x1

    const/4 v2, 0x0

    :try_start_0
    new-instance v3, Ljava/io/BufferedReader;

    new-instance v4, Ljava/io/FileReader;

    invoke-direct {v4, p1}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v3, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 511
    :try_start_1
    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 512
    if-nez p1, :cond_0

    .line 513
    nop

    .line 519
    nop

    .line 521
    :try_start_2
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 523
    goto :goto_0

    .line 522
    :catchall_0
    move-exception p1

    .line 513
    :goto_0
    return-wide v0

    .line 515
    :cond_0
    :try_start_3
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 519
    nop

    .line 521
    :try_start_4
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 523
    goto :goto_1

    .line 522
    :catchall_1
    move-exception p1

    .line 515
    :goto_1
    return-wide v0

    .line 516
    :catchall_2
    move-exception p1

    move-object v2, v3

    goto :goto_2

    :catchall_3
    move-exception p1

    .line 517
    :goto_2
    nop

    .line 519
    if-eqz v2, :cond_1

    .line 521
    :try_start_5
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    .line 523
    goto :goto_3

    .line 522
    :catchall_4
    move-exception p1

    .line 517
    :cond_1
    :goto_3
    return-wide v0
.end method

.method private readProcStatUsage(Z)Ljava/lang/Float;
    .locals 14

    .line 402
    nop

    .line 404
    const/4 v1, 0x0

    :try_start_0
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v0, Ljava/io/FileReader;

    const-string v3, "/proc/stat"

    invoke-direct {v0, v3}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v2, v0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_8

    .line 405
    :try_start_1
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    .line 406
    if-eqz v0, :cond_a

    const-string v3, "cpu"

    invoke-virtual {v0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_0

    move-object v3, v1

    move-object v7, v2

    goto/16 :goto_7

    .line 409
    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v3, "\\s+"

    invoke-virtual {v0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 410
    nop

    .line 411
    nop

    .line 412
    const/4 v4, 0x1

    const-wide/16 v5, 0x0

    move-wide v8, v5

    move-wide v10, v8

    const/4 v7, 0x1

    :goto_0
    array-length v0, v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_7

    if-ge v7, v0, :cond_3

    .line 414
    :try_start_2
    aget-object v0, v3, v7

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v12
    :try_end_2
    .catch Ljava/lang/NumberFormatException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 415
    add-long/2addr v8, v12

    .line 416
    const/4 v0, 0x4

    if-eq v7, v0, :cond_1

    const/4 v0, 0x5

    if-ne v7, v0, :cond_2

    .line 417
    :cond_1
    add-long/2addr v10, v12

    .line 420
    :cond_2
    goto :goto_1

    .line 449
    :catchall_0
    move-exception v0

    move-object v3, v1

    goto/16 :goto_9

    .line 419
    :catch_0
    move-exception v0

    .line 412
    :goto_1
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 422
    :cond_3
    cmp-long v0, v8, v5

    if-gtz v0, :cond_4

    .line 423
    nop

    .line 455
    nop

    .line 457
    :try_start_3
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 459
    goto :goto_2

    .line 458
    :catchall_1
    move-exception v0

    .line 423
    :goto_2
    return-object v1

    .line 425
    :cond_4
    :try_start_4
    iget-wide v12, p0, Lcom/termux/app/ux/HomeDashboardView;->prevTotal:J
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_7

    cmp-long v0, v12, v5

    if-gtz v0, :cond_5

    .line 426
    :try_start_5
    iput-wide v8, p0, Lcom/termux/app/ux/HomeDashboardView;->prevTotal:J

    .line 427
    iput-wide v10, p0, Lcom/termux/app/ux/HomeDashboardView;->prevIdle:J
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 428
    nop

    .line 455
    nop

    .line 457
    :try_start_6
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 459
    goto :goto_3

    .line 458
    :catchall_2
    move-exception v0

    .line 428
    :goto_3
    return-object v1

    .line 430
    :cond_5
    :try_start_7
    iget-wide v12, p0, Lcom/termux/app/ux/HomeDashboardView;->prevTotal:J
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_7

    sub-long v12, v8, v12

    .line 431
    move-object v3, v1

    move-object v7, v2

    :try_start_8
    iget-wide v1, p0, Lcom/termux/app/ux/HomeDashboardView;->prevIdle:J

    sub-long v1, v10, v1

    .line 432
    iput-wide v8, p0, Lcom/termux/app/ux/HomeDashboardView;->prevTotal:J

    .line 433
    iput-wide v10, p0, Lcom/termux/app/ux/HomeDashboardView;->prevIdle:J
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    .line 434
    cmp-long v0, v12, v5

    if-gtz v0, :cond_6

    .line 435
    nop

    .line 455
    nop

    .line 457
    :try_start_9
    invoke-virtual {v7}, Ljava/io/BufferedReader;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    .line 459
    goto :goto_4

    .line 458
    :catchall_3
    move-exception v0

    .line 435
    :goto_4
    return-object v3

    .line 437
    :cond_6
    long-to-float v0, v1

    const/high16 v5, 0x3f800000    # 1.0f

    mul-float v0, v0, v5

    long-to-float v6, v12

    div-float/2addr v0, v6

    sub-float v0, v5, v0

    .line 438
    const/4 v6, 0x0

    cmpg-float v8, v0, v6

    if-gez v8, :cond_7

    .line 439
    const/4 v0, 0x0

    .line 441
    :cond_7
    cmpl-float v6, v0, v5

    if-lez v6, :cond_8

    .line 442
    goto :goto_5

    .line 441
    :cond_8
    move v5, v0

    .line 444
    :goto_5
    if-eqz p1, :cond_9

    .line 445
    :try_start_a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "cpu(stat) dTotal="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, " dIdle="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " usage="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v2, "%.3f"

    .line 446
    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object v6, v4, v8

    invoke-static {v1, v2, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 445
    invoke-direct {p0, v0}, Lcom/termux/app/ux/HomeDashboardView;->log(Ljava/lang/String;)V

    .line 448
    :cond_9
    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    .line 455
    nop

    .line 457
    :try_start_b
    invoke-virtual {v7}, Ljava/io/BufferedReader;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    .line 459
    goto :goto_6

    .line 458
    :catchall_4
    move-exception v0

    .line 448
    :goto_6
    return-object v1

    .line 449
    :catchall_5
    move-exception v0

    move-object v2, v7

    goto :goto_9

    .line 406
    :cond_a
    move-object v3, v1

    move-object v7, v2

    .line 407
    :goto_7
    nop

    .line 455
    nop

    .line 457
    :try_start_c
    invoke-virtual {v7}, Ljava/io/BufferedReader;->close()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    .line 459
    goto :goto_8

    .line 458
    :catchall_6
    move-exception v0

    .line 407
    :goto_8
    return-object v3

    .line 449
    :catchall_7
    move-exception v0

    move-object v3, v1

    move-object v7, v2

    goto :goto_9

    :catchall_8
    move-exception v0

    move-object v3, v1

    move-object v2, v3

    .line 450
    :goto_9
    if-eqz p1, :cond_c

    .line 451
    :try_start_d
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "cpu(stat) unavailable: "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/termux/app/ux/HomeDashboardView;->log(Ljava/lang/String;)V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_9

    goto :goto_b

    .line 455
    :catchall_9
    move-exception v0

    move-object v1, v0

    if-eqz v2, :cond_b

    .line 457
    :try_start_e
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_a

    .line 459
    goto :goto_a

    .line 458
    :catchall_a
    move-exception v0

    .line 461
    :cond_b
    :goto_a
    throw v1

    .line 453
    :cond_c
    :goto_b
    nop

    .line 455
    if-eqz v2, :cond_d

    .line 457
    :try_start_f
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_b

    .line 459
    goto :goto_c

    .line 458
    :catchall_b
    move-exception v0

    .line 453
    :cond_d
    :goto_c
    return-object v3
.end method

.method private readTimeInStateUsage(Z)F
    .locals 26

    .line 319
    move-object/from16 v1, p0

    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Runtime;->availableProcessors()I

    move-result v2

    .line 320
    iget-object v0, v1, Lcom/termux/app/ux/HomeDashboardView;->prevTisSum:[D

    if-eqz v0, :cond_0

    iget-object v0, v1, Lcom/termux/app/ux/HomeDashboardView;->prevTisSum:[D

    array-length v0, v0

    if-ge v0, v2, :cond_1

    .line 321
    :cond_0
    new-array v0, v2, [D

    iput-object v0, v1, Lcom/termux/app/ux/HomeDashboardView;->prevTisSum:[D

    .line 322
    new-array v0, v2, [D

    iput-object v0, v1, Lcom/termux/app/ux/HomeDashboardView;->prevTisWeighted:[D

    .line 324
    :cond_1
    nop

    .line 325
    nop

    .line 326
    const/4 v3, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const-wide/16 v8, 0x0

    :goto_0
    if-ge v6, v2, :cond_d

    .line 327
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "/sys/devices/system/cpu/cpu"

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v10, "/cpufreq/"

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 328
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "cpuinfo_max_freq"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v1, v10}, Lcom/termux/app/ux/HomeDashboardView;->readLong(Ljava/lang/String;)J

    move-result-wide v10

    .line 329
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, "cpuinfo_min_freq"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-direct {v1, v12}, Lcom/termux/app/ux/HomeDashboardView;->readLong(Ljava/lang/String;)J

    move-result-wide v12

    .line 330
    const-wide/16 v14, 0x0

    cmp-long v16, v10, v14

    if-lez v16, :cond_b

    cmp-long v16, v10, v12

    if-gtz v16, :cond_2

    .line 331
    move/from16 v25, v6

    const-wide/16 v17, 0x0

    const/16 v23, 0x0

    goto/16 :goto_7

    .line 333
    :cond_2
    nop

    .line 334
    nop

    .line 335
    nop

    .line 337
    const/16 v16, 0x0

    const-wide/16 v17, 0x0

    :try_start_0
    new-instance v4, Ljava/io/BufferedReader;

    new-instance v5, Ljava/io/FileReader;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    move-wide/from16 v19, v14

    :try_start_1
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v14, "stats/time_in_state"

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v5, v0}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v4, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    move-wide/from16 v21, v17

    move-wide/from16 v14, v19

    .line 339
    :goto_1
    :try_start_2
    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 340
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 341
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_3

    .line 342
    goto :goto_1

    .line 344
    :cond_3
    const/16 v5, 0x20

    invoke-virtual {v0, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    .line 345
    if-gtz v5, :cond_4

    .line 346
    goto :goto_1

    .line 349
    :cond_4
    :try_start_3
    invoke-virtual {v0, v3, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v16
    :try_end_3
    .catch Ljava/lang/NumberFormatException; {:try_start_3 .. :try_end_3} :catch_2
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    move-object/from16 v24, v4

    const/16 v23, 0x0

    :try_start_4
    invoke-static/range {v16 .. v16}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v3

    .line 350
    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v0, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0
    :try_end_4
    .catch Ljava/lang/NumberFormatException; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    move/from16 v25, v6

    :try_start_5
    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v5
    :try_end_5
    .catch Ljava/lang/NumberFormatException; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 351
    add-long/2addr v14, v5

    .line 352
    long-to-double v3, v3

    long-to-double v5, v5

    mul-double v3, v3, v5

    add-double v21, v21, v3

    .line 354
    goto :goto_2

    .line 356
    :catchall_0
    move-exception v0

    goto :goto_4

    .line 353
    :catch_0
    move-exception v0

    goto :goto_2

    .line 356
    :catchall_1
    move-exception v0

    move/from16 v25, v6

    goto :goto_4

    .line 353
    :catch_1
    move-exception v0

    move/from16 v25, v6

    goto :goto_2

    :catch_2
    move-exception v0

    move-object/from16 v24, v4

    move/from16 v25, v6

    const/16 v23, 0x0

    .line 355
    :goto_2
    move-object/from16 v4, v24

    move/from16 v6, v25

    const/4 v3, 0x0

    goto :goto_1

    .line 358
    :cond_5
    move-object/from16 v24, v4

    move/from16 v25, v6

    const/16 v23, 0x0

    .line 360
    :try_start_6
    invoke-virtual/range {v24 .. v24}, Ljava/io/BufferedReader;->close()V

    .line 362
    :goto_3
    goto :goto_6

    .line 361
    :catchall_2
    move-exception v0

    goto :goto_3

    .line 356
    :catchall_3
    move-exception v0

    move-object/from16 v24, v4

    move/from16 v25, v6

    const/16 v23, 0x0

    :goto_4
    move-object/from16 v16, v24

    goto :goto_5

    :catchall_4
    move-exception v0

    move/from16 v25, v6

    const/16 v23, 0x0

    move-wide/from16 v21, v17

    move-wide/from16 v14, v19

    goto :goto_5

    :catchall_5
    move-exception v0

    move/from16 v25, v6

    move-wide/from16 v19, v14

    const/16 v23, 0x0

    move-wide/from16 v21, v17

    .line 358
    :goto_5
    if-eqz v16, :cond_6

    .line 360
    invoke-virtual/range {v16 .. v16}, Ljava/io/BufferedReader;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    goto :goto_3

    .line 365
    :cond_6
    :goto_6
    cmp-long v0, v14, v19

    if-gtz v0, :cond_7

    .line 366
    goto :goto_7

    .line 368
    :cond_7
    long-to-double v3, v14

    iget-object v0, v1, Lcom/termux/app/ux/HomeDashboardView;->prevTisSum:[D

    aget-wide v5, v0, v25

    sub-double v5, v3, v5

    .line 369
    iget-object v0, v1, Lcom/termux/app/ux/HomeDashboardView;->prevTisWeighted:[D

    aget-wide v14, v0, v25

    sub-double v14, v21, v14

    .line 370
    iget-object v0, v1, Lcom/termux/app/ux/HomeDashboardView;->prevTisSum:[D

    aput-wide v3, v0, v25

    .line 371
    iget-object v0, v1, Lcom/termux/app/ux/HomeDashboardView;->prevTisWeighted:[D

    aput-wide v21, v0, v25

    .line 372
    cmpg-double v0, v5, v17

    if-lez v0, :cond_c

    cmpg-double v0, v14, v17

    if-gtz v0, :cond_8

    .line 373
    goto :goto_7

    .line 375
    :cond_8
    div-double/2addr v14, v5

    .line 376
    long-to-double v3, v12

    sub-double/2addr v14, v3

    sub-long/2addr v10, v12

    long-to-double v3, v10

    div-double/2addr v14, v3

    double-to-float v0, v14

    .line 377
    const/4 v3, 0x0

    cmpg-float v4, v0, v3

    if-gez v4, :cond_9

    .line 378
    const/4 v0, 0x0

    .line 380
    :cond_9
    const/high16 v3, 0x3f800000    # 1.0f

    cmpl-float v4, v0, v3

    if-lez v4, :cond_a

    .line 381
    const/high16 v0, 0x3f800000    # 1.0f

    .line 383
    :cond_a
    float-to-double v3, v0

    add-double/2addr v8, v3

    .line 384
    add-int/lit8 v7, v7, 0x1

    goto :goto_7

    .line 330
    :cond_b
    move/from16 v25, v6

    const-wide/16 v17, 0x0

    const/16 v23, 0x0

    .line 326
    :cond_c
    :goto_7
    add-int/lit8 v6, v25, 0x1

    const/4 v3, 0x0

    goto/16 :goto_0

    .line 386
    :cond_d
    const/16 v23, 0x0

    if-nez v7, :cond_e

    .line 387
    const/high16 v0, -0x40800000    # -1.0f

    return v0

    .line 389
    :cond_e
    int-to-double v2, v7

    div-double/2addr v8, v2

    double-to-float v0, v8

    .line 390
    if-eqz p1, :cond_f

    .line 391
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "cpu(tis) cores="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " usage="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 392
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Object;

    aput-object v4, v5, v23

    const-string v4, "%.3f"

    invoke-static {v3, v4, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 391
    invoke-direct {v1, v2}, Lcom/termux/app/ux/HomeDashboardView;->log(Ljava/lang/String;)V

    .line 394
    :cond_f
    return v0
.end method

.method private resolveTheme()V
    .locals 3

    .line 181
    invoke-direct {p0}, Lcom/termux/app/ux/HomeDashboardView;->systemDark()Z

    move-result v0

    .line 182
    if-eqz v0, :cond_0

    const v1, -0xe3e1de

    goto :goto_0

    :cond_0
    const/4 v1, -0x1

    :goto_0
    const-string v2, "uxSurface"

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/HomeDashboardView;->themeColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/termux/app/ux/HomeDashboardView;->cardBg:I

    .line 183
    if-eqz v0, :cond_1

    const v1, -0xd5d2cd

    goto :goto_1

    :cond_1
    const v1, -0x161411

    :goto_1
    const-string v2, "uxDivider"

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/HomeDashboardView;->themeColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/termux/app/ux/HomeDashboardView;->stroke:I

    .line 184
    if-eqz v0, :cond_2

    const v1, -0x191716

    goto :goto_2

    :cond_2
    const v1, -0xe9e7e3

    :goto_2
    const-string v2, "uxText"

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/HomeDashboardView;->themeColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/termux/app/ux/HomeDashboardView;->textMain:I

    .line 185
    if-eqz v0, :cond_3

    const v0, -0x655f56

    goto :goto_3

    :cond_3
    const v0, -0x837968

    :goto_3
    const-string v1, "uxTextSecondary"

    invoke-direct {p0, v1, v0}, Lcom/termux/app/ux/HomeDashboardView;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/HomeDashboardView;->textDim:I

    .line 186
    return-void
.end method

.method private sample()V
    .locals 3

    .line 242
    iget v0, p0, Lcom/termux/app/ux/HomeDashboardView;->tickCount:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/termux/app/ux/HomeDashboardView;->tickCount:I

    .line 243
    iget v0, p0, Lcom/termux/app/ux/HomeDashboardView;->tickCount:I

    const/4 v2, 0x6

    if-gt v0, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 244
    :goto_0
    if-eqz v1, :cond_1

    .line 245
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "tick#"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/termux/app/ux/HomeDashboardView;->tickCount:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " shown="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/termux/app/ux/HomeDashboardView;->isShown()Z

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/termux/app/ux/HomeDashboardView;->log(Ljava/lang/String;)V

    .line 247
    :cond_1
    invoke-direct {p0}, Lcom/termux/app/ux/HomeDashboardView;->sampleStorage()V

    .line 248
    invoke-direct {p0}, Lcom/termux/app/ux/HomeDashboardView;->sampleMemory()V

    .line 249
    invoke-direct {p0, v1}, Lcom/termux/app/ux/HomeDashboardView;->sampleCpu(Z)V

    .line 250
    return-void
.end method

.method private sampleCpu(Z)V
    .locals 6

    .line 288
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Runtime;->availableProcessors()I

    move-result v0

    .line 289
    invoke-direct {p0, p1}, Lcom/termux/app/ux/HomeDashboardView;->readProcStatUsage(Z)Ljava/lang/Float;

    move-result-object v1

    .line 291
    const-string v2, " \u6838"

    const-string v3, "CPU "

    const/4 v4, 0x0

    if-eqz v1, :cond_0

    .line 292
    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    goto :goto_1

    .line 294
    :cond_0
    invoke-direct {p0, p1}, Lcom/termux/app/ux/HomeDashboardView;->readTimeInStateUsage(Z)F

    move-result v1

    .line 295
    cmpg-float v5, v1, v4

    if-gez v5, :cond_1

    .line 296
    invoke-direct {p0, p1}, Lcom/termux/app/ux/HomeDashboardView;->readFreqUsage(Z)F

    move-result p1

    goto :goto_0

    .line 295
    :cond_1
    move p1, v1

    .line 298
    :goto_0
    cmpg-float v1, p1, v4

    if-gez v1, :cond_2

    .line 299
    iget-object p1, p0, Lcom/termux/app/ux/HomeDashboardView;->cpuLabel:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 300
    return-void

    .line 302
    :cond_2
    nop

    .line 304
    :goto_1
    iget v1, p0, Lcom/termux/app/ux/HomeDashboardView;->smoothedCpu:F

    cmpg-float v1, v1, v4

    if-gez v1, :cond_3

    .line 305
    iput p1, p0, Lcom/termux/app/ux/HomeDashboardView;->smoothedCpu:F

    goto :goto_2

    .line 307
    :cond_3
    iget v1, p0, Lcom/termux/app/ux/HomeDashboardView;->smoothedCpu:F

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float v1, v1, v4

    mul-float p1, p1, v4

    add-float/2addr v1, p1

    iput v1, p0, Lcom/termux/app/ux/HomeDashboardView;->smoothedCpu:F

    .line 309
    :goto_2
    iget-object p1, p0, Lcom/termux/app/ux/HomeDashboardView;->cpuRing:Lcom/termux/app/ux/HomeDashboardView$Ring;

    iget v1, p0, Lcom/termux/app/ux/HomeDashboardView;->smoothedCpu:F

    const/4 v4, 0x1

    invoke-virtual {p1, v1, v4}, Lcom/termux/app/ux/HomeDashboardView$Ring;->setFraction(FZ)V

    .line 310
    iget-object p1, p0, Lcom/termux/app/ux/HomeDashboardView;->cpuLabel:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 311
    return-void
.end method

.method private sampleMemory()V
    .locals 7

    .line 270
    :try_start_0
    invoke-virtual {p0}, Lcom/termux/app/ux/HomeDashboardView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "activity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    .line 271
    if-nez v0, :cond_0

    .line 272
    return-void

    .line 274
    :cond_0
    new-instance v1, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v1}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    .line 275
    invoke-virtual {v0, v1}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    .line 276
    iget-wide v2, v1, Landroid/app/ActivityManager$MemoryInfo;->totalMem:J

    .line 277
    iget-wide v0, v1, Landroid/app/ActivityManager$MemoryInfo;->availMem:J

    sub-long v0, v2, v0

    .line 278
    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-gtz v6, :cond_1

    .line 279
    return-void

    .line 281
    :cond_1
    iget-object v4, p0, Lcom/termux/app/ux/HomeDashboardView;->memRing:Lcom/termux/app/ux/HomeDashboardView$Ring;

    long-to-float v5, v0

    const/high16 v6, 0x3f800000    # 1.0f

    mul-float v5, v5, v6

    long-to-float v6, v2

    div-float/2addr v5, v6

    invoke-virtual {v4, v5}, Lcom/termux/app/ux/HomeDashboardView$Ring;->setFraction(F)V

    .line 282
    iget-object v4, p0, Lcom/termux/app/ux/HomeDashboardView;->memLabel:Landroid/widget/TextView;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u5185\u5b58 "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/HomeDashboardView;->gb(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-direct {p0, v2, v3}, Lcom/termux/app/ux/HomeDashboardView;->gb(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 284
    goto :goto_0

    .line 283
    :catchall_0
    move-exception v0

    .line 285
    :goto_0
    return-void
.end method

.method private sampleStorage()V
    .locals 7

    .line 254
    :try_start_0
    new-instance v0, Landroid/os/StatFs;

    invoke-static {}, Landroid/os/Environment;->getDataDirectory()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    .line 255
    invoke-virtual {v0}, Landroid/os/StatFs;->getBlockCountLong()J

    move-result-wide v1

    invoke-virtual {v0}, Landroid/os/StatFs;->getBlockSizeLong()J

    move-result-wide v3

    mul-long v1, v1, v3

    .line 256
    invoke-virtual {v0}, Landroid/os/StatFs;->getAvailableBlocksLong()J

    move-result-wide v3

    invoke-virtual {v0}, Landroid/os/StatFs;->getBlockSizeLong()J

    move-result-wide v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {v3, v4}, Ljava/lang/Long;->signum(J)I

    mul-long v3, v3, v5

    .line 257
    sub-long v3, v1, v3

    .line 258
    const-wide/16 v5, 0x0

    cmp-long v0, v1, v5

    if-gtz v0, :cond_0

    .line 259
    return-void

    .line 261
    :cond_0
    long-to-float v0, v3

    const/high16 v5, 0x3f800000    # 1.0f

    mul-float v0, v0, v5

    long-to-float v5, v1

    div-float/2addr v0, v5

    .line 262
    :try_start_1
    iget-object v5, p0, Lcom/termux/app/ux/HomeDashboardView;->storageRing:Lcom/termux/app/ux/HomeDashboardView$Ring;

    invoke-virtual {v5, v0}, Lcom/termux/app/ux/HomeDashboardView$Ring;->setFraction(F)V

    .line 263
    iget-object v0, p0, Lcom/termux/app/ux/HomeDashboardView;->storageLabel:Landroid/widget/TextView;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u5b58\u50a8 "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-direct {p0, v3, v4}, Lcom/termux/app/ux/HomeDashboardView;->gb(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-direct {p0, v1, v2}, Lcom/termux/app/ux/HomeDashboardView;->gb(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 265
    goto :goto_0

    .line 264
    :catchall_0
    move-exception v0

    .line 266
    :goto_0
    return-void
.end method

.method private start()V
    .locals 2

    .line 542
    iget-boolean v0, p0, Lcom/termux/app/ux/HomeDashboardView;->running:Z

    if-eqz v0, :cond_0

    .line 543
    return-void

    .line 545
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/HomeDashboardView;->running:Z

    .line 546
    iget-object v0, p0, Lcom/termux/app/ux/HomeDashboardView;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/termux/app/ux/HomeDashboardView;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 547
    iget-object v0, p0, Lcom/termux/app/ux/HomeDashboardView;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/termux/app/ux/HomeDashboardView;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 548
    return-void
.end method

.method private stop()V
    .locals 2

    .line 551
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/ux/HomeDashboardView;->running:Z

    .line 552
    iget-object v0, p0, Lcom/termux/app/ux/HomeDashboardView;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/termux/app/ux/HomeDashboardView;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 553
    return-void
.end method

.method private systemDark()Z
    .locals 2

    .line 154
    invoke-virtual {p0}, Lcom/termux/app/ux/HomeDashboardView;->getResources()Landroid/content/res/Resources;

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

    :goto_0
    return v0
.end method

.method private themeColor(Ljava/lang/String;I)I
    .locals 3

    .line 160
    :try_start_0
    invoke-virtual {p0}, Lcom/termux/app/ux/HomeDashboardView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 161
    invoke-virtual {p0}, Lcom/termux/app/ux/HomeDashboardView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "attr"

    invoke-virtual {v1, p1, v2, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 162
    if-nez p1, :cond_0

    .line 163
    return p2

    .line 165
    :cond_0
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 166
    invoke-virtual {p0}, Lcom/termux/app/ux/HomeDashboardView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, p1, v0, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 167
    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1c

    if-lt p1, v1, :cond_1

    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1f

    if-gt p1, v1, :cond_1

    .line 169
    iget p1, v0, Landroid/util/TypedValue;->data:I

    return p1

    .line 171
    :cond_1
    iget p1, v0, Landroid/util/TypedValue;->resourceId:I

    if-eqz p1, :cond_2

    .line 172
    invoke-virtual {p0}, Lcom/termux/app/ux/HomeDashboardView;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    iget v0, v0, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    .line 176
    :cond_2
    goto :goto_0

    .line 175
    :catchall_0
    move-exception p1

    .line 177
    :goto_0
    return p2
.end method


# virtual methods
.method protected onAttachedToWindow()V
    .locals 0

    .line 557
    invoke-super {p0}, Landroid/widget/LinearLayout;->onAttachedToWindow()V

    .line 558
    invoke-direct {p0}, Lcom/termux/app/ux/HomeDashboardView;->start()V

    .line 559
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 563
    invoke-direct {p0}, Lcom/termux/app/ux/HomeDashboardView;->stop()V

    .line 564
    iget-object v0, p0, Lcom/termux/app/ux/HomeDashboardView;->storageRing:Lcom/termux/app/ux/HomeDashboardView$Ring;

    if-eqz v0, :cond_0

    .line 565
    iget-object v0, p0, Lcom/termux/app/ux/HomeDashboardView;->storageRing:Lcom/termux/app/ux/HomeDashboardView$Ring;

    invoke-virtual {v0}, Lcom/termux/app/ux/HomeDashboardView$Ring;->cancelAnim()V

    .line 567
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/HomeDashboardView;->memRing:Lcom/termux/app/ux/HomeDashboardView$Ring;

    if-eqz v0, :cond_1

    .line 568
    iget-object v0, p0, Lcom/termux/app/ux/HomeDashboardView;->memRing:Lcom/termux/app/ux/HomeDashboardView$Ring;

    invoke-virtual {v0}, Lcom/termux/app/ux/HomeDashboardView$Ring;->cancelAnim()V

    .line 570
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/HomeDashboardView;->cpuRing:Lcom/termux/app/ux/HomeDashboardView$Ring;

    if-eqz v0, :cond_2

    .line 571
    iget-object v0, p0, Lcom/termux/app/ux/HomeDashboardView;->cpuRing:Lcom/termux/app/ux/HomeDashboardView$Ring;

    invoke-virtual {v0}, Lcom/termux/app/ux/HomeDashboardView$Ring;->cancelAnim()V

    .line 573
    :cond_2
    invoke-super {p0}, Landroid/widget/LinearLayout;->onDetachedFromWindow()V

    .line 574
    return-void
.end method

.method protected onVisibilityChanged(Landroid/view/View;I)V
    .locals 0

    .line 578
    invoke-super {p0, p1, p2}, Landroid/widget/LinearLayout;->onVisibilityChanged(Landroid/view/View;I)V

    .line 579
    if-nez p2, :cond_0

    .line 580
    invoke-direct {p0}, Lcom/termux/app/ux/HomeDashboardView;->start()V

    .line 582
    :cond_0
    return-void
.end method

.method protected onWindowVisibilityChanged(I)V
    .locals 0

    .line 586
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onWindowVisibilityChanged(I)V

    .line 587
    if-nez p1, :cond_0

    .line 588
    invoke-direct {p0}, Lcom/termux/app/ux/HomeDashboardView;->start()V

    .line 590
    :cond_0
    return-void
.end method
