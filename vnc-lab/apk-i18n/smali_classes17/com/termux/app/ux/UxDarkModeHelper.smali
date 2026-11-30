.class public final Lcom/termux/app/ux/UxDarkModeHelper;
.super Ljava/lang/Object;
.source "UxDarkModeHelper.java"


# static fields
.field private static final DESCS:[Ljava/lang/String;

.field private static final KEY_FOLLOW:Ljava/lang/String; = "follow_system_dark"

.field private static final KEY_FORCE:Ljava/lang/String; = "force_dark"

.field private static final LABELS:[Ljava/lang/String;

.field private static final MODE_NIGHT_FOLLOW_SYSTEM:I = -0x1

.field private static final MODE_NIGHT_NO:I = 0x1

.field private static final MODE_NIGHT_YES:I = 0x2

.field private static final PICK_DARK:I = 0x1

.field private static final PICK_FOLLOW:I = 0x0

.field private static final PICK_LIGHT:I = 0x2

.field private static final PREFS:Ljava/lang/String; = "termux_shell_prefs"

.field private static final TAG_DONE:Ljava/lang/String; = "ux_dark_card_v2"


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 49
    const-string v0, "\u59cb\u7ec8\u6df1\u8272"

    const-string v1, "\u59cb\u7ec8\u6d45\u8272"

    const-string v2, "\u8ddf\u968f\u7cfb\u7edf"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/termux/app/ux/UxDarkModeHelper;->LABELS:[Ljava/lang/String;

    .line 50
    const-string v0, "\u5ffd\u7565\u7cfb\u7edf\u8bbe\u7f6e\uff0c\u56fa\u5b9a\u4f7f\u7528\u6df1\u8272\u754c\u9762"

    const-string v1, "\u5ffd\u7565\u7cfb\u7edf\u8bbe\u7f6e\uff0c\u56fa\u5b9a\u4f7f\u7528\u6d45\u8272\u754c\u9762"

    const-string v2, "\u8ddf\u968f\u7cfb\u7edf\u8bbe\u7f6e\uff0c\u81ea\u52a8\u5728\u6df1\u8272\u4e0e\u6d45\u8272\u4e4b\u95f4\u5207\u6362"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/termux/app/ux/UxDarkModeHelper;->DESCS:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    return-void
.end method

.method static synthetic access$000(Landroid/content/Context;)Ljava/lang/String;
    .locals 0

    .line 32
    invoke-static {p0}, Lcom/termux/app/ux/UxDarkModeHelper;->pillText(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100()[Ljava/lang/String;
    .locals 1

    .line 32
    sget-object v0, Lcom/termux/app/ux/UxDarkModeHelper;->DESCS:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$200(Landroid/content/Context;)I
    .locals 0

    .line 32
    invoke-static {p0}, Lcom/termux/app/ux/UxDarkModeHelper;->pick(Landroid/content/Context;)I

    move-result p0

    return p0
.end method

.method static synthetic access$300(Landroid/app/Activity;)V
    .locals 0

    .line 32
    invoke-static {p0}, Lcom/termux/app/ux/UxDarkModeHelper;->apply(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic access$400(Landroid/app/Activity;Landroid/view/View;Ljava/lang/Runnable;)V
    .locals 0

    .line 32
    invoke-static {p0, p1, p2}, Lcom/termux/app/ux/UxDarkModeHelper;->showMenu(Landroid/app/Activity;Landroid/view/View;Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic access$500(Landroid/content/Context;I)V
    .locals 0

    .line 32
    invoke-static {p0, p1}, Lcom/termux/app/ux/UxDarkModeHelper;->setPick(Landroid/content/Context;I)V

    return-void
.end method

.method private static apply(Landroid/app/Activity;)V
    .locals 1

    .line 267
    :try_start_0
    invoke-static {p0}, Lcom/termux/app/ux/UxShellActivity;->applyNightModePreference(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 269
    goto :goto_0

    .line 268
    :catchall_0
    move-exception v0

    .line 271
    :goto_0
    :try_start_1
    invoke-virtual {p0}, Landroid/app/Activity;->recreate()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 273
    goto :goto_1

    .line 272
    :catchall_1
    move-exception p0

    .line 274
    :goto_1
    return-void
.end method

.method private static buildRow(Landroid/app/Activity;Landroid/view/ViewGroup;)V
    .locals 11

    .line 128
    const-string v0, "uxText"

    const v1, -0xeeeeef

    invoke-static {p0, v0, v1}, Lcom/termux/app/ux/UxDarkModeHelper;->themeColor(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    .line 129
    const-string v1, "uxTextSecondary"

    const v2, -0x776b60

    invoke-static {p0, v1, v2}, Lcom/termux/app/ux/UxDarkModeHelper;->themeColor(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v1

    .line 130
    const-string v2, "colorPrimary"

    const v3, -0xc28101

    invoke-static {p0, v2, v3}, Lcom/termux/app/ux/UxDarkModeHelper;->themeColor(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v2

    .line 132
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 133
    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 134
    const/16 v5, 0x10

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 136
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 137
    const/4 v6, 0x1

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 139
    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 140
    const-string v8, "\u6df1\u8272\u6a21\u5f0f"

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 141
    const-string v8, "UxCardTitle"

    const/high16 v9, 0x41700000    # 15.0f

    invoke-static {p0, v7, v8, v9, v0}, Lcom/termux/app/ux/UxDarkModeHelper;->style(Landroid/content/Context;Landroid/widget/TextView;Ljava/lang/String;FI)V

    .line 143
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 144
    sget-object v8, Lcom/termux/app/ux/UxDarkModeHelper;->DESCS:[Ljava/lang/String;

    invoke-static {p0}, Lcom/termux/app/ux/UxDarkModeHelper;->pick(Landroid/content/Context;)I

    move-result v9

    aget-object v8, v8, v9

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 145
    const-string v8, "UxCardBody"

    const/high16 v9, 0x41400000    # 12.0f

    invoke-static {p0, v0, v8, v9, v1}, Lcom/termux/app/ux/UxDarkModeHelper;->style(Landroid/content/Context;Landroid/widget/TextView;Ljava/lang/String;FI)V

    .line 147
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x1

    const/4 v9, -0x2

    invoke-direct {v1, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 148
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 149
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v1, v4, v9, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 151
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 152
    const/high16 v4, 0x41500000    # 13.0f

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 153
    const/16 v4, 0x11

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 154
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 155
    invoke-static {p0}, Lcom/termux/app/ux/UxDarkModeHelper;->pillText(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 156
    const/16 v4, 0xc

    invoke-static {p0, v4}, Lcom/termux/app/ux/UxDarkModeHelper;->dp(Landroid/content/Context;I)I

    move-result v5

    const/4 v7, 0x7

    invoke-static {p0, v7}, Lcom/termux/app/ux/UxDarkModeHelper;->dp(Landroid/content/Context;I)I

    move-result v10

    invoke-static {p0, v4}, Lcom/termux/app/ux/UxDarkModeHelper;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-static {p0, v7}, Lcom/termux/app/ux/UxDarkModeHelper;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-virtual {v1, v5, v10, v4, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 157
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 158
    const/16 v5, 0xa

    invoke-static {p0, v5}, Lcom/termux/app/ux/UxDarkModeHelper;->dp(Landroid/content/Context;I)I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {v4, v7}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 159
    const v7, 0xffffff

    and-int/2addr v2, v7

    const/high16 v7, 0x1f000000

    or-int/2addr v7, v2

    invoke-virtual {v4, v7}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 160
    invoke-static {p0, v6}, Lcom/termux/app/ux/UxDarkModeHelper;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-static {v6, v7}, Ljava/lang/Math;->max(II)I

    move-result v6

    const/high16 v7, 0x55000000

    or-int/2addr v2, v7

    invoke-virtual {v4, v6, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 161
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 163
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 164
    invoke-static {p0, v5}, Lcom/termux/app/ux/UxDarkModeHelper;->dp(Landroid/content/Context;I)I

    move-result v4

    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 165
    invoke-virtual {v3, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 167
    new-instance v2, Lcom/termux/app/ux/UxDarkModeHelper$1;

    invoke-direct {v2, p0, v1, v0}, Lcom/termux/app/ux/UxDarkModeHelper$1;-><init>(Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/TextView;)V

    .line 178
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 179
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 181
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v3, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 182
    return-void
.end method

.method private static dp(Landroid/content/Context;I)I
    .locals 0

    .line 323
    int-to-float p1, p1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float p1, p1, p0

    const/high16 p0, 0x3f000000    # 0.5f

    add-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method

.method public static forceDark(Landroid/content/Context;)Z
    .locals 1

    .line 80
    invoke-static {p0}, Lcom/termux/app/ux/UxDarkModeHelper;->pick(Landroid/content/Context;)I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static id(Landroid/content/Context;Ljava/lang/String;)I
    .locals 2

    .line 327
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "id"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p1, v1, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static install(Landroid/app/Activity;Landroid/view/View;)V
    .locals 3

    .line 97
    const-string v0, "ux_dark_card_v2"

    if-eqz p0, :cond_5

    if-nez p1, :cond_0

    goto :goto_1

    .line 101
    :cond_0
    :try_start_0
    const-string v1, "ux_settings_dark_mode"

    invoke-static {p0, v1}, Lcom/termux/app/ux/UxDarkModeHelper;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 102
    instance-of v1, p1, Landroid/widget/CompoundButton;

    if-nez v1, :cond_1

    .line 103
    return-void

    .line 105
    :cond_1
    check-cast p1, Landroid/widget/CompoundButton;

    .line 106
    invoke-virtual {p1}, Landroid/widget/CompoundButton;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/view/ViewGroup;

    if-nez v1, :cond_2

    .line 107
    return-void

    .line 109
    :cond_2
    invoke-virtual {p1}, Landroid/widget/CompoundButton;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    .line 110
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    instance-of v2, v2, Landroid/view/ViewGroup;

    if-nez v2, :cond_3

    .line 111
    return-void

    .line 113
    :cond_3
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    .line 114
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getTag()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 115
    return-void

    .line 117
    :cond_4
    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->setTag(Ljava/lang/Object;)V

    .line 120
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 121
    invoke-virtual {v1}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 122
    invoke-static {p0, v1}, Lcom/termux/app/ux/UxDarkModeHelper;->buildRow(Landroid/app/Activity;Landroid/view/ViewGroup;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 124
    goto :goto_0

    .line 123
    :catchall_0
    move-exception p0

    .line 125
    :goto_0
    return-void

    .line 98
    :cond_5
    :goto_1
    return-void
.end method

.method public static nightMode(Landroid/content/Context;)I
    .locals 2

    .line 85
    invoke-static {p0}, Lcom/termux/app/ux/UxDarkModeHelper;->pick(Landroid/content/Context;)I

    move-result p0

    .line 86
    const/4 v0, 0x2

    const/4 v1, 0x1

    if-ne p0, v1, :cond_0

    .line 87
    return v0

    .line 89
    :cond_0
    if-ne p0, v0, :cond_1

    .line 90
    return v1

    .line 92
    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method private static p(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 60
    const-string v0, "termux_shell_prefs"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method private static pick(Landroid/content/Context;)I
    .locals 3

    .line 65
    invoke-static {p0}, Lcom/termux/app/ux/UxDarkModeHelper;->p(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 66
    const-string v0, "force_dark"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    .line 67
    return v2

    .line 69
    :cond_0
    const-string v0, "follow_system_dark"

    invoke-interface {p0, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x2

    :goto_0
    return v1
.end method

.method private static pillText(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 185
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/termux/app/ux/UxDarkModeHelper;->LABELS:[Ljava/lang/String;

    invoke-static {p0}, Lcom/termux/app/ux/UxDarkModeHelper;->pick(Landroid/content/Context;)I

    move-result p0

    aget-object p0, v1, p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "  \u25be"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static selectableBg(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    .locals 4

    .line 291
    :try_start_0
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 292
    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const v2, 0x101030e

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v0, v3}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result v1

    if-eqz v1, :cond_0

    iget v1, v0, Landroid/util/TypedValue;->resourceId:I

    if-eqz v1, :cond_0

    .line 294
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    iget v0, v0, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 297
    :cond_0
    goto :goto_0

    .line 296
    :catchall_0
    move-exception p0

    .line 298
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static setPick(Landroid/content/Context;I)V
    .locals 4

    .line 73
    invoke-static {p0}, Lcom/termux/app/ux/UxDarkModeHelper;->p(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ne p1, v1, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 74
    :goto_0
    const-string v3, "force_dark"

    invoke-interface {p0, v3, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    if-nez p1, :cond_1

    const/4 v0, 0x1

    .line 75
    :cond_1
    const-string p1, "follow_system_dark"

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 76
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 77
    return-void
.end method

.method private static showMenu(Landroid/app/Activity;Landroid/view/View;Ljava/lang/Runnable;)V
    .locals 16

    .line 190
    move-object/from16 v0, p0

    const-string v1, "uxSurface"

    const/4 v2, -0x1

    invoke-static {v0, v1, v2}, Lcom/termux/app/ux/UxDarkModeHelper;->themeColor(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v1

    .line 191
    const-string v3, "uxDivider"

    const v4, 0x1f808080

    invoke-static {v0, v3, v4}, Lcom/termux/app/ux/UxDarkModeHelper;->themeColor(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v3

    .line 192
    const-string v4, "uxText"

    const v5, -0xeeeeef

    invoke-static {v0, v4, v5}, Lcom/termux/app/ux/UxDarkModeHelper;->themeColor(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v4

    .line 193
    const-string v5, "colorPrimary"

    const v6, -0xc28101

    invoke-static {v0, v5, v6}, Lcom/termux/app/ux/UxDarkModeHelper;->themeColor(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v5

    .line 195
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 196
    const/4 v7, 0x1

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 197
    new-instance v8, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v8}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 198
    const/16 v9, 0xe

    invoke-static {v0, v9}, Lcom/termux/app/ux/UxDarkModeHelper;->dp(Landroid/content/Context;I)I

    move-result v9

    int-to-float v9, v9

    invoke-virtual {v8, v9}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 199
    invoke-virtual {v8, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 200
    invoke-static {v0, v7}, Lcom/termux/app/ux/UxDarkModeHelper;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-static {v7, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-virtual {v8, v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 201
    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 202
    const/4 v1, 0x6

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxDarkModeHelper;->dp(Landroid/content/Context;I)I

    move-result v3

    .line 203
    const/4 v8, 0x0

    invoke-virtual {v6, v8, v3, v8, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 205
    new-instance v3, Landroid/widget/PopupWindow;

    const/4 v9, -0x2

    invoke-direct {v3, v6, v9, v9, v7}, Landroid/widget/PopupWindow;-><init>(Landroid/view/View;IIZ)V

    .line 206
    new-instance v10, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v10, v8}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v3, v10}, Landroid/widget/PopupWindow;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 207
    invoke-virtual {v3, v7}, Landroid/widget/PopupWindow;->setOutsideTouchable(Z)V

    .line 208
    invoke-virtual {v3, v7}, Landroid/widget/PopupWindow;->setFocusable(Z)V

    .line 209
    const/16 v10, 0xa

    invoke-static {v0, v10}, Lcom/termux/app/ux/UxDarkModeHelper;->dp(Landroid/content/Context;I)I

    move-result v10

    int-to-float v10, v10

    invoke-virtual {v3, v10}, Landroid/widget/PopupWindow;->setElevation(F)V

    .line 211
    invoke-static {v0}, Lcom/termux/app/ux/UxDarkModeHelper;->pick(Landroid/content/Context;)I

    move-result v10

    .line 212
    const/4 v11, 0x0

    :goto_0
    sget-object v12, Lcom/termux/app/ux/UxDarkModeHelper;->LABELS:[Ljava/lang/String;

    array-length v12, v12

    if-ge v11, v12, :cond_5

    .line 213
    nop

    .line 214
    if-ne v11, v10, :cond_0

    const/4 v12, 0x1

    goto :goto_1

    :cond_0
    const/4 v12, 0x0

    .line 216
    :goto_1
    new-instance v13, Landroid/widget/LinearLayout;

    invoke-direct {v13, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 217
    invoke-virtual {v13, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 218
    const/16 v14, 0x10

    invoke-virtual {v13, v14}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 219
    const/16 v14, 0xc

    invoke-static {v0, v14}, Lcom/termux/app/ux/UxDarkModeHelper;->dp(Landroid/content/Context;I)I

    move-result v14

    const/16 v15, 0xb

    invoke-static {v0, v15}, Lcom/termux/app/ux/UxDarkModeHelper;->dp(Landroid/content/Context;I)I

    move-result v7

    const/16 v1, 0x14

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxDarkModeHelper;->dp(Landroid/content/Context;I)I

    move-result v8

    invoke-static {v0, v15}, Lcom/termux/app/ux/UxDarkModeHelper;->dp(Landroid/content/Context;I)I

    move-result v15

    invoke-virtual {v13, v14, v7, v8, v15}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 221
    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 222
    if-eqz v12, :cond_1

    const-string v8, "\u2713"

    goto :goto_2

    :cond_1
    const-string v8, ""

    :goto_2
    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 223
    const/high16 v8, 0x41500000    # 13.0f

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 224
    invoke-virtual {v7, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 225
    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxDarkModeHelper;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-direct {v14, v1, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v13, v7, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 227
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 228
    sget-object v7, Lcom/termux/app/ux/UxDarkModeHelper;->LABELS:[Ljava/lang/String;

    aget-object v7, v7, v11

    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 229
    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 230
    if-eqz v12, :cond_2

    move v7, v5

    goto :goto_3

    :cond_2
    move v7, v4

    :goto_3
    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 231
    if-eqz v12, :cond_3

    .line 232
    sget-object v7, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 234
    :cond_3
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v13, v1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 236
    invoke-static {v0}, Lcom/termux/app/ux/UxDarkModeHelper;->selectableBg(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 237
    if-eqz v1, :cond_4

    .line 238
    invoke-virtual {v13, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 240
    :cond_4
    new-instance v1, Lcom/termux/app/ux/UxDarkModeHelper$2;

    move-object/from16 v7, p2

    invoke-direct {v1, v0, v11, v3, v7}, Lcom/termux/app/ux/UxDarkModeHelper$2;-><init>(Landroid/app/Activity;ILandroid/widget/PopupWindow;Ljava/lang/Runnable;)V

    invoke-virtual {v13, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 252
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v2, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v13, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 212
    add-int/lit8 v11, v11, 0x1

    const/4 v1, 0x6

    const/4 v7, 0x1

    const/4 v8, 0x0

    goto/16 :goto_0

    .line 255
    :cond_5
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getWidth()I

    move-result v1

    const/16 v2, 0x98

    invoke-static {v0, v2}, Lcom/termux/app/ux/UxDarkModeHelper;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 256
    const/high16 v2, -0x80000000

    invoke-static {v1, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    .line 257
    const/4 v4, 0x0

    invoke-static {v4, v4}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v5

    .line 256
    invoke-virtual {v6, v2, v5}, Landroid/widget/LinearLayout;->measure(II)V

    .line 258
    invoke-virtual {v3, v1}, Landroid/widget/PopupWindow;->setWidth(I)V

    .line 260
    const/4 v1, 0x6

    :try_start_0
    invoke-static {v0, v1}, Lcom/termux/app/ux/UxDarkModeHelper;->dp(Landroid/content/Context;I)I

    move-result v0

    move-object/from16 v1, p1

    invoke-virtual {v3, v1, v4, v0}, Landroid/widget/PopupWindow;->showAsDropDown(Landroid/view/View;II)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 262
    goto :goto_4

    .line 261
    :catchall_0
    move-exception v0

    .line 263
    :goto_4
    return-void
.end method

.method private static style(Landroid/content/Context;Landroid/widget/TextView;Ljava/lang/String;FI)V
    .locals 2

    .line 277
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "style"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p2, v1, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    .line 278
    if-eqz p0, :cond_0

    .line 280
    :try_start_0
    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setTextAppearance(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 281
    return-void

    .line 282
    :catchall_0
    move-exception p0

    .line 285
    :cond_0
    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 286
    invoke-virtual {p1, p4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 287
    return-void
.end method

.method private static themeColor(Landroid/content/Context;Ljava/lang/String;I)I
    .locals 3

    .line 303
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "attr"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 304
    if-nez p1, :cond_0

    .line 305
    return p2

    .line 307
    :cond_0
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 308
    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, p1, v0, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 309
    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1c

    if-lt p1, v1, :cond_1

    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1f

    if-gt p1, v1, :cond_1

    .line 311
    iget p0, v0, Landroid/util/TypedValue;->data:I

    return p0

    .line 313
    :cond_1
    iget p1, v0, Landroid/util/TypedValue;->resourceId:I

    if-eqz p1, :cond_2

    .line 314
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    iget p1, v0, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getColor(I)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 318
    :cond_2
    goto :goto_0

    .line 317
    :catchall_0
    move-exception p0

    .line 319
    :goto_0
    return p2
.end method
