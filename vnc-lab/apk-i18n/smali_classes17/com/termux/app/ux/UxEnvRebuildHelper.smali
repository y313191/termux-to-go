.class public final Lcom/termux/app/ux/UxEnvRebuildHelper;
.super Ljava/lang/Object;
.source "UxEnvRebuildHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/termux/app/ux/UxEnvRebuildHelper$Task;
    }
.end annotation


# static fields
.field private static final KEEP_IN_HOME:[Ljava/lang/String;

.field private static final SHELL_CONFIG:[Ljava/lang/String;

.field private static final TAG_DONE:Ljava/lang/String; = "ux_env_rebuild_card"


# direct methods
.method static constructor <clinit>()V
    .locals 18

    .line 33
    const-string v0, ".termux_bootstrap"

    const-string v1, ".termux_authinfo"

    const-string v2, ".ssh"

    const-string v3, ".uxssh"

    const-string v4, ".termux"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/termux/app/ux/UxEnvRebuildHelper;->KEEP_IN_HOME:[Ljava/lang/String;

    .line 37
    const-string v16, ".lesshst"

    const-string v17, ".gitconfig"

    const-string v1, ".bashrc"

    const-string v2, ".bash_profile"

    const-string v3, ".bash_login"

    const-string v4, ".profile"

    const-string v5, ".bash_logout"

    const-string v6, ".bash_history"

    const-string v7, ".zshrc"

    const-string v8, ".zprofile"

    const-string v9, ".zshenv"

    const-string v10, ".zsh_history"

    const-string v11, ".zsh_sessions"

    const-string v12, ".viminfo"

    const-string v13, ".wget-hsts"

    const-string v14, ".python_history"

    const-string v15, ".node_repl_history"

    filled-new-array/range {v1 .. v17}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/termux/app/ux/UxEnvRebuildHelper;->SHELL_CONFIG:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    return-void
.end method

.method static synthetic access$000(Landroid/app/Activity;)V
    .locals 0

    .line 28
    invoke-static {p0}, Lcom/termux/app/ux/UxEnvRebuildHelper;->reinstallBootstrap(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic access$100(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Runnable;)V
    .locals 0

    .line 28
    invoke-static/range {p0 .. p5}, Lcom/termux/app/ux/UxEnvRebuildHelper;->confirm(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Runnable;)V

    return-void
.end method

.method static synthetic access$200(Landroid/app/Activity;)Ljava/lang/String;
    .locals 0

    .line 28
    invoke-static {p0}, Lcom/termux/app/ux/UxEnvRebuildHelper;->cleanShellConfig(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300(Landroid/app/Activity;Lcom/termux/app/ux/UxEnvRebuildHelper$Task;)V
    .locals 0

    .line 28
    invoke-static {p0, p1}, Lcom/termux/app/ux/UxEnvRebuildHelper;->execute(Landroid/app/Activity;Lcom/termux/app/ux/UxEnvRebuildHelper$Task;)V

    return-void
.end method

.method static synthetic access$400(Landroid/app/Activity;)Ljava/lang/String;
    .locals 0

    .line 28
    invoke-static {p0}, Lcom/termux/app/ux/UxEnvRebuildHelper;->repairPackages(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$500(Landroid/app/Activity;)Ljava/lang/String;
    .locals 0

    .line 28
    invoke-static {p0}, Lcom/termux/app/ux/UxEnvRebuildHelper;->resetHome(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$600(Ljava/io/File;)I
    .locals 0

    .line 28
    invoke-static {p0}, Lcom/termux/app/ux/UxEnvRebuildHelper;->deleteRec(Ljava/io/File;)I

    move-result p0

    return p0
.end method

.method static synthetic access$700(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 28
    invoke-static {p0, p1, p2}, Lcom/termux/app/ux/UxEnvRebuildHelper;->showDone(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$800(Landroid/app/Activity;)V
    .locals 0

    .line 28
    invoke-static {p0}, Lcom/termux/app/ux/UxEnvRebuildHelper;->restartApp(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic access$900(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 28
    invoke-static {p0}, Lcom/termux/app/ux/UxEnvRebuildHelper;->firstLine(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static buildCard(Landroid/app/Activity;)Landroid/view/View;
    .locals 13

    .line 101
    const-string v0, "uxSurface"

    const/4 v1, -0x1

    invoke-static {p0, v0, v1}, Lcom/termux/app/ux/UxEnvRebuildHelper;->themeColor(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result v0

    .line 102
    const-string v2, "uxDivider"

    const v3, -0x191714

    invoke-static {p0, v2, v3}, Lcom/termux/app/ux/UxEnvRebuildHelper;->themeColor(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result v2

    .line 103
    const-string v3, "uxText"

    const v4, -0xeeebe8

    invoke-static {p0, v3, v4}, Lcom/termux/app/ux/UxEnvRebuildHelper;->themeColor(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result v3

    .line 104
    const-string v4, "uxTextSecondary"

    const v5, -0x948d80

    invoke-static {p0, v4, v5}, Lcom/termux/app/ux/UxEnvRebuildHelper;->themeColor(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result v4

    .line 105
    const-string v5, "colorPrimary"

    const v6, -0xc47d0a

    invoke-static {p0, v5, v6}, Lcom/termux/app/ux/UxEnvRebuildHelper;->themeColor(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result v5

    .line 106
    nop

    .line 108
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 109
    const/4 v7, 0x1

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 110
    const/16 v8, 0x10

    invoke-static {p0, v8}, Lcom/termux/app/ux/UxEnvRebuildHelper;->dp(Landroid/app/Activity;I)I

    move-result v9

    invoke-static {p0, v8}, Lcom/termux/app/ux/UxEnvRebuildHelper;->dp(Landroid/app/Activity;I)I

    move-result v10

    invoke-static {p0, v8}, Lcom/termux/app/ux/UxEnvRebuildHelper;->dp(Landroid/app/Activity;I)I

    move-result v11

    const/16 v12, 0x8

    invoke-static {p0, v12}, Lcom/termux/app/ux/UxEnvRebuildHelper;->dp(Landroid/app/Activity;I)I

    move-result v12

    invoke-virtual {v6, v9, v10, v11, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 111
    invoke-static {p0, v0, v8, v7, v2}, Lcom/termux/app/ux/UxEnvRebuildHelper;->round(Landroid/app/Activity;IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 113
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 114
    const-string v7, "\u73af\u5883\u91cd\u5efa"

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 115
    const/high16 v7, 0x41700000    # 15.0f

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 116
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 117
    const-string v3, "sans-serif-medium"

    const/4 v7, 0x0

    invoke-static {v3, v7}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 118
    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 120
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 121
    const-string v3, "\u73af\u5883\u5d29\u4e86\u6216\u60f3\u91cd\u65b0\u6d4b\u8bd5\u65f6\u7528\uff0c\u4e0d\u5fc5\u6e05\u7a7a\u5e94\u7528\u6570\u636e"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 122
    const/high16 v3, 0x41380000    # 11.5f

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 123
    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 124
    const/4 v3, 0x3

    invoke-static {p0, v3}, Lcom/termux/app/ux/UxEnvRebuildHelper;->dp(Landroid/app/Activity;I)I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v0, v3, v4}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 125
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v3, v1, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 126
    const/4 v1, 0x4

    invoke-static {p0, v1}, Lcom/termux/app/ux/UxEnvRebuildHelper;->dp(Landroid/app/Activity;I)I

    move-result v1

    iput v1, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 127
    const/4 v1, 0x6

    invoke-static {p0, v1}, Lcom/termux/app/ux/UxEnvRebuildHelper;->dp(Landroid/app/Activity;I)I

    move-result v1

    iput v1, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 128
    invoke-virtual {v6, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 130
    new-instance v0, Lcom/termux/app/ux/UxEnvRebuildHelper$1;

    invoke-direct {v0, p0, v5}, Lcom/termux/app/ux/UxEnvRebuildHelper$1;-><init>(Landroid/app/Activity;I)V

    const-string v1, "\u91cd\u88c5\u57fa\u7840\u73af\u5883"

    const-string v3, "\u91cd\u89e3\u538b\u81ea\u5e26 bootstrap\uff0c\u4fee\u590d\u547d\u4ee4\u4e22\u5931\u4e0e pkg \u635f\u574f"

    invoke-static {p0, v1, v3, v5, v0}, Lcom/termux/app/ux/UxEnvRebuildHelper;->row(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Runnable;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 145
    invoke-static {p0, v2}, Lcom/termux/app/ux/UxEnvRebuildHelper;->divider(Landroid/app/Activity;I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 147
    new-instance v0, Lcom/termux/app/ux/UxEnvRebuildHelper$2;

    invoke-direct {v0, p0, v5}, Lcom/termux/app/ux/UxEnvRebuildHelper$2;-><init>(Landroid/app/Activity;I)V

    const-string v1, "\u6e05\u7406\u7ec8\u7aef\u914d\u7f6e"

    const-string v3, "\u5220\u9664 dotfiles \u4e0e\u5386\u53f2\uff0c\u6062\u590d\u9ed8\u8ba4\u7ec8\u7aef\u914d\u7f6e"

    invoke-static {p0, v1, v3, v5, v0}, Lcom/termux/app/ux/UxEnvRebuildHelper;->row(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Runnable;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 165
    invoke-static {p0, v2}, Lcom/termux/app/ux/UxEnvRebuildHelper;->divider(Landroid/app/Activity;I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 167
    new-instance v0, Lcom/termux/app/ux/UxEnvRebuildHelper$3;

    invoke-direct {v0, p0, v5}, Lcom/termux/app/ux/UxEnvRebuildHelper$3;-><init>(Landroid/app/Activity;I)V

    const-string v1, "\u4fee\u590d\u8f6f\u4ef6\u5305\u73af\u5883"

    const-string v3, "\u6e05\u7406 apt \u7f13\u5b58\u4e0e dpkg \u9501"

    invoke-static {p0, v1, v3, v5, v0}, Lcom/termux/app/ux/UxEnvRebuildHelper;->row(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Runnable;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 185
    invoke-static {p0, v2}, Lcom/termux/app/ux/UxEnvRebuildHelper;->divider(Landroid/app/Activity;I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 187
    new-instance v0, Lcom/termux/app/ux/UxEnvRebuildHelper$4;

    const v1, -0x1ab7b3

    invoke-direct {v0, p0, v1}, Lcom/termux/app/ux/UxEnvRebuildHelper$4;-><init>(Landroid/app/Activity;I)V

    const-string v2, "\u91cd\u7f6e\u5bb6\u76ee\u5f55"

    const-string v3, "\u6e05\u7a7a ~\uff0c\u4fdd\u7559 .ssh / .uxssh / .termux"

    invoke-static {p0, v2, v3, v1, v0}, Lcom/termux/app/ux/UxEnvRebuildHelper;->row(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Runnable;)Landroid/view/View;

    move-result-object p0

    invoke-virtual {v6, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 205
    return-object v6
.end method

.method private static cleanShellConfig(Landroid/app/Activity;)Ljava/lang/String;
    .locals 6

    .line 363
    invoke-static {p0}, Lcom/termux/app/ux/UxEnvRebuildHelper;->home(Landroid/app/Activity;)Ljava/io/File;

    move-result-object v0

    .line 364
    if-nez v0, :cond_0

    .line 365
    const-string p0, "\u627e\u4e0d\u5230 Termux \u5bb6\u76ee\u5f55"

    return-object p0

    .line 367
    :cond_0
    nop

    .line 368
    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    sget-object v4, Lcom/termux/app/ux/UxEnvRebuildHelper;->SHELL_CONFIG:[Ljava/lang/String;

    array-length v4, v4

    if-ge v2, v4, :cond_1

    .line 369
    new-instance v4, Ljava/io/File;

    sget-object v5, Lcom/termux/app/ux/UxEnvRebuildHelper;->SHELL_CONFIG:[Ljava/lang/String;

    aget-object v5, v5, v2

    invoke-direct {v4, v0, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v4}, Lcom/termux/app/ux/UxEnvRebuildHelper;->deleteRec(Ljava/io/File;)I

    move-result v4

    add-int/2addr v3, v4

    .line 368
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 371
    :cond_1
    new-instance v2, Ljava/io/File;

    const-string v4, ".termux"

    invoke-direct {v2, v0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v2}, Lcom/termux/app/ux/UxEnvRebuildHelper;->deleteChildren(Ljava/io/File;)I

    move-result v0

    add-int/2addr v3, v0

    .line 372
    nop

    .line 374
    :try_start_0
    invoke-static {p0}, Lcom/termux/app/ux/DefaultTermuxConfig;->restore(Landroid/content/Context;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 376
    goto :goto_1

    .line 375
    :catchall_0
    move-exception p0

    .line 377
    :goto_1
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u5df2\u6e05\u7406 "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " \u9879\uff0c\u7ec8\u7aef\u914d\u7f6e"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    if-eqz v1, :cond_2

    const-string v0, "\u5df2\u6062\u590d\u9ed8\u8ba4"

    goto :goto_2

    :cond_2
    const-string v0, "\u5df2\u5220\u9664"

    :goto_2
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\u3002"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static confirm(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Runnable;)V
    .locals 1

    .line 499
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 500
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 501
    invoke-virtual {p0, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    new-instance p1, Lcom/termux/app/ux/UxEnvRebuildHelper$10;

    invoke-direct {p1, p5}, Lcom/termux/app/ux/UxEnvRebuildHelper$10;-><init>(Ljava/lang/Runnable;)V

    .line 502
    invoke-virtual {p0, p3, p1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 507
    const-string p1, "\u53d6\u6d88"

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 508
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    .line 509
    invoke-virtual {p0}, Landroid/app/AlertDialog;->show()V

    .line 511
    const/4 p1, -0x1

    :try_start_0
    invoke-virtual {p0, p1}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p0

    invoke-virtual {p0, p4}, Landroid/widget/Button;->setTextColor(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 513
    goto :goto_0

    .line 512
    :catchall_0
    move-exception p0

    .line 514
    :goto_0
    return-void
.end method

.method private static containerOf(Landroid/view/View;)Landroid/view/ViewGroup;
    .locals 2

    .line 88
    const/4 v0, 0x0

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/view/ViewGroup;

    if-nez v1, :cond_0

    goto :goto_0

    .line 91
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    check-cast p0, Landroid/view/ViewGroup;

    .line 92
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/view/ViewGroup;

    if-eqz v1, :cond_1

    .line 93
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    check-cast p0, Landroid/view/ViewGroup;

    return-object p0

    .line 95
    :cond_1
    return-object v0

    .line 89
    :cond_2
    :goto_0
    return-object v0
.end method

.method private static deleteChildren(Ljava/io/File;)I
    .locals 3

    .line 562
    const/4 v0, 0x0

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 565
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    .line 566
    if-nez p0, :cond_1

    .line 567
    return v0

    .line 569
    :cond_1
    nop

    .line 570
    const/4 v1, 0x0

    :goto_0
    array-length v2, p0

    if-ge v0, v2, :cond_2

    .line 571
    aget-object v2, p0, v0

    invoke-static {v2}, Lcom/termux/app/ux/UxEnvRebuildHelper;->deleteRec(Ljava/io/File;)I

    move-result v2

    add-int/2addr v1, v2

    .line 570
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 573
    :cond_2
    return v1

    .line 563
    :cond_3
    :goto_1
    return v0
.end method

.method private static deleteFile(Ljava/io/File;)I
    .locals 0

    .line 577
    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/termux/app/ux/UxBootstrapGate;->wipe(Ljava/lang/String;)I

    move-result p0

    :goto_0
    return p0
.end method

.method private static deleteRec(Ljava/io/File;)I
    .locals 0

    .line 555
    if-nez p0, :cond_0

    .line 556
    const/4 p0, 0x0

    return p0

    .line 558
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/termux/app/ux/UxBootstrapGate;->wipe(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private static divider(Landroid/app/Activity;I)Landroid/view/View;
    .locals 3

    .line 253
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 254
    invoke-virtual {v0, p1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 255
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, 0x1

    invoke-static {p0, v1}, Lcom/termux/app/ux/UxEnvRebuildHelper;->dp(Landroid/app/Activity;I)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    const/4 v2, -0x1

    invoke-direct {p1, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 256
    const/4 v1, 0x2

    invoke-static {p0, v1}, Lcom/termux/app/ux/UxEnvRebuildHelper;->dp(Landroid/app/Activity;I)I

    move-result v2

    iput v2, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 257
    invoke-static {p0, v1}, Lcom/termux/app/ux/UxEnvRebuildHelper;->dp(Landroid/app/Activity;I)I

    move-result p0

    iput p0, p1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 258
    invoke-virtual {v0, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 259
    return-object v0
.end method

.method private static dp(Landroid/app/Activity;I)I
    .locals 1

    .line 632
    if-nez p1, :cond_0

    .line 633
    const/4 p0, 0x0

    return p0

    .line 635
    :cond_0
    int-to-float p1, p1

    .line 636
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    .line 635
    const/4 v0, 0x1

    invoke-static {v0, p1, p0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private static execute(Landroid/app/Activity;Lcom/termux/app/ux/UxEnvRebuildHelper$Task;)V
    .locals 2

    .line 445
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/termux/app/ux/UxEnvRebuildHelper$9;

    invoke-direct {v1, p1, p0}, Lcom/termux/app/ux/UxEnvRebuildHelper$9;-><init>(Lcom/termux/app/ux/UxEnvRebuildHelper$Task;Landroid/app/Activity;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 485
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 486
    return-void
.end method

.method private static firstLine(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 490
    if-nez p0, :cond_0

    .line 491
    const-string p0, ""

    return-object p0

    .line 493
    :cond_0
    const/16 v0, 0xa

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 494
    if-lez v0, :cond_1

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_1
    return-object p0
.end method

.method private static home(Landroid/app/Activity;)Ljava/io/File;
    .locals 3

    .line 519
    const/4 v0, 0x0

    :try_start_0
    instance-of v1, p0, Lcom/termux/app/ux/UxShellActivity;

    if-nez v1, :cond_0

    .line 520
    return-object v0

    .line 522
    :cond_0
    check-cast p0, Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {p0}, Lcom/termux/app/ux/UxShellActivity;->getTermuxHomePath()Ljava/lang/String;

    move-result-object p0

    .line 523
    if-nez p0, :cond_1

    .line 524
    return-object v0

    .line 526
    :cond_1
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 527
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result p0

    if-nez p0, :cond_2

    .line 528
    return-object v0

    .line 530
    :cond_2
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    .line 531
    const-string v2, "/files/home"

    invoke-virtual {p0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p0, :cond_3

    .line 532
    return-object v0

    .line 534
    :cond_3
    return-object v1

    .line 535
    :catchall_0
    move-exception p0

    .line 536
    return-object v0
.end method

.method private static id(Landroid/app/Activity;Ljava/lang/String;)I
    .locals 2

    .line 582
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "id"

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p1, v1, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 583
    :catchall_0
    move-exception p0

    .line 584
    const/4 p0, 0x0

    return p0
.end method

.method public static install(Landroid/app/Activity;Landroid/view/View;)V
    .locals 10

    .line 50
    const-string v0, "ux_env_rebuild_card"

    if-eqz p0, :cond_8

    if-nez p1, :cond_0

    goto/16 :goto_5

    .line 58
    :cond_0
    :try_start_0
    const-string v1, "ux_settings_version"

    invoke-static {p0, v1}, Lcom/termux/app/ux/UxEnvRebuildHelper;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 59
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    instance-of v2, v2, Landroid/view/ViewGroup;

    if-eqz v2, :cond_1

    .line 60
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    .line 61
    :goto_0
    if-nez v2, :cond_2

    .line 62
    const-string v3, "ux_settings_restore"

    invoke-static {p0, v3}, Lcom/termux/app/ux/UxEnvRebuildHelper;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v3

    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 63
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    instance-of v3, v3, Landroid/view/ViewGroup;

    if-eqz v3, :cond_2

    .line 64
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    move-object v2, p1

    check-cast v2, Landroid/view/ViewGroup;

    .line 67
    :cond_2
    if-eqz v2, :cond_7

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getTag()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_3

    .line 70
    :cond_3
    instance-of p1, v2, Landroid/widget/ScrollView;

    if-eqz p1, :cond_4

    .line 71
    return-void

    .line 73
    :cond_4
    invoke-virtual {v2, v0}, Landroid/view/ViewGroup;->setTag(Ljava/lang/Object;)V

    .line 74
    invoke-static {p0}, Lcom/termux/app/ux/UxEnvRebuildHelper;->buildCard(Landroid/app/Activity;)Landroid/view/View;

    move-result-object p1

    .line 75
    if-eqz v1, :cond_5

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-ne v0, v2, :cond_5

    .line 76
    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v0

    goto :goto_1

    :cond_5
    const/4 v0, -0x1

    .line 77
    :goto_1
    if-ltz v0, :cond_6

    .line 78
    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v4, -0x1

    const/4 v5, -0x2

    const/4 v6, 0x0

    const/16 v7, 0x10

    move-object v3, p0

    invoke-static/range {v3 .. v9}, Lcom/termux/app/ux/UxEnvRebuildHelper;->marginLp(Landroid/app/Activity;IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p0

    invoke-virtual {v2, p1, v0, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    goto :goto_2

    .line 80
    :cond_6
    move-object v3, p0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v4, -0x1

    const/4 v5, -0x2

    const/4 v6, 0x0

    const/16 v7, 0x10

    invoke-static/range {v3 .. v9}, Lcom/termux/app/ux/UxEnvRebuildHelper;->marginLp(Landroid/app/Activity;IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p0

    invoke-virtual {v2, p1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 83
    :goto_2
    goto :goto_4

    .line 68
    :cond_7
    :goto_3
    return-void

    .line 82
    :catchall_0
    move-exception v0

    .line 84
    :goto_4
    return-void

    .line 51
    :cond_8
    :goto_5
    return-void
.end method

.method static isDark(Landroid/app/Activity;)Z
    .locals 1

    .line 641
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 p0, p0, 0x30

    const/16 v0, 0x20

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static keepInHome(Ljava/lang/String;)Z
    .locals 3

    .line 430
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    sget-object v2, Lcom/termux/app/ux/UxEnvRebuildHelper;->KEEP_IN_HOME:[Ljava/lang/String;

    array-length v2, v2

    if-ge v1, v2, :cond_1

    .line 431
    sget-object v2, Lcom/termux/app/ux/UxEnvRebuildHelper;->KEEP_IN_HOME:[Ljava/lang/String;

    aget-object v2, v2, v1

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 432
    const/4 p0, 0x1

    return p0

    .line 430
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 435
    :cond_1
    return v0
.end method

.method private static marginLp(Landroid/app/Activity;IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    .locals 1

    .line 626
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, p1, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 627
    invoke-static {p0, p3}, Lcom/termux/app/ux/UxEnvRebuildHelper;->dp(Landroid/app/Activity;I)I

    move-result p1

    invoke-static {p0, p4}, Lcom/termux/app/ux/UxEnvRebuildHelper;->dp(Landroid/app/Activity;I)I

    move-result p2

    invoke-static {p0, p5}, Lcom/termux/app/ux/UxEnvRebuildHelper;->dp(Landroid/app/Activity;I)I

    move-result p3

    invoke-static {p0, p6}, Lcom/termux/app/ux/UxEnvRebuildHelper;->dp(Landroid/app/Activity;I)I

    move-result p0

    invoke-virtual {v0, p1, p2, p3, p0}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 628
    return-object v0
.end method

.method private static prefixOf(Ljava/io/File;)Ljava/io/File;
    .locals 2

    .line 542
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p0

    .line 543
    if-nez p0, :cond_0

    .line 544
    const/4 p0, 0x0

    return-object p0

    .line 546
    :cond_0
    new-instance v0, Ljava/io/File;

    const-string v1, "usr"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private static reinstallBootstrap(Landroid/app/Activity;)V
    .locals 4

    .line 273
    invoke-static {p0}, Lcom/termux/app/ux/UxEnvRebuildHelper;->home(Landroid/app/Activity;)Ljava/io/File;

    move-result-object v0

    .line 274
    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-static {v0}, Lcom/termux/app/ux/UxEnvRebuildHelper;->prefixOf(Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    .line 275
    :goto_0
    if-nez v0, :cond_1

    .line 276
    const-string v0, "\u627e\u4e0d\u5230 $PREFIX\uff0c\u65e0\u6cd5\u91cd\u5efa"

    invoke-static {p0, v0}, Lcom/termux/app/ux/UxEnvRebuildHelper;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    .line 277
    return-void

    .line 279
    :cond_1
    new-instance v1, Landroid/app/ProgressDialog;

    invoke-direct {v1, p0}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    .line 280
    const-string v2, "\u6b63\u5728\u6e05\u7406 $PREFIX\u2026"

    invoke-virtual {v1, v2}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 281
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 282
    invoke-virtual {v1}, Landroid/app/ProgressDialog;->show()V

    .line 283
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/termux/app/ux/UxEnvRebuildHelper$6;

    invoke-direct {v3, v0, p0, v1}, Lcom/termux/app/ux/UxEnvRebuildHelper$6;-><init>(Ljava/io/File;Landroid/app/Activity;Landroid/app/ProgressDialog;)V

    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 316
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 317
    return-void
.end method

.method private static repairPackages(Landroid/app/Activity;)Ljava/lang/String;
    .locals 3

    .line 383
    invoke-static {p0}, Lcom/termux/app/ux/UxEnvRebuildHelper;->home(Landroid/app/Activity;)Ljava/io/File;

    move-result-object p0

    .line 384
    if-nez p0, :cond_0

    .line 385
    const-string p0, "\u627e\u4e0d\u5230 Termux \u5bb6\u76ee\u5f55"

    return-object p0

    .line 387
    :cond_0
    invoke-static {p0}, Lcom/termux/app/ux/UxEnvRebuildHelper;->prefixOf(Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    .line 388
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_1

    goto/16 :goto_0

    .line 391
    :cond_1
    nop

    .line 392
    new-instance v0, Ljava/io/File;

    const-string v1, "var/cache/apt"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/termux/app/ux/UxEnvRebuildHelper;->deleteChildren(Ljava/io/File;)I

    move-result v0

    add-int/lit8 v0, v0, 0x0

    .line 393
    new-instance v1, Ljava/io/File;

    const-string v2, "var/lib/apt/lists"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v1}, Lcom/termux/app/ux/UxEnvRebuildHelper;->deleteChildren(Ljava/io/File;)I

    move-result v1

    add-int/2addr v0, v1

    .line 394
    new-instance v1, Ljava/io/File;

    const-string v2, "var/lib/dpkg/updates"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v1}, Lcom/termux/app/ux/UxEnvRebuildHelper;->deleteChildren(Ljava/io/File;)I

    move-result v1

    add-int/2addr v0, v1

    .line 395
    new-instance v1, Ljava/io/File;

    const-string v2, "var/lib/dpkg/lock.d"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v1}, Lcom/termux/app/ux/UxEnvRebuildHelper;->deleteChildren(Ljava/io/File;)I

    move-result v1

    add-int/2addr v0, v1

    .line 396
    new-instance v1, Ljava/io/File;

    const-string v2, "var/lib/dpkg/lock"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v1}, Lcom/termux/app/ux/UxEnvRebuildHelper;->deleteFile(Ljava/io/File;)I

    move-result v1

    add-int/2addr v0, v1

    .line 397
    new-instance v1, Ljava/io/File;

    const-string v2, "var/lib/dpkg/lock-frontend"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v1}, Lcom/termux/app/ux/UxEnvRebuildHelper;->deleteFile(Ljava/io/File;)I

    move-result v1

    add-int/2addr v0, v1

    .line 398
    new-instance v1, Ljava/io/File;

    const-string v2, "var/cache/apt/archives/lock"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v1}, Lcom/termux/app/ux/UxEnvRebuildHelper;->deleteFile(Ljava/io/File;)I

    move-result v1

    add-int/2addr v0, v1

    .line 399
    new-instance v1, Ljava/io/File;

    const-string v2, "var/lib/apt/lists/lock"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v1}, Lcom/termux/app/ux/UxEnvRebuildHelper;->deleteFile(Ljava/io/File;)I

    move-result v1

    add-int/2addr v0, v1

    .line 400
    new-instance v1, Ljava/io/File;

    const-string v2, "var/lib/dpkg/triggers/Lock"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v1}, Lcom/termux/app/ux/UxEnvRebuildHelper;->deleteFile(Ljava/io/File;)I

    move-result p0

    add-int/2addr v0, p0

    .line 401
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5df2\u6e05\u7406 "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " \u9879\u7f13\u5b58\u4e0e\u9501\u3002\u8bf7\u6267\u884c\uff1apkg update"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 389
    :cond_2
    :goto_0
    const-string p0, "\u627e\u4e0d\u5230 $PREFIX\uff0c\u73af\u5883\u53ef\u80fd\u5df2\u7ecf\u635f\u574f\uff0c\u5efa\u8bae\u91cd\u88c5\u5e94\u7528"

    return-object p0
.end method

.method private static resetHome(Landroid/app/Activity;)Ljava/lang/String;
    .locals 4

    .line 406
    invoke-static {p0}, Lcom/termux/app/ux/UxEnvRebuildHelper;->home(Landroid/app/Activity;)Ljava/io/File;

    move-result-object v0

    .line 407
    if-nez v0, :cond_0

    .line 408
    const-string p0, "\u627e\u4e0d\u5230 Termux \u5bb6\u76ee\u5f55"

    return-object p0

    .line 410
    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 411
    if-nez v0, :cond_1

    .line 412
    const-string p0, "\u8bfb\u53d6\u5bb6\u76ee\u5f55\u5931\u8d25"

    return-object p0

    .line 414
    :cond_1
    nop

    .line 415
    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    array-length v3, v0

    if-ge v1, v3, :cond_3

    .line 416
    aget-object v3, v0, v1

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    .line 417
    invoke-static {v3}, Lcom/termux/app/ux/UxEnvRebuildHelper;->keepInHome(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 418
    goto :goto_1

    .line 420
    :cond_2
    aget-object v3, v0, v1

    invoke-static {v3}, Lcom/termux/app/ux/UxEnvRebuildHelper;->deleteRec(Ljava/io/File;)I

    move-result v3

    add-int/2addr v2, v3

    .line 415
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 423
    :cond_3
    :try_start_0
    invoke-static {p0}, Lcom/termux/app/ux/DefaultTermuxConfig;->installIfNeeded(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 425
    goto :goto_2

    .line 424
    :catchall_0
    move-exception p0

    .line 426
    :goto_2
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u5bb6\u76ee\u5f55\u5df2\u91cd\u7f6e\uff0c\u5220\u9664 "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " \u9879\u3002SSH \u4e0e\u7ec8\u7aef\u914d\u7f6e\u5df2\u4fdd\u7559\u3002"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static restartApp(Landroid/app/Activity;)V
    .locals 1

    .line 322
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->finishAffinity()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 324
    goto :goto_0

    .line 323
    :catchall_0
    move-exception p0

    .line 325
    :goto_0
    new-instance p0, Ljava/lang/Thread;

    new-instance v0, Lcom/termux/app/ux/UxEnvRebuildHelper$7;

    invoke-direct {v0}, Lcom/termux/app/ux/UxEnvRebuildHelper$7;-><init>()V

    invoke-direct {p0, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 333
    invoke-virtual {p0}, Ljava/lang/Thread;->start()V

    .line 334
    return-void
.end method

.method private static round(Landroid/app/Activity;IIII)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 615
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 616
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 617
    invoke-static {p0, p2}, Lcom/termux/app/ux/UxEnvRebuildHelper;->dp(Landroid/app/Activity;I)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 618
    if-lez p3, :cond_0

    .line 619
    const/4 p1, 0x1

    invoke-static {p0, p3}, Lcom/termux/app/ux/UxEnvRebuildHelper;->dp(Landroid/app/Activity;I)I

    move-result p0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-virtual {v0, p0, p4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 621
    :cond_0
    return-object v0
.end method

.method private static row(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Runnable;)Landroid/view/View;
    .locals 8

    .line 210
    const-string v0, "uxText"

    const v1, -0xeeebe8

    invoke-static {p0, v0, v1}, Lcom/termux/app/ux/UxEnvRebuildHelper;->themeColor(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result v0

    .line 211
    const-string v1, "uxTextSecondary"

    const v2, -0x948d80

    invoke-static {p0, v1, v2}, Lcom/termux/app/ux/UxEnvRebuildHelper;->themeColor(Landroid/app/Activity;Ljava/lang/String;I)I

    move-result v1

    .line 213
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 214
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 215
    const/16 v4, 0x10

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 216
    const/16 v4, 0xa

    invoke-static {p0, v4}, Lcom/termux/app/ux/UxEnvRebuildHelper;->dp(Landroid/app/Activity;I)I

    move-result v5

    invoke-static {p0, v4}, Lcom/termux/app/ux/UxEnvRebuildHelper;->dp(Landroid/app/Activity;I)I

    move-result v4

    invoke-virtual {v2, v3, v5, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 217
    const/4 v4, 0x1

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 218
    new-instance v5, Landroid/graphics/drawable/RippleDrawable;

    const/16 v6, 0x1f

    invoke-static {p3, v6}, Lcom/termux/app/ux/UxEnvRebuildHelper;->withAlpha(II)I

    move-result v6

    invoke-static {v6}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v6

    const/4 v7, 0x0

    invoke-direct {v5, v6, v7, v7}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 219
    new-instance v5, Lcom/termux/app/ux/UxEnvRebuildHelper$5;

    invoke-direct {v5, p4}, Lcom/termux/app/ux/UxEnvRebuildHelper$5;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 225
    new-instance p4, Landroid/widget/LinearLayout;

    invoke-direct {p4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 226
    invoke-virtual {p4, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 227
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 228
    invoke-virtual {v4, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 229
    const/high16 p1, 0x41580000    # 13.5f

    invoke-virtual {v4, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 230
    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 231
    const-string p1, "sans-serif-medium"

    invoke-static {p1, v3}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v4, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 232
    invoke-virtual {p4, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 233
    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 234
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 235
    const/high16 p2, 0x41300000    # 11.0f

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 236
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 237
    const/4 p2, 0x2

    invoke-static {p0, p2}, Lcom/termux/app/ux/UxEnvRebuildHelper;->dp(Landroid/app/Activity;I)I

    move-result p2

    int-to-float p2, p2

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, p2, v0}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 238
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v4, -0x2

    invoke-direct {p2, v1, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 239
    const/4 v1, 0x3

    invoke-static {p0, v1}, Lcom/termux/app/ux/UxEnvRebuildHelper;->dp(Landroid/app/Activity;I)I

    move-result v1

    iput v1, p2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 240
    invoke-virtual {p4, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 241
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v3, v4, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, p4, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 243
    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 244
    const-string p2, "\u203a"

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 245
    const/high16 p2, 0x41900000    # 18.0f

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 246
    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 247
    const/16 p2, 0x8

    invoke-static {p0, p2}, Lcom/termux/app/ux/UxEnvRebuildHelper;->dp(Landroid/app/Activity;I)I

    move-result p0

    invoke-virtual {p1, p0, v3, v3, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 248
    invoke-virtual {v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 249
    return-object v2
.end method

.method private static showDone(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 346
    :try_start_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 347
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 348
    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string p2, "\u91cd\u542f\u5e94\u7528"

    new-instance v0, Lcom/termux/app/ux/UxEnvRebuildHelper$8;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/UxEnvRebuildHelper$8;-><init>(Landroid/app/Activity;)V

    .line 349
    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string p1, "\u7a0d\u540e"

    .line 354
    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 355
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 358
    goto :goto_0

    .line 356
    :catchall_0
    move-exception p0

    .line 357
    const-string p1, "UxEnvRebuild"

    const-string p2, "dialog failed"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 359
    :goto_0
    return-void
.end method

.method private static themeColor(Landroid/app/Activity;Ljava/lang/String;I)I
    .locals 3

    .line 590
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "attr"

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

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
    invoke-virtual {p0}, Landroid/app/Activity;->getTheme()Landroid/content/res/Resources$Theme;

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
    iget p0, v0, Landroid/util/TypedValue;->data:I

    return p0

    .line 600
    :cond_1
    iget p1, v0, Landroid/util/TypedValue;->resourceId:I

    if-eqz p1, :cond_2

    .line 601
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    iget p1, v0, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getColor(I)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 605
    :cond_2
    goto :goto_0

    .line 604
    :catchall_0
    move-exception p0

    .line 606
    :goto_0
    return p2
.end method

.method private static toast(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 1

    .line 338
    const/4 v0, 0x1

    :try_start_0
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 340
    goto :goto_0

    .line 339
    :catchall_0
    move-exception p0

    .line 341
    :goto_0
    return-void
.end method

.method private static withAlpha(II)I
    .locals 1

    .line 610
    const v0, 0xffffff

    and-int/2addr p0, v0

    shl-int/lit8 p1, p1, 0x18

    or-int/2addr p0, p1

    return p0
.end method
