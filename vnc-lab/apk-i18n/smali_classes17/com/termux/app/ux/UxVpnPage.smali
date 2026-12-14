.class public Lcom/termux/app/ux/UxVpnPage;
.super Lcom/termux/app/ux/UxBasePage;
.source "UxVpnPage.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/termux/app/ux/UxVpnPage$LinearLine;
    }
.end annotation


# static fields
.field public static final REQ_FILE:I = 0x5650

.field public static final REQ_VPN:I = 0x5651


# instance fields
.field private connectButton:Landroid/widget/TextView;

.field private historyArrow:Landroid/widget/TextView;

.field private historyList:Landroid/widget/LinearLayout;

.field private historySection:Landroid/widget/LinearLayout;

.field private historySummary:Landroid/widget/TextView;

.field private inputDialog:Landroid/app/Dialog;

.field private lastSignature:Ljava/lang/String;

.field private logArrow:Landroid/widget/TextView;

.field private logScroll:Landroid/widget/ScrollView;

.field private logSection:Landroid/widget/LinearLayout;

.field private logSummary:Landroid/widget/TextView;

.field private logView:Landroid/widget/TextView;

.field private profileList:Landroid/widget/LinearLayout;

.field private final refresh:Ljava/lang/Runnable;

.field private stateDot:Landroid/widget/TextView;

.field private stateLabel:Landroid/widget/TextView;

.field private stateMessage:Landroid/widget/TextView;

.field private subtitleView:Landroid/widget/TextView;

.field private trafficDown:Landroid/widget/TextView;

.field private trafficRow:Landroid/widget/LinearLayout;

.field private trafficUp:Landroid/widget/TextView;

.field private final ui:Landroid/os/Handler;


# direct methods
.method public constructor <init>(Lcom/termux/app/ux/UxShellActivity;)V
    .locals 0

    .line 47
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBasePage;-><init>(Lcom/termux/app/ux/UxShellActivity;)V

    .line 107
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    iput-object p1, p0, Lcom/termux/app/ux/UxVpnPage;->ui:Landroid/os/Handler;

    .line 108
    new-instance p1, Lcom/termux/app/ux/UxVpnPage$1;

    invoke-direct {p1, p0}, Lcom/termux/app/ux/UxVpnPage$1;-><init>(Lcom/termux/app/ux/UxVpnPage;)V

    iput-object p1, p0, Lcom/termux/app/ux/UxVpnPage;->refresh:Ljava/lang/Runnable;

    .line 48
    return-void
.end method

.method static synthetic access$000(Lcom/termux/app/ux/UxVpnPage;)V
    .locals 0

    .line 40
    invoke-direct {p0}, Lcom/termux/app/ux/UxVpnPage;->refreshState()V

    return-void
.end method

.method static synthetic access$100(Lcom/termux/app/ux/UxVpnPage;)Landroid/os/Handler;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/termux/app/ux/UxVpnPage;->ui:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/termux/app/ux/UxVpnPage;)Landroid/widget/TextView;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/termux/app/ux/UxVpnPage;->historyArrow:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$1100(Lcom/termux/app/ux/UxVpnPage;)V
    .locals 0

    .line 40
    invoke-direct {p0}, Lcom/termux/app/ux/UxVpnPage;->askCredentialsIfNeeded()V

    return-void
.end method

.method static synthetic access$1200(Lcom/termux/app/ux/UxVpnPage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 40
    invoke-direct {p0, p1, p2, p3}, Lcom/termux/app/ux/UxVpnPage;->startVpn(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1300(Lcom/termux/app/ux/UxVpnPage;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 40
    invoke-direct {p0, p1, p2}, Lcom/termux/app/ux/UxVpnPage;->importConfig(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1400(Lcom/termux/app/ux/UxVpnPage;)Landroid/app/Dialog;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/termux/app/ux/UxVpnPage;->inputDialog:Landroid/app/Dialog;

    return-object p0
.end method

.method static synthetic access$200(Lcom/termux/app/ux/UxVpnPage;)V
    .locals 0

    .line 40
    invoke-direct {p0}, Lcom/termux/app/ux/UxVpnPage;->askVpnPermission()V

    return-void
.end method

.method static synthetic access$300(Lcom/termux/app/ux/UxVpnPage;)V
    .locals 0

    .line 40
    invoke-direct {p0}, Lcom/termux/app/ux/UxVpnPage;->onConnectClick()V

    return-void
.end method

.method static synthetic access$400(Lcom/termux/app/ux/UxVpnPage;)V
    .locals 0

    .line 40
    invoke-direct {p0}, Lcom/termux/app/ux/UxVpnPage;->showPasteImport()V

    return-void
.end method

.method static synthetic access$500(Lcom/termux/app/ux/UxVpnPage;)V
    .locals 0

    .line 40
    invoke-direct {p0}, Lcom/termux/app/ux/UxVpnPage;->showFileImport()V

    return-void
.end method

.method static synthetic access$600(Lcom/termux/app/ux/UxVpnPage;)Landroid/widget/ScrollView;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/termux/app/ux/UxVpnPage;->logScroll:Landroid/widget/ScrollView;

    return-object p0
.end method

.method static synthetic access$700(Lcom/termux/app/ux/UxVpnPage;)Landroid/widget/LinearLayout;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/termux/app/ux/UxVpnPage;->logSection:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$800(Lcom/termux/app/ux/UxVpnPage;)Landroid/widget/TextView;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/termux/app/ux/UxVpnPage;->logArrow:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$900(Lcom/termux/app/ux/UxVpnPage;)Landroid/widget/LinearLayout;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/termux/app/ux/UxVpnPage;->historySection:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method private askCredentialsIfNeeded()V
    .locals 8

    .line 799
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    .line 800
    invoke-static {v1}, Lcom/termux/app/ux/UxVpnProfileStore;->active(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 799
    invoke-static {v0, v1}, Lcom/termux/app/ux/UxVpnProfileStore;->find(Landroid/content/Context;Ljava/lang/String;)Lcom/termux/app/ux/UxVpnProfileStore$Profile;

    move-result-object v0

    .line 801
    if-nez v0, :cond_0

    .line 802
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "\u914d\u7f6e\u4e0d\u5b58\u5728"

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V

    .line 803
    return-void

    .line 805
    :cond_0
    iget-object v0, v0, Lcom/termux/app/ux/UxVpnProfileStore$Profile;->config:Ljava/lang/String;

    invoke-static {v0}, Lcom/termux/app/ux/UxOvpnConfig;->parse(Ljava/lang/String;)Lcom/termux/app/ux/UxOvpnConfig;

    move-result-object v0

    .line 806
    invoke-virtual {v0}, Lcom/termux/app/ux/UxOvpnConfig;->needsUserPass()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_1

    iget-boolean v1, v0, Lcom/termux/app/ux/UxOvpnConfig;->keyEncrypted:Z

    if-nez v1, :cond_1

    .line 807
    invoke-direct {p0, v2, v2, v2}, Lcom/termux/app/ux/UxVpnPage;->startVpn(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 808
    return-void

    .line 810
    :cond_1
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 811
    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 812
    const/high16 v3, 0x41a00000    # 20.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v4

    const/high16 v5, 0x41600000    # 14.0f

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v5

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v3

    const/4 v6, 0x0

    invoke-virtual {v1, v4, v5, v3, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 813
    invoke-virtual {v0}, Lcom/termux/app/ux/UxOvpnConfig;->needsUserPass()Z

    move-result v3

    const-string v4, "\u8d26\u53f7"

    if-eqz v3, :cond_2

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxVpnPage;->field(Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v3

    goto :goto_0

    :cond_2
    move-object v3, v2

    .line 814
    :goto_0
    invoke-virtual {v0}, Lcom/termux/app/ux/UxOvpnConfig;->needsUserPass()Z

    move-result v5

    const-string v6, "\u5bc6\u7801"

    if-eqz v5, :cond_3

    invoke-direct {p0, v6}, Lcom/termux/app/ux/UxVpnPage;->field(Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v5

    goto :goto_1

    :cond_3
    move-object v5, v2

    .line 815
    :goto_1
    iget-boolean v0, v0, Lcom/termux/app/ux/UxOvpnConfig;->keyEncrypted:Z

    const-string v7, "\u79c1\u94a5\u5bc6\u7801"

    if-eqz v0, :cond_4

    invoke-direct {p0, v7}, Lcom/termux/app/ux/UxVpnPage;->field(Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v2

    .line 816
    :cond_4
    if-eqz v3, :cond_5

    .line 817
    invoke-direct {p0, v4, v3}, Lcom/termux/app/ux/UxVpnPage;->labeled(Ljava/lang/String;Landroid/widget/EditText;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 819
    :cond_5
    if-eqz v5, :cond_6

    .line 820
    invoke-direct {p0, v6, v5}, Lcom/termux/app/ux/UxVpnPage;->labeled(Ljava/lang/String;Landroid/widget/EditText;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 822
    :cond_6
    if-eqz v2, :cond_7

    .line 823
    invoke-direct {p0, v7, v2}, Lcom/termux/app/ux/UxVpnPage;->labeled(Ljava/lang/String;Landroid/widget/EditText;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 825
    :cond_7
    new-instance v0, Lcom/termux/app/ux/UxVpnPage$15;

    invoke-direct {v0, p0, v3, v5, v2}, Lcom/termux/app/ux/UxVpnPage$15;-><init>(Lcom/termux/app/ux/UxVpnPage;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;)V

    const-string v2, "\u8fde\u63a5\u51ed\u636e"

    invoke-direct {p0, v2, v1, v0}, Lcom/termux/app/ux/UxVpnPage;->showInputDialog(Ljava/lang/String;Landroid/view/View;Ljava/lang/Runnable;)V

    .line 833
    return-void
.end method

.method private askVpnPermission()V
    .locals 1

    .line 769
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxVpnPage;->askVpnPermission(Ljava/lang/Runnable;)V

    .line 770
    return-void
.end method

.method private askVpnPermission(Ljava/lang/Runnable;)V
    .locals 3

    .line 776
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v0}, Landroid/net/VpnService;->prepare(Landroid/content/Context;)Landroid/content/Intent;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 780
    nop

    .line 781
    if-nez v0, :cond_1

    .line 782
    if-eqz p1, :cond_0

    .line 783
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 785
    :cond_0
    return-void

    .line 791
    :cond_1
    :try_start_1
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const/16 v1, 0x5651

    invoke-virtual {p1, v0, v1}, Lcom/termux/app/ux/UxShellActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 792
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v0, "\u8bf7\u5141\u8bb8 VPN \u6388\u6743\uff0c\u7136\u540e\u56de\u5230\u6b64\u9875\u518d\u70b9\u4e00\u6b21\u8fde\u63a5"

    invoke-virtual {p1, v0}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 795
    goto :goto_0

    .line 793
    :catchall_0
    move-exception p1

    .line 794
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u65e0\u6cd5\u6253\u5f00 VPN \u6388\u6743\u754c\u9762: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V

    .line 796
    :goto_0
    return-void

    .line 777
    :catchall_1
    move-exception p1

    .line 778
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "VPN \u6388\u6743\u68c0\u67e5\u5931\u8d25: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V

    .line 779
    return-void
.end method

.method private divider()Landroid/view/View;
    .locals 4

    .line 446
    new-instance v0, Landroid/view/View;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 447
    sget v1, Lcom/termux/app/ux/UxTokens;->BORDER:I

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 448
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const v2, 0x3f19999a    # 0.6f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v2

    const/4 v3, 0x1

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    const/4 v3, -0x1

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 449
    const/high16 v2, 0x41800000    # 16.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 450
    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 451
    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 452
    return-object v0
.end method

.method private dp(F)I
    .locals 1

    .line 1133
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v0, p1}, Lcom/termux/app/ux/UxTokens;->dp(Landroid/content/Context;F)I

    move-result p1

    return p1
.end method

.method private field(Ljava/lang/String;)Landroid/widget/EditText;
    .locals 4

    .line 1051
    new-instance v0, Landroid/widget/EditText;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 1052
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 1053
    const/high16 p1, 0x41600000    # 14.0f

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setTextSize(F)V

    .line 1054
    sget p1, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setTextColor(I)V

    .line 1055
    sget p1, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 1056
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {p1}, Lcom/termux/app/ux/UxTokens;->field(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1057
    const/high16 p1, 0x41400000    # 12.0f

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v1

    const/high16 v2, 0x41200000    # 10.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v3

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result p1

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v2

    invoke-virtual {v0, v1, v3, p1, v2}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 1058
    return-object v0
.end method

.method public static handleFileResult(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 8

    .line 58
    if-eqz p0, :cond_8

    if-eqz p1, :cond_8

    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_5

    .line 61
    :cond_0
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v2

    .line 62
    nop

    .line 63
    nop

    .line 65
    const/4 p1, 0x0

    const/4 v7, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v0, "_display_name"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v4, 0x0

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 67
    if-eqz v1, :cond_1

    :try_start_1
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 68
    invoke-interface {v1, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 70
    :catchall_0
    move-exception v0

    goto :goto_2

    .line 72
    :cond_1
    :goto_0
    if-eqz v1, :cond_2

    .line 73
    :goto_1
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    goto :goto_3

    .line 70
    :catchall_1
    move-exception v0

    move-object v1, p1

    .line 72
    :goto_2
    if-eqz v1, :cond_2

    .line 73
    goto :goto_1

    .line 76
    :cond_2
    :goto_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 78
    const/4 v1, 0x1

    :try_start_2
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v2

    .line 79
    if-nez v2, :cond_3

    .line 80
    const-string p1, "\u65e0\u6cd5\u8bfb\u53d6\u6240\u9009\u6587\u4ef6"

    invoke-static {p0, p1, v7}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 81
    return-void

    .line 83
    :cond_3
    new-instance v3, Ljava/io/BufferedReader;

    new-instance v4, Ljava/io/InputStreamReader;

    const-string v5, "UTF-8"

    invoke-direct {v4, v2, v5}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v3, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 85
    :goto_4
    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_4

    .line 86
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v4, 0xa

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_4

    .line 88
    :cond_4
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 93
    nop

    .line 94
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 95
    invoke-static {v0}, Lcom/termux/app/ux/UxOvpnConfig;->validate(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 96
    if-eqz v2, :cond_5

    .line 97
    invoke-static {p0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 98
    return-void

    .line 100
    :cond_5
    if-eqz p1, :cond_6

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_7

    .line 101
    :cond_6
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u914d\u7f6e"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {p0}, Lcom/termux/app/ux/UxVpnProfileStore;->all(Landroid/content/Context;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int/2addr v2, v1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 103
    :cond_7
    invoke-static {p0, p1, v0}, Lcom/termux/app/ux/UxVpnProfileStore;->save(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 104
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5df2\u5bfc\u5165\u300c"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\u300d"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v7}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 105
    return-void

    .line 89
    :catchall_2
    move-exception v0

    move-object p1, v0

    .line 90
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u8bfb\u53d6\u5931\u8d25: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 91
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 92
    return-void

    .line 59
    :cond_8
    :goto_5
    return-void
.end method

.method private importAction(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;
    .locals 2

    .line 483
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 484
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 485
    const/high16 p1, 0x41600000    # 14.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 486
    sget p1, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 487
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 488
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 489
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 490
    return-object v0
.end method

.method private importConfig(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 987
    invoke-static {p2}, Lcom/termux/app/ux/UxOvpnConfig;->validate(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 988
    if-eqz v0, :cond_0

    .line 989
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {p1, v0}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V

    .line 990
    return-void

    .line 992
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v0, p1, p2}, Lcom/termux/app/ux/UxVpnProfileStore;->save(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 993
    iget-object p2, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5df2\u5bfc\u5165\u300c"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\u300d"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V

    .line 994
    invoke-direct {p0}, Lcom/termux/app/ux/UxVpnPage;->refreshState()V

    .line 995
    return-void
.end method

.method private importFromUri(Landroid/net/Uri;)V
    .locals 5

    .line 897
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxVpnPage;->queryDisplayName(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v0

    .line 898
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 900
    :try_start_0
    iget-object v2, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v2}, Lcom/termux/app/ux/UxShellActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1

    .line 901
    if-nez p1, :cond_0

    .line 902
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v0, "\u65e0\u6cd5\u8bfb\u53d6\u6240\u9009\u6587\u4ef6"

    invoke-virtual {p1, v0}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V

    .line 903
    return-void

    .line 905
    :cond_0
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    const-string v4, "UTF-8"

    invoke-direct {v3, p1, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 907
    :goto_0
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 908
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const/16 v3, 0xa

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 910
    :cond_1
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 914
    nop

    .line 915
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 916
    :cond_2
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u914d\u7f6e"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxVpnProfileStore;->all(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 918
    :cond_3
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lcom/termux/app/ux/UxVpnPage;->importConfig(Ljava/lang/String;Ljava/lang/String;)V

    .line 919
    return-void

    .line 911
    :catchall_0
    move-exception p1

    .line 912
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u8bfb\u53d6\u5931\u8d25: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V

    .line 913
    return-void
.end method

.method private labeled(Ljava/lang/String;Landroid/widget/EditText;)Landroid/widget/LinearLayout;
    .locals 3

    .line 1062
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1063
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1064
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1065
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1066
    const/high16 p1, 0x41400000    # 12.0f

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1067
    sget p1, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1068
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {p1, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1069
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {p1, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1070
    const/high16 v1, 0x40c00000    # 6.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v1

    iput v1, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1071
    invoke-virtual {v0, p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1072
    return-object v0
.end method

.method private onConnectClick()V
    .locals 4

    .line 745
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxVpnState;->state(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 746
    const-string v1, "on"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "connecting"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 756
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxVpnProfileStore;->active(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    .line 757
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "\u8bf7\u5148\u5bfc\u5165\u5e76\u9009\u62e9\u4e00\u4e2a .ovpn \u914d\u7f6e"

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V

    .line 758
    return-void

    .line 760
    :cond_1
    new-instance v0, Lcom/termux/app/ux/UxVpnPage$14;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/UxVpnPage$14;-><init>(Lcom/termux/app/ux/UxVpnPage;)V

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxVpnPage;->askVpnPermission(Ljava/lang/Runnable;)V

    .line 766
    return-void

    .line 747
    :cond_2
    :goto_0
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-class v2, Lcom/termux/app/ux/UxVpnService;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 748
    const-string v1, "com.termux.app.ux.action.VPN_DISCONNECT"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 750
    :try_start_0
    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v1, v0}, Lcom/termux/app/ux/UxShellActivity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 753
    goto :goto_1

    .line 751
    :catchall_0
    move-exception v0

    .line 752
    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u65ad\u5f00\u5931\u8d25: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V

    .line 754
    :goto_1
    return-void
.end method

.method private pill(Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;
    .locals 2

    .line 1012
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1013
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1014
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 1015
    const/high16 p1, 0x41400000    # 12.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1016
    invoke-static {}, Lcom/termux/app/ux/UxTokens;->titleFace()Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1017
    if-eqz p2, :cond_0

    sget p1, Lcom/termux/app/ux/UxTokens;->ON_INK:I

    goto :goto_0

    :cond_0
    sget p1, Lcom/termux/app/ux/UxTokens;->INK:I

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1018
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    .line 1019
    if-eqz p2, :cond_1

    sget p2, Lcom/termux/app/ux/UxTokens;->INK:I

    goto :goto_1

    :cond_1
    sget p2, Lcom/termux/app/ux/UxTokens;->SURFACE_2:I

    .line 1018
    :goto_1
    const/16 v1, 0x3e7

    invoke-static {p1, p2, v1}, Lcom/termux/app/ux/UxTokens;->solid(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1020
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 1021
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1022
    return-object v0
.end method

.method private queryDisplayName(Landroid/net/Uri;)Ljava/lang/String;
    .locals 8

    .line 922
    nop

    .line 923
    nop

    .line 925
    const/4 v1, 0x0

    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxShellActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v0, "_display_name"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v5, 0x0

    move-object v3, p1

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 927
    if-eqz p1, :cond_0

    :try_start_1
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 928
    const/4 v0, 0x0

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v1, v0

    goto :goto_0

    .line 930
    :catchall_0
    move-exception v0

    goto :goto_2

    .line 932
    :cond_0
    :goto_0
    if-eqz p1, :cond_1

    .line 933
    :goto_1
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    goto :goto_3

    .line 930
    :catchall_1
    move-exception v0

    move-object p1, v1

    .line 932
    :goto_2
    if-eqz p1, :cond_1

    .line 933
    goto :goto_1

    .line 936
    :cond_1
    :goto_3
    return-object v1
.end method

.method private refreshState()V
    .locals 17

    .line 515
    move-object/from16 v1, p0

    const-string v0, "connecting"

    const-string v2, "\u2191 "

    :try_start_0
    iget-object v3, v1, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v3}, Lcom/termux/app/ux/UxVpnState;->state(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    .line 516
    iget-object v4, v1, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v4}, Lcom/termux/app/ux/UxVpnState;->message(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    .line 517
    iget-object v5, v1, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v5}, Lcom/termux/app/ux/UxVpnState;->profile(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    .line 518
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, v1, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v7}, Lcom/termux/app/ux/UxVpnState;->bytesOut(Landroid/content/Context;)J

    move-result-wide v7

    invoke-static {v7, v8}, Lcom/termux/app/ux/UxVpnState;->formatBytes(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "   \u2193 "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, v1, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    .line 519
    invoke-static {v7}, Lcom/termux/app/ux/UxVpnState;->bytesIn(Landroid/content/Context;)J

    move-result-wide v7

    invoke-static {v7, v8}, Lcom/termux/app/ux/UxVpnState;->formatBytes(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 520
    iget-object v7, v1, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v7}, Lcom/termux/app/ux/UxVpnState;->logs(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v7

    .line 521
    iget-object v8, v1, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v8}, Landroid/net/VpnService;->prepare(Landroid/content/Context;)Landroid/content/Intent;

    move-result-object v8

    if-nez v8, :cond_0

    const/4 v8, 0x1

    goto :goto_0

    :cond_0
    const/4 v8, 0x0

    .line 522
    :goto_0
    iget-object v11, v1, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v11}, Lcom/termux/app/ux/UxVpnProfileStore;->all(Landroid/content/Context;)Ljava/util/List;

    move-result-object v11

    .line 526
    new-instance v12, Ljava/lang/StringBuilder;

    const/16 v13, 0x40

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 527
    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const/16 v14, 0x7c

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    .line 528
    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v6

    if-nez v7, :cond_1

    const/4 v13, 0x0

    goto :goto_1

    :cond_1
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v13

    :goto_1
    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 529
    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v13

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 530
    const/4 v6, 0x0

    :goto_2
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v13

    const/16 v14, 0x2c

    if-ge v6, v13, :cond_2

    .line 531
    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-interface {v11, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/termux/app/ux/UxVpnProfileStore$Profile;

    iget-object v14, v14, Lcom/termux/app/ux/UxVpnProfileStore$Profile;->name:Ljava/lang/String;

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 530
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 533
    :cond_2
    iget-object v6, v1, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v6}, Lcom/termux/app/ux/UxVpnHistory;->totals(Landroid/content/Context;)[J

    move-result-object v6

    .line 534
    const/16 v13, 0x23

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v13

    const/4 v15, 0x1

    const/16 v16, 0x0

    aget-wide v9, v6, v16

    invoke-virtual {v13, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v9

    move v13, v15

    aget-wide v14, v6, v13

    invoke-virtual {v9, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v9

    const/16 v10, 0x2c

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v9

    const/4 v10, 0x2

    aget-wide v14, v6, v10

    invoke-virtual {v9, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 535
    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 536
    iget-object v10, v1, Lcom/termux/app/ux/UxVpnPage;->lastSignature:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_3

    .line 537
    return-void

    .line 539
    :cond_3
    iput-object v9, v1, Lcom/termux/app/ux/UxVpnPage;->lastSignature:Ljava/lang/String;

    .line 541
    sget v9, Lcom/termux/app/ux/UxTokens;->MUTED:I

    .line 542
    const-string v10, "\u672a\u8fde\u63a5"

    .line 543
    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v14, "on"

    if-eqz v12, :cond_4

    .line 544
    :try_start_1
    sget v9, Lcom/termux/app/ux/UxTokens;->INK:I

    .line 545
    const-string v10, "\u8fde\u63a5\u4e2d"

    goto :goto_3

    .line 546
    :cond_4
    invoke-virtual {v14, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_5

    .line 547
    sget v9, Lcom/termux/app/ux/UxTokens;->INK:I

    .line 548
    const-string v10, "\u5df2\u8fde\u63a5"

    goto :goto_3

    .line 549
    :cond_5
    const-string v12, "error"

    invoke-virtual {v12, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_6

    .line 550
    nop

    .line 551
    const-string v10, "\u8fde\u63a5\u5931\u8d25"

    const v9, -0x94cb

    .line 553
    :cond_6
    :goto_3
    iget-object v12, v1, Lcom/termux/app/ux/UxVpnPage;->subtitleView:Landroid/widget/TextView;

    const-string v15, "\u9700\u8981\u7cfb\u7edf VPN \u6388\u6743\uff0c\u70b9\u6b64\u6388\u6743"

    invoke-virtual {v12, v15}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 554
    iget-object v12, v1, Lcom/termux/app/ux/UxVpnPage;->subtitleView:Landroid/widget/TextView;

    const/16 v15, 0x8

    if-eqz v8, :cond_7

    move v8, v15

    goto :goto_4

    :cond_7
    move/from16 v8, v16

    :goto_4
    invoke-virtual {v12, v8}, Landroid/widget/TextView;->setVisibility(I)V

    .line 555
    iget-object v8, v1, Lcom/termux/app/ux/UxVpnPage;->stateDot:Landroid/widget/TextView;

    iget-object v12, v1, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v12, v9}, Lcom/termux/app/ux/UxTokens;->dot(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 556
    iget-object v8, v1, Lcom/termux/app/ux/UxVpnPage;->stateLabel:Landroid/widget/TextView;

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 557
    invoke-direct {v1}, Lcom/termux/app/ux/UxVpnPage;->renderHistory()V

    .line 558
    iget-object v8, v1, Lcom/termux/app/ux/UxVpnPage;->stateMessage:Landroid/widget/TextView;

    invoke-interface {v11}, Ljava/util/List;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_8

    .line 559
    const-string v4, "\u5bfc\u5165 .ovpn \u914d\u7f6e\u540e\u70b9\u51fb\u8fde\u63a5"

    goto :goto_6

    .line 560
    :cond_8
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_9

    const-string v10, ""

    goto :goto_5

    :cond_9
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " \u00b7 "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    :goto_5
    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 558
    :goto_6
    invoke-virtual {v8, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 562
    invoke-virtual {v14, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_b

    .line 563
    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    goto :goto_7

    :cond_a
    move/from16 v0, v16

    goto :goto_8

    :cond_b
    :goto_7
    move v0, v13

    .line 564
    :goto_8
    iget-object v3, v1, Lcom/termux/app/ux/UxVpnPage;->trafficUp:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u2191  "

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v8, v1, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v8}, Lcom/termux/app/ux/UxVpnState;->bytesOut(Landroid/content/Context;)J

    move-result-wide v8

    invoke-static {v8, v9}, Lcom/termux/app/ux/UxVpnState;->formatBytes(J)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 565
    iget-object v3, v1, Lcom/termux/app/ux/UxVpnPage;->trafficDown:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u2193  "

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v8, v1, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v8}, Lcom/termux/app/ux/UxVpnState;->bytesIn(Landroid/content/Context;)J

    move-result-wide v8

    invoke-static {v8, v9}, Lcom/termux/app/ux/UxVpnState;->formatBytes(J)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 568
    iget-object v3, v1, Lcom/termux/app/ux/UxVpnPage;->trafficRow:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_c

    move/from16 v15, v16

    :cond_c
    invoke-virtual {v3, v15}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 570
    iget-object v3, v1, Lcom/termux/app/ux/UxVpnPage;->connectButton:Landroid/widget/TextView;

    if-eqz v0, :cond_d

    const-string v4, "\u65ad\u5f00"

    goto :goto_9

    :cond_d
    const-string v4, "\u8fde\u63a5"

    :goto_9
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 571
    iget-object v3, v1, Lcom/termux/app/ux/UxVpnPage;->connectButton:Landroid/widget/TextView;

    if-eqz v0, :cond_e

    sget v4, Lcom/termux/app/ux/UxTokens;->INK:I

    goto :goto_a

    :cond_e
    sget v4, Lcom/termux/app/ux/UxTokens;->ON_INK:I

    :goto_a
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 572
    iget-object v3, v1, Lcom/termux/app/ux/UxVpnPage;->connectButton:Landroid/widget/TextView;

    const/16 v4, 0x3e7

    if-eqz v0, :cond_f

    .line 573
    iget-object v0, v1, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v0, v4}, Lcom/termux/app/ux/UxTokens;->outline(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    goto :goto_b

    .line 574
    :cond_f
    iget-object v0, v1, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    sget v8, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-static {v0, v8, v4}, Lcom/termux/app/ux/UxTokens;->solid(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    .line 572
    :goto_b
    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 576
    if-eqz v7, :cond_11

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_10

    goto :goto_c

    .line 580
    :cond_10
    iget-object v0, v1, Lcom/termux/app/ux/UxVpnPage;->logView:Landroid/widget/TextView;

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 581
    iget-object v0, v1, Lcom/termux/app/ux/UxVpnPage;->logSummary:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\n"

    invoke-virtual {v7, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    array-length v4, v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u884c"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_d

    .line 577
    :cond_11
    :goto_c
    iget-object v0, v1, Lcom/termux/app/ux/UxVpnPage;->logView:Landroid/widget/TextView;

    const-string v3, "\u5c1a\u65e0\u65e5\u5fd7"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 578
    iget-object v0, v1, Lcom/termux/app/ux/UxVpnPage;->logSummary:Landroid/widget/TextView;

    const-string v3, "\u6682\u65e0"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 583
    :goto_d
    iget-object v0, v1, Lcom/termux/app/ux/UxVpnPage;->historySummary:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    aget-wide v3, v6, v13

    invoke-static {v3, v4}, Lcom/termux/app/ux/UxVpnState;->formatBytes(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "  \u2193 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    aget-wide v3, v6, v16

    .line 584
    invoke-static {v3, v4}, Lcom/termux/app/ux/UxVpnState;->formatBytes(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 583
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 585
    iget-object v0, v1, Lcom/termux/app/ux/UxVpnPage;->logScroll:Landroid/widget/ScrollView;

    new-instance v2, Lcom/termux/app/ux/UxVpnPage$11;

    invoke-direct {v2, v1}, Lcom/termux/app/ux/UxVpnPage$11;-><init>(Lcom/termux/app/ux/UxVpnPage;)V

    invoke-virtual {v0, v2}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    .line 591
    invoke-direct {v1, v5}, Lcom/termux/app/ux/UxVpnPage;->renderProfiles(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 593
    goto :goto_e

    .line 592
    :catchall_0
    move-exception v0

    .line 594
    :goto_e
    return-void
.end method

.method private renderHistory()V
    .locals 14

    .line 598
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->historyList:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    .line 599
    return-void

    .line 601
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->historyList:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 602
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxVpnHistory;->totals(Landroid/content/Context;)[J

    move-result-object v0

    .line 603
    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v1}, Lcom/termux/app/ux/UxVpnHistory;->recent(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    .line 605
    new-instance v2, Lcom/termux/app/ux/UxVpnPage$LinearLine;

    invoke-direct {v2, p0}, Lcom/termux/app/ux/UxVpnPage$LinearLine;-><init>(Lcom/termux/app/ux/UxVpnPage;)V

    .line 606
    new-instance v3, Landroid/widget/TextView;

    iget-object v4, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v3, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 607
    const-string v4, "\u7d2f\u8ba1"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 608
    const/high16 v4, 0x41400000    # 12.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 609
    sget v5, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 610
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v5, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v5}, Lcom/termux/app/ux/UxVpnPage$LinearLine;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 612
    new-instance v3, Landroid/widget/TextView;

    iget-object v5, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v3, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 613
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u2191 "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const/4 v7, 0x1

    aget-wide v8, v0, v7

    invoke-static {v8, v9}, Lcom/termux/app/ux/UxVpnState;->formatBytes(J)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v8, "   \u2193 "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const/4 v8, 0x0

    aget-wide v9, v0, v8

    .line 614
    invoke-static {v9, v10}, Lcom/termux/app/ux/UxVpnState;->formatBytes(J)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 613
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 615
    const/high16 v5, 0x41600000    # 14.0f

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 616
    invoke-static {}, Lcom/termux/app/ux/UxTokens;->titleFace()Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 617
    sget v5, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 618
    invoke-static {v3}, Lcom/termux/app/ux/UxTokens;->tabular(Landroid/widget/TextView;)V

    .line 619
    const/high16 v5, 0x41200000    # 10.0f

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v5

    invoke-virtual {v3, v5, v8, v8, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 620
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v5, v8, v6, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v3, v5}, Lcom/termux/app/ux/UxVpnPage$LinearLine;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 621
    iget-object v3, p0, Lcom/termux/app/ux/UxVpnPage;->historyList:Landroid/widget/LinearLayout;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x1

    invoke-direct {v5, v9, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 623
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 624
    const/4 v3, 0x2

    aget-wide v10, v0, v3

    const-wide/16 v12, 0x0

    cmp-long v5, v10, v12

    if-lez v5, :cond_1

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "\u5171 "

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    aget-wide v10, v0, v3

    invoke-virtual {v5, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " \u6b21\u4f1a\u8bdd"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    const-string v0, "\u8fd8\u6ca1\u6709\u4f1a\u8bdd\u8bb0\u5f55"

    :goto_0
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 625
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 626
    sget v0, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 627
    const/high16 v0, 0x40800000    # 4.0f

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v0

    invoke-virtual {v2, v8, v0, v8, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 628
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->historyList:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v9, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 630
    const/4 v0, 0x3

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 631
    move v2, v8

    :goto_1
    if-ge v2, v0, :cond_2

    .line 632
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/termux/app/ux/UxVpnHistory$Session;

    .line 633
    new-instance v5, Landroid/widget/TextView;

    iget-object v10, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v5, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 634
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v11, v3, Lcom/termux/app/ux/UxVpnHistory$Session;->start:J

    invoke-static {v11, v12}, Lcom/termux/app/ux/UxVpnHistory;->stamp(J)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "  \u00b7  "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v3}, Lcom/termux/app/ux/UxVpnHistory$Session;->seconds()J

    move-result-wide v11

    invoke-static {v11, v12}, Lcom/termux/app/ux/UxVpnHistory;->duration(J)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "  \u00b7  \u2191"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    iget-wide v11, v3, Lcom/termux/app/ux/UxVpnHistory$Session;->out:J

    .line 635
    invoke-static {v11, v12}, Lcom/termux/app/ux/UxVpnState;->formatBytes(J)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "  \u2193"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    iget-wide v11, v3, Lcom/termux/app/ux/UxVpnHistory$Session;->in:J

    .line 636
    invoke-static {v11, v12}, Lcom/termux/app/ux/UxVpnState;->formatBytes(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 634
    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 637
    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 638
    sget v3, Lcom/termux/app/ux/UxTokens;->INK_2:I

    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 639
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 640
    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 641
    invoke-static {v5}, Lcom/termux/app/ux/UxTokens;->tabular(Landroid/widget/TextView;)V

    .line 642
    const/high16 v3, 0x40c00000    # 6.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v3

    invoke-virtual {v5, v8, v3, v8, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 643
    iget-object v3, p0, Lcom/termux/app/ux/UxVpnPage;->historyList:Landroid/widget/LinearLayout;

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v9, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v5, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 631
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 645
    :cond_2
    return-void
.end method

.method private renderProfiles(Ljava/lang/String;)V
    .locals 16

    .line 648
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/termux/app/ux/UxVpnPage;->profileList:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 649
    iget-object v1, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v1}, Lcom/termux/app/ux/UxVpnProfileStore;->all(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    .line 650
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    const/high16 v3, 0x41400000    # 12.0f

    const/4 v4, -0x1

    const/high16 v5, 0x41800000    # 16.0f

    const/4 v6, -0x2

    if-eqz v2, :cond_0

    .line 651
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 652
    const-string v2, "\u8fd8\u6ca1\u6709\u914d\u7f6e\uff0c\u7528\u4e0b\u65b9\u6309\u94ae\u5bfc\u5165 .ovpn"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 653
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 654
    sget v2, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 655
    const/16 v2, 0x11

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 656
    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v2

    const/high16 v3, 0x41c00000    # 24.0f

    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v7

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v5

    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v3

    invoke-virtual {v1, v2, v7, v5, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 657
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->profileList:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 658
    return-void

    .line 660
    :cond_0
    const/4 v2, 0x0

    move v7, v2

    :goto_0
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v8

    if-ge v7, v8, :cond_3

    .line 661
    invoke-interface {v1, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/termux/app/ux/UxVpnProfileStore$Profile;

    .line 662
    iget-object v9, v8, Lcom/termux/app/ux/UxVpnProfileStore$Profile;->name:Ljava/lang/String;

    move-object/from16 v10, p1

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    .line 663
    iget-object v11, v8, Lcom/termux/app/ux/UxVpnProfileStore$Profile;->name:Ljava/lang/String;

    .line 665
    new-instance v12, Landroid/widget/LinearLayout;

    iget-object v13, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v12, v13}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 666
    invoke-virtual {v12, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 667
    const/16 v13, 0x10

    invoke-virtual {v12, v13}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 668
    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v13

    const/high16 v14, 0x41500000    # 13.0f

    invoke-direct {v0, v14}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v15

    const/high16 v5, 0x41200000    # 10.0f

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v5

    invoke-direct {v0, v14}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v14

    invoke-virtual {v12, v13, v15, v5, v14}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 669
    const/4 v5, 0x1

    invoke-virtual {v12, v5}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 670
    new-instance v13, Lcom/termux/app/ux/UxVpnPage$12;

    invoke-direct {v13, v0, v11}, Lcom/termux/app/ux/UxVpnPage$12;-><init>(Lcom/termux/app/ux/UxVpnPage;Ljava/lang/String;)V

    invoke-virtual {v12, v13}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 681
    iget-object v13, v0, Lcom/termux/app/ux/UxVpnPage;->profileList:Landroid/widget/LinearLayout;

    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v14, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v13, v12, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 684
    new-instance v13, Landroid/widget/TextView;

    iget-object v14, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v13, v14}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 685
    iget-object v14, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    sget v15, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-static {v14, v15}, Lcom/termux/app/ux/UxTokens;->dot(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v14

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 686
    if-eqz v9, :cond_1

    move v9, v2

    goto :goto_1

    :cond_1
    const/4 v9, 0x4

    :goto_1
    invoke-virtual {v13, v9}, Landroid/widget/TextView;->setVisibility(I)V

    .line 687
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x40c00000    # 6.0f

    invoke-direct {v0, v14}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v15

    invoke-direct {v0, v14}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v14

    invoke-direct {v9, v15, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 688
    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v14

    iput v14, v9, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 689
    invoke-virtual {v12, v13, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 691
    new-instance v9, Landroid/widget/LinearLayout;

    iget-object v13, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v9, v13}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 692
    invoke-virtual {v9, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 693
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v13, v2, v6, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v12, v9, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 695
    new-instance v13, Landroid/widget/TextView;

    iget-object v14, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v13, v14}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 696
    iget-object v14, v8, Lcom/termux/app/ux/UxVpnProfileStore$Profile;->name:Ljava/lang/String;

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 697
    const/high16 v14, 0x41800000    # 16.0f

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setTextSize(F)V

    .line 698
    invoke-static {}, Lcom/termux/app/ux/UxTokens;->titleFace()Landroid/graphics/Typeface;

    move-result-object v15

    invoke-virtual {v13, v15}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 699
    sget v15, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-virtual {v13, v15}, Landroid/widget/TextView;->setTextColor(I)V

    .line 700
    invoke-virtual {v13, v5}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 701
    sget-object v15, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v13, v15}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 702
    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v15, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v13, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 704
    iget-object v8, v8, Lcom/termux/app/ux/UxVpnProfileStore$Profile;->config:Ljava/lang/String;

    invoke-static {v8}, Lcom/termux/app/ux/UxOvpnConfig;->parse(Ljava/lang/String;)Lcom/termux/app/ux/UxOvpnConfig;

    move-result-object v8

    .line 705
    new-instance v13, Landroid/widget/TextView;

    iget-object v15, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v13, v15}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 706
    invoke-virtual {v8}, Lcom/termux/app/ux/UxOvpnConfig;->serverSummary()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v13, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 707
    invoke-virtual {v13, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 708
    sget v8, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-virtual {v13, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 709
    const/high16 v8, 0x40400000    # 3.0f

    invoke-direct {v0, v8}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v8

    invoke-virtual {v13, v2, v8, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 710
    invoke-virtual {v13, v5}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 711
    sget-object v8, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v13, v8}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 712
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v13, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 714
    sget v8, Lcom/termux/app/ux/UxTokens;->MUTED:I

    new-instance v9, Lcom/termux/app/ux/UxVpnPage$13;

    invoke-direct {v9, v0, v11}, Lcom/termux/app/ux/UxVpnPage$13;-><init>(Lcom/termux/app/ux/UxVpnPage;Ljava/lang/String;)V

    const-string v11, "\u5220\u9664"

    invoke-direct {v0, v11, v8, v9}, Lcom/termux/app/ux/UxVpnPage;->textAction(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v8

    .line 734
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x42380000    # 46.0f

    invoke-direct {v0, v11}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v11

    invoke-direct {v9, v11, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v12, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 736
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v8

    sub-int/2addr v8, v5

    if-ge v7, v8, :cond_2

    .line 737
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->profileList:Landroid/widget/LinearLayout;

    invoke-direct {v0}, Lcom/termux/app/ux/UxVpnPage;->divider()Landroid/view/View;

    move-result-object v8

    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 660
    :cond_2
    add-int/lit8 v7, v7, 0x1

    move v5, v14

    goto/16 :goto_0

    .line 740
    :cond_3
    return-void
.end method

.method private resDrawable(Ljava/lang/String;)I
    .locals 3

    .line 1129
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v1}, Lcom/termux/app/ux/UxShellActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "drawable"

    invoke-virtual {v0, p1, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method private rowArrow(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 2

    .line 475
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 476
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 477
    const/high16 p1, 0x41600000    # 14.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 478
    sget p1, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 479
    return-object v0
.end method

.method private rowTitle(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 2

    .line 467
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 468
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 469
    const/high16 p1, 0x41600000    # 14.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 470
    sget p1, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 471
    return-object v0
.end method

.method private sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 4

    .line 1040
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1041
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1042
    const/high16 p1, 0x41400000    # 12.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1043
    sget p1, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1044
    invoke-static {}, Lcom/termux/app/ux/UxTokens;->titleFace()Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1045
    const p1, 0x3d75c28f    # 0.06f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1046
    const/high16 p1, 0x40800000    # 4.0f

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v1

    const/high16 v2, 0x41a00000    # 20.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v2

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result p1

    const/high16 v3, 0x41000000    # 8.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v3

    invoke-virtual {v0, v1, v2, p1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1047
    return-object v0
.end method

.method private sectionParams(I)Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    .line 439
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 440
    int-to-float p1, p1

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result p1

    iput p1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 441
    return-object v0
.end method

.method private showEditProfile(Ljava/lang/String;)V
    .locals 6

    .line 941
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v0, p1}, Lcom/termux/app/ux/UxVpnProfileStore;->find(Landroid/content/Context;Ljava/lang/String;)Lcom/termux/app/ux/UxVpnProfileStore$Profile;

    move-result-object p1

    .line 942
    if-nez p1, :cond_0

    .line 943
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v0, "\u914d\u7f6e\u5df2\u4e0d\u5b58\u5728"

    invoke-virtual {p1, v0}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V

    .line 944
    return-void

    .line 946
    :cond_0
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 947
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 948
    const/high16 v2, 0x41a00000    # 20.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v3

    const/high16 v4, 0x41400000    # 12.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v4

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v2

    const/4 v5, 0x0

    invoke-virtual {v0, v3, v4, v2, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 950
    const-string v2, "\u914d\u7f6e\u540d\u79f0"

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxVpnPage;->field(Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v2

    .line 951
    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 952
    iget-object v1, p1, Lcom/termux/app/ux/UxVpnProfileStore$Profile;->name:Ljava/lang/String;

    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 953
    const-string v1, "\u540d\u79f0"

    invoke-direct {p0, v1, v2}, Lcom/termux/app/ux/UxVpnPage;->labeled(Ljava/lang/String;Landroid/widget/EditText;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 955
    const-string v1, "\u5b8c\u6574 .ovpn \u5185\u5bb9"

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxVpnPage;->field(Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v1

    .line 956
    const v3, 0x20001

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setInputType(I)V

    .line 957
    const/16 v3, 0x8

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setLines(I)V

    .line 958
    const v3, 0x800033

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setGravity(I)V

    .line 959
    iget-object v3, p1, Lcom/termux/app/ux/UxVpnProfileStore$Profile;->config:Ljava/lang/String;

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 960
    const-string v3, ".ovpn \u5185\u5bb9"

    invoke-direct {p0, v3, v1}, Lcom/termux/app/ux/UxVpnPage;->labeled(Ljava/lang/String;Landroid/widget/EditText;)Landroid/widget/LinearLayout;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 962
    new-instance v3, Lcom/termux/app/ux/UxVpnPage$17;

    invoke-direct {v3, p0, v2, p1, v1}, Lcom/termux/app/ux/UxVpnPage$17;-><init>(Lcom/termux/app/ux/UxVpnPage;Landroid/widget/EditText;Lcom/termux/app/ux/UxVpnProfileStore$Profile;Landroid/widget/EditText;)V

    const-string p1, "\u7f16\u8f91\u914d\u7f6e"

    invoke-direct {p0, p1, v0, v3}, Lcom/termux/app/ux/UxVpnPage;->showInputDialog(Ljava/lang/String;Landroid/view/View;Ljava/lang/Runnable;)V

    .line 984
    return-void
.end method

.method private showFileImport()V
    .locals 4

    .line 884
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 885
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 886
    const-string v1, "*/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 890
    :try_start_0
    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const/16 v2, 0x5650

    invoke-virtual {v1, v0, v2}, Lcom/termux/app/ux/UxShellActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 893
    goto :goto_0

    .line 891
    :catchall_0
    move-exception v0

    .line 892
    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u65e0\u6cd5\u6253\u5f00\u6587\u4ef6\u9009\u62e9\u5668: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V

    .line 894
    :goto_0
    return-void
.end method

.method private showInputDialog(Ljava/lang/String;Landroid/view/View;Ljava/lang/Runnable;)V
    .locals 8

    .line 1076
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1077
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1078
    iget-object v2, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v2}, Lcom/termux/app/ux/UxTokens;->cardBg(Landroid/content/Context;)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1079
    const/high16 v2, 0x41900000    # 18.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v4

    .line 1080
    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v2

    .line 1079
    invoke-virtual {v0, v3, v4, v5, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1081
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1082
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1083
    const/high16 p1, 0x41880000    # 17.0f

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1084
    invoke-static {}, Lcom/termux/app/ux/UxTokens;->titleFace()Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1085
    sget p1, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1086
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1087
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {p1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1088
    const/high16 v4, 0x41600000    # 14.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v4

    iput v4, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1089
    invoke-virtual {v0, p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1091
    new-instance p1, Lcom/termux/app/ux/UxVpnPage$LinearLine;

    invoke-direct {p1, p0}, Lcom/termux/app/ux/UxVpnPage$LinearLine;-><init>(Lcom/termux/app/ux/UxVpnPage;)V

    .line 1092
    const p2, 0x800015

    invoke-virtual {p1, p2}, Lcom/termux/app/ux/UxVpnPage$LinearLine;->setGravity(I)V

    .line 1093
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p2, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1094
    const/high16 v2, 0x41800000    # 16.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v2

    iput v2, p2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1095
    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1096
    new-instance p2, Lcom/termux/app/ux/UxVpnPage$18;

    invoke-direct {p2, p0}, Lcom/termux/app/ux/UxVpnPage$18;-><init>(Lcom/termux/app/ux/UxVpnPage;)V

    const-string v2, "\u53d6\u6d88"

    const/4 v4, 0x0

    invoke-direct {p0, v2, v4, p2}, Lcom/termux/app/ux/UxVpnPage;->pill(Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object p2

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    .line 1101
    const/high16 v4, 0x42800000    # 64.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v5

    const/high16 v6, 0x42080000    # 34.0f

    invoke-direct {p0, v6}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v7

    invoke-direct {v2, v5, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1096
    invoke-virtual {p1, p2, v2}, Lcom/termux/app/ux/UxVpnPage$LinearLine;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 1102
    new-instance p2, Lcom/termux/app/ux/UxVpnPage$19;

    invoke-direct {p2, p0, p3}, Lcom/termux/app/ux/UxVpnPage$19;-><init>(Lcom/termux/app/ux/UxVpnPage;Ljava/lang/Runnable;)V

    const-string p3, "\u786e\u5b9a"

    invoke-direct {p0, p3, v1, p2}, Lcom/termux/app/ux/UxVpnPage;->pill(Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object p2

    .line 1109
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v2

    invoke-direct {p0, v6}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v4

    invoke-direct {p3, v2, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1110
    const/high16 v2, 0x41000000    # 8.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v2

    iput v2, p3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1111
    invoke-virtual {p1, p2, p3}, Lcom/termux/app/ux/UxVpnPage$LinearLine;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 1113
    new-instance p1, Landroid/app/Dialog;

    iget-object p2, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {p1, p2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/termux/app/ux/UxVpnPage;->inputDialog:Landroid/app/Dialog;

    .line 1114
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnPage;->inputDialog:Landroid/app/Dialog;

    invoke-virtual {p1, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 1115
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnPage;->inputDialog:Landroid/app/Dialog;

    invoke-virtual {p1, v1}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 1116
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnPage;->inputDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    .line 1119
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnPage;->inputDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    .line 1120
    if-eqz p1, :cond_0

    .line 1121
    iget-object p2, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {p2}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float p2, p2

    const p3, 0x3f6b851f    # 0.92f

    mul-float/2addr p2, p3

    float-to-int p2, p2

    .line 1122
    invoke-virtual {p1, p2, v3}, Landroid/view/Window;->setLayout(II)V

    .line 1124
    :cond_0
    return-void
.end method

.method private showPasteImport()V
    .locals 6

    .line 858
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 859
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 860
    const/high16 v2, 0x41a00000    # 20.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v3

    const/high16 v4, 0x41400000    # 12.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v4

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v2

    const/4 v5, 0x0

    invoke-virtual {v0, v3, v4, v2, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 861
    const-string v2, "\u914d\u7f6e\u540d\u79f0"

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxVpnPage;->field(Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v2

    .line 862
    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 863
    const-string v1, "\u540d\u79f0"

    invoke-direct {p0, v1, v2}, Lcom/termux/app/ux/UxVpnPage;->labeled(Ljava/lang/String;Landroid/widget/EditText;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 864
    const-string v1, "\u7c98\u8d34\u5b8c\u6574 .ovpn \u5185\u5bb9"

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxVpnPage;->field(Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v1

    .line 865
    const v3, 0x20001

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setInputType(I)V

    .line 866
    const/16 v3, 0x8

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setLines(I)V

    .line 867
    const v3, 0x800033

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setGravity(I)V

    .line 868
    const-string v3, ".ovpn \u5185\u5bb9"

    invoke-direct {p0, v3, v1}, Lcom/termux/app/ux/UxVpnPage;->labeled(Ljava/lang/String;Landroid/widget/EditText;)Landroid/widget/LinearLayout;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 869
    new-instance v3, Lcom/termux/app/ux/UxVpnPage$16;

    invoke-direct {v3, p0, v1, v2}, Lcom/termux/app/ux/UxVpnPage$16;-><init>(Lcom/termux/app/ux/UxVpnPage;Landroid/widget/EditText;Landroid/widget/EditText;)V

    const-string v1, "\u5bfc\u5165\u914d\u7f6e"

    invoke-direct {p0, v1, v0, v3}, Lcom/termux/app/ux/UxVpnPage;->showInputDialog(Ljava/lang/String;Landroid/view/View;Ljava/lang/Runnable;)V

    .line 880
    return-void
.end method

.method private startVpn(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 837
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-class v2, Lcom/termux/app/ux/UxVpnService;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "com.termux.app.ux.action.VPN_CONNECT"

    .line 838
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 839
    if-eqz p1, :cond_0

    .line 840
    const-string v1, "com.termux.app.ux.extra.VPN_USERNAME"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 842
    :cond_0
    if-eqz p2, :cond_1

    .line 843
    const-string p1, "com.termux.app.ux.extra.VPN_PASSWORD"

    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 845
    :cond_1
    if-eqz p3, :cond_2

    .line 846
    const-string p1, "com.termux.app.ux.extra.VPN_KEY_PASSWORD"

    invoke-virtual {v0, p1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 848
    :cond_2
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {p1, v0}, Lcom/termux/app/ux/UxShellActivity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 849
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string p2, "\u6b63\u5728\u8fde\u63a5 OpenVPN\u2026"

    invoke-virtual {p1, p2}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 852
    goto :goto_0

    .line 850
    :catchall_0
    move-exception p1

    .line 851
    iget-object p2, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u542f\u52a8\u5931\u8d25: "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V

    .line 853
    :goto_0
    return-void
.end method

.method private textAction(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;
    .locals 2

    .line 1027
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1028
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1029
    const/high16 p1, 0x41400000    # 12.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1030
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 1031
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1032
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 1033
    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 1034
    const/high16 p2, 0x41000000    # 8.0f

    invoke-direct {p0, p2}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v1

    invoke-direct {p0, p2}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result p2

    invoke-virtual {v0, v1, p1, p2, p1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1035
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1036
    return-object v0
.end method

.method private trafficCell(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 2

    .line 457
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 458
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "  "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 459
    const/high16 p1, 0x41980000    # 19.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 460
    invoke-static {}, Lcom/termux/app/ux/UxTokens;->titleFace()Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 461
    sget p1, Lcom/termux/app/ux/UxTokens;->INK_2:I

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 462
    invoke-static {v0}, Lcom/termux/app/ux/UxTokens;->tabular(Landroid/widget/TextView;)V

    .line 463
    return-object v0
.end method


# virtual methods
.method public onBackPressed()Z
    .locals 2

    .line 507
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const/4 v1, 0x7

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxShellActivity;->switchTo(I)V

    .line 508
    const/4 v0, 0x1

    return v0
.end method

.method public onCreate(Landroid/content/Context;Landroid/view/ViewGroup;)V
    .locals 16

    .line 139
    move-object/from16 v0, p0

    new-instance v1, Landroid/widget/FrameLayout;

    move-object/from16 v2, p1

    invoke-direct {v1, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 140
    sget v2, Lcom/termux/app/ux/UxTokens;->BG:I

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 141
    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    move-object/from16 v4, p2

    invoke-virtual {v4, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 142
    iput-object v1, v0, Lcom/termux/app/ux/UxVpnPage;->root:Landroid/view/View;

    .line 144
    new-instance v2, Landroid/widget/ScrollView;

    iget-object v4, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v4}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 145
    sget v4, Lcom/termux/app/ux/UxTokens;->BG:I

    invoke-virtual {v2, v4}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 146
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v4, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 148
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v4, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 149
    const/4 v4, 0x1

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 150
    const/high16 v5, 0x41a00000    # 20.0f

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v6

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v7

    const/high16 v8, 0x42200000    # 40.0f

    invoke-direct {v0, v8}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v8

    const/4 v9, 0x0

    invoke-virtual {v1, v6, v9, v7, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 153
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v7, -0x2

    invoke-direct {v6, v3, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v1, v6}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 156
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v6, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 157
    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 158
    const/16 v6, 0x10

    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 159
    const/high16 v8, 0x41600000    # 14.0f

    invoke-direct {v0, v8}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v10

    invoke-virtual {v2, v9, v10, v9, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 160
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v3, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 162
    new-instance v10, Landroid/widget/ImageView;

    iget-object v11, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v10, v11}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 163
    const-string v11, "ux_ic_back"

    invoke-direct {v0, v11}, Lcom/termux/app/ux/UxVpnPage;->resDrawable(Ljava/lang/String;)I

    move-result v11

    .line 164
    if-eqz v11, :cond_0

    .line 165
    invoke-virtual {v10, v11}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 167
    :cond_0
    sget v11, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-virtual {v10, v11}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 168
    const/high16 v11, 0x41000000    # 8.0f

    invoke-direct {v0, v11}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v12

    invoke-direct {v0, v11}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v13

    invoke-direct {v0, v11}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v14

    invoke-direct {v0, v11}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v15

    invoke-virtual {v10, v12, v13, v14, v15}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 169
    iget-object v12, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v12, v9}, Lcom/termux/app/ux/UxTokens;->pill(Landroid/content/Context;Z)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v12

    invoke-virtual {v10, v12}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 170
    invoke-virtual {v10, v4}, Landroid/widget/ImageView;->setClickable(Z)V

    .line 171
    const-string v12, "\u8fd4\u56de"

    invoke-virtual {v10, v12}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 172
    new-instance v12, Lcom/termux/app/ux/UxVpnPage$2;

    invoke-direct {v12, v0}, Lcom/termux/app/ux/UxVpnPage$2;-><init>(Lcom/termux/app/ux/UxVpnPage;)V

    invoke-virtual {v10, v12}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 178
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x42180000    # 38.0f

    invoke-direct {v0, v13}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v14

    invoke-direct {v0, v13}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v13

    invoke-direct {v12, v14, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 179
    invoke-direct {v0, v11}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v13

    iput v13, v12, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 180
    invoke-virtual {v2, v10, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 182
    new-instance v10, Landroid/widget/TextView;

    iget-object v12, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v10, v12}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 183
    const-string v12, "OpenVpn Core"

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 184
    const/high16 v12, 0x41d00000    # 26.0f

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 185
    invoke-static {}, Lcom/termux/app/ux/UxTokens;->titleFace()Landroid/graphics/Typeface;

    move-result-object v13

    invoke-virtual {v10, v13}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 186
    sget v13, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-virtual {v10, v13}, Landroid/widget/TextView;->setTextColor(I)V

    .line 187
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v13, v9, v7, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v10, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 189
    new-instance v10, Landroid/widget/ImageView;

    iget-object v13, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v10, v13}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 190
    const-string v13, "ux_ic_vpn"

    invoke-direct {v0, v13}, Lcom/termux/app/ux/UxVpnPage;->resDrawable(Ljava/lang/String;)I

    move-result v13

    .line 191
    if-eqz v13, :cond_1

    .line 192
    invoke-virtual {v10, v13}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 193
    sget v13, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-virtual {v10, v13}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 195
    :cond_1
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v15

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v6

    invoke-direct {v13, v15, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v10, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 198
    new-instance v2, Landroid/widget/TextView;

    iget-object v6, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->subtitleView:Landroid/widget/TextView;

    .line 199
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->subtitleView:Landroid/widget/TextView;

    const/high16 v6, 0x41400000    # 12.0f

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 200
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->subtitleView:Landroid/widget/TextView;

    sget v10, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 201
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->subtitleView:Landroid/widget/TextView;

    const/high16 v10, 0x40000000    # 2.0f

    invoke-direct {v0, v10}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v13

    invoke-virtual {v2, v9, v13, v9, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 202
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->subtitleView:Landroid/widget/TextView;

    const/16 v13, 0x8

    invoke-virtual {v2, v13}, Landroid/widget/TextView;->setVisibility(I)V

    .line 203
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->subtitleView:Landroid/widget/TextView;

    new-instance v15, Lcom/termux/app/ux/UxVpnPage$3;

    invoke-direct {v15, v0}, Lcom/termux/app/ux/UxVpnPage$3;-><init>(Lcom/termux/app/ux/UxVpnPage;)V

    invoke-virtual {v2, v15}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 209
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->subtitleView:Landroid/widget/TextView;

    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v15, v3, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 212
    new-instance v2, Lcom/termux/app/ux/UxVpnPage$LinearLine;

    invoke-direct {v2, v0}, Lcom/termux/app/ux/UxVpnPage$LinearLine;-><init>(Lcom/termux/app/ux/UxVpnPage;)V

    .line 213
    const/high16 v15, 0x41f00000    # 30.0f

    invoke-direct {v0, v15}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v10

    invoke-virtual {v2, v9, v10, v9, v9}, Lcom/termux/app/ux/UxVpnPage$LinearLine;->setPadding(IIII)V

    .line 214
    new-instance v10, Landroid/widget/TextView;

    iget-object v12, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v10, v12}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v10, v0, Lcom/termux/app/ux/UxVpnPage;->stateDot:Landroid/widget/TextView;

    .line 215
    iget-object v10, v0, Lcom/termux/app/ux/UxVpnPage;->stateDot:Landroid/widget/TextView;

    iget-object v12, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    sget v4, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-static {v12, v4}, Lcom/termux/app/ux/UxTokens;->dot(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v10, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 216
    iget-object v4, v0, Lcom/termux/app/ux/UxVpnPage;->stateDot:Landroid/widget/TextView;

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v11}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v12

    invoke-direct {v0, v11}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v14

    invoke-direct {v10, v12, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v10}, Lcom/termux/app/ux/UxVpnPage$LinearLine;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 218
    new-instance v4, Landroid/widget/TextView;

    iget-object v10, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v4, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v4, v0, Lcom/termux/app/ux/UxVpnPage;->stateLabel:Landroid/widget/TextView;

    .line 219
    iget-object v4, v0, Lcom/termux/app/ux/UxVpnPage;->stateLabel:Landroid/widget/TextView;

    const-string v10, "\u672a\u8fde\u63a5"

    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 220
    iget-object v4, v0, Lcom/termux/app/ux/UxVpnPage;->stateLabel:Landroid/widget/TextView;

    invoke-virtual {v4, v15}, Landroid/widget/TextView;->setTextSize(F)V

    .line 221
    iget-object v4, v0, Lcom/termux/app/ux/UxVpnPage;->stateLabel:Landroid/widget/TextView;

    invoke-static {}, Lcom/termux/app/ux/UxTokens;->titleFace()Landroid/graphics/Typeface;

    move-result-object v10

    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 222
    iget-object v4, v0, Lcom/termux/app/ux/UxVpnPage;->stateLabel:Landroid/widget/TextView;

    sget v10, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 223
    iget-object v4, v0, Lcom/termux/app/ux/UxVpnPage;->stateLabel:Landroid/widget/TextView;

    invoke-direct {v0, v6}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v10

    invoke-virtual {v4, v10, v9, v9, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 224
    iget-object v4, v0, Lcom/termux/app/ux/UxVpnPage;->stateLabel:Landroid/widget/TextView;

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v10}, Lcom/termux/app/ux/UxVpnPage$LinearLine;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 225
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v3, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 227
    new-instance v2, Landroid/widget/TextView;

    iget-object v4, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->stateMessage:Landroid/widget/TextView;

    .line 228
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->stateMessage:Landroid/widget/TextView;

    const-string v4, "\u5bfc\u5165 .ovpn \u914d\u7f6e\u540e\u70b9\u51fb\u8fde\u63a5"

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 229
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->stateMessage:Landroid/widget/TextView;

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 230
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->stateMessage:Landroid/widget/TextView;

    sget v4, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 231
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->stateMessage:Landroid/widget/TextView;

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v4

    const/high16 v5, 0x40800000    # 4.0f

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v10

    invoke-virtual {v2, v4, v10, v9, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 232
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->stateMessage:Landroid/widget/TextView;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v3, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 235
    new-instance v2, Lcom/termux/app/ux/UxVpnPage$LinearLine;

    invoke-direct {v2, v0}, Lcom/termux/app/ux/UxVpnPage$LinearLine;-><init>(Lcom/termux/app/ux/UxVpnPage;)V

    iput-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->trafficRow:Landroid/widget/LinearLayout;

    .line 236
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->trafficRow:Landroid/widget/LinearLayout;

    const/high16 v4, 0x41b00000    # 22.0f

    invoke-direct {v0, v4}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v4

    invoke-virtual {v2, v9, v4, v9, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 237
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->trafficRow:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v13}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 238
    const-string v2, "\u2191"

    const-string v4, "0 B"

    invoke-direct {v0, v2, v4}, Lcom/termux/app/ux/UxVpnPage;->trafficCell(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->trafficUp:Landroid/widget/TextView;

    .line 239
    const-string v2, "\u2193"

    invoke-direct {v0, v2, v4}, Lcom/termux/app/ux/UxVpnPage;->trafficCell(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->trafficDown:Landroid/widget/TextView;

    .line 240
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->trafficRow:Landroid/widget/LinearLayout;

    iget-object v4, v0, Lcom/termux/app/ux/UxVpnPage;->trafficUp:Landroid/widget/TextView;

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v10, v9, v7, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v4, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 241
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->trafficRow:Landroid/widget/LinearLayout;

    iget-object v4, v0, Lcom/termux/app/ux/UxVpnPage;->trafficDown:Landroid/widget/TextView;

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v9, v7, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v4, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 242
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->trafficRow:Landroid/widget/LinearLayout;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v3, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 245
    new-instance v2, Landroid/widget/TextView;

    iget-object v4, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->connectButton:Landroid/widget/TextView;

    .line 246
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->connectButton:Landroid/widget/TextView;

    const-string v4, "\u8fde\u63a5"

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 247
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->connectButton:Landroid/widget/TextView;

    const/high16 v4, 0x41800000    # 16.0f

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 248
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->connectButton:Landroid/widget/TextView;

    invoke-static {}, Lcom/termux/app/ux/UxTokens;->titleFace()Landroid/graphics/Typeface;

    move-result-object v10

    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 249
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->connectButton:Landroid/widget/TextView;

    const/16 v10, 0x11

    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setGravity(I)V

    .line 250
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->connectButton:Landroid/widget/TextView;

    sget v10, Lcom/termux/app/ux/UxTokens;->ON_INK:I

    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 251
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->connectButton:Landroid/widget/TextView;

    iget-object v10, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    sget v12, Lcom/termux/app/ux/UxTokens;->INK:I

    const/16 v14, 0x3e7

    invoke-static {v10, v12, v14}, Lcom/termux/app/ux/UxTokens;->solid(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v10

    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 252
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->connectButton:Landroid/widget/TextView;

    const/4 v10, 0x1

    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setClickable(Z)V

    .line 253
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->connectButton:Landroid/widget/TextView;

    new-instance v10, Lcom/termux/app/ux/UxVpnPage$4;

    invoke-direct {v10, v0}, Lcom/termux/app/ux/UxVpnPage$4;-><init>(Lcom/termux/app/ux/UxVpnPage;)V

    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 259
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x42580000    # 54.0f

    invoke-direct {v0, v10}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v10

    invoke-direct {v2, v3, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 260
    const/high16 v10, 0x41d00000    # 26.0f

    invoke-direct {v0, v10}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v10

    iput v10, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 261
    iget-object v10, v0, Lcom/termux/app/ux/UxVpnPage;->connectButton:Landroid/widget/TextView;

    invoke-virtual {v1, v10, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 264
    const-string v2, "\u914d\u7f6e"

    invoke-direct {v0, v2}, Lcom/termux/app/ux/UxVpnPage;->sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    const/16 v10, 0x22

    invoke-direct {v0, v10}, Lcom/termux/app/ux/UxVpnPage;->sectionParams(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v1, v2, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 266
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v10, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 267
    const/4 v10, 0x1

    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 268
    invoke-static {v2}, Lcom/termux/app/ux/UxTokens;->applyCard(Landroid/view/View;)V

    .line 269
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v3, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 271
    new-instance v10, Landroid/widget/LinearLayout;

    iget-object v12, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v10, v12}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v10, v0, Lcom/termux/app/ux/UxVpnPage;->profileList:Landroid/widget/LinearLayout;

    .line 272
    iget-object v10, v0, Lcom/termux/app/ux/UxVpnPage;->profileList:Landroid/widget/LinearLayout;

    const/4 v12, 0x1

    invoke-virtual {v10, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 273
    iget-object v10, v0, Lcom/termux/app/ux/UxVpnPage;->profileList:Landroid/widget/LinearLayout;

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v12, v3, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v10, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 275
    invoke-direct {v0}, Lcom/termux/app/ux/UxVpnPage;->divider()Landroid/view/View;

    move-result-object v10

    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 276
    new-instance v10, Lcom/termux/app/ux/UxVpnPage$LinearLine;

    invoke-direct {v10, v0}, Lcom/termux/app/ux/UxVpnPage$LinearLine;-><init>(Lcom/termux/app/ux/UxVpnPage;)V

    .line 277
    invoke-direct {v0, v11}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v12

    const/high16 v14, 0x41500000    # 13.0f

    invoke-direct {v0, v14}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v15

    invoke-direct {v0, v11}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v5

    invoke-direct {v0, v14}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v14

    invoke-virtual {v10, v12, v15, v5, v14}, Lcom/termux/app/ux/UxVpnPage$LinearLine;->setPadding(IIII)V

    .line 278
    new-instance v5, Lcom/termux/app/ux/UxVpnPage$5;

    invoke-direct {v5, v0}, Lcom/termux/app/ux/UxVpnPage$5;-><init>(Lcom/termux/app/ux/UxVpnPage;)V

    const-string v12, "\u7c98\u8d34\u5bfc\u5165"

    invoke-direct {v0, v12, v5}, Lcom/termux/app/ux/UxVpnPage;->importAction(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v5

    .line 284
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v12, v9, v7, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v10, v5, v12}, Lcom/termux/app/ux/UxVpnPage$LinearLine;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 285
    new-instance v5, Lcom/termux/app/ux/UxVpnPage$6;

    invoke-direct {v5, v0}, Lcom/termux/app/ux/UxVpnPage$6;-><init>(Lcom/termux/app/ux/UxVpnPage;)V

    const-string v12, "\u6587\u4ef6\u5bfc\u5165"

    invoke-direct {v0, v12, v5}, Lcom/termux/app/ux/UxVpnPage;->importAction(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v5

    .line 291
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v12, v9, v7, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v10, v5, v12}, Lcom/termux/app/ux/UxVpnPage$LinearLine;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 292
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v3, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v10, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 295
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 296
    const/4 v10, 0x1

    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 297
    invoke-static {v2}, Lcom/termux/app/ux/UxTokens;->applyCard(Landroid/view/View;)V

    .line 298
    const/16 v5, 0xe

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxVpnPage;->sectionParams(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v1, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 301
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 302
    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 303
    const/16 v5, 0x10

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 304
    invoke-direct {v0, v4}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v5

    const/high16 v10, 0x41700000    # 15.0f

    invoke-direct {v0, v10}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v12

    invoke-direct {v0, v4}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v14

    invoke-direct {v0, v10}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v15

    invoke-virtual {v1, v5, v12, v14, v15}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 305
    const/4 v12, 0x1

    invoke-virtual {v1, v12}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 306
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v3, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 308
    const-string v5, "\u5f15\u64ce\u65e5\u5fd7"

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxVpnPage;->rowTitle(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v5

    .line 309
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v12, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v5, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 310
    new-instance v5, Landroid/widget/TextView;

    iget-object v12, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v5, v12}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->logSummary:Landroid/widget/TextView;

    .line 311
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->logSummary:Landroid/widget/TextView;

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 312
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->logSummary:Landroid/widget/TextView;

    sget v12, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-virtual {v5, v12}, Landroid/widget/TextView;->setTextColor(I)V

    .line 313
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->logSummary:Landroid/widget/TextView;

    const v12, 0x800005

    invoke-virtual {v5, v12}, Landroid/widget/TextView;->setGravity(I)V

    .line 314
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->logSummary:Landroid/widget/TextView;

    const/high16 v14, 0x41200000    # 10.0f

    invoke-direct {v0, v14}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v15

    const/high16 v10, 0x40c00000    # 6.0f

    invoke-direct {v0, v10}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v10

    invoke-virtual {v5, v15, v9, v10, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 315
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->logSummary:Landroid/widget/TextView;

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-direct {v10, v9, v7, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v5, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 316
    const-string v5, "\u203a"

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxVpnPage;->rowArrow(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->logArrow:Landroid/widget/TextView;

    .line 317
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->logArrow:Landroid/widget/TextView;

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 319
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v10, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v5, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->logSection:Landroid/widget/LinearLayout;

    .line 320
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->logSection:Landroid/widget/LinearLayout;

    const/4 v10, 0x1

    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 321
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->logSection:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v13}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 322
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->logSection:Landroid/widget/LinearLayout;

    invoke-direct {v0, v8}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v10

    invoke-direct {v0, v8}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v15

    invoke-direct {v0, v8}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v13

    invoke-virtual {v5, v10, v9, v15, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 323
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->logSection:Landroid/widget/LinearLayout;

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v3, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v5, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 325
    new-instance v5, Landroid/widget/ScrollView;

    iget-object v10, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v5, v10}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->logScroll:Landroid/widget/ScrollView;

    .line 326
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->logScroll:Landroid/widget/ScrollView;

    iget-object v10, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    sget v13, Lcom/termux/app/ux/UxTokens;->SURFACE_2:I

    const/16 v15, 0xa

    invoke-static {v10, v13, v15}, Lcom/termux/app/ux/UxTokens;->solid(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v10

    invoke-virtual {v5, v10}, Landroid/widget/ScrollView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 327
    new-instance v5, Landroid/widget/TextView;

    iget-object v10, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v5, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->logView:Landroid/widget/TextView;

    .line 328
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->logView:Landroid/widget/TextView;

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 329
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->logView:Landroid/widget/TextView;

    sget v10, Lcom/termux/app/ux/UxTokens;->INK_2:I

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 330
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->logView:Landroid/widget/TextView;

    invoke-direct {v0, v6}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v10

    invoke-direct {v0, v14}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v13

    invoke-direct {v0, v6}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v15

    invoke-direct {v0, v14}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v8

    invoke-virtual {v5, v10, v13, v15, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 331
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->logView:Landroid/widget/TextView;

    const/high16 v8, 0x40000000    # 2.0f

    invoke-direct {v0, v8}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v8

    int-to-float v8, v8

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-virtual {v5, v8, v15}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 332
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->logView:Landroid/widget/TextView;

    const-string v8, "\u5c1a\u65e0\u65e5\u5fd7"

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 335
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->logScroll:Landroid/widget/ScrollView;

    iget-object v8, v0, Lcom/termux/app/ux/UxVpnPage;->logView:Landroid/widget/TextView;

    new-instance v10, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v10, v3, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v8, v10}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 336
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->logScroll:Landroid/widget/ScrollView;

    invoke-virtual {v5, v9}, Landroid/widget/ScrollView;->setClipToPadding(Z)V

    .line 337
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->logScroll:Landroid/widget/ScrollView;

    const/high16 v8, 0x40800000    # 4.0f

    invoke-direct {v0, v8}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v10

    invoke-direct {v0, v8}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v8

    invoke-virtual {v5, v9, v10, v9, v8}, Landroid/widget/ScrollView;->setPadding(IIII)V

    .line 338
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->logScroll:Landroid/widget/ScrollView;

    new-instance v8, Lcom/termux/app/ux/UxVpnPage$7;

    invoke-direct {v8, v0}, Lcom/termux/app/ux/UxVpnPage$7;-><init>(Lcom/termux/app/ux/UxVpnPage;)V

    invoke-virtual {v5, v8}, Landroid/widget/ScrollView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 367
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->logSection:Landroid/widget/LinearLayout;

    iget-object v8, v0, Lcom/termux/app/ux/UxVpnPage;->logScroll:Landroid/widget/ScrollView;

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x43340000    # 180.0f

    invoke-direct {v0, v13}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v13

    invoke-direct {v10, v3, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v8, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 369
    new-instance v5, Lcom/termux/app/ux/UxVpnPage$8;

    invoke-direct {v5, v0}, Lcom/termux/app/ux/UxVpnPage$8;-><init>(Lcom/termux/app/ux/UxVpnPage;)V

    const-string v8, "\u6e05\u7a7a\u65e5\u5fd7"

    invoke-direct {v0, v8, v5}, Lcom/termux/app/ux/UxVpnPage;->importAction(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v5

    .line 376
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 377
    sget v8, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 378
    new-instance v8, Landroid/widget/LinearLayout;

    iget-object v10, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v8, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 379
    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 380
    invoke-virtual {v8, v12}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 381
    invoke-direct {v0, v11}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v10

    invoke-virtual {v8, v9, v10, v9, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 382
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v5, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 383
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->logSection:Landroid/widget/LinearLayout;

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v3, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v8, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 385
    new-instance v5, Lcom/termux/app/ux/UxVpnPage$9;

    invoke-direct {v5, v0}, Lcom/termux/app/ux/UxVpnPage$9;-><init>(Lcom/termux/app/ux/UxVpnPage;)V

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 394
    invoke-direct {v0}, Lcom/termux/app/ux/UxVpnPage;->divider()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 397
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 398
    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 399
    const/16 v5, 0x10

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 400
    invoke-direct {v0, v4}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v5

    const/high16 v8, 0x41700000    # 15.0f

    invoke-direct {v0, v8}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v10

    invoke-direct {v0, v4}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v11

    invoke-direct {v0, v8}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v8

    invoke-virtual {v1, v5, v10, v11, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 401
    const/4 v10, 0x1

    invoke-virtual {v1, v10}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 402
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v3, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 404
    const-string v5, "\u5386\u53f2\u6d41\u91cf"

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxVpnPage;->rowTitle(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v5

    .line 405
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 406
    new-instance v5, Landroid/widget/TextView;

    iget-object v8, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v5, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->historySummary:Landroid/widget/TextView;

    .line 407
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->historySummary:Landroid/widget/TextView;

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 408
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->historySummary:Landroid/widget/TextView;

    sget v6, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 409
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->historySummary:Landroid/widget/TextView;

    invoke-virtual {v5, v12}, Landroid/widget/TextView;->setGravity(I)V

    .line 410
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->historySummary:Landroid/widget/TextView;

    invoke-direct {v0, v14}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v6

    const/high16 v8, 0x40c00000    # 6.0f

    invoke-direct {v0, v8}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v8

    invoke-virtual {v5, v6, v9, v8, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 411
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->historySummary:Landroid/widget/TextView;

    invoke-static {v5}, Lcom/termux/app/ux/UxTokens;->tabular(Landroid/widget/TextView;)V

    .line 412
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->historySummary:Landroid/widget/TextView;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-direct {v6, v9, v7, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 413
    const-string v5, "\u203a"

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxVpnPage;->rowArrow(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->historyArrow:Landroid/widget/TextView;

    .line 414
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->historyArrow:Landroid/widget/TextView;

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 416
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v6, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v5, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->historySection:Landroid/widget/LinearLayout;

    .line 417
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->historySection:Landroid/widget/LinearLayout;

    const/4 v10, 0x1

    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 418
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->historySection:Landroid/widget/LinearLayout;

    const/16 v6, 0x8

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 419
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->historySection:Landroid/widget/LinearLayout;

    invoke-direct {v0, v4}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v6

    invoke-direct {v0, v4}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v4

    const/high16 v8, 0x41600000    # 14.0f

    invoke-direct {v0, v8}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v8

    invoke-virtual {v5, v6, v9, v4, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 420
    iget-object v4, v0, Lcom/termux/app/ux/UxVpnPage;->historySection:Landroid/widget/LinearLayout;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v3, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 422
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v4, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->historyList:Landroid/widget/LinearLayout;

    .line 423
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->historyList:Landroid/widget/LinearLayout;

    const/4 v10, 0x1

    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 424
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->historySection:Landroid/widget/LinearLayout;

    iget-object v4, v0, Lcom/termux/app/ux/UxVpnPage;->historyList:Landroid/widget/LinearLayout;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v3, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 426
    new-instance v2, Lcom/termux/app/ux/UxVpnPage$10;

    invoke-direct {v2, v0}, Lcom/termux/app/ux/UxVpnPage$10;-><init>(Lcom/termux/app/ux/UxVpnPage;)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 434
    return-void
.end method

.method public onHide()V
    .locals 2

    .line 502
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->refresh:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 503
    return-void
.end method

.method public onShow()V
    .locals 2

    .line 495
    invoke-direct {p0}, Lcom/termux/app/ux/UxVpnPage;->refreshState()V

    .line 496
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->refresh:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 497
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->refresh:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 498
    return-void
.end method
