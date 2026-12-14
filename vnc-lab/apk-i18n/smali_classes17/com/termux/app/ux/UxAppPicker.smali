.class public final Lcom/termux/app/ux/UxAppPicker;
.super Ljava/lang/Object;
.source "UxAppPicker.java"


# instance fields
.field private final activity:Lcom/termux/app/ux/UxShellActivity;

.field private counter:Landroid/widget/TextView;

.field private dialog:Landroid/app/Dialog;

.field private final onDone:Ljava/lang/Runnable;

.field private final selected:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(Lcom/termux/app/ux/UxShellActivity;Ljava/lang/Runnable;)V
    .locals 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput-object p1, p0, Lcom/termux/app/ux/UxAppPicker;->activity:Lcom/termux/app/ux/UxShellActivity;

    .line 34
    new-instance v0, Ljava/util/HashSet;

    invoke-static {p1}, Lcom/termux/app/ux/UxVpnAppStore;->apps(Landroid/content/Context;)Ljava/util/Set;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxAppPicker;->selected:Ljava/util/Set;

    .line 35
    iput-object p2, p0, Lcom/termux/app/ux/UxAppPicker;->onDone:Ljava/lang/Runnable;

    .line 36
    return-void
.end method

.method static synthetic access$000(Lcom/termux/app/ux/UxAppPicker;)Lcom/termux/app/ux/UxShellActivity;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/termux/app/ux/UxAppPicker;->activity:Lcom/termux/app/ux/UxShellActivity;

    return-object p0
.end method

.method static synthetic access$100(Lcom/termux/app/ux/UxAppPicker;)Ljava/util/Set;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/termux/app/ux/UxAppPicker;->selected:Ljava/util/Set;

    return-object p0
.end method

.method static synthetic access$200(Lcom/termux/app/ux/UxAppPicker;)Landroid/app/Dialog;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/termux/app/ux/UxAppPicker;->dialog:Landroid/app/Dialog;

    return-object p0
.end method

.method static synthetic access$300(Lcom/termux/app/ux/UxAppPicker;)Ljava/lang/Runnable;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/termux/app/ux/UxAppPicker;->onDone:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$400(Lcom/termux/app/ux/UxAppPicker;Landroid/widget/LinearLayout;Landroid/widget/TextView;Z)V
    .locals 0

    .line 24
    invoke-direct {p0, p1, p2, p3}, Lcom/termux/app/ux/UxAppPicker;->paint(Landroid/widget/LinearLayout;Landroid/widget/TextView;Z)V

    return-void
.end method

.method static synthetic access$500(Lcom/termux/app/ux/UxAppPicker;)V
    .locals 0

    .line 24
    invoke-direct {p0}, Lcom/termux/app/ux/UxAppPicker;->updateCounter()V

    return-void
.end method

.method static synthetic access$600(Lcom/termux/app/ux/UxAppPicker;Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;
    .locals 0

    .line 24
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxAppPicker;->safeLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method private dp(I)I
    .locals 1

    .line 195
    int-to-float p1, p1

    iget-object v0, p0, Lcom/termux/app/ux/UxAppPicker;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private installed()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/content/pm/ApplicationInfo;",
            ">;"
        }
    .end annotation

    .line 177
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 179
    :try_start_0
    iget-object v1, p0, Lcom/termux/app/ux/UxAppPicker;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v1}, Lcom/termux/app/ux/UxShellActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 180
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/content/pm/PackageManager;->getInstalledApplications(I)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/ApplicationInfo;

    .line 181
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 182
    goto :goto_0

    .line 183
    :cond_0
    new-instance v1, Lcom/termux/app/ux/UxAppPicker$3;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxAppPicker$3;-><init>(Lcom/termux/app/ux/UxAppPicker;)V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 190
    goto :goto_1

    .line 189
    :catchall_0
    move-exception v1

    .line 191
    :goto_1
    return-object v0
.end method

.method public static open(Lcom/termux/app/ux/UxShellActivity;Ljava/lang/Runnable;)V
    .locals 1

    .line 39
    new-instance v0, Lcom/termux/app/ux/UxAppPicker;

    invoke-direct {v0, p0, p1}, Lcom/termux/app/ux/UxAppPicker;-><init>(Lcom/termux/app/ux/UxShellActivity;Ljava/lang/Runnable;)V

    invoke-direct {v0}, Lcom/termux/app/ux/UxAppPicker;->show()V

    .line 40
    return-void
.end method

.method private paint(Landroid/widget/LinearLayout;Landroid/widget/TextView;Z)V
    .locals 3

    .line 155
    const/16 v0, 0xa

    if-eqz p3, :cond_0

    .line 156
    iget-object v1, p0, Lcom/termux/app/ux/UxAppPicker;->activity:Lcom/termux/app/ux/UxShellActivity;

    sget v2, Lcom/termux/app/ux/UxTokens;->SURFACE_2:I

    invoke-static {v1, v2, v0}, Lcom/termux/app/ux/UxTokens;->solid(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    goto :goto_0

    .line 157
    :cond_0
    iget-object v1, p0, Lcom/termux/app/ux/UxAppPicker;->activity:Lcom/termux/app/ux/UxShellActivity;

    sget v2, Lcom/termux/app/ux/UxTokens;->SURFACE:I

    invoke-static {v1, v2, v0}, Lcom/termux/app/ux/UxTokens;->solid(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    .line 155
    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 158
    if-eqz p3, :cond_1

    sget p1, Lcom/termux/app/ux/UxTokens;->INK:I

    goto :goto_1

    :cond_1
    sget p1, Lcom/termux/app/ux/UxTokens;->INK_2:I

    :goto_1
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 159
    if-eqz p3, :cond_2

    invoke-static {}, Lcom/termux/app/ux/UxTokens;->titleFace()Landroid/graphics/Typeface;

    move-result-object p1

    goto :goto_2

    :cond_2
    const/4 p1, 0x0

    :goto_2
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 160
    return-void
.end method

.method private row(Landroid/content/pm/ApplicationInfo;)Landroid/view/View;
    .locals 8

    .line 110
    iget-object v0, p1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    .line 111
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxAppPicker;->safeLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object p1

    .line 113
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/termux/app/ux/UxAppPicker;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 114
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 115
    iget-object v3, p0, Lcom/termux/app/ux/UxAppPicker;->activity:Lcom/termux/app/ux/UxShellActivity;

    sget v4, Lcom/termux/app/ux/UxTokens;->SURFACE:I

    const/16 v5, 0xa

    invoke-static {v3, v4, v5}, Lcom/termux/app/ux/UxTokens;->solid(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 116
    const/16 v3, 0xe

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxAppPicker;->dp(I)I

    move-result v4

    const/16 v5, 0xc

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxAppPicker;->dp(I)I

    move-result v6

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxAppPicker;->dp(I)I

    move-result v3

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxAppPicker;->dp(I)I

    move-result v5

    invoke-virtual {v1, v4, v6, v3, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 117
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 119
    new-instance v3, Landroid/widget/TextView;

    iget-object v4, p0, Lcom/termux/app/ux/UxAppPicker;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v3, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 120
    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 121
    const/high16 p1, 0x41600000    # 14.0f

    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 122
    sget p1, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 123
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {p1, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 125
    new-instance p1, Landroid/widget/TextView;

    iget-object v6, p0, Lcom/termux/app/ux/UxAppPicker;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {p1, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 126
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 127
    const/high16 v6, 0x41400000    # 12.0f

    invoke-virtual {p1, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 128
    sget v6, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-virtual {p1, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 129
    const/4 v6, 0x3

    invoke-direct {p0, v6}, Lcom/termux/app/ux/UxAppPicker;->dp(I)I

    move-result v6

    const/4 v7, 0x0

    invoke-virtual {p1, v7, v6, v7, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 130
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, p1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 132
    iget-object p1, p0, Lcom/termux/app/ux/UxAppPicker;->selected:Ljava/util/Set;

    invoke-interface {p1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    new-array v2, v2, [Z

    aput-boolean p1, v2, v7

    .line 133
    aget-boolean p1, v2, v7

    invoke-direct {p0, v1, v3, p1}, Lcom/termux/app/ux/UxAppPicker;->paint(Landroid/widget/LinearLayout;Landroid/widget/TextView;Z)V

    .line 134
    new-instance p1, Lcom/termux/app/ux/UxAppPicker$2;

    invoke-direct {p1, p0, v2, v0, v3}, Lcom/termux/app/ux/UxAppPicker$2;-><init>(Lcom/termux/app/ux/UxAppPicker;[ZLjava/lang/String;Landroid/widget/TextView;)V

    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 148
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 149
    const/4 v0, 0x6

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxAppPicker;->dp(I)I

    move-result v0

    iput v0, p1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 150
    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 151
    return-object v1
.end method

.method private safeLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;
    .locals 1

    .line 170
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxAppPicker;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxShellActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/pm/ApplicationInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    .line 171
    :catchall_0
    move-exception v0

    .line 172
    iget-object p1, p1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    return-object p1
.end method

.method private show()V
    .locals 12

    .line 43
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxAppPicker;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 44
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 45
    sget v2, Lcom/termux/app/ux/UxTokens;->BG:I

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 48
    nop

    .line 49
    iget-object v2, p0, Lcom/termux/app/ux/UxAppPicker;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v2}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "dimen"

    const-string v4, "android"

    const-string v5, "status_bar_height"

    invoke-virtual {v2, v5, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 50
    const/4 v3, 0x0

    if-lez v2, :cond_0

    .line 51
    iget-object v4, p0, Lcom/termux/app/ux/UxAppPicker;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v4}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    goto :goto_0

    .line 50
    :cond_0
    move v2, v3

    .line 53
    :goto_0
    invoke-virtual {v0, v3, v2, v3, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 55
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/termux/app/ux/UxAppPicker;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 56
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 57
    const/16 v4, 0x10

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 58
    sget v5, Lcom/termux/app/ux/UxTokens;->SURFACE:I

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 59
    const/16 v5, 0xe

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxAppPicker;->dp(I)I

    move-result v6

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxAppPicker;->dp(I)I

    move-result v5

    invoke-virtual {v2, v6, v3, v5, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 61
    new-instance v5, Landroid/widget/TextView;

    iget-object v6, p0, Lcom/termux/app/ux/UxAppPicker;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v5, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v5, p0, Lcom/termux/app/ux/UxAppPicker;->counter:Landroid/widget/TextView;

    .line 62
    iget-object v5, p0, Lcom/termux/app/ux/UxAppPicker;->counter:Landroid/widget/TextView;

    const/high16 v6, 0x41600000    # 14.0f

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 63
    iget-object v5, p0, Lcom/termux/app/ux/UxAppPicker;->counter:Landroid/widget/TextView;

    sget v7, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 64
    iget-object v5, p0, Lcom/termux/app/ux/UxAppPicker;->counter:Landroid/widget/TextView;

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x1

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v7, v3, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 66
    new-instance v5, Landroid/widget/TextView;

    iget-object v7, p0, Lcom/termux/app/ux/UxAppPicker;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v5, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 67
    const-string v7, "\u5b8c\u6210"

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 68
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 69
    sget v6, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 70
    const/16 v6, 0x11

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 71
    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxAppPicker;->dp(I)I

    move-result v4

    invoke-virtual {v5, v4, v3, v3, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 72
    new-instance v4, Lcom/termux/app/ux/UxAppPicker$1;

    invoke-direct {v4, p0}, Lcom/termux/app/ux/UxAppPicker$1;-><init>(Lcom/termux/app/ux/UxAppPicker;)V

    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 82
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v4, v6, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 83
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v5, 0x38

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxAppPicker;->dp(I)I

    move-result v5

    invoke-direct {v4, v8, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 85
    new-instance v2, Landroid/widget/ScrollView;

    iget-object v4, p0, Lcom/termux/app/ux/UxAppPicker;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v4}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 86
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v5, p0, Lcom/termux/app/ux/UxAppPicker;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v4, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 87
    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 88
    const/16 v5, 0xc

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxAppPicker;->dp(I)I

    move-result v7

    const/16 v10, 0x8

    invoke-direct {p0, v10}, Lcom/termux/app/ux/UxAppPicker;->dp(I)I

    move-result v10

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxAppPicker;->dp(I)I

    move-result v5

    const/16 v11, 0x1c

    invoke-direct {p0, v11}, Lcom/termux/app/ux/UxAppPicker;->dp(I)I

    move-result v11

    invoke-virtual {v4, v7, v10, v5, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 89
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v8, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v5}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 90
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v8, v3, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 92
    invoke-direct {p0}, Lcom/termux/app/ux/UxAppPicker;->installed()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/pm/ApplicationInfo;

    .line 93
    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxAppPicker;->row(Landroid/content/pm/ApplicationInfo;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 94
    goto :goto_1

    .line 95
    :cond_1
    invoke-direct {p0}, Lcom/termux/app/ux/UxAppPicker;->updateCounter()V

    .line 97
    new-instance v2, Landroid/app/Dialog;

    iget-object v3, p0, Lcom/termux/app/ux/UxAppPicker;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v3}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/termux/app/ux/UxAppPicker;->dialog:Landroid/app/Dialog;

    .line 98
    iget-object v2, p0, Lcom/termux/app/ux/UxAppPicker;->dialog:Landroid/app/Dialog;

    invoke-virtual {v2, v1}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 99
    iget-object v1, p0, Lcom/termux/app/ux/UxAppPicker;->dialog:Landroid/app/Dialog;

    invoke-virtual {v1, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 100
    iget-object v0, p0, Lcom/termux/app/ux/UxAppPicker;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 101
    iget-object v0, p0, Lcom/termux/app/ux/UxAppPicker;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 102
    if-eqz v0, :cond_2

    .line 103
    invoke-virtual {v0, v8, v8}, Landroid/view/Window;->setLayout(II)V

    .line 105
    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    sget v2, Lcom/termux/app/ux/UxTokens;->BG:I

    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 107
    :cond_2
    return-void
.end method

.method private updateCounter()V
    .locals 3

    .line 163
    iget-object v0, p0, Lcom/termux/app/ux/UxAppPicker;->counter:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 164
    iget-object v0, p0, Lcom/termux/app/ux/UxAppPicker;->counter:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5df2\u9009 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/termux/app/ux/UxAppPicker;->selected:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u4e2a\u5e94\u7528"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 166
    :cond_0
    return-void
.end method
