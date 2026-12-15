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

    .line 112
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    iput-object p1, p0, Lcom/termux/app/ux/UxVpnPage;->ui:Landroid/os/Handler;

    .line 113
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

    .line 804
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    .line 805
    invoke-static {v1}, Lcom/termux/app/ux/UxVpnProfileStore;->active(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 804
    invoke-static {v0, v1}, Lcom/termux/app/ux/UxVpnProfileStore;->find(Landroid/content/Context;Ljava/lang/String;)Lcom/termux/app/ux/UxVpnProfileStore$Profile;

    move-result-object v0

    .line 806
    if-nez v0, :cond_0

    .line 807
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "\u914d\u7f6e\u4e0d\u5b58\u5728"

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V

    .line 808
    return-void

    .line 810
    :cond_0
    iget-object v0, v0, Lcom/termux/app/ux/UxVpnProfileStore$Profile;->config:Ljava/lang/String;

    invoke-static {v0}, Lcom/termux/app/ux/UxOvpnConfig;->parse(Ljava/lang/String;)Lcom/termux/app/ux/UxOvpnConfig;

    move-result-object v0

    .line 811
    invoke-virtual {v0}, Lcom/termux/app/ux/UxOvpnConfig;->needsUserPass()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_1

    iget-boolean v1, v0, Lcom/termux/app/ux/UxOvpnConfig;->keyEncrypted:Z

    if-nez v1, :cond_1

    .line 812
    invoke-direct {p0, v2, v2, v2}, Lcom/termux/app/ux/UxVpnPage;->startVpn(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 813
    return-void

    .line 815
    :cond_1
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 816
    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 817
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

    .line 818
    invoke-virtual {v0}, Lcom/termux/app/ux/UxOvpnConfig;->needsUserPass()Z

    move-result v3

    const-string v4, "\u8d26\u53f7"

    if-eqz v3, :cond_2

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxVpnPage;->field(Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v3

    goto :goto_0

    :cond_2
    move-object v3, v2

    .line 819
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

    .line 820
    :goto_1
    iget-boolean v0, v0, Lcom/termux/app/ux/UxOvpnConfig;->keyEncrypted:Z

    const-string v7, "\u79c1\u94a5\u5bc6\u7801"

    if-eqz v0, :cond_4

    invoke-direct {p0, v7}, Lcom/termux/app/ux/UxVpnPage;->field(Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v2

    .line 821
    :cond_4
    if-eqz v3, :cond_5

    .line 822
    invoke-direct {p0, v4, v3}, Lcom/termux/app/ux/UxVpnPage;->labeled(Ljava/lang/String;Landroid/widget/EditText;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 824
    :cond_5
    if-eqz v5, :cond_6

    .line 825
    invoke-direct {p0, v6, v5}, Lcom/termux/app/ux/UxVpnPage;->labeled(Ljava/lang/String;Landroid/widget/EditText;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 827
    :cond_6
    if-eqz v2, :cond_7

    .line 828
    invoke-direct {p0, v7, v2}, Lcom/termux/app/ux/UxVpnPage;->labeled(Ljava/lang/String;Landroid/widget/EditText;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 830
    :cond_7
    new-instance v0, Lcom/termux/app/ux/UxVpnPage$15;

    invoke-direct {v0, p0, v3, v5, v2}, Lcom/termux/app/ux/UxVpnPage$15;-><init>(Lcom/termux/app/ux/UxVpnPage;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;)V

    const-string v2, "\u8fde\u63a5\u51ed\u636e"

    invoke-direct {p0, v2, v1, v0}, Lcom/termux/app/ux/UxVpnPage;->showInputDialog(Ljava/lang/String;Landroid/view/View;Ljava/lang/Runnable;)V

    .line 838
    return-void
.end method

.method private askVpnPermission()V
    .locals 1

    .line 774
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxVpnPage;->askVpnPermission(Ljava/lang/Runnable;)V

    .line 775
    return-void
.end method

.method private askVpnPermission(Ljava/lang/Runnable;)V
    .locals 3

    .line 781
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v0}, Landroid/net/VpnService;->prepare(Landroid/content/Context;)Landroid/content/Intent;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 785
    nop

    .line 786
    if-nez v0, :cond_1

    .line 787
    if-eqz p1, :cond_0

    .line 788
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 790
    :cond_0
    return-void

    .line 796
    :cond_1
    :try_start_1
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const/16 v1, 0x5651

    invoke-virtual {p1, v0, v1}, Lcom/termux/app/ux/UxShellActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 797
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v0, "\u8bf7\u5141\u8bb8 VPN \u6388\u6743\uff0c\u7136\u540e\u56de\u5230\u6b64\u9875\u518d\u70b9\u4e00\u6b21\u8fde\u63a5"

    invoke-virtual {p1, v0}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 800
    goto :goto_0

    .line 798
    :catchall_0
    move-exception p1

    .line 799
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

    .line 801
    :goto_0
    return-void

    .line 782
    :catchall_1
    move-exception p1

    .line 783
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

    .line 784
    return-void
.end method

.method private divider()Landroid/view/View;
    .locals 4

    .line 451
    new-instance v0, Landroid/view/View;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 452
    sget v1, Lcom/termux/app/ux/UxTokens;->BORDER:I

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 453
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const v2, 0x3f19999a    # 0.6f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v2

    const/4 v3, 0x1

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    const/4 v3, -0x1

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 454
    const/high16 v2, 0x41800000    # 16.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 455
    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 456
    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 457
    return-object v0
.end method

.method private dp(F)I
    .locals 1

    .line 1138
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v0, p1}, Lcom/termux/app/ux/UxTokens;->dp(Landroid/content/Context;F)I

    move-result p1

    return p1
.end method

.method private field(Ljava/lang/String;)Landroid/widget/EditText;
    .locals 4

    .line 1056
    new-instance v0, Landroid/widget/EditText;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 1057
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 1058
    const/high16 p1, 0x41600000    # 14.0f

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setTextSize(F)V

    .line 1059
    sget p1, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setTextColor(I)V

    .line 1060
    sget p1, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 1061
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {p1}, Lcom/termux/app/ux/UxTokens;->field(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1062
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

    .line 1063
    return-object v0
.end method

.method public static handleFileResult(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 8

    .line 60
    invoke-static {p0, p1}, Lcom/termux/app/ux/UxBrowserPage;->handlePickerResult(Landroid/content/Context;Landroid/content/Intent;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 61
    return-void

    .line 63
    :cond_0
    if-eqz p0, :cond_9

    if-eqz p1, :cond_9

    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    if-nez v0, :cond_1

    goto/16 :goto_5

    .line 66
    :cond_1
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v2

    .line 67
    nop

    .line 68
    nop

    .line 70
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

    .line 72
    if-eqz v1, :cond_2

    :try_start_1
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 73
    invoke-interface {v1, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 75
    :catchall_0
    move-exception v0

    goto :goto_2

    .line 77
    :cond_2
    :goto_0
    if-eqz v1, :cond_3

    .line 78
    :goto_1
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    goto :goto_3

    .line 75
    :catchall_1
    move-exception v0

    move-object v1, p1

    .line 77
    :goto_2
    if-eqz v1, :cond_3

    .line 78
    goto :goto_1

    .line 81
    :cond_3
    :goto_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 83
    const/4 v1, 0x1

    :try_start_2
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v2

    .line 84
    if-nez v2, :cond_4

    .line 85
    const-string p1, "\u65e0\u6cd5\u8bfb\u53d6\u6240\u9009\u6587\u4ef6"

    invoke-static {p0, p1, v7}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 86
    return-void

    .line 88
    :cond_4
    new-instance v3, Ljava/io/BufferedReader;

    new-instance v4, Ljava/io/InputStreamReader;

    const-string v5, "UTF-8"

    invoke-direct {v4, v2, v5}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v3, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 90
    :goto_4
    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_5

    .line 91
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v4, 0xa

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_4

    .line 93
    :cond_5
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 98
    nop

    .line 99
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 100
    invoke-static {v0}, Lcom/termux/app/ux/UxOvpnConfig;->validate(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 101
    if-eqz v2, :cond_6

    .line 102
    invoke-static {p0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 103
    return-void

    .line 105
    :cond_6
    if-eqz p1, :cond_7

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_8

    .line 106
    :cond_7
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

    .line 108
    :cond_8
    invoke-static {p0, p1, v0}, Lcom/termux/app/ux/UxVpnProfileStore;->save(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 109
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

    .line 110
    return-void

    .line 94
    :catchall_2
    move-exception v0

    move-object p1, v0

    .line 95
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

    .line 96
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 97
    return-void

    .line 64
    :cond_9
    :goto_5
    return-void
.end method

.method private importAction(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;
    .locals 2

    .line 488
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 489
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 490
    const/high16 p1, 0x41600000    # 14.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 491
    sget p1, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 492
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 493
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 494
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 495
    return-object v0
.end method

.method private importConfig(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 992
    invoke-static {p2}, Lcom/termux/app/ux/UxOvpnConfig;->validate(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 993
    if-eqz v0, :cond_0

    .line 994
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {p1, v0}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V

    .line 995
    return-void

    .line 997
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v0, p1, p2}, Lcom/termux/app/ux/UxVpnProfileStore;->save(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 998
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

    .line 999
    invoke-direct {p0}, Lcom/termux/app/ux/UxVpnPage;->refreshState()V

    .line 1000
    return-void
.end method

.method private importFromUri(Landroid/net/Uri;)V
    .locals 5

    .line 902
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxVpnPage;->queryDisplayName(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v0

    .line 903
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 905
    :try_start_0
    iget-object v2, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v2}, Lcom/termux/app/ux/UxShellActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1

    .line 906
    if-nez p1, :cond_0

    .line 907
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v0, "\u65e0\u6cd5\u8bfb\u53d6\u6240\u9009\u6587\u4ef6"

    invoke-virtual {p1, v0}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V

    .line 908
    return-void

    .line 910
    :cond_0
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    const-string v4, "UTF-8"

    invoke-direct {v3, p1, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 912
    :goto_0
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 913
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const/16 v3, 0xa

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 915
    :cond_1
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 919
    nop

    .line 920
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 921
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

    .line 923
    :cond_3
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lcom/termux/app/ux/UxVpnPage;->importConfig(Ljava/lang/String;Ljava/lang/String;)V

    .line 924
    return-void

    .line 916
    :catchall_0
    move-exception p1

    .line 917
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

    .line 918
    return-void
.end method

.method private labeled(Ljava/lang/String;Landroid/widget/EditText;)Landroid/widget/LinearLayout;
    .locals 3

    .line 1067
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1068
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1069
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1070
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1071
    const/high16 p1, 0x41400000    # 12.0f

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1072
    sget p1, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1073
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {p1, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1074
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {p1, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1075
    const/high16 v1, 0x40c00000    # 6.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v1

    iput v1, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1076
    invoke-virtual {v0, p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1077
    return-object v0
.end method

.method private onConnectClick()V
    .locals 4

    .line 750
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxVpnState;->state(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 751
    const-string v1, "on"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "connecting"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 761
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxVpnProfileStore;->active(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    .line 762
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "\u8bf7\u5148\u5bfc\u5165\u5e76\u9009\u62e9\u4e00\u4e2a .ovpn \u914d\u7f6e"

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V

    .line 763
    return-void

    .line 765
    :cond_1
    new-instance v0, Lcom/termux/app/ux/UxVpnPage$14;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/UxVpnPage$14;-><init>(Lcom/termux/app/ux/UxVpnPage;)V

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxVpnPage;->askVpnPermission(Ljava/lang/Runnable;)V

    .line 771
    return-void

    .line 752
    :cond_2
    :goto_0
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-class v2, Lcom/termux/app/ux/UxVpnService;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 753
    const-string v1, "com.termux.app.ux.action.VPN_DISCONNECT"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 755
    :try_start_0
    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v1, v0}, Lcom/termux/app/ux/UxShellActivity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 758
    goto :goto_1

    .line 756
    :catchall_0
    move-exception v0

    .line 757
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

    .line 759
    :goto_1
    return-void
.end method

.method private pill(Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;
    .locals 2

    .line 1017
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1018
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1019
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 1020
    const/high16 p1, 0x41400000    # 12.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1021
    invoke-static {}, Lcom/termux/app/ux/UxTokens;->titleFace()Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1022
    if-eqz p2, :cond_0

    sget p1, Lcom/termux/app/ux/UxTokens;->ON_INK:I

    goto :goto_0

    :cond_0
    sget p1, Lcom/termux/app/ux/UxTokens;->INK:I

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1023
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    .line 1024
    if-eqz p2, :cond_1

    sget p2, Lcom/termux/app/ux/UxTokens;->INK:I

    goto :goto_1

    :cond_1
    sget p2, Lcom/termux/app/ux/UxTokens;->SURFACE_2:I

    .line 1023
    :goto_1
    const/16 v1, 0x3e7

    invoke-static {p1, p2, v1}, Lcom/termux/app/ux/UxTokens;->solid(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1025
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 1026
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1027
    return-object v0
.end method

.method private queryDisplayName(Landroid/net/Uri;)Ljava/lang/String;
    .locals 8

    .line 927
    nop

    .line 928
    nop

    .line 930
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

    .line 932
    if-eqz p1, :cond_0

    :try_start_1
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 933
    const/4 v0, 0x0

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v1, v0

    goto :goto_0

    .line 935
    :catchall_0
    move-exception v0

    goto :goto_2

    .line 937
    :cond_0
    :goto_0
    if-eqz p1, :cond_1

    .line 938
    :goto_1
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    goto :goto_3

    .line 935
    :catchall_1
    move-exception v0

    move-object p1, v1

    .line 937
    :goto_2
    if-eqz p1, :cond_1

    .line 938
    goto :goto_1

    .line 941
    :cond_1
    :goto_3
    return-object v1
.end method

.method private refreshState()V
    .locals 17

    .line 520
    move-object/from16 v1, p0

    const-string v0, "connecting"

    const-string v2, "\u2191 "

    :try_start_0
    iget-object v3, v1, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v3}, Lcom/termux/app/ux/UxVpnState;->state(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    .line 521
    iget-object v4, v1, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v4}, Lcom/termux/app/ux/UxVpnState;->message(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    .line 522
    iget-object v5, v1, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v5}, Lcom/termux/app/ux/UxVpnState;->profile(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    .line 523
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

    .line 524
    invoke-static {v7}, Lcom/termux/app/ux/UxVpnState;->bytesIn(Landroid/content/Context;)J

    move-result-wide v7

    invoke-static {v7, v8}, Lcom/termux/app/ux/UxVpnState;->formatBytes(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 525
    iget-object v7, v1, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v7}, Lcom/termux/app/ux/UxVpnState;->logs(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v7

    .line 526
    iget-object v8, v1, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v8}, Landroid/net/VpnService;->prepare(Landroid/content/Context;)Landroid/content/Intent;

    move-result-object v8

    if-nez v8, :cond_0

    const/4 v8, 0x1

    goto :goto_0

    :cond_0
    const/4 v8, 0x0

    .line 527
    :goto_0
    iget-object v11, v1, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v11}, Lcom/termux/app/ux/UxVpnProfileStore;->all(Landroid/content/Context;)Ljava/util/List;

    move-result-object v11

    .line 531
    new-instance v12, Ljava/lang/StringBuilder;

    const/16 v13, 0x40

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 532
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

    .line 533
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

    .line 534
    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v13

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 535
    const/4 v6, 0x0

    :goto_2
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v13

    const/16 v14, 0x2c

    if-ge v6, v13, :cond_2

    .line 536
    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-interface {v11, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/termux/app/ux/UxVpnProfileStore$Profile;

    iget-object v14, v14, Lcom/termux/app/ux/UxVpnProfileStore$Profile;->name:Ljava/lang/String;

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 535
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 538
    :cond_2
    iget-object v6, v1, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v6}, Lcom/termux/app/ux/UxVpnHistory;->totals(Landroid/content/Context;)[J

    move-result-object v6

    .line 539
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

    .line 540
    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 541
    iget-object v10, v1, Lcom/termux/app/ux/UxVpnPage;->lastSignature:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_3

    .line 542
    return-void

    .line 544
    :cond_3
    iput-object v9, v1, Lcom/termux/app/ux/UxVpnPage;->lastSignature:Ljava/lang/String;

    .line 546
    sget v9, Lcom/termux/app/ux/UxTokens;->MUTED:I

    .line 547
    const-string v10, "\u672a\u8fde\u63a5"

    .line 548
    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v14, "on"

    if-eqz v12, :cond_4

    .line 549
    :try_start_1
    sget v9, Lcom/termux/app/ux/UxTokens;->INK:I

    .line 550
    const-string v10, "\u8fde\u63a5\u4e2d"

    goto :goto_3

    .line 551
    :cond_4
    invoke-virtual {v14, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_5

    .line 552
    sget v9, Lcom/termux/app/ux/UxTokens;->INK:I

    .line 553
    const-string v10, "\u5df2\u8fde\u63a5"

    goto :goto_3

    .line 554
    :cond_5
    const-string v12, "error"

    invoke-virtual {v12, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_6

    .line 555
    nop

    .line 556
    const-string v10, "\u8fde\u63a5\u5931\u8d25"

    const v9, -0x94cb

    .line 558
    :cond_6
    :goto_3
    iget-object v12, v1, Lcom/termux/app/ux/UxVpnPage;->subtitleView:Landroid/widget/TextView;

    const-string v15, "\u9700\u8981\u7cfb\u7edf VPN \u6388\u6743\uff0c\u70b9\u6b64\u6388\u6743"

    invoke-virtual {v12, v15}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 559
    iget-object v12, v1, Lcom/termux/app/ux/UxVpnPage;->subtitleView:Landroid/widget/TextView;

    const/16 v15, 0x8

    if-eqz v8, :cond_7

    move v8, v15

    goto :goto_4

    :cond_7
    move/from16 v8, v16

    :goto_4
    invoke-virtual {v12, v8}, Landroid/widget/TextView;->setVisibility(I)V

    .line 560
    iget-object v8, v1, Lcom/termux/app/ux/UxVpnPage;->stateDot:Landroid/widget/TextView;

    iget-object v12, v1, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v12, v9}, Lcom/termux/app/ux/UxTokens;->dot(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 561
    iget-object v8, v1, Lcom/termux/app/ux/UxVpnPage;->stateLabel:Landroid/widget/TextView;

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 562
    invoke-direct {v1}, Lcom/termux/app/ux/UxVpnPage;->renderHistory()V

    .line 563
    iget-object v8, v1, Lcom/termux/app/ux/UxVpnPage;->stateMessage:Landroid/widget/TextView;

    invoke-interface {v11}, Ljava/util/List;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_8

    .line 564
    const-string v4, "\u5bfc\u5165 .ovpn \u914d\u7f6e\u540e\u70b9\u51fb\u8fde\u63a5"

    goto :goto_6

    .line 565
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

    .line 563
    :goto_6
    invoke-virtual {v8, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 567
    invoke-virtual {v14, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_b

    .line 568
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

    .line 569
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

    .line 570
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

    .line 573
    iget-object v3, v1, Lcom/termux/app/ux/UxVpnPage;->trafficRow:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_c

    move/from16 v15, v16

    :cond_c
    invoke-virtual {v3, v15}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 575
    iget-object v3, v1, Lcom/termux/app/ux/UxVpnPage;->connectButton:Landroid/widget/TextView;

    if-eqz v0, :cond_d

    const-string v4, "\u65ad\u5f00"

    goto :goto_9

    :cond_d
    const-string v4, "\u8fde\u63a5"

    :goto_9
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 576
    iget-object v3, v1, Lcom/termux/app/ux/UxVpnPage;->connectButton:Landroid/widget/TextView;

    if-eqz v0, :cond_e

    sget v4, Lcom/termux/app/ux/UxTokens;->INK:I

    goto :goto_a

    :cond_e
    sget v4, Lcom/termux/app/ux/UxTokens;->ON_INK:I

    :goto_a
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 577
    iget-object v3, v1, Lcom/termux/app/ux/UxVpnPage;->connectButton:Landroid/widget/TextView;

    const/16 v4, 0x3e7

    if-eqz v0, :cond_f

    .line 578
    iget-object v0, v1, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v0, v4}, Lcom/termux/app/ux/UxTokens;->outline(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    goto :goto_b

    .line 579
    :cond_f
    iget-object v0, v1, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    sget v8, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-static {v0, v8, v4}, Lcom/termux/app/ux/UxTokens;->solid(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    .line 577
    :goto_b
    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 581
    if-eqz v7, :cond_11

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_10

    goto :goto_c

    .line 585
    :cond_10
    iget-object v0, v1, Lcom/termux/app/ux/UxVpnPage;->logView:Landroid/widget/TextView;

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 586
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

    .line 582
    :cond_11
    :goto_c
    iget-object v0, v1, Lcom/termux/app/ux/UxVpnPage;->logView:Landroid/widget/TextView;

    const-string v3, "\u5c1a\u65e0\u65e5\u5fd7"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 583
    iget-object v0, v1, Lcom/termux/app/ux/UxVpnPage;->logSummary:Landroid/widget/TextView;

    const-string v3, "\u6682\u65e0"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 588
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

    .line 589
    invoke-static {v3, v4}, Lcom/termux/app/ux/UxVpnState;->formatBytes(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 588
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 590
    iget-object v0, v1, Lcom/termux/app/ux/UxVpnPage;->logScroll:Landroid/widget/ScrollView;

    new-instance v2, Lcom/termux/app/ux/UxVpnPage$11;

    invoke-direct {v2, v1}, Lcom/termux/app/ux/UxVpnPage$11;-><init>(Lcom/termux/app/ux/UxVpnPage;)V

    invoke-virtual {v0, v2}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    .line 596
    invoke-direct {v1, v5}, Lcom/termux/app/ux/UxVpnPage;->renderProfiles(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 598
    goto :goto_e

    .line 597
    :catchall_0
    move-exception v0

    .line 599
    :goto_e
    return-void
.end method

.method private renderHistory()V
    .locals 14

    .line 603
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->historyList:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    .line 604
    return-void

    .line 606
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->historyList:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 607
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxVpnHistory;->totals(Landroid/content/Context;)[J

    move-result-object v0

    .line 608
    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v1}, Lcom/termux/app/ux/UxVpnHistory;->recent(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    .line 610
    new-instance v2, Lcom/termux/app/ux/UxVpnPage$LinearLine;

    invoke-direct {v2, p0}, Lcom/termux/app/ux/UxVpnPage$LinearLine;-><init>(Lcom/termux/app/ux/UxVpnPage;)V

    .line 611
    new-instance v3, Landroid/widget/TextView;

    iget-object v4, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v3, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 612
    const-string v4, "\u7d2f\u8ba1"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 613
    const/high16 v4, 0x41400000    # 12.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 614
    sget v5, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 615
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v5, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v5}, Lcom/termux/app/ux/UxVpnPage$LinearLine;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 617
    new-instance v3, Landroid/widget/TextView;

    iget-object v5, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v3, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 618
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

    .line 619
    invoke-static {v9, v10}, Lcom/termux/app/ux/UxVpnState;->formatBytes(J)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 618
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 620
    const/high16 v5, 0x41600000    # 14.0f

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 621
    invoke-static {}, Lcom/termux/app/ux/UxTokens;->titleFace()Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 622
    sget v5, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 623
    invoke-static {v3}, Lcom/termux/app/ux/UxTokens;->tabular(Landroid/widget/TextView;)V

    .line 624
    const/high16 v5, 0x41200000    # 10.0f

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v5

    invoke-virtual {v3, v5, v8, v8, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 625
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v5, v8, v6, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v3, v5}, Lcom/termux/app/ux/UxVpnPage$LinearLine;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 626
    iget-object v3, p0, Lcom/termux/app/ux/UxVpnPage;->historyList:Landroid/widget/LinearLayout;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x1

    invoke-direct {v5, v9, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 628
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 629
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

    .line 630
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 631
    sget v0, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 632
    const/high16 v0, 0x40800000    # 4.0f

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v0

    invoke-virtual {v2, v8, v0, v8, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 633
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->historyList:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v9, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 635
    const/4 v0, 0x3

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 636
    move v2, v8

    :goto_1
    if-ge v2, v0, :cond_2

    .line 637
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/termux/app/ux/UxVpnHistory$Session;

    .line 638
    new-instance v5, Landroid/widget/TextView;

    iget-object v10, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v5, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 639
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

    .line 640
    invoke-static {v11, v12}, Lcom/termux/app/ux/UxVpnState;->formatBytes(J)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "  \u2193"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    iget-wide v11, v3, Lcom/termux/app/ux/UxVpnHistory$Session;->in:J

    .line 641
    invoke-static {v11, v12}, Lcom/termux/app/ux/UxVpnState;->formatBytes(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 639
    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 642
    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 643
    sget v3, Lcom/termux/app/ux/UxTokens;->INK_2:I

    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 644
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 645
    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 646
    invoke-static {v5}, Lcom/termux/app/ux/UxTokens;->tabular(Landroid/widget/TextView;)V

    .line 647
    const/high16 v3, 0x40c00000    # 6.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v3

    invoke-virtual {v5, v8, v3, v8, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 648
    iget-object v3, p0, Lcom/termux/app/ux/UxVpnPage;->historyList:Landroid/widget/LinearLayout;

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v9, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v5, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 636
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 650
    :cond_2
    return-void
.end method

.method private renderProfiles(Ljava/lang/String;)V
    .locals 16

    .line 653
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/termux/app/ux/UxVpnPage;->profileList:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 654
    iget-object v1, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v1}, Lcom/termux/app/ux/UxVpnProfileStore;->all(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    .line 655
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    const/high16 v3, 0x41400000    # 12.0f

    const/4 v4, -0x1

    const/high16 v5, 0x41800000    # 16.0f

    const/4 v6, -0x2

    if-eqz v2, :cond_0

    .line 656
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 657
    const-string v2, "\u8fd8\u6ca1\u6709\u914d\u7f6e\uff0c\u7528\u4e0b\u65b9\u6309\u94ae\u5bfc\u5165 .ovpn"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 658
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 659
    sget v2, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 660
    const/16 v2, 0x11

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 661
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

    .line 662
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->profileList:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 663
    return-void

    .line 665
    :cond_0
    const/4 v2, 0x0

    move v7, v2

    :goto_0
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v8

    if-ge v7, v8, :cond_3

    .line 666
    invoke-interface {v1, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/termux/app/ux/UxVpnProfileStore$Profile;

    .line 667
    iget-object v9, v8, Lcom/termux/app/ux/UxVpnProfileStore$Profile;->name:Ljava/lang/String;

    move-object/from16 v10, p1

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    .line 668
    iget-object v11, v8, Lcom/termux/app/ux/UxVpnProfileStore$Profile;->name:Ljava/lang/String;

    .line 670
    new-instance v12, Landroid/widget/LinearLayout;

    iget-object v13, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v12, v13}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 671
    invoke-virtual {v12, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 672
    const/16 v13, 0x10

    invoke-virtual {v12, v13}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 673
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

    .line 674
    const/4 v5, 0x1

    invoke-virtual {v12, v5}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 675
    new-instance v13, Lcom/termux/app/ux/UxVpnPage$12;

    invoke-direct {v13, v0, v11}, Lcom/termux/app/ux/UxVpnPage$12;-><init>(Lcom/termux/app/ux/UxVpnPage;Ljava/lang/String;)V

    invoke-virtual {v12, v13}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 686
    iget-object v13, v0, Lcom/termux/app/ux/UxVpnPage;->profileList:Landroid/widget/LinearLayout;

    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v14, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v13, v12, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 689
    new-instance v13, Landroid/widget/TextView;

    iget-object v14, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v13, v14}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 690
    iget-object v14, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    sget v15, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-static {v14, v15}, Lcom/termux/app/ux/UxTokens;->dot(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v14

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 691
    if-eqz v9, :cond_1

    move v9, v2

    goto :goto_1

    :cond_1
    const/4 v9, 0x4

    :goto_1
    invoke-virtual {v13, v9}, Landroid/widget/TextView;->setVisibility(I)V

    .line 692
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x40c00000    # 6.0f

    invoke-direct {v0, v14}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v15

    invoke-direct {v0, v14}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v14

    invoke-direct {v9, v15, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 693
    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v14

    iput v14, v9, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 694
    invoke-virtual {v12, v13, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 696
    new-instance v9, Landroid/widget/LinearLayout;

    iget-object v13, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v9, v13}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 697
    invoke-virtual {v9, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 698
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v13, v2, v6, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v12, v9, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 700
    new-instance v13, Landroid/widget/TextView;

    iget-object v14, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v13, v14}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 701
    iget-object v14, v8, Lcom/termux/app/ux/UxVpnProfileStore$Profile;->name:Ljava/lang/String;

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 702
    const/high16 v14, 0x41800000    # 16.0f

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setTextSize(F)V

    .line 703
    invoke-static {}, Lcom/termux/app/ux/UxTokens;->titleFace()Landroid/graphics/Typeface;

    move-result-object v15

    invoke-virtual {v13, v15}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 704
    sget v15, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-virtual {v13, v15}, Landroid/widget/TextView;->setTextColor(I)V

    .line 705
    invoke-virtual {v13, v5}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 706
    sget-object v15, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v13, v15}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 707
    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v15, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v13, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 709
    iget-object v8, v8, Lcom/termux/app/ux/UxVpnProfileStore$Profile;->config:Ljava/lang/String;

    invoke-static {v8}, Lcom/termux/app/ux/UxOvpnConfig;->parse(Ljava/lang/String;)Lcom/termux/app/ux/UxOvpnConfig;

    move-result-object v8

    .line 710
    new-instance v13, Landroid/widget/TextView;

    iget-object v15, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v13, v15}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 711
    invoke-virtual {v8}, Lcom/termux/app/ux/UxOvpnConfig;->serverSummary()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v13, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 712
    invoke-virtual {v13, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 713
    sget v8, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-virtual {v13, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 714
    const/high16 v8, 0x40400000    # 3.0f

    invoke-direct {v0, v8}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v8

    invoke-virtual {v13, v2, v8, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 715
    invoke-virtual {v13, v5}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 716
    sget-object v8, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v13, v8}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 717
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v13, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 719
    sget v8, Lcom/termux/app/ux/UxTokens;->MUTED:I

    new-instance v9, Lcom/termux/app/ux/UxVpnPage$13;

    invoke-direct {v9, v0, v11}, Lcom/termux/app/ux/UxVpnPage$13;-><init>(Lcom/termux/app/ux/UxVpnPage;Ljava/lang/String;)V

    const-string v11, "\u5220\u9664"

    invoke-direct {v0, v11, v8, v9}, Lcom/termux/app/ux/UxVpnPage;->textAction(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v8

    .line 739
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x42380000    # 46.0f

    invoke-direct {v0, v11}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v11

    invoke-direct {v9, v11, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v12, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 741
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v8

    sub-int/2addr v8, v5

    if-ge v7, v8, :cond_2

    .line 742
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->profileList:Landroid/widget/LinearLayout;

    invoke-direct {v0}, Lcom/termux/app/ux/UxVpnPage;->divider()Landroid/view/View;

    move-result-object v8

    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 665
    :cond_2
    add-int/lit8 v7, v7, 0x1

    move v5, v14

    goto/16 :goto_0

    .line 745
    :cond_3
    return-void
.end method

.method private resDrawable(Ljava/lang/String;)I
    .locals 3

    .line 1134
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

    .line 480
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 481
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 482
    const/high16 p1, 0x41600000    # 14.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 483
    sget p1, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 484
    return-object v0
.end method

.method private rowTitle(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 2

    .line 472
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 473
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 474
    const/high16 p1, 0x41600000    # 14.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 475
    sget p1, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 476
    return-object v0
.end method

.method private sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 4

    .line 1045
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1046
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1047
    const/high16 p1, 0x41400000    # 12.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1048
    sget p1, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1049
    invoke-static {}, Lcom/termux/app/ux/UxTokens;->titleFace()Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1050
    const p1, 0x3d75c28f    # 0.06f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1051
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

    .line 1052
    return-object v0
.end method

.method private sectionParams(I)Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    .line 444
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 445
    int-to-float p1, p1

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result p1

    iput p1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 446
    return-object v0
.end method

.method private showEditProfile(Ljava/lang/String;)V
    .locals 6

    .line 946
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v0, p1}, Lcom/termux/app/ux/UxVpnProfileStore;->find(Landroid/content/Context;Ljava/lang/String;)Lcom/termux/app/ux/UxVpnProfileStore$Profile;

    move-result-object p1

    .line 947
    if-nez p1, :cond_0

    .line 948
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v0, "\u914d\u7f6e\u5df2\u4e0d\u5b58\u5728"

    invoke-virtual {p1, v0}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V

    .line 949
    return-void

    .line 951
    :cond_0
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 952
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 953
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

    .line 955
    const-string v2, "\u914d\u7f6e\u540d\u79f0"

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxVpnPage;->field(Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v2

    .line 956
    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 957
    iget-object v1, p1, Lcom/termux/app/ux/UxVpnProfileStore$Profile;->name:Ljava/lang/String;

    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 958
    const-string v1, "\u540d\u79f0"

    invoke-direct {p0, v1, v2}, Lcom/termux/app/ux/UxVpnPage;->labeled(Ljava/lang/String;Landroid/widget/EditText;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 960
    const-string v1, "\u5b8c\u6574 .ovpn \u5185\u5bb9"

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxVpnPage;->field(Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v1

    .line 961
    const v3, 0x20001

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setInputType(I)V

    .line 962
    const/16 v3, 0x8

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setLines(I)V

    .line 963
    const v3, 0x800033

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setGravity(I)V

    .line 964
    iget-object v3, p1, Lcom/termux/app/ux/UxVpnProfileStore$Profile;->config:Ljava/lang/String;

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 965
    const-string v3, ".ovpn \u5185\u5bb9"

    invoke-direct {p0, v3, v1}, Lcom/termux/app/ux/UxVpnPage;->labeled(Ljava/lang/String;Landroid/widget/EditText;)Landroid/widget/LinearLayout;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 967
    new-instance v3, Lcom/termux/app/ux/UxVpnPage$17;

    invoke-direct {v3, p0, v2, p1, v1}, Lcom/termux/app/ux/UxVpnPage$17;-><init>(Lcom/termux/app/ux/UxVpnPage;Landroid/widget/EditText;Lcom/termux/app/ux/UxVpnProfileStore$Profile;Landroid/widget/EditText;)V

    const-string p1, "\u7f16\u8f91\u914d\u7f6e"

    invoke-direct {p0, p1, v0, v3}, Lcom/termux/app/ux/UxVpnPage;->showInputDialog(Ljava/lang/String;Landroid/view/View;Ljava/lang/Runnable;)V

    .line 989
    return-void
.end method

.method private showFileImport()V
    .locals 4

    .line 889
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 890
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 891
    const-string v1, "*/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 895
    :try_start_0
    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const/16 v2, 0x5650

    invoke-virtual {v1, v0, v2}, Lcom/termux/app/ux/UxShellActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 898
    goto :goto_0

    .line 896
    :catchall_0
    move-exception v0

    .line 897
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

    .line 899
    :goto_0
    return-void
.end method

.method private showInputDialog(Ljava/lang/String;Landroid/view/View;Ljava/lang/Runnable;)V
    .locals 8

    .line 1081
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1082
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1083
    iget-object v2, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v2}, Lcom/termux/app/ux/UxTokens;->cardBg(Landroid/content/Context;)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1084
    const/high16 v2, 0x41900000    # 18.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v4

    .line 1085
    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v2

    .line 1084
    invoke-virtual {v0, v3, v4, v5, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1086
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1087
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1088
    const/high16 p1, 0x41880000    # 17.0f

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1089
    invoke-static {}, Lcom/termux/app/ux/UxTokens;->titleFace()Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1090
    sget p1, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1091
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1092
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {p1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1093
    const/high16 v4, 0x41600000    # 14.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v4

    iput v4, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1094
    invoke-virtual {v0, p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1096
    new-instance p1, Lcom/termux/app/ux/UxVpnPage$LinearLine;

    invoke-direct {p1, p0}, Lcom/termux/app/ux/UxVpnPage$LinearLine;-><init>(Lcom/termux/app/ux/UxVpnPage;)V

    .line 1097
    const p2, 0x800015

    invoke-virtual {p1, p2}, Lcom/termux/app/ux/UxVpnPage$LinearLine;->setGravity(I)V

    .line 1098
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p2, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1099
    const/high16 v2, 0x41800000    # 16.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v2

    iput v2, p2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1100
    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1101
    new-instance p2, Lcom/termux/app/ux/UxVpnPage$18;

    invoke-direct {p2, p0}, Lcom/termux/app/ux/UxVpnPage$18;-><init>(Lcom/termux/app/ux/UxVpnPage;)V

    const-string v2, "\u53d6\u6d88"

    const/4 v4, 0x0

    invoke-direct {p0, v2, v4, p2}, Lcom/termux/app/ux/UxVpnPage;->pill(Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object p2

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    .line 1106
    const/high16 v4, 0x42800000    # 64.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v5

    const/high16 v6, 0x42080000    # 34.0f

    invoke-direct {p0, v6}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v7

    invoke-direct {v2, v5, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1101
    invoke-virtual {p1, p2, v2}, Lcom/termux/app/ux/UxVpnPage$LinearLine;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 1107
    new-instance p2, Lcom/termux/app/ux/UxVpnPage$19;

    invoke-direct {p2, p0, p3}, Lcom/termux/app/ux/UxVpnPage$19;-><init>(Lcom/termux/app/ux/UxVpnPage;Ljava/lang/Runnable;)V

    const-string p3, "\u786e\u5b9a"

    invoke-direct {p0, p3, v1, p2}, Lcom/termux/app/ux/UxVpnPage;->pill(Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object p2

    .line 1114
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v2

    invoke-direct {p0, v6}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v4

    invoke-direct {p3, v2, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1115
    const/high16 v2, 0x41000000    # 8.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v2

    iput v2, p3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1116
    invoke-virtual {p1, p2, p3}, Lcom/termux/app/ux/UxVpnPage$LinearLine;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 1118
    new-instance p1, Landroid/app/Dialog;

    iget-object p2, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {p1, p2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/termux/app/ux/UxVpnPage;->inputDialog:Landroid/app/Dialog;

    .line 1119
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnPage;->inputDialog:Landroid/app/Dialog;

    invoke-virtual {p1, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 1120
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnPage;->inputDialog:Landroid/app/Dialog;

    invoke-virtual {p1, v1}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 1121
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnPage;->inputDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    .line 1124
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnPage;->inputDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    .line 1125
    if-eqz p1, :cond_0

    .line 1126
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

    .line 1127
    invoke-virtual {p1, p2, v3}, Landroid/view/Window;->setLayout(II)V

    .line 1129
    :cond_0
    return-void
.end method

.method private showPasteImport()V
    .locals 6

    .line 863
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 864
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 865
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

    .line 866
    const-string v2, "\u914d\u7f6e\u540d\u79f0"

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxVpnPage;->field(Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v2

    .line 867
    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 868
    const-string v1, "\u540d\u79f0"

    invoke-direct {p0, v1, v2}, Lcom/termux/app/ux/UxVpnPage;->labeled(Ljava/lang/String;Landroid/widget/EditText;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 869
    const-string v1, "\u7c98\u8d34\u5b8c\u6574 .ovpn \u5185\u5bb9"

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxVpnPage;->field(Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v1

    .line 870
    const v3, 0x20001

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setInputType(I)V

    .line 871
    const/16 v3, 0x8

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setLines(I)V

    .line 872
    const v3, 0x800033

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setGravity(I)V

    .line 873
    const-string v3, ".ovpn \u5185\u5bb9"

    invoke-direct {p0, v3, v1}, Lcom/termux/app/ux/UxVpnPage;->labeled(Ljava/lang/String;Landroid/widget/EditText;)Landroid/widget/LinearLayout;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 874
    new-instance v3, Lcom/termux/app/ux/UxVpnPage$16;

    invoke-direct {v3, p0, v1, v2}, Lcom/termux/app/ux/UxVpnPage$16;-><init>(Lcom/termux/app/ux/UxVpnPage;Landroid/widget/EditText;Landroid/widget/EditText;)V

    const-string v1, "\u5bfc\u5165\u914d\u7f6e"

    invoke-direct {p0, v1, v0, v3}, Lcom/termux/app/ux/UxVpnPage;->showInputDialog(Ljava/lang/String;Landroid/view/View;Ljava/lang/Runnable;)V

    .line 885
    return-void
.end method

.method private startVpn(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 842
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-class v2, Lcom/termux/app/ux/UxVpnService;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "com.termux.app.ux.action.VPN_CONNECT"

    .line 843
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 844
    if-eqz p1, :cond_0

    .line 845
    const-string v1, "com.termux.app.ux.extra.VPN_USERNAME"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 847
    :cond_0
    if-eqz p2, :cond_1

    .line 848
    const-string p1, "com.termux.app.ux.extra.VPN_PASSWORD"

    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 850
    :cond_1
    if-eqz p3, :cond_2

    .line 851
    const-string p1, "com.termux.app.ux.extra.VPN_KEY_PASSWORD"

    invoke-virtual {v0, p1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 853
    :cond_2
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {p1, v0}, Lcom/termux/app/ux/UxShellActivity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 854
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string p2, "\u6b63\u5728\u8fde\u63a5 OpenVPN\u2026"

    invoke-virtual {p1, p2}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 857
    goto :goto_0

    .line 855
    :catchall_0
    move-exception p1

    .line 856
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

    .line 858
    :goto_0
    return-void
.end method

.method private textAction(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;
    .locals 2

    .line 1032
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1033
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1034
    const/high16 p1, 0x41400000    # 12.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1035
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 1036
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1037
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 1038
    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 1039
    const/high16 p2, 0x41000000    # 8.0f

    invoke-direct {p0, p2}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v1

    invoke-direct {p0, p2}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result p2

    invoke-virtual {v0, v1, p1, p2, p1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1040
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1041
    return-object v0
.end method

.method private trafficCell(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 2

    .line 462
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 463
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

    .line 464
    const/high16 p1, 0x41980000    # 19.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 465
    invoke-static {}, Lcom/termux/app/ux/UxTokens;->titleFace()Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 466
    sget p1, Lcom/termux/app/ux/UxTokens;->INK_2:I

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 467
    invoke-static {v0}, Lcom/termux/app/ux/UxTokens;->tabular(Landroid/widget/TextView;)V

    .line 468
    return-object v0
.end method


# virtual methods
.method public onBackPressed()Z
    .locals 2

    .line 512
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const/4 v1, 0x7

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxShellActivity;->switchTo(I)V

    .line 513
    const/4 v0, 0x1

    return v0
.end method

.method public onCreate(Landroid/content/Context;Landroid/view/ViewGroup;)V
    .locals 16

    .line 144
    move-object/from16 v0, p0

    new-instance v1, Landroid/widget/FrameLayout;

    move-object/from16 v2, p1

    invoke-direct {v1, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 145
    sget v2, Lcom/termux/app/ux/UxTokens;->BG:I

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 146
    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    move-object/from16 v4, p2

    invoke-virtual {v4, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 147
    iput-object v1, v0, Lcom/termux/app/ux/UxVpnPage;->root:Landroid/view/View;

    .line 149
    new-instance v2, Landroid/widget/ScrollView;

    iget-object v4, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v4}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 150
    sget v4, Lcom/termux/app/ux/UxTokens;->BG:I

    invoke-virtual {v2, v4}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 151
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v4, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 153
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v4, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 154
    const/4 v4, 0x1

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 155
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

    .line 158
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v7, -0x2

    invoke-direct {v6, v3, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v1, v6}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 161
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v6, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 162
    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 163
    const/16 v6, 0x10

    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 164
    const/high16 v8, 0x41600000    # 14.0f

    invoke-direct {v0, v8}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v10

    invoke-virtual {v2, v9, v10, v9, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 165
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v3, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 167
    new-instance v10, Landroid/widget/ImageView;

    iget-object v11, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v10, v11}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 168
    const-string v11, "ux_ic_back"

    invoke-direct {v0, v11}, Lcom/termux/app/ux/UxVpnPage;->resDrawable(Ljava/lang/String;)I

    move-result v11

    .line 169
    if-eqz v11, :cond_0

    .line 170
    invoke-virtual {v10, v11}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 172
    :cond_0
    sget v11, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-virtual {v10, v11}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 173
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

    .line 174
    iget-object v12, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v12, v9}, Lcom/termux/app/ux/UxTokens;->pill(Landroid/content/Context;Z)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v12

    invoke-virtual {v10, v12}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 175
    invoke-virtual {v10, v4}, Landroid/widget/ImageView;->setClickable(Z)V

    .line 176
    const-string v12, "\u8fd4\u56de"

    invoke-virtual {v10, v12}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 177
    new-instance v12, Lcom/termux/app/ux/UxVpnPage$2;

    invoke-direct {v12, v0}, Lcom/termux/app/ux/UxVpnPage$2;-><init>(Lcom/termux/app/ux/UxVpnPage;)V

    invoke-virtual {v10, v12}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 183
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x42180000    # 38.0f

    invoke-direct {v0, v13}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v14

    invoke-direct {v0, v13}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v13

    invoke-direct {v12, v14, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 184
    invoke-direct {v0, v11}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v13

    iput v13, v12, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 185
    invoke-virtual {v2, v10, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 187
    new-instance v10, Landroid/widget/TextView;

    iget-object v12, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v10, v12}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 188
    const-string v12, "OpenVpn Core"

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 189
    const/high16 v12, 0x41d00000    # 26.0f

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 190
    invoke-static {}, Lcom/termux/app/ux/UxTokens;->titleFace()Landroid/graphics/Typeface;

    move-result-object v13

    invoke-virtual {v10, v13}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 191
    sget v13, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-virtual {v10, v13}, Landroid/widget/TextView;->setTextColor(I)V

    .line 192
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v13, v9, v7, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v10, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 194
    new-instance v10, Landroid/widget/ImageView;

    iget-object v13, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v10, v13}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 195
    const-string v13, "ux_ic_vpn"

    invoke-direct {v0, v13}, Lcom/termux/app/ux/UxVpnPage;->resDrawable(Ljava/lang/String;)I

    move-result v13

    .line 196
    if-eqz v13, :cond_1

    .line 197
    invoke-virtual {v10, v13}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 198
    sget v13, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-virtual {v10, v13}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 200
    :cond_1
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v15

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v6

    invoke-direct {v13, v15, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v10, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 203
    new-instance v2, Landroid/widget/TextView;

    iget-object v6, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->subtitleView:Landroid/widget/TextView;

    .line 204
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->subtitleView:Landroid/widget/TextView;

    const/high16 v6, 0x41400000    # 12.0f

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 205
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->subtitleView:Landroid/widget/TextView;

    sget v10, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 206
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->subtitleView:Landroid/widget/TextView;

    const/high16 v10, 0x40000000    # 2.0f

    invoke-direct {v0, v10}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v13

    invoke-virtual {v2, v9, v13, v9, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 207
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->subtitleView:Landroid/widget/TextView;

    const/16 v13, 0x8

    invoke-virtual {v2, v13}, Landroid/widget/TextView;->setVisibility(I)V

    .line 208
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->subtitleView:Landroid/widget/TextView;

    new-instance v15, Lcom/termux/app/ux/UxVpnPage$3;

    invoke-direct {v15, v0}, Lcom/termux/app/ux/UxVpnPage$3;-><init>(Lcom/termux/app/ux/UxVpnPage;)V

    invoke-virtual {v2, v15}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 214
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->subtitleView:Landroid/widget/TextView;

    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v15, v3, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 217
    new-instance v2, Lcom/termux/app/ux/UxVpnPage$LinearLine;

    invoke-direct {v2, v0}, Lcom/termux/app/ux/UxVpnPage$LinearLine;-><init>(Lcom/termux/app/ux/UxVpnPage;)V

    .line 218
    const/high16 v15, 0x41f00000    # 30.0f

    invoke-direct {v0, v15}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v10

    invoke-virtual {v2, v9, v10, v9, v9}, Lcom/termux/app/ux/UxVpnPage$LinearLine;->setPadding(IIII)V

    .line 219
    new-instance v10, Landroid/widget/TextView;

    iget-object v12, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v10, v12}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v10, v0, Lcom/termux/app/ux/UxVpnPage;->stateDot:Landroid/widget/TextView;

    .line 220
    iget-object v10, v0, Lcom/termux/app/ux/UxVpnPage;->stateDot:Landroid/widget/TextView;

    iget-object v12, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    sget v4, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-static {v12, v4}, Lcom/termux/app/ux/UxTokens;->dot(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v10, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 221
    iget-object v4, v0, Lcom/termux/app/ux/UxVpnPage;->stateDot:Landroid/widget/TextView;

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v11}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v12

    invoke-direct {v0, v11}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v14

    invoke-direct {v10, v12, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v10}, Lcom/termux/app/ux/UxVpnPage$LinearLine;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 223
    new-instance v4, Landroid/widget/TextView;

    iget-object v10, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v4, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v4, v0, Lcom/termux/app/ux/UxVpnPage;->stateLabel:Landroid/widget/TextView;

    .line 224
    iget-object v4, v0, Lcom/termux/app/ux/UxVpnPage;->stateLabel:Landroid/widget/TextView;

    const-string v10, "\u672a\u8fde\u63a5"

    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 225
    iget-object v4, v0, Lcom/termux/app/ux/UxVpnPage;->stateLabel:Landroid/widget/TextView;

    invoke-virtual {v4, v15}, Landroid/widget/TextView;->setTextSize(F)V

    .line 226
    iget-object v4, v0, Lcom/termux/app/ux/UxVpnPage;->stateLabel:Landroid/widget/TextView;

    invoke-static {}, Lcom/termux/app/ux/UxTokens;->titleFace()Landroid/graphics/Typeface;

    move-result-object v10

    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 227
    iget-object v4, v0, Lcom/termux/app/ux/UxVpnPage;->stateLabel:Landroid/widget/TextView;

    sget v10, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 228
    iget-object v4, v0, Lcom/termux/app/ux/UxVpnPage;->stateLabel:Landroid/widget/TextView;

    invoke-direct {v0, v6}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v10

    invoke-virtual {v4, v10, v9, v9, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 229
    iget-object v4, v0, Lcom/termux/app/ux/UxVpnPage;->stateLabel:Landroid/widget/TextView;

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v10}, Lcom/termux/app/ux/UxVpnPage$LinearLine;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 230
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v3, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 232
    new-instance v2, Landroid/widget/TextView;

    iget-object v4, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->stateMessage:Landroid/widget/TextView;

    .line 233
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->stateMessage:Landroid/widget/TextView;

    const-string v4, "\u5bfc\u5165 .ovpn \u914d\u7f6e\u540e\u70b9\u51fb\u8fde\u63a5"

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 234
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->stateMessage:Landroid/widget/TextView;

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 235
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->stateMessage:Landroid/widget/TextView;

    sget v4, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 236
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->stateMessage:Landroid/widget/TextView;

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v4

    const/high16 v5, 0x40800000    # 4.0f

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v10

    invoke-virtual {v2, v4, v10, v9, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 237
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->stateMessage:Landroid/widget/TextView;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v3, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 240
    new-instance v2, Lcom/termux/app/ux/UxVpnPage$LinearLine;

    invoke-direct {v2, v0}, Lcom/termux/app/ux/UxVpnPage$LinearLine;-><init>(Lcom/termux/app/ux/UxVpnPage;)V

    iput-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->trafficRow:Landroid/widget/LinearLayout;

    .line 241
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->trafficRow:Landroid/widget/LinearLayout;

    const/high16 v4, 0x41b00000    # 22.0f

    invoke-direct {v0, v4}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v4

    invoke-virtual {v2, v9, v4, v9, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 242
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->trafficRow:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v13}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 243
    const-string v2, "\u2191"

    const-string v4, "0 B"

    invoke-direct {v0, v2, v4}, Lcom/termux/app/ux/UxVpnPage;->trafficCell(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->trafficUp:Landroid/widget/TextView;

    .line 244
    const-string v2, "\u2193"

    invoke-direct {v0, v2, v4}, Lcom/termux/app/ux/UxVpnPage;->trafficCell(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->trafficDown:Landroid/widget/TextView;

    .line 245
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->trafficRow:Landroid/widget/LinearLayout;

    iget-object v4, v0, Lcom/termux/app/ux/UxVpnPage;->trafficUp:Landroid/widget/TextView;

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v10, v9, v7, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v4, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 246
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->trafficRow:Landroid/widget/LinearLayout;

    iget-object v4, v0, Lcom/termux/app/ux/UxVpnPage;->trafficDown:Landroid/widget/TextView;

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v9, v7, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v4, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 247
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->trafficRow:Landroid/widget/LinearLayout;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v3, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 250
    new-instance v2, Landroid/widget/TextView;

    iget-object v4, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->connectButton:Landroid/widget/TextView;

    .line 251
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->connectButton:Landroid/widget/TextView;

    const-string v4, "\u8fde\u63a5"

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 252
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->connectButton:Landroid/widget/TextView;

    const/high16 v4, 0x41800000    # 16.0f

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 253
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->connectButton:Landroid/widget/TextView;

    invoke-static {}, Lcom/termux/app/ux/UxTokens;->titleFace()Landroid/graphics/Typeface;

    move-result-object v10

    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 254
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->connectButton:Landroid/widget/TextView;

    const/16 v10, 0x11

    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setGravity(I)V

    .line 255
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->connectButton:Landroid/widget/TextView;

    sget v10, Lcom/termux/app/ux/UxTokens;->ON_INK:I

    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 256
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->connectButton:Landroid/widget/TextView;

    iget-object v10, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    sget v12, Lcom/termux/app/ux/UxTokens;->INK:I

    const/16 v14, 0x3e7

    invoke-static {v10, v12, v14}, Lcom/termux/app/ux/UxTokens;->solid(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v10

    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 257
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->connectButton:Landroid/widget/TextView;

    const/4 v10, 0x1

    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setClickable(Z)V

    .line 258
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->connectButton:Landroid/widget/TextView;

    new-instance v10, Lcom/termux/app/ux/UxVpnPage$4;

    invoke-direct {v10, v0}, Lcom/termux/app/ux/UxVpnPage$4;-><init>(Lcom/termux/app/ux/UxVpnPage;)V

    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 264
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x42580000    # 54.0f

    invoke-direct {v0, v10}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v10

    invoke-direct {v2, v3, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 265
    const/high16 v10, 0x41d00000    # 26.0f

    invoke-direct {v0, v10}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v10

    iput v10, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 266
    iget-object v10, v0, Lcom/termux/app/ux/UxVpnPage;->connectButton:Landroid/widget/TextView;

    invoke-virtual {v1, v10, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 269
    const-string v2, "\u914d\u7f6e"

    invoke-direct {v0, v2}, Lcom/termux/app/ux/UxVpnPage;->sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    const/16 v10, 0x22

    invoke-direct {v0, v10}, Lcom/termux/app/ux/UxVpnPage;->sectionParams(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v1, v2, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 271
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v10, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 272
    const/4 v10, 0x1

    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 273
    invoke-static {v2}, Lcom/termux/app/ux/UxTokens;->applyCard(Landroid/view/View;)V

    .line 274
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v3, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 276
    new-instance v10, Landroid/widget/LinearLayout;

    iget-object v12, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v10, v12}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v10, v0, Lcom/termux/app/ux/UxVpnPage;->profileList:Landroid/widget/LinearLayout;

    .line 277
    iget-object v10, v0, Lcom/termux/app/ux/UxVpnPage;->profileList:Landroid/widget/LinearLayout;

    const/4 v12, 0x1

    invoke-virtual {v10, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 278
    iget-object v10, v0, Lcom/termux/app/ux/UxVpnPage;->profileList:Landroid/widget/LinearLayout;

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v12, v3, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v10, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 280
    invoke-direct {v0}, Lcom/termux/app/ux/UxVpnPage;->divider()Landroid/view/View;

    move-result-object v10

    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 281
    new-instance v10, Lcom/termux/app/ux/UxVpnPage$LinearLine;

    invoke-direct {v10, v0}, Lcom/termux/app/ux/UxVpnPage$LinearLine;-><init>(Lcom/termux/app/ux/UxVpnPage;)V

    .line 282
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

    .line 283
    new-instance v5, Lcom/termux/app/ux/UxVpnPage$5;

    invoke-direct {v5, v0}, Lcom/termux/app/ux/UxVpnPage$5;-><init>(Lcom/termux/app/ux/UxVpnPage;)V

    const-string v12, "\u7c98\u8d34\u5bfc\u5165"

    invoke-direct {v0, v12, v5}, Lcom/termux/app/ux/UxVpnPage;->importAction(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v5

    .line 289
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v12, v9, v7, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v10, v5, v12}, Lcom/termux/app/ux/UxVpnPage$LinearLine;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 290
    new-instance v5, Lcom/termux/app/ux/UxVpnPage$6;

    invoke-direct {v5, v0}, Lcom/termux/app/ux/UxVpnPage$6;-><init>(Lcom/termux/app/ux/UxVpnPage;)V

    const-string v12, "\u6587\u4ef6\u5bfc\u5165"

    invoke-direct {v0, v12, v5}, Lcom/termux/app/ux/UxVpnPage;->importAction(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v5

    .line 296
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v12, v9, v7, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v10, v5, v12}, Lcom/termux/app/ux/UxVpnPage$LinearLine;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 297
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v3, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v10, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 300
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 301
    const/4 v10, 0x1

    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 302
    invoke-static {v2}, Lcom/termux/app/ux/UxTokens;->applyCard(Landroid/view/View;)V

    .line 303
    const/16 v5, 0xe

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxVpnPage;->sectionParams(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v1, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 306
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 307
    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 308
    const/16 v5, 0x10

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 309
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

    .line 310
    const/4 v12, 0x1

    invoke-virtual {v1, v12}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 311
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v3, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 313
    const-string v5, "\u5f15\u64ce\u65e5\u5fd7"

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxVpnPage;->rowTitle(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v5

    .line 314
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v12, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v5, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 315
    new-instance v5, Landroid/widget/TextView;

    iget-object v12, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v5, v12}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->logSummary:Landroid/widget/TextView;

    .line 316
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->logSummary:Landroid/widget/TextView;

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 317
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->logSummary:Landroid/widget/TextView;

    sget v12, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-virtual {v5, v12}, Landroid/widget/TextView;->setTextColor(I)V

    .line 318
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->logSummary:Landroid/widget/TextView;

    const v12, 0x800005

    invoke-virtual {v5, v12}, Landroid/widget/TextView;->setGravity(I)V

    .line 319
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->logSummary:Landroid/widget/TextView;

    const/high16 v14, 0x41200000    # 10.0f

    invoke-direct {v0, v14}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v15

    const/high16 v10, 0x40c00000    # 6.0f

    invoke-direct {v0, v10}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v10

    invoke-virtual {v5, v15, v9, v10, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 320
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->logSummary:Landroid/widget/TextView;

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-direct {v10, v9, v7, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v5, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 321
    const-string v5, "\u203a"

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxVpnPage;->rowArrow(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->logArrow:Landroid/widget/TextView;

    .line 322
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->logArrow:Landroid/widget/TextView;

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 324
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v10, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v5, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->logSection:Landroid/widget/LinearLayout;

    .line 325
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->logSection:Landroid/widget/LinearLayout;

    const/4 v10, 0x1

    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 326
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->logSection:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v13}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 327
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->logSection:Landroid/widget/LinearLayout;

    invoke-direct {v0, v8}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v10

    invoke-direct {v0, v8}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v15

    invoke-direct {v0, v8}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v13

    invoke-virtual {v5, v10, v9, v15, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 328
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->logSection:Landroid/widget/LinearLayout;

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v3, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v5, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 330
    new-instance v5, Landroid/widget/ScrollView;

    iget-object v10, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v5, v10}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->logScroll:Landroid/widget/ScrollView;

    .line 331
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->logScroll:Landroid/widget/ScrollView;

    iget-object v10, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    sget v13, Lcom/termux/app/ux/UxTokens;->SURFACE_2:I

    const/16 v15, 0xa

    invoke-static {v10, v13, v15}, Lcom/termux/app/ux/UxTokens;->solid(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v10

    invoke-virtual {v5, v10}, Landroid/widget/ScrollView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 332
    new-instance v5, Landroid/widget/TextView;

    iget-object v10, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v5, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->logView:Landroid/widget/TextView;

    .line 333
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->logView:Landroid/widget/TextView;

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 334
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->logView:Landroid/widget/TextView;

    sget v10, Lcom/termux/app/ux/UxTokens;->INK_2:I

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 335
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

    .line 336
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->logView:Landroid/widget/TextView;

    const/high16 v8, 0x40000000    # 2.0f

    invoke-direct {v0, v8}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v8

    int-to-float v8, v8

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-virtual {v5, v8, v15}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 337
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->logView:Landroid/widget/TextView;

    const-string v8, "\u5c1a\u65e0\u65e5\u5fd7"

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 340
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->logScroll:Landroid/widget/ScrollView;

    iget-object v8, v0, Lcom/termux/app/ux/UxVpnPage;->logView:Landroid/widget/TextView;

    new-instance v10, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v10, v3, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v8, v10}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 341
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->logScroll:Landroid/widget/ScrollView;

    invoke-virtual {v5, v9}, Landroid/widget/ScrollView;->setClipToPadding(Z)V

    .line 342
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->logScroll:Landroid/widget/ScrollView;

    const/high16 v8, 0x40800000    # 4.0f

    invoke-direct {v0, v8}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v10

    invoke-direct {v0, v8}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v8

    invoke-virtual {v5, v9, v10, v9, v8}, Landroid/widget/ScrollView;->setPadding(IIII)V

    .line 343
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->logScroll:Landroid/widget/ScrollView;

    new-instance v8, Lcom/termux/app/ux/UxVpnPage$7;

    invoke-direct {v8, v0}, Lcom/termux/app/ux/UxVpnPage$7;-><init>(Lcom/termux/app/ux/UxVpnPage;)V

    invoke-virtual {v5, v8}, Landroid/widget/ScrollView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 372
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->logSection:Landroid/widget/LinearLayout;

    iget-object v8, v0, Lcom/termux/app/ux/UxVpnPage;->logScroll:Landroid/widget/ScrollView;

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x43340000    # 180.0f

    invoke-direct {v0, v13}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v13

    invoke-direct {v10, v3, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v8, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 374
    new-instance v5, Lcom/termux/app/ux/UxVpnPage$8;

    invoke-direct {v5, v0}, Lcom/termux/app/ux/UxVpnPage$8;-><init>(Lcom/termux/app/ux/UxVpnPage;)V

    const-string v8, "\u6e05\u7a7a\u65e5\u5fd7"

    invoke-direct {v0, v8, v5}, Lcom/termux/app/ux/UxVpnPage;->importAction(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v5

    .line 381
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 382
    sget v8, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 383
    new-instance v8, Landroid/widget/LinearLayout;

    iget-object v10, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v8, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 384
    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 385
    invoke-virtual {v8, v12}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 386
    invoke-direct {v0, v11}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v10

    invoke-virtual {v8, v9, v10, v9, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 387
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v5, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 388
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->logSection:Landroid/widget/LinearLayout;

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v3, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v8, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 390
    new-instance v5, Lcom/termux/app/ux/UxVpnPage$9;

    invoke-direct {v5, v0}, Lcom/termux/app/ux/UxVpnPage$9;-><init>(Lcom/termux/app/ux/UxVpnPage;)V

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 399
    invoke-direct {v0}, Lcom/termux/app/ux/UxVpnPage;->divider()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 402
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 403
    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 404
    const/16 v5, 0x10

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 405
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

    .line 406
    const/4 v10, 0x1

    invoke-virtual {v1, v10}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 407
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v3, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 409
    const-string v5, "\u5386\u53f2\u6d41\u91cf"

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxVpnPage;->rowTitle(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v5

    .line 410
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 411
    new-instance v5, Landroid/widget/TextView;

    iget-object v8, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v5, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->historySummary:Landroid/widget/TextView;

    .line 412
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->historySummary:Landroid/widget/TextView;

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 413
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->historySummary:Landroid/widget/TextView;

    sget v6, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 414
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->historySummary:Landroid/widget/TextView;

    invoke-virtual {v5, v12}, Landroid/widget/TextView;->setGravity(I)V

    .line 415
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->historySummary:Landroid/widget/TextView;

    invoke-direct {v0, v14}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v6

    const/high16 v8, 0x40c00000    # 6.0f

    invoke-direct {v0, v8}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v8

    invoke-virtual {v5, v6, v9, v8, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 416
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->historySummary:Landroid/widget/TextView;

    invoke-static {v5}, Lcom/termux/app/ux/UxTokens;->tabular(Landroid/widget/TextView;)V

    .line 417
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->historySummary:Landroid/widget/TextView;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-direct {v6, v9, v7, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 418
    const-string v5, "\u203a"

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxVpnPage;->rowArrow(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->historyArrow:Landroid/widget/TextView;

    .line 419
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->historyArrow:Landroid/widget/TextView;

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 421
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v6, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v5, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->historySection:Landroid/widget/LinearLayout;

    .line 422
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->historySection:Landroid/widget/LinearLayout;

    const/4 v10, 0x1

    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 423
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->historySection:Landroid/widget/LinearLayout;

    const/16 v6, 0x8

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 424
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->historySection:Landroid/widget/LinearLayout;

    invoke-direct {v0, v4}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v6

    invoke-direct {v0, v4}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v4

    const/high16 v8, 0x41600000    # 14.0f

    invoke-direct {v0, v8}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v8

    invoke-virtual {v5, v6, v9, v4, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 425
    iget-object v4, v0, Lcom/termux/app/ux/UxVpnPage;->historySection:Landroid/widget/LinearLayout;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v3, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 427
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v4, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->historyList:Landroid/widget/LinearLayout;

    .line 428
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->historyList:Landroid/widget/LinearLayout;

    const/4 v10, 0x1

    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 429
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->historySection:Landroid/widget/LinearLayout;

    iget-object v4, v0, Lcom/termux/app/ux/UxVpnPage;->historyList:Landroid/widget/LinearLayout;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v3, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 431
    new-instance v2, Lcom/termux/app/ux/UxVpnPage$10;

    invoke-direct {v2, v0}, Lcom/termux/app/ux/UxVpnPage$10;-><init>(Lcom/termux/app/ux/UxVpnPage;)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 439
    return-void
.end method

.method public onHide()V
    .locals 2

    .line 507
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->refresh:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 508
    return-void
.end method

.method public onShow()V
    .locals 2

    .line 500
    invoke-direct {p0}, Lcom/termux/app/ux/UxVpnPage;->refreshState()V

    .line 501
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->refresh:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 502
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->refresh:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 503
    return-void
.end method
