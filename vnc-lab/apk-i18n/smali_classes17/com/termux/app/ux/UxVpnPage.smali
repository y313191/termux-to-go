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

.field private historyList:Landroid/widget/LinearLayout;

.field private inputDialog:Landroid/app/Dialog;

.field private lastSignature:Ljava/lang/String;

.field private logScroll:Landroid/widget/ScrollView;

.field private logView:Landroid/widget/TextView;

.field private prepareButton:Landroid/widget/TextView;

.field private profileList:Landroid/widget/LinearLayout;

.field private final refresh:Ljava/lang/Runnable;

.field private stateDot:Landroid/widget/TextView;

.field private stateLabel:Landroid/widget/TextView;

.field private stateMessage:Landroid/widget/TextView;

.field private subtitleView:Landroid/widget/TextView;

.field private trafficView:Landroid/widget/TextView;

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

.method static synthetic access$1000(Lcom/termux/app/ux/UxVpnPage;)Landroid/app/Dialog;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/termux/app/ux/UxVpnPage;->inputDialog:Landroid/app/Dialog;

    return-object p0
.end method

.method static synthetic access$200(Lcom/termux/app/ux/UxVpnPage;)V
    .locals 0

    .line 40
    invoke-direct {p0}, Lcom/termux/app/ux/UxVpnPage;->onConnectClick()V

    return-void
.end method

.method static synthetic access$300(Lcom/termux/app/ux/UxVpnPage;)V
    .locals 0

    .line 40
    invoke-direct {p0}, Lcom/termux/app/ux/UxVpnPage;->askVpnPermission()V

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

.method static synthetic access$700(Lcom/termux/app/ux/UxVpnPage;)V
    .locals 0

    .line 40
    invoke-direct {p0}, Lcom/termux/app/ux/UxVpnPage;->askCredentialsIfNeeded()V

    return-void
.end method

.method static synthetic access$800(Lcom/termux/app/ux/UxVpnPage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 40
    invoke-direct {p0, p1, p2, p3}, Lcom/termux/app/ux/UxVpnPage;->startVpn(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$900(Lcom/termux/app/ux/UxVpnPage;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 40
    invoke-direct {p0, p1, p2}, Lcom/termux/app/ux/UxVpnPage;->importConfig(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private askCredentialsIfNeeded()V
    .locals 8

    .line 698
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    .line 699
    invoke-static {v1}, Lcom/termux/app/ux/UxVpnProfileStore;->active(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 698
    invoke-static {v0, v1}, Lcom/termux/app/ux/UxVpnProfileStore;->find(Landroid/content/Context;Ljava/lang/String;)Lcom/termux/app/ux/UxVpnProfileStore$Profile;

    move-result-object v0

    .line 700
    if-nez v0, :cond_0

    .line 701
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "\u914d\u7f6e\u4e0d\u5b58\u5728"

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V

    .line 702
    return-void

    .line 704
    :cond_0
    iget-object v0, v0, Lcom/termux/app/ux/UxVpnProfileStore$Profile;->config:Ljava/lang/String;

    invoke-static {v0}, Lcom/termux/app/ux/UxOvpnConfig;->parse(Ljava/lang/String;)Lcom/termux/app/ux/UxOvpnConfig;

    move-result-object v0

    .line 705
    invoke-virtual {v0}, Lcom/termux/app/ux/UxOvpnConfig;->needsUserPass()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_1

    iget-boolean v1, v0, Lcom/termux/app/ux/UxOvpnConfig;->keyEncrypted:Z

    if-nez v1, :cond_1

    .line 706
    invoke-direct {p0, v2, v2, v2}, Lcom/termux/app/ux/UxVpnPage;->startVpn(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 707
    return-void

    .line 709
    :cond_1
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 710
    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 711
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

    .line 712
    invoke-virtual {v0}, Lcom/termux/app/ux/UxOvpnConfig;->needsUserPass()Z

    move-result v3

    const-string v4, "\u8d26\u53f7"

    if-eqz v3, :cond_2

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxVpnPage;->field(Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v3

    goto :goto_0

    :cond_2
    move-object v3, v2

    .line 713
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

    .line 714
    :goto_1
    iget-boolean v0, v0, Lcom/termux/app/ux/UxOvpnConfig;->keyEncrypted:Z

    const-string v7, "\u79c1\u94a5\u5bc6\u7801"

    if-eqz v0, :cond_4

    invoke-direct {p0, v7}, Lcom/termux/app/ux/UxVpnPage;->field(Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v2

    .line 715
    :cond_4
    if-eqz v3, :cond_5

    .line 716
    invoke-direct {p0, v4, v3}, Lcom/termux/app/ux/UxVpnPage;->labeled(Ljava/lang/String;Landroid/widget/EditText;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 718
    :cond_5
    if-eqz v5, :cond_6

    .line 719
    invoke-direct {p0, v6, v5}, Lcom/termux/app/ux/UxVpnPage;->labeled(Ljava/lang/String;Landroid/widget/EditText;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 721
    :cond_6
    if-eqz v2, :cond_7

    .line 722
    invoke-direct {p0, v7, v2}, Lcom/termux/app/ux/UxVpnPage;->labeled(Ljava/lang/String;Landroid/widget/EditText;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 724
    :cond_7
    new-instance v0, Lcom/termux/app/ux/UxVpnPage$14;

    invoke-direct {v0, p0, v3, v5, v2}, Lcom/termux/app/ux/UxVpnPage$14;-><init>(Lcom/termux/app/ux/UxVpnPage;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;)V

    const-string v2, "\u8fde\u63a5\u51ed\u636e"

    invoke-direct {p0, v2, v1, v0}, Lcom/termux/app/ux/UxVpnPage;->showInputDialog(Ljava/lang/String;Landroid/view/View;Ljava/lang/Runnable;)V

    .line 732
    return-void
.end method

.method private askVpnPermission()V
    .locals 1

    .line 668
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxVpnPage;->askVpnPermission(Ljava/lang/Runnable;)V

    .line 669
    return-void
.end method

.method private askVpnPermission(Ljava/lang/Runnable;)V
    .locals 3

    .line 675
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v0}, Landroid/net/VpnService;->prepare(Landroid/content/Context;)Landroid/content/Intent;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 679
    nop

    .line 680
    if-nez v0, :cond_1

    .line 681
    if-eqz p1, :cond_0

    .line 682
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 684
    :cond_0
    return-void

    .line 690
    :cond_1
    :try_start_1
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const/16 v1, 0x5651

    invoke-virtual {p1, v0, v1}, Lcom/termux/app/ux/UxShellActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 691
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v0, "\u8bf7\u5141\u8bb8 VPN \u6388\u6743\uff0c\u7136\u540e\u56de\u5230\u6b64\u9875\u518d\u70b9\u4e00\u6b21\u8fde\u63a5"

    invoke-virtual {p1, v0}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 694
    goto :goto_0

    .line 692
    :catchall_0
    move-exception p1

    .line 693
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

    .line 695
    :goto_0
    return-void

    .line 676
    :catchall_1
    move-exception p1

    .line 677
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

    .line 678
    return-void
.end method

.method private dp(F)I
    .locals 1

    .line 1032
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v0, p1}, Lcom/termux/app/ux/UxTokens;->dp(Landroid/content/Context;F)I

    move-result p1

    return p1
.end method

.method private field(Ljava/lang/String;)Landroid/widget/EditText;
    .locals 4

    .line 950
    new-instance v0, Landroid/widget/EditText;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 951
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 952
    const/high16 p1, 0x41600000    # 14.0f

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setTextSize(F)V

    .line 953
    const p1, -0xf5f5f6

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setTextColor(I)V

    .line 954
    const p1, -0x757576

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 955
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {p1}, Lcom/termux/app/ux/UxTokens;->field(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 956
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

    .line 957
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

.method private importConfig(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 886
    invoke-static {p2}, Lcom/termux/app/ux/UxOvpnConfig;->validate(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 887
    if-eqz v0, :cond_0

    .line 888
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {p1, v0}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V

    .line 889
    return-void

    .line 891
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v0, p1, p2}, Lcom/termux/app/ux/UxVpnProfileStore;->save(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 892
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

    .line 893
    invoke-direct {p0}, Lcom/termux/app/ux/UxVpnPage;->refreshState()V

    .line 894
    return-void
.end method

.method private importFromUri(Landroid/net/Uri;)V
    .locals 5

    .line 796
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxVpnPage;->queryDisplayName(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v0

    .line 797
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 799
    :try_start_0
    iget-object v2, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v2}, Lcom/termux/app/ux/UxShellActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1

    .line 800
    if-nez p1, :cond_0

    .line 801
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v0, "\u65e0\u6cd5\u8bfb\u53d6\u6240\u9009\u6587\u4ef6"

    invoke-virtual {p1, v0}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V

    .line 802
    return-void

    .line 804
    :cond_0
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    const-string v4, "UTF-8"

    invoke-direct {v3, p1, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 806
    :goto_0
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 807
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const/16 v3, 0xa

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 809
    :cond_1
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 813
    nop

    .line 814
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 815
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

    .line 817
    :cond_3
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lcom/termux/app/ux/UxVpnPage;->importConfig(Ljava/lang/String;Ljava/lang/String;)V

    .line 818
    return-void

    .line 810
    :catchall_0
    move-exception p1

    .line 811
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

    .line 812
    return-void
.end method

.method private labeled(Ljava/lang/String;Landroid/widget/EditText;)Landroid/widget/LinearLayout;
    .locals 3

    .line 961
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 962
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 963
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 964
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 965
    const/high16 p1, 0x41400000    # 12.0f

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 966
    const p1, -0x757576

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 967
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {p1, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 968
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {p1, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 969
    const/high16 v1, 0x40c00000    # 6.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v1

    iput v1, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 970
    invoke-virtual {v0, p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 971
    return-object v0
.end method

.method private onConnectClick()V
    .locals 4

    .line 644
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxVpnState;->state(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 645
    const-string v1, "on"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "connecting"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 655
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxVpnProfileStore;->active(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    .line 656
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "\u8bf7\u5148\u5bfc\u5165\u5e76\u9009\u62e9\u4e00\u4e2a .ovpn \u914d\u7f6e"

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V

    .line 657
    return-void

    .line 659
    :cond_1
    new-instance v0, Lcom/termux/app/ux/UxVpnPage$13;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/UxVpnPage$13;-><init>(Lcom/termux/app/ux/UxVpnPage;)V

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxVpnPage;->askVpnPermission(Ljava/lang/Runnable;)V

    .line 665
    return-void

    .line 646
    :cond_2
    :goto_0
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-class v2, Lcom/termux/app/ux/UxVpnService;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 647
    const-string v1, "com.termux.app.ux.action.VPN_DISCONNECT"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 649
    :try_start_0
    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v1, v0}, Lcom/termux/app/ux/UxShellActivity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 652
    goto :goto_1

    .line 650
    :catchall_0
    move-exception v0

    .line 651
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

    .line 653
    :goto_1
    return-void
.end method

.method private pill(Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;
    .locals 2

    .line 911
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 912
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 913
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 914
    const/high16 p1, 0x41400000    # 12.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 915
    invoke-static {}, Lcom/termux/app/ux/UxTokens;->titleFace()Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 916
    const p1, -0xf5f5f6

    if-eqz p2, :cond_0

    const/4 v1, -0x1

    goto :goto_0

    :cond_0
    move v1, p1

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 917
    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    .line 918
    if-eqz p2, :cond_1

    goto :goto_1

    :cond_1
    const p1, -0x111112

    .line 917
    :goto_1
    const/16 p2, 0x3e7

    invoke-static {v1, p1, p2}, Lcom/termux/app/ux/UxTokens;->solid(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 919
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 920
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 921
    return-object v0
.end method

.method private queryDisplayName(Landroid/net/Uri;)Ljava/lang/String;
    .locals 8

    .line 821
    nop

    .line 822
    nop

    .line 824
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

    .line 826
    if-eqz p1, :cond_0

    :try_start_1
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 827
    const/4 v0, 0x0

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v1, v0

    goto :goto_0

    .line 829
    :catchall_0
    move-exception v0

    goto :goto_2

    .line 831
    :cond_0
    :goto_0
    if-eqz p1, :cond_1

    .line 832
    :goto_1
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    goto :goto_3

    .line 829
    :catchall_1
    move-exception v0

    move-object p1, v1

    .line 831
    :goto_2
    if-eqz p1, :cond_1

    .line 832
    goto :goto_1

    .line 835
    :cond_1
    :goto_3
    return-object v1
.end method

.method private refreshState()V
    .locals 17

    .line 382
    move-object/from16 v1, p0

    const-string v0, "connecting"

    :try_start_0
    iget-object v2, v1, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v2}, Lcom/termux/app/ux/UxVpnState;->state(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    .line 383
    iget-object v3, v1, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v3}, Lcom/termux/app/ux/UxVpnState;->message(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    .line 384
    iget-object v4, v1, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v4}, Lcom/termux/app/ux/UxVpnState;->profile(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    .line 385
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u2191 "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, v1, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v6}, Lcom/termux/app/ux/UxVpnState;->bytesOut(Landroid/content/Context;)J

    move-result-wide v6

    invoke-static {v6, v7}, Lcom/termux/app/ux/UxVpnState;->formatBytes(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "   \u2193 "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, v1, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    .line 386
    invoke-static {v6}, Lcom/termux/app/ux/UxVpnState;->bytesIn(Landroid/content/Context;)J

    move-result-wide v6

    invoke-static {v6, v7}, Lcom/termux/app/ux/UxVpnState;->formatBytes(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 387
    iget-object v6, v1, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v6}, Lcom/termux/app/ux/UxVpnState;->logs(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v6

    .line 388
    iget-object v7, v1, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v7}, Landroid/net/VpnService;->prepare(Landroid/content/Context;)Landroid/content/Intent;

    move-result-object v7

    if-nez v7, :cond_0

    const/4 v7, 0x1

    goto :goto_0

    :cond_0
    const/4 v7, 0x0

    .line 389
    :goto_0
    iget-object v10, v1, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v10}, Lcom/termux/app/ux/UxVpnProfileStore;->all(Landroid/content/Context;)Ljava/util/List;

    move-result-object v10

    .line 393
    new-instance v11, Ljava/lang/StringBuilder;

    const/16 v12, 0x40

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 394
    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    const/16 v13, 0x7c

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    .line 395
    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v12

    if-nez v6, :cond_1

    const/4 v14, 0x0

    goto :goto_1

    :cond_1
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v14

    :goto_1
    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    .line 396
    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 397
    const/4 v12, 0x0

    :goto_2
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v13

    const/16 v14, 0x2c

    if-ge v12, v13, :cond_2

    .line 398
    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-interface {v10, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/termux/app/ux/UxVpnProfileStore$Profile;

    iget-object v14, v14, Lcom/termux/app/ux/UxVpnProfileStore$Profile;->name:Ljava/lang/String;

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 397
    add-int/lit8 v12, v12, 0x1

    goto :goto_2

    .line 400
    :cond_2
    iget-object v12, v1, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v12}, Lcom/termux/app/ux/UxVpnHistory;->totals(Landroid/content/Context;)[J

    move-result-object v12

    .line 401
    const/16 v13, 0x23

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v13

    const/4 v15, 0x1

    const/16 v16, 0x0

    aget-wide v8, v12, v16

    invoke-virtual {v13, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v8

    move v13, v15

    aget-wide v14, v12, v13

    invoke-virtual {v8, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v8

    const/16 v9, 0x2c

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v8

    const/4 v9, 0x2

    aget-wide v14, v12, v9

    invoke-virtual {v8, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 402
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 403
    iget-object v9, v1, Lcom/termux/app/ux/UxVpnPage;->lastSignature:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_3

    .line 404
    return-void

    .line 406
    :cond_3
    iput-object v8, v1, Lcom/termux/app/ux/UxVpnPage;->lastSignature:Ljava/lang/String;

    .line 408
    nop

    .line 409
    const-string v8, "\u672a\u8fde\u63a5"

    .line 410
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const v11, -0xf5f5f6

    const-string v12, "on"

    if-eqz v9, :cond_4

    .line 411
    nop

    .line 412
    :try_start_1
    const-string v8, "\u8fde\u63a5\u4e2d"

    goto :goto_3

    .line 413
    :cond_4
    invoke-virtual {v12, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5

    .line 414
    nop

    .line 415
    const-string v8, "\u5df2\u8fde\u63a5 \u00b7 \u5168\u5c40\u4ee3\u7406"

    goto :goto_3

    .line 416
    :cond_5
    const-string v9, "error"

    invoke-virtual {v9, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_6

    .line 417
    nop

    .line 418
    const-string v8, "\u8fde\u63a5\u5931\u8d25"

    const v11, -0x94cb

    goto :goto_3

    .line 416
    :cond_6
    const v11, -0x757576

    .line 420
    :goto_3
    iget-object v9, v1, Lcom/termux/app/ux/UxVpnPage;->subtitleView:Landroid/widget/TextView;

    if-eqz v7, :cond_7

    .line 421
    const-string v14, "\u4ee3\u7406\u624b\u673a\u6240\u6709 App \u6d41\u91cf"

    goto :goto_4

    .line 422
    :cond_7
    const-string v14, "\u4ee3\u7406\u624b\u673a\u6240\u6709 App \u6d41\u91cf \u00b7 \u9700\u8981\u7cfb\u7edf VPN \u6388\u6743"

    .line 420
    :goto_4
    invoke-virtual {v9, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 423
    iget-object v9, v1, Lcom/termux/app/ux/UxVpnPage;->stateDot:Landroid/widget/TextView;

    iget-object v14, v1, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v14, v11}, Lcom/termux/app/ux/UxTokens;->dot(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v11

    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 424
    iget-object v9, v1, Lcom/termux/app/ux/UxVpnPage;->stateLabel:Landroid/widget/TextView;

    invoke-virtual {v9, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 425
    invoke-direct {v1}, Lcom/termux/app/ux/UxVpnPage;->renderHistory()V

    .line 426
    iget-object v8, v1, Lcom/termux/app/ux/UxVpnPage;->stateMessage:Landroid/widget/TextView;

    invoke-interface {v10}, Ljava/util/List;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_8

    .line 427
    const-string v3, "\u5bfc\u5165 .ovpn \u914d\u7f6e\u540e\u70b9\u51fb\u8fde\u63a5"

    goto :goto_6

    .line 428
    :cond_8
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_9

    const-string v10, ""

    goto :goto_5

    :cond_9
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " \u00b7 "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    :goto_5
    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 426
    :goto_6
    invoke-virtual {v8, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 429
    iget-object v3, v1, Lcom/termux/app/ux/UxVpnPage;->trafficView:Landroid/widget/TextView;

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 432
    iget-object v3, v1, Lcom/termux/app/ux/UxVpnPage;->trafficView:Landroid/widget/TextView;

    .line 433
    invoke-virtual {v12, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const/16 v8, 0x8

    if-nez v5, :cond_b

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_a

    goto :goto_7

    .line 434
    :cond_a
    move v5, v8

    goto :goto_8

    :cond_b
    :goto_7
    move/from16 v5, v16

    .line 432
    :goto_8
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 436
    invoke-virtual {v12, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_d

    .line 437
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    goto :goto_9

    :cond_c
    move/from16 v13, v16

    goto :goto_a

    :cond_d
    :goto_9
    nop

    .line 438
    :goto_a
    iget-object v0, v1, Lcom/termux/app/ux/UxVpnPage;->connectButton:Landroid/widget/TextView;

    if-eqz v13, :cond_e

    const-string v2, "\u65ad\u5f00"

    goto :goto_b

    :cond_e
    const-string v2, "\u8fde\u63a5"

    :goto_b
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 439
    iget-object v0, v1, Lcom/termux/app/ux/UxVpnPage;->prepareButton:Landroid/widget/TextView;

    if-eqz v7, :cond_f

    move v9, v8

    goto :goto_c

    :cond_f
    move/from16 v9, v16

    :goto_c
    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setVisibility(I)V

    .line 440
    iget-object v0, v1, Lcom/termux/app/ux/UxVpnPage;->prepareButton:Landroid/widget/TextView;

    if-eqz v7, :cond_10

    const-string v2, "\u5df2\u6388\u6743"

    goto :goto_d

    :cond_10
    const-string v2, "\u7cfb\u7edf\u6388\u6743"

    :goto_d
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 442
    if-eqz v6, :cond_12

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_e

    .line 445
    :cond_11
    iget-object v0, v1, Lcom/termux/app/ux/UxVpnPage;->logView:Landroid/widget/TextView;

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_f

    .line 443
    :cond_12
    :goto_e
    iget-object v0, v1, Lcom/termux/app/ux/UxVpnPage;->logView:Landroid/widget/TextView;

    const-string v2, "\u5c1a\u65e0\u65e5\u5fd7"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 447
    :goto_f
    iget-object v0, v1, Lcom/termux/app/ux/UxVpnPage;->logScroll:Landroid/widget/ScrollView;

    new-instance v2, Lcom/termux/app/ux/UxVpnPage$9;

    invoke-direct {v2, v1}, Lcom/termux/app/ux/UxVpnPage$9;-><init>(Lcom/termux/app/ux/UxVpnPage;)V

    invoke-virtual {v0, v2}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    .line 453
    invoke-direct {v1, v4}, Lcom/termux/app/ux/UxVpnPage;->renderProfiles(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 455
    goto :goto_10

    .line 454
    :catchall_0
    move-exception v0

    .line 456
    :goto_10
    return-void
.end method

.method private renderHistory()V
    .locals 15

    .line 460
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->historyList:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    .line 461
    return-void

    .line 463
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->historyList:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 464
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxVpnHistory;->totals(Landroid/content/Context;)[J

    move-result-object v0

    .line 465
    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v1}, Lcom/termux/app/ux/UxVpnHistory;->recent(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    .line 467
    new-instance v2, Lcom/termux/app/ux/UxVpnPage$LinearLine;

    invoke-direct {v2, p0}, Lcom/termux/app/ux/UxVpnPage$LinearLine;-><init>(Lcom/termux/app/ux/UxVpnPage;)V

    .line 468
    new-instance v3, Landroid/widget/TextView;

    iget-object v4, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v3, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 469
    const-string v4, "\u7d2f\u8ba1"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 470
    const/high16 v4, 0x41400000    # 12.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 471
    const v5, -0x757576

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 472
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    invoke-direct {v6, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v6}, Lcom/termux/app/ux/UxVpnPage$LinearLine;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 474
    new-instance v3, Landroid/widget/TextView;

    iget-object v6, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v3, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 475
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u2191 "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const/4 v8, 0x1

    aget-wide v9, v0, v8

    invoke-static {v9, v10}, Lcom/termux/app/ux/UxVpnState;->formatBytes(J)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v9, "   \u2193 "

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const/4 v9, 0x0

    aget-wide v10, v0, v9

    .line 476
    invoke-static {v10, v11}, Lcom/termux/app/ux/UxVpnState;->formatBytes(J)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 475
    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 477
    const/high16 v6, 0x41600000    # 14.0f

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 478
    invoke-static {}, Lcom/termux/app/ux/UxTokens;->titleFace()Landroid/graphics/Typeface;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 479
    const v6, -0xf5f5f6

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 480
    invoke-static {v3}, Lcom/termux/app/ux/UxTokens;->tabular(Landroid/widget/TextView;)V

    .line 481
    const/high16 v6, 0x41200000    # 10.0f

    invoke-direct {p0, v6}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v6

    invoke-virtual {v3, v6, v9, v9, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 482
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v6, v9, v7, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v3, v6}, Lcom/termux/app/ux/UxVpnPage$LinearLine;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 483
    iget-object v3, p0, Lcom/termux/app/ux/UxVpnPage;->historyList:Landroid/widget/LinearLayout;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x1

    invoke-direct {v6, v10, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 485
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 486
    const/4 v3, 0x2

    aget-wide v11, v0, v3

    const-wide/16 v13, 0x0

    cmp-long v6, v11, v13

    if-lez v6, :cond_1

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "\u5171 "

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    aget-wide v11, v0, v3

    invoke-virtual {v6, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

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

    .line 487
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 488
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 489
    const/high16 v0, 0x40800000    # 4.0f

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v0

    invoke-virtual {v2, v9, v0, v9, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 490
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->historyList:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v10, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 492
    const/4 v0, 0x3

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 493
    move v2, v9

    :goto_1
    if-ge v2, v0, :cond_2

    .line 494
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/termux/app/ux/UxVpnHistory$Session;

    .line 495
    new-instance v5, Landroid/widget/TextView;

    iget-object v6, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v5, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 496
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v11, v3, Lcom/termux/app/ux/UxVpnHistory$Session;->start:J

    invoke-static {v11, v12}, Lcom/termux/app/ux/UxVpnHistory;->stamp(J)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v11, "  \u00b7  "

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v3}, Lcom/termux/app/ux/UxVpnHistory$Session;->seconds()J

    move-result-wide v11

    invoke-static {v11, v12}, Lcom/termux/app/ux/UxVpnHistory;->duration(J)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v11, "  \u00b7  \u2191"

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-wide v11, v3, Lcom/termux/app/ux/UxVpnHistory$Session;->out:J

    .line 497
    invoke-static {v11, v12}, Lcom/termux/app/ux/UxVpnState;->formatBytes(J)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v11, "  \u2193"

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-wide v11, v3, Lcom/termux/app/ux/UxVpnHistory$Session;->in:J

    .line 498
    invoke-static {v11, v12}, Lcom/termux/app/ux/UxVpnState;->formatBytes(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 496
    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 499
    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 500
    const v3, -0xe5e5e6

    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 501
    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 502
    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 503
    invoke-static {v5}, Lcom/termux/app/ux/UxTokens;->tabular(Landroid/widget/TextView;)V

    .line 504
    const/high16 v3, 0x40c00000    # 6.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v3

    invoke-virtual {v5, v9, v3, v9, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 505
    iget-object v3, p0, Lcom/termux/app/ux/UxVpnPage;->historyList:Landroid/widget/LinearLayout;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v10, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 493
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_1

    .line 507
    :cond_2
    return-void
.end method

.method private renderProfiles(Ljava/lang/String;)V
    .locals 16

    .line 510
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/termux/app/ux/UxVpnPage;->profileList:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 511
    iget-object v1, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v1}, Lcom/termux/app/ux/UxVpnProfileStore;->all(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    .line 512
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    const/high16 v3, 0x41600000    # 14.0f

    const/16 v4, 0x10

    const/high16 v5, 0x40c00000    # 6.0f

    const v6, -0xf5f5f6

    const v7, -0x757576

    const/4 v8, -0x1

    const/4 v9, 0x1

    const/high16 v10, 0x41400000    # 12.0f

    const/4 v11, 0x0

    const/4 v12, -0x2

    if-eqz v2, :cond_0

    .line 513
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 514
    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 515
    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 516
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v2, v8, v4}, Lcom/termux/app/ux/UxTokens;->solid(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 517
    const/high16 v2, 0x41800000    # 16.0f

    invoke-direct {v0, v2}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v4

    const/high16 v9, 0x41c00000    # 24.0f

    invoke-direct {v0, v9}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v13

    invoke-direct {v0, v2}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v2

    invoke-direct {v0, v9}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v9

    invoke-virtual {v1, v4, v13, v2, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 519
    new-instance v2, Landroid/widget/TextView;

    iget-object v4, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 520
    const-string v4, "\u8fd8\u6ca1\u6709\u914d\u7f6e"

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 521
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 522
    invoke-static {}, Lcom/termux/app/ux/UxTokens;->titleFace()Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 523
    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 524
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v12, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 526
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 527
    const-string v3, "\u7528\u4e0b\u65b9\u6309\u94ae\u5bfc\u5165 .ovpn \u6587\u4ef6"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 528
    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 529
    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 530
    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v3

    invoke-virtual {v2, v11, v3, v11, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 531
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v12, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 533
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->profileList:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v8, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 534
    return-void

    .line 536
    :cond_0
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/termux/app/ux/UxVpnProfileStore$Profile;

    .line 537
    iget-object v13, v2, Lcom/termux/app/ux/UxVpnProfileStore$Profile;->name:Ljava/lang/String;

    move-object/from16 v14, p1

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    .line 538
    iget-object v15, v2, Lcom/termux/app/ux/UxVpnProfileStore$Profile;->name:Ljava/lang/String;

    .line 542
    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v7, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 543
    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 544
    invoke-static {v7}, Lcom/termux/app/ux/UxTokens;->applyCard(Landroid/view/View;)V

    .line 545
    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v5

    invoke-direct {v0, v10}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v3

    invoke-direct {v0, v10}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v9

    invoke-direct {v0, v10}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v6

    invoke-virtual {v7, v5, v3, v9, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 546
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v8, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 547
    const/high16 v5, 0x41000000    # 8.0f

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v5

    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 548
    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->profileList:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v7, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 550
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v3, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 551
    invoke-virtual {v3, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 552
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 553
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v8, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 555
    new-instance v5, Landroid/widget/TextView;

    iget-object v6, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v5, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 556
    iget-object v6, v2, Lcom/termux/app/ux/UxVpnProfileStore$Profile;->name:Ljava/lang/String;

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 557
    const/high16 v6, 0x41880000    # 17.0f

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 558
    invoke-static {}, Lcom/termux/app/ux/UxTokens;->titleFace()Landroid/graphics/Typeface;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 559
    const v6, -0xf5f5f6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 560
    const/4 v6, 0x1

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 561
    sget-object v6, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 562
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v6, v11, v12, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 564
    const/high16 v5, 0x41d00000    # 26.0f

    if-eqz v13, :cond_1

    .line 565
    new-instance v6, Landroid/widget/TextView;

    iget-object v9, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v6, v9}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 566
    const-string v9, "\u5f53\u524d"

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 567
    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 568
    const v9, -0xf5f5f6

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 569
    const/16 v13, 0x11

    invoke-virtual {v6, v13}, Landroid/widget/TextView;->setGravity(I)V

    .line 570
    iget-object v13, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const v4, -0x111112

    const/16 v9, 0x3e7

    invoke-static {v13, v4, v9}, Lcom/termux/app/ux/UxTokens;->solid(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 572
    const/high16 v4, 0x41200000    # 10.0f

    invoke-direct {v0, v4}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v9

    invoke-direct {v0, v4}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v4

    invoke-virtual {v6, v9, v11, v4, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 573
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v9

    invoke-direct {v4, v12, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 574
    const/high16 v9, 0x40c00000    # 6.0f

    invoke-direct {v0, v9}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v13

    iput v13, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 575
    invoke-virtual {v3, v6, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 576
    const/high16 v9, 0x40c00000    # 6.0f

    goto :goto_1

    .line 577
    :cond_1
    new-instance v4, Lcom/termux/app/ux/UxVpnPage$10;

    invoke-direct {v4, v0, v15}, Lcom/termux/app/ux/UxVpnPage$10;-><init>(Lcom/termux/app/ux/UxVpnPage;Ljava/lang/String;)V

    const-string v6, "\u9009\u62e9"

    invoke-direct {v0, v6, v11, v4}, Lcom/termux/app/ux/UxVpnPage;->pill(Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v4

    .line 584
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x42580000    # 54.0f

    invoke-direct {v0, v9}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v9

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v13

    invoke-direct {v6, v9, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 585
    const/high16 v9, 0x40c00000    # 6.0f

    invoke-direct {v0, v9}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v13

    iput v13, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 586
    invoke-virtual {v3, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 589
    :goto_1
    new-instance v4, Lcom/termux/app/ux/UxVpnPage$11;

    invoke-direct {v4, v0, v15}, Lcom/termux/app/ux/UxVpnPage$11;-><init>(Lcom/termux/app/ux/UxVpnPage;Ljava/lang/String;)V

    const-string v6, "\u7f16\u8f91"

    const v13, -0x757576

    invoke-direct {v0, v6, v13, v4}, Lcom/termux/app/ux/UxVpnPage;->textAction(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v4

    .line 600
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v13

    invoke-direct {v6, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 601
    const/high16 v13, 0x40000000    # 2.0f

    invoke-direct {v0, v13}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v9

    iput v9, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 602
    invoke-virtual {v3, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 604
    new-instance v4, Lcom/termux/app/ux/UxVpnPage$12;

    invoke-direct {v4, v0, v15}, Lcom/termux/app/ux/UxVpnPage$12;-><init>(Lcom/termux/app/ux/UxVpnPage;Ljava/lang/String;)V

    const-string v6, "\u5220\u9664"

    const v9, -0x757576

    invoke-direct {v0, v6, v9, v4}, Lcom/termux/app/ux/UxVpnPage;->textAction(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v4

    .line 625
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v5

    invoke-direct {v6, v12, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 626
    invoke-direct {v0, v13}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v5

    iput v5, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 627
    invoke-virtual {v3, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 629
    iget-object v2, v2, Lcom/termux/app/ux/UxVpnProfileStore$Profile;->config:Ljava/lang/String;

    invoke-static {v2}, Lcom/termux/app/ux/UxOvpnConfig;->parse(Ljava/lang/String;)Lcom/termux/app/ux/UxOvpnConfig;

    move-result-object v2

    .line 630
    new-instance v3, Landroid/widget/TextView;

    iget-object v4, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v3, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 631
    invoke-virtual {v2}, Lcom/termux/app/ux/UxOvpnConfig;->serverSummary()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 632
    invoke-virtual {v3, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 633
    const v9, -0x757576

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 634
    const/high16 v2, 0x40800000    # 4.0f

    invoke-direct {v0, v2}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v2

    invoke-virtual {v3, v11, v2, v11, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 635
    const/4 v6, 0x1

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 636
    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 637
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v8, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 638
    move v7, v9

    const/high16 v3, 0x41600000    # 14.0f

    const/16 v4, 0x10

    const/high16 v5, 0x40c00000    # 6.0f

    move v9, v6

    const v6, -0xf5f5f6

    goto/16 :goto_0

    .line 639
    :cond_2
    return-void
.end method

.method private resDrawable(Ljava/lang/String;)I
    .locals 3

    .line 1028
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

.method private sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 4

    .line 939
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 940
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 941
    const/high16 p1, 0x41400000    # 12.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 942
    const p1, -0x757576

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 943
    invoke-static {}, Lcom/termux/app/ux/UxTokens;->titleFace()Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 944
    const p1, 0x3d75c28f    # 0.06f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 945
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

    .line 946
    return-object v0
.end method

.method private showEditProfile(Ljava/lang/String;)V
    .locals 6

    .line 840
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v0, p1}, Lcom/termux/app/ux/UxVpnProfileStore;->find(Landroid/content/Context;Ljava/lang/String;)Lcom/termux/app/ux/UxVpnProfileStore$Profile;

    move-result-object p1

    .line 841
    if-nez p1, :cond_0

    .line 842
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v0, "\u914d\u7f6e\u5df2\u4e0d\u5b58\u5728"

    invoke-virtual {p1, v0}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V

    .line 843
    return-void

    .line 845
    :cond_0
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 846
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 847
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

    .line 849
    const-string v2, "\u914d\u7f6e\u540d\u79f0"

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxVpnPage;->field(Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v2

    .line 850
    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 851
    iget-object v1, p1, Lcom/termux/app/ux/UxVpnProfileStore$Profile;->name:Ljava/lang/String;

    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 852
    const-string v1, "\u540d\u79f0"

    invoke-direct {p0, v1, v2}, Lcom/termux/app/ux/UxVpnPage;->labeled(Ljava/lang/String;Landroid/widget/EditText;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 854
    const-string v1, "\u5b8c\u6574 .ovpn \u5185\u5bb9"

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxVpnPage;->field(Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v1

    .line 855
    const v3, 0x20001

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setInputType(I)V

    .line 856
    const/16 v3, 0x8

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setLines(I)V

    .line 857
    const v3, 0x800033

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setGravity(I)V

    .line 858
    iget-object v3, p1, Lcom/termux/app/ux/UxVpnProfileStore$Profile;->config:Ljava/lang/String;

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 859
    const-string v3, ".ovpn \u5185\u5bb9"

    invoke-direct {p0, v3, v1}, Lcom/termux/app/ux/UxVpnPage;->labeled(Ljava/lang/String;Landroid/widget/EditText;)Landroid/widget/LinearLayout;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 861
    new-instance v3, Lcom/termux/app/ux/UxVpnPage$16;

    invoke-direct {v3, p0, v2, p1, v1}, Lcom/termux/app/ux/UxVpnPage$16;-><init>(Lcom/termux/app/ux/UxVpnPage;Landroid/widget/EditText;Lcom/termux/app/ux/UxVpnProfileStore$Profile;Landroid/widget/EditText;)V

    const-string p1, "\u7f16\u8f91\u914d\u7f6e"

    invoke-direct {p0, p1, v0, v3}, Lcom/termux/app/ux/UxVpnPage;->showInputDialog(Ljava/lang/String;Landroid/view/View;Ljava/lang/Runnable;)V

    .line 883
    return-void
.end method

.method private showFileImport()V
    .locals 4

    .line 783
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 784
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 785
    const-string v1, "*/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 789
    :try_start_0
    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const/16 v2, 0x5650

    invoke-virtual {v1, v0, v2}, Lcom/termux/app/ux/UxShellActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 792
    goto :goto_0

    .line 790
    :catchall_0
    move-exception v0

    .line 791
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

    .line 793
    :goto_0
    return-void
.end method

.method private showInputDialog(Ljava/lang/String;Landroid/view/View;Ljava/lang/Runnable;)V
    .locals 8

    .line 975
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 976
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 977
    iget-object v2, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v2}, Lcom/termux/app/ux/UxTokens;->cardBg(Landroid/content/Context;)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 978
    const/high16 v2, 0x41900000    # 18.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v4

    .line 979
    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v2

    .line 978
    invoke-virtual {v0, v3, v4, v5, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 980
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 981
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 982
    const/high16 p1, 0x41880000    # 17.0f

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 983
    invoke-static {}, Lcom/termux/app/ux/UxTokens;->titleFace()Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 984
    const p1, -0xf5f5f6

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 985
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 986
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {p1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 987
    const/high16 v4, 0x41600000    # 14.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v4

    iput v4, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 988
    invoke-virtual {v0, p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 990
    new-instance p1, Lcom/termux/app/ux/UxVpnPage$LinearLine;

    invoke-direct {p1, p0}, Lcom/termux/app/ux/UxVpnPage$LinearLine;-><init>(Lcom/termux/app/ux/UxVpnPage;)V

    .line 991
    const p2, 0x800015

    invoke-virtual {p1, p2}, Lcom/termux/app/ux/UxVpnPage$LinearLine;->setGravity(I)V

    .line 992
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p2, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 993
    const/high16 v2, 0x41800000    # 16.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v2

    iput v2, p2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 994
    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 995
    new-instance p2, Lcom/termux/app/ux/UxVpnPage$17;

    invoke-direct {p2, p0}, Lcom/termux/app/ux/UxVpnPage$17;-><init>(Lcom/termux/app/ux/UxVpnPage;)V

    const-string v2, "\u53d6\u6d88"

    const/4 v4, 0x0

    invoke-direct {p0, v2, v4, p2}, Lcom/termux/app/ux/UxVpnPage;->pill(Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object p2

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    .line 1000
    const/high16 v4, 0x42800000    # 64.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v5

    const/high16 v6, 0x42080000    # 34.0f

    invoke-direct {p0, v6}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v7

    invoke-direct {v2, v5, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 995
    invoke-virtual {p1, p2, v2}, Lcom/termux/app/ux/UxVpnPage$LinearLine;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 1001
    new-instance p2, Lcom/termux/app/ux/UxVpnPage$18;

    invoke-direct {p2, p0, p3}, Lcom/termux/app/ux/UxVpnPage$18;-><init>(Lcom/termux/app/ux/UxVpnPage;Ljava/lang/Runnable;)V

    const-string p3, "\u786e\u5b9a"

    invoke-direct {p0, p3, v1, p2}, Lcom/termux/app/ux/UxVpnPage;->pill(Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object p2

    .line 1008
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v2

    invoke-direct {p0, v6}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v4

    invoke-direct {p3, v2, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1009
    const/high16 v2, 0x41000000    # 8.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v2

    iput v2, p3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1010
    invoke-virtual {p1, p2, p3}, Lcom/termux/app/ux/UxVpnPage$LinearLine;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 1012
    new-instance p1, Landroid/app/Dialog;

    iget-object p2, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {p1, p2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/termux/app/ux/UxVpnPage;->inputDialog:Landroid/app/Dialog;

    .line 1013
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnPage;->inputDialog:Landroid/app/Dialog;

    invoke-virtual {p1, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 1014
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnPage;->inputDialog:Landroid/app/Dialog;

    invoke-virtual {p1, v1}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 1015
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnPage;->inputDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    .line 1018
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnPage;->inputDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    .line 1019
    if-eqz p1, :cond_0

    .line 1020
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

    .line 1021
    invoke-virtual {p1, p2, v3}, Landroid/view/Window;->setLayout(II)V

    .line 1023
    :cond_0
    return-void
.end method

.method private showPasteImport()V
    .locals 6

    .line 757
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 758
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 759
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

    .line 760
    const-string v2, "\u914d\u7f6e\u540d\u79f0"

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxVpnPage;->field(Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v2

    .line 761
    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 762
    const-string v1, "\u540d\u79f0"

    invoke-direct {p0, v1, v2}, Lcom/termux/app/ux/UxVpnPage;->labeled(Ljava/lang/String;Landroid/widget/EditText;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 763
    const-string v1, "\u7c98\u8d34\u5b8c\u6574 .ovpn \u5185\u5bb9"

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxVpnPage;->field(Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v1

    .line 764
    const v3, 0x20001

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setInputType(I)V

    .line 765
    const/16 v3, 0x8

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setLines(I)V

    .line 766
    const v3, 0x800033

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setGravity(I)V

    .line 767
    const-string v3, ".ovpn \u5185\u5bb9"

    invoke-direct {p0, v3, v1}, Lcom/termux/app/ux/UxVpnPage;->labeled(Ljava/lang/String;Landroid/widget/EditText;)Landroid/widget/LinearLayout;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 768
    new-instance v3, Lcom/termux/app/ux/UxVpnPage$15;

    invoke-direct {v3, p0, v1, v2}, Lcom/termux/app/ux/UxVpnPage$15;-><init>(Lcom/termux/app/ux/UxVpnPage;Landroid/widget/EditText;Landroid/widget/EditText;)V

    const-string v1, "\u5bfc\u5165\u914d\u7f6e"

    invoke-direct {p0, v1, v0, v3}, Lcom/termux/app/ux/UxVpnPage;->showInputDialog(Ljava/lang/String;Landroid/view/View;Ljava/lang/Runnable;)V

    .line 779
    return-void
.end method

.method private startVpn(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 736
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-class v2, Lcom/termux/app/ux/UxVpnService;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "com.termux.app.ux.action.VPN_CONNECT"

    .line 737
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 738
    if-eqz p1, :cond_0

    .line 739
    const-string v1, "com.termux.app.ux.extra.VPN_USERNAME"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 741
    :cond_0
    if-eqz p2, :cond_1

    .line 742
    const-string p1, "com.termux.app.ux.extra.VPN_PASSWORD"

    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 744
    :cond_1
    if-eqz p3, :cond_2

    .line 745
    const-string p1, "com.termux.app.ux.extra.VPN_KEY_PASSWORD"

    invoke-virtual {v0, p1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 747
    :cond_2
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {p1, v0}, Lcom/termux/app/ux/UxShellActivity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 748
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string p2, "\u6b63\u5728\u8fde\u63a5 OpenVPN\u2026"

    invoke-virtual {p1, p2}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 751
    goto :goto_0

    .line 749
    :catchall_0
    move-exception p1

    .line 750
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

    .line 752
    :goto_0
    return-void
.end method

.method private textAction(Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;
    .locals 2

    .line 926
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 927
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 928
    const/high16 p1, 0x41400000    # 12.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 929
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 930
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 931
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 932
    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 933
    const/high16 p2, 0x41000000    # 8.0f

    invoke-direct {p0, p2}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v1

    invoke-direct {p0, p2}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result p2

    invoke-virtual {v0, v1, p1, p2, p1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 934
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 935
    return-object v0
.end method


# virtual methods
.method public onBackPressed()Z
    .locals 2

    .line 374
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const/4 v1, 0x7

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxShellActivity;->switchTo(I)V

    .line 375
    const/4 v0, 0x1

    return v0
.end method

.method public onCreate(Landroid/content/Context;Landroid/view/ViewGroup;)V
    .locals 16

    .line 132
    move-object/from16 v0, p0

    new-instance v1, Landroid/widget/FrameLayout;

    move-object/from16 v2, p1

    invoke-direct {v1, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 133
    const v2, -0xa0a0b

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 134
    new-instance v3, Landroid/view/ViewGroup$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    move-object/from16 v5, p2

    invoke-virtual {v5, v1, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 135
    iput-object v1, v0, Lcom/termux/app/ux/UxVpnPage;->root:Landroid/view/View;

    .line 137
    new-instance v3, Landroid/widget/ScrollView;

    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v3, v5}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 138
    invoke-virtual {v3, v2}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 139
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 141
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 142
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 143
    const/high16 v5, 0x41a00000    # 20.0f

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v6

    const/high16 v7, 0x41600000    # 14.0f

    invoke-direct {v0, v7}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v8

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v5

    const/high16 v9, 0x42100000    # 36.0f

    invoke-direct {v0, v9}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v9

    invoke-virtual {v1, v6, v8, v5, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 144
    new-instance v5, Landroid/view/ViewGroup$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v5, v4, v6}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v1, v5}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 147
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v3, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 148
    const/4 v5, 0x0

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 149
    const/16 v8, 0x10

    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 150
    const/high16 v8, 0x41900000    # 18.0f

    invoke-direct {v0, v8}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v9

    const/high16 v10, 0x40800000    # 4.0f

    invoke-direct {v0, v10}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v10

    invoke-virtual {v3, v5, v9, v5, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 151
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 154
    new-instance v9, Landroid/widget/ImageView;

    iget-object v10, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v9, v10}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 155
    const-string v10, "ux_ic_back"

    invoke-direct {v0, v10}, Lcom/termux/app/ux/UxVpnPage;->resDrawable(Ljava/lang/String;)I

    move-result v10

    .line 156
    if-eqz v10, :cond_0

    .line 157
    invoke-virtual {v9, v10}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 159
    :cond_0
    const v10, -0xf5f5f6

    invoke-virtual {v9, v10}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 160
    const/high16 v11, 0x41000000    # 8.0f

    invoke-direct {v0, v11}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v12

    invoke-direct {v0, v11}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v13

    invoke-direct {v0, v11}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v14

    invoke-direct {v0, v11}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v15

    invoke-virtual {v9, v12, v13, v14, v15}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 161
    iget-object v12, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v12, v5}, Lcom/termux/app/ux/UxTokens;->pill(Landroid/content/Context;Z)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v12

    invoke-virtual {v9, v12}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 162
    invoke-virtual {v9, v2}, Landroid/widget/ImageView;->setClickable(Z)V

    .line 163
    const-string v12, "\u8fd4\u56de"

    invoke-virtual {v9, v12}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 164
    new-instance v12, Lcom/termux/app/ux/UxVpnPage$2;

    invoke-direct {v12, v0}, Lcom/termux/app/ux/UxVpnPage$2;-><init>(Lcom/termux/app/ux/UxVpnPage;)V

    invoke-virtual {v9, v12}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 170
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x42200000    # 40.0f

    invoke-direct {v0, v13}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v14

    invoke-direct {v0, v13}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v15

    invoke-direct {v12, v14, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 171
    const/high16 v14, 0x41200000    # 10.0f

    invoke-direct {v0, v14}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v15

    iput v15, v12, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 172
    invoke-virtual {v3, v9, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 174
    new-instance v9, Landroid/widget/TextView;

    iget-object v12, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v9, v12}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 175
    const-string v12, "OpenVpn Core"

    invoke-virtual {v9, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 176
    const/high16 v12, 0x41d00000    # 26.0f

    invoke-virtual {v9, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 177
    invoke-static {}, Lcom/termux/app/ux/UxTokens;->titleFace()Landroid/graphics/Typeface;

    move-result-object v15

    invoke-virtual {v9, v15}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 178
    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 179
    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-direct {v15, v5, v6, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v9, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 181
    new-instance v9, Landroid/widget/ImageView;

    iget-object v15, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v9, v15}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 182
    const-string v15, "ux_ic_vpn"

    invoke-direct {v0, v15}, Lcom/termux/app/ux/UxVpnPage;->resDrawable(Ljava/lang/String;)I

    move-result v15

    .line 183
    if-eqz v15, :cond_1

    .line 184
    invoke-virtual {v9, v15}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 185
    invoke-virtual {v9, v10}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 187
    :cond_1
    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v12}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v13

    invoke-direct {v0, v12}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v12

    invoke-direct {v15, v13, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v9, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 189
    new-instance v3, Landroid/widget/TextView;

    iget-object v9, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v3, v9}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lcom/termux/app/ux/UxVpnPage;->subtitleView:Landroid/widget/TextView;

    .line 190
    iget-object v3, v0, Lcom/termux/app/ux/UxVpnPage;->subtitleView:Landroid/widget/TextView;

    const-string v9, "\u4ee3\u7406\u624b\u673a\u6240\u6709 App \u6d41\u91cf \u00b7 \u9700\u8981\u7cfb\u7edf VPN \u6388\u6743"

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 191
    iget-object v3, v0, Lcom/termux/app/ux/UxVpnPage;->subtitleView:Landroid/widget/TextView;

    const/high16 v9, 0x41400000    # 12.0f

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 192
    iget-object v3, v0, Lcom/termux/app/ux/UxVpnPage;->subtitleView:Landroid/widget/TextView;

    const v12, -0x757576

    invoke-virtual {v3, v12}, Landroid/widget/TextView;->setTextColor(I)V

    .line 193
    iget-object v3, v0, Lcom/termux/app/ux/UxVpnPage;->subtitleView:Landroid/widget/TextView;

    const/high16 v13, 0x40a00000    # 5.0f

    invoke-direct {v0, v13}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v13

    invoke-virtual {v3, v5, v13, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 194
    iget-object v3, v0, Lcom/termux/app/ux/UxVpnPage;->subtitleView:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 197
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v13, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v3, v13}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 198
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 199
    invoke-static {v3}, Lcom/termux/app/ux/UxTokens;->applyCard(Landroid/view/View;)V

    .line 200
    invoke-direct {v0, v8}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v13

    invoke-direct {v0, v8}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v15

    .line 201
    invoke-direct {v0, v8}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v2

    invoke-direct {v0, v8}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v9

    .line 200
    invoke-virtual {v3, v13, v15, v2, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 202
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 203
    invoke-direct {v0, v8}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v8

    iput v8, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 204
    invoke-virtual {v1, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 206
    new-instance v2, Lcom/termux/app/ux/UxVpnPage$LinearLine;

    invoke-direct {v2, v0}, Lcom/termux/app/ux/UxVpnPage$LinearLine;-><init>(Lcom/termux/app/ux/UxVpnPage;)V

    .line 207
    new-instance v8, Landroid/widget/TextView;

    iget-object v9, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v8, v9}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v8, v0, Lcom/termux/app/ux/UxVpnPage;->stateDot:Landroid/widget/TextView;

    .line 208
    iget-object v8, v0, Lcom/termux/app/ux/UxVpnPage;->stateDot:Landroid/widget/TextView;

    iget-object v9, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v9, v12}, Lcom/termux/app/ux/UxTokens;->dot(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 209
    iget-object v8, v0, Lcom/termux/app/ux/UxVpnPage;->stateDot:Landroid/widget/TextView;

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v11}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v13

    invoke-direct {v0, v11}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v15

    invoke-direct {v9, v13, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v8, v9}, Lcom/termux/app/ux/UxVpnPage$LinearLine;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 210
    new-instance v8, Landroid/widget/TextView;

    iget-object v9, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v8, v9}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v8, v0, Lcom/termux/app/ux/UxVpnPage;->stateLabel:Landroid/widget/TextView;

    .line 211
    iget-object v8, v0, Lcom/termux/app/ux/UxVpnPage;->stateLabel:Landroid/widget/TextView;

    const-string v9, "\u672a\u8fde\u63a5"

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 212
    iget-object v8, v0, Lcom/termux/app/ux/UxVpnPage;->stateLabel:Landroid/widget/TextView;

    const/high16 v9, 0x41880000    # 17.0f

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 213
    iget-object v8, v0, Lcom/termux/app/ux/UxVpnPage;->stateLabel:Landroid/widget/TextView;

    invoke-static {}, Lcom/termux/app/ux/UxTokens;->titleFace()Landroid/graphics/Typeface;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 214
    iget-object v8, v0, Lcom/termux/app/ux/UxVpnPage;->stateLabel:Landroid/widget/TextView;

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 215
    iget-object v8, v0, Lcom/termux/app/ux/UxVpnPage;->stateLabel:Landroid/widget/TextView;

    invoke-direct {v0, v14}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v9

    invoke-virtual {v8, v9, v5, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 216
    iget-object v8, v0, Lcom/termux/app/ux/UxVpnPage;->stateLabel:Landroid/widget/TextView;

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v8, v9}, Lcom/termux/app/ux/UxVpnPage$LinearLine;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 217
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v2, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 219
    new-instance v2, Landroid/widget/TextView;

    iget-object v8, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->stateMessage:Landroid/widget/TextView;

    .line 220
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->stateMessage:Landroid/widget/TextView;

    const-string v8, "\u5bfc\u5165 .ovpn \u914d\u7f6e\u540e\u70b9\u51fb\u8fde\u63a5"

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 221
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->stateMessage:Landroid/widget/TextView;

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 222
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->stateMessage:Landroid/widget/TextView;

    invoke-virtual {v2, v12}, Landroid/widget/TextView;->setTextColor(I)V

    .line 223
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->stateMessage:Landroid/widget/TextView;

    invoke-direct {v0, v11}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v8

    invoke-virtual {v2, v5, v8, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 224
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->stateMessage:Landroid/widget/TextView;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v2, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 226
    new-instance v2, Landroid/widget/TextView;

    iget-object v8, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->trafficView:Landroid/widget/TextView;

    .line 227
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->trafficView:Landroid/widget/TextView;

    const-string v8, "\u2191 0 B   \u2193 0 B"

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 228
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->trafficView:Landroid/widget/TextView;

    const/high16 v8, 0x41400000    # 12.0f

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 229
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->trafficView:Landroid/widget/TextView;

    invoke-virtual {v2, v12}, Landroid/widget/TextView;->setTextColor(I)V

    .line 230
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->trafficView:Landroid/widget/TextView;

    invoke-static {v2}, Lcom/termux/app/ux/UxTokens;->tabular(Landroid/widget/TextView;)V

    .line 231
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->trafficView:Landroid/widget/TextView;

    invoke-direct {v0, v11}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v8

    invoke-virtual {v2, v5, v8, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 232
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->trafficView:Landroid/widget/TextView;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v2, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 235
    new-instance v2, Lcom/termux/app/ux/UxVpnPage$LinearLine;

    invoke-direct {v2, v0}, Lcom/termux/app/ux/UxVpnPage$LinearLine;-><init>(Lcom/termux/app/ux/UxVpnPage;)V

    .line 236
    invoke-direct {v0, v7}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v3

    invoke-virtual {v2, v5, v3, v5, v5}, Lcom/termux/app/ux/UxVpnPage$LinearLine;->setPadding(IIII)V

    .line 237
    new-instance v3, Lcom/termux/app/ux/UxVpnPage$3;

    invoke-direct {v3, v0}, Lcom/termux/app/ux/UxVpnPage$3;-><init>(Lcom/termux/app/ux/UxVpnPage;)V

    const-string v8, "\u8fde\u63a5"

    const/4 v9, 0x1

    invoke-direct {v0, v8, v9, v3}, Lcom/termux/app/ux/UxVpnPage;->pill(Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lcom/termux/app/ux/UxVpnPage;->connectButton:Landroid/widget/TextView;

    .line 243
    iget-object v3, v0, Lcom/termux/app/ux/UxVpnPage;->connectButton:Landroid/widget/TextView;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x42200000    # 40.0f

    invoke-direct {v0, v9}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v10

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v8, v5, v10, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v3, v8}, Lcom/termux/app/ux/UxVpnPage$LinearLine;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 245
    new-instance v3, Lcom/termux/app/ux/UxVpnPage$4;

    invoke-direct {v3, v0}, Lcom/termux/app/ux/UxVpnPage$4;-><init>(Lcom/termux/app/ux/UxVpnPage;)V

    const-string v8, "\u7cfb\u7edf\u6388\u6743"

    invoke-direct {v0, v8, v5, v3}, Lcom/termux/app/ux/UxVpnPage;->pill(Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lcom/termux/app/ux/UxVpnPage;->prepareButton:Landroid/widget/TextView;

    .line 251
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v9}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v8

    invoke-direct {v3, v5, v8, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 252
    invoke-direct {v0, v11}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v8

    iput v8, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 253
    iget-object v8, v0, Lcom/termux/app/ux/UxVpnPage;->prepareButton:Landroid/widget/TextView;

    invoke-virtual {v2, v8, v3}, Lcom/termux/app/ux/UxVpnPage$LinearLine;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 254
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 257
    const-string v2, "\u914d\u7f6e"

    invoke-direct {v0, v2}, Lcom/termux/app/ux/UxVpnPage;->sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 258
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->profileList:Landroid/widget/LinearLayout;

    .line 259
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->profileList:Landroid/widget/LinearLayout;

    const/4 v9, 0x1

    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 260
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->profileList:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 262
    new-instance v2, Lcom/termux/app/ux/UxVpnPage$LinearLine;

    invoke-direct {v2, v0}, Lcom/termux/app/ux/UxVpnPage$LinearLine;-><init>(Lcom/termux/app/ux/UxVpnPage;)V

    .line 263
    invoke-direct {v0, v14}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v3

    invoke-virtual {v2, v5, v3, v5, v5}, Lcom/termux/app/ux/UxVpnPage$LinearLine;->setPadding(IIII)V

    .line 264
    new-instance v3, Lcom/termux/app/ux/UxVpnPage$5;

    invoke-direct {v3, v0}, Lcom/termux/app/ux/UxVpnPage$5;-><init>(Lcom/termux/app/ux/UxVpnPage;)V

    const-string v8, "\u7c98\u8d34\u5bfc\u5165"

    invoke-direct {v0, v8, v5, v3}, Lcom/termux/app/ux/UxVpnPage;->pill(Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v3

    .line 270
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x42180000    # 38.0f

    invoke-direct {v0, v9}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v10

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v8, v5, v10, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v3, v8}, Lcom/termux/app/ux/UxVpnPage$LinearLine;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 271
    new-instance v3, Lcom/termux/app/ux/UxVpnPage$6;

    invoke-direct {v3, v0}, Lcom/termux/app/ux/UxVpnPage$6;-><init>(Lcom/termux/app/ux/UxVpnPage;)V

    const-string v8, "\u6587\u4ef6\u5bfc\u5165"

    invoke-direct {v0, v8, v5, v3}, Lcom/termux/app/ux/UxVpnPage;->pill(Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v3

    .line 277
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v9}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v9

    invoke-direct {v8, v5, v9, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 278
    invoke-direct {v0, v11}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v9

    iput v9, v8, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 279
    invoke-virtual {v2, v3, v8}, Lcom/termux/app/ux/UxVpnPage$LinearLine;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 280
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 283
    const-string v2, "\u5f15\u64ce\u65e5\u5fd7"

    invoke-direct {v0, v2}, Lcom/termux/app/ux/UxVpnPage;->sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 284
    new-instance v2, Landroid/widget/ScrollView;

    iget-object v3, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v3}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->logScroll:Landroid/widget/ScrollView;

    .line 285
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->logScroll:Landroid/widget/ScrollView;

    const v3, -0x111112

    invoke-virtual {v2, v3}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 286
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->logScroll:Landroid/widget/ScrollView;

    iget-object v8, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const/16 v9, 0xa

    invoke-static {v8, v3, v9}, Lcom/termux/app/ux/UxTokens;->solid(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/ScrollView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 288
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->logView:Landroid/widget/TextView;

    .line 289
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->logView:Landroid/widget/TextView;

    const/high16 v8, 0x41400000    # 12.0f

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 290
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->logView:Landroid/widget/TextView;

    const v3, -0xe5e5e6

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 291
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->logView:Landroid/widget/TextView;

    invoke-direct {v0, v8}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v3

    invoke-direct {v0, v14}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v9

    invoke-direct {v0, v8}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v10

    invoke-direct {v0, v14}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v8

    invoke-virtual {v2, v3, v9, v10, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 292
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->logView:Landroid/widget/TextView;

    const/high16 v3, 0x40000000    # 2.0f

    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v3

    int-to-float v3, v3

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-virtual {v2, v3, v12}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 293
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->logView:Landroid/widget/TextView;

    const-string v3, "\u5c1a\u65e0\u65e5\u5fd7"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 297
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->logScroll:Landroid/widget/ScrollView;

    iget-object v3, v0, Lcom/termux/app/ux/UxVpnPage;->logView:Landroid/widget/TextView;

    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v8, v4, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v8}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 298
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->logScroll:Landroid/widget/ScrollView;

    invoke-virtual {v2, v5}, Landroid/widget/ScrollView;->setClipToPadding(Z)V

    .line 299
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->logScroll:Landroid/widget/ScrollView;

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v8

    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v3

    invoke-virtual {v2, v5, v8, v5, v3}, Landroid/widget/ScrollView;->setPadding(IIII)V

    .line 302
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->logScroll:Landroid/widget/ScrollView;

    new-instance v3, Lcom/termux/app/ux/UxVpnPage$7;

    invoke-direct {v3, v0}, Lcom/termux/app/ux/UxVpnPage$7;-><init>(Lcom/termux/app/ux/UxVpnPage;)V

    invoke-virtual {v2, v3}, Landroid/widget/ScrollView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 334
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->logScroll:Landroid/widget/ScrollView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x433e0000    # 190.0f

    invoke-direct {v0, v8}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v8

    invoke-direct {v3, v4, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 336
    new-instance v2, Lcom/termux/app/ux/UxVpnPage$8;

    invoke-direct {v2, v0}, Lcom/termux/app/ux/UxVpnPage$8;-><init>(Lcom/termux/app/ux/UxVpnPage;)V

    const-string v3, "\u6e05\u7a7a\u65e5\u5fd7"

    invoke-direct {v0, v3, v5, v2}, Lcom/termux/app/ux/UxVpnPage;->pill(Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v2

    .line 343
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v8, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v3, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 344
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 345
    const v5, 0x800005

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 346
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 347
    invoke-direct {v0, v14}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v8

    iput v8, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 348
    invoke-virtual {v1, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 349
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x42080000    # 34.0f

    invoke-direct {v0, v8}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v8

    invoke-direct {v5, v6, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 352
    const-string v2, "\u5386\u53f2\u6d41\u91cf"

    invoke-direct {v0, v2}, Lcom/termux/app/ux/UxVpnPage;->sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 353
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->historyList:Landroid/widget/LinearLayout;

    .line 354
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->historyList:Landroid/widget/LinearLayout;

    const/4 v9, 0x1

    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 355
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->historyList:Landroid/widget/LinearLayout;

    invoke-static {v2}, Lcom/termux/app/ux/UxTokens;->applyCard(Landroid/view/View;)V

    .line 356
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->historyList:Landroid/widget/LinearLayout;

    invoke-direct {v0, v7}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v3

    const/high16 v8, 0x41400000    # 12.0f

    invoke-direct {v0, v8}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v5

    invoke-direct {v0, v7}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v7

    invoke-direct {v0, v8}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v8

    invoke-virtual {v2, v3, v5, v7, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 357
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->historyList:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 358
    return-void
.end method

.method public onHide()V
    .locals 2

    .line 369
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->refresh:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 370
    return-void
.end method

.method public onShow()V
    .locals 2

    .line 362
    invoke-direct {p0}, Lcom/termux/app/ux/UxVpnPage;->refreshState()V

    .line 363
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->refresh:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 364
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->refresh:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 365
    return-void
.end method
