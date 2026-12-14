.class public Lcom/termux/app/ux/UxVpnPage;
.super Lcom/termux/app/ux/UxBasePage;
.source "UxVpnPage.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/termux/app/ux/UxVpnPage$LinearLine;
    }
.end annotation


# instance fields
.field private connectButton:Landroid/widget/TextView;

.field private inputDialog:Landroid/app/Dialog;

.field private logScroll:Landroid/widget/ScrollView;

.field private logView:Landroid/widget/TextView;

.field private prepareButton:Landroid/widget/TextView;

.field private profileList:Landroid/widget/LinearLayout;

.field private final refresh:Ljava/lang/Runnable;

.field private stateDot:Landroid/widget/TextView;

.field private stateLabel:Landroid/widget/TextView;

.field private stateMessage:Landroid/widget/TextView;

.field private trafficView:Landroid/widget/TextView;

.field private final ui:Landroid/os/Handler;


# direct methods
.method public constructor <init>(Lcom/termux/app/ux/UxShellActivity;)V
    .locals 0

    .line 36
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBasePage;-><init>(Lcom/termux/app/ux/UxShellActivity;)V

    .line 39
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    iput-object p1, p0, Lcom/termux/app/ux/UxVpnPage;->ui:Landroid/os/Handler;

    .line 40
    new-instance p1, Lcom/termux/app/ux/UxVpnPage$1;

    invoke-direct {p1, p0}, Lcom/termux/app/ux/UxVpnPage$1;-><init>(Lcom/termux/app/ux/UxVpnPage;)V

    iput-object p1, p0, Lcom/termux/app/ux/UxVpnPage;->refresh:Ljava/lang/Runnable;

    .line 37
    return-void
.end method

.method static synthetic access$000(Lcom/termux/app/ux/UxVpnPage;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Lcom/termux/app/ux/UxVpnPage;->refreshState()V

    return-void
.end method

.method static synthetic access$100(Lcom/termux/app/ux/UxVpnPage;)Landroid/os/Handler;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/termux/app/ux/UxVpnPage;->ui:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/termux/app/ux/UxVpnPage;)Landroid/app/Dialog;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/termux/app/ux/UxVpnPage;->inputDialog:Landroid/app/Dialog;

    return-object p0
.end method

.method static synthetic access$200(Lcom/termux/app/ux/UxVpnPage;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Lcom/termux/app/ux/UxVpnPage;->onConnectClick()V

    return-void
.end method

.method static synthetic access$300(Lcom/termux/app/ux/UxVpnPage;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Lcom/termux/app/ux/UxVpnPage;->askVpnPermission()V

    return-void
.end method

.method static synthetic access$400(Lcom/termux/app/ux/UxVpnPage;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Lcom/termux/app/ux/UxVpnPage;->showPasteImport()V

    return-void
.end method

.method static synthetic access$500(Lcom/termux/app/ux/UxVpnPage;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Lcom/termux/app/ux/UxVpnPage;->showFileImport()V

    return-void
.end method

.method static synthetic access$600(Lcom/termux/app/ux/UxVpnPage;)Landroid/widget/ScrollView;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/termux/app/ux/UxVpnPage;->logScroll:Landroid/widget/ScrollView;

    return-object p0
.end method

.method static synthetic access$700(Lcom/termux/app/ux/UxVpnPage;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Lcom/termux/app/ux/UxVpnPage;->askCredentialsIfNeeded()V

    return-void
.end method

.method static synthetic access$800(Lcom/termux/app/ux/UxVpnPage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 33
    invoke-direct {p0, p1, p2, p3}, Lcom/termux/app/ux/UxVpnPage;->startVpn(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$900(Lcom/termux/app/ux/UxVpnPage;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 33
    invoke-direct {p0, p1, p2}, Lcom/termux/app/ux/UxVpnPage;->importConfig(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private askCredentialsIfNeeded()V
    .locals 8

    .line 416
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    .line 417
    invoke-static {v1}, Lcom/termux/app/ux/UxVpnProfileStore;->active(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 416
    invoke-static {v0, v1}, Lcom/termux/app/ux/UxVpnProfileStore;->find(Landroid/content/Context;Ljava/lang/String;)Lcom/termux/app/ux/UxVpnProfileStore$Profile;

    move-result-object v0

    .line 418
    if-nez v0, :cond_0

    .line 419
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "\u914d\u7f6e\u4e0d\u5b58\u5728"

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V

    .line 420
    return-void

    .line 422
    :cond_0
    iget-object v0, v0, Lcom/termux/app/ux/UxVpnProfileStore$Profile;->config:Ljava/lang/String;

    invoke-static {v0}, Lcom/termux/app/ux/UxOvpnConfig;->parse(Ljava/lang/String;)Lcom/termux/app/ux/UxOvpnConfig;

    move-result-object v0

    .line 423
    invoke-virtual {v0}, Lcom/termux/app/ux/UxOvpnConfig;->needsUserPass()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_1

    iget-boolean v1, v0, Lcom/termux/app/ux/UxOvpnConfig;->keyEncrypted:Z

    if-nez v1, :cond_1

    .line 424
    invoke-direct {p0, v2, v2, v2}, Lcom/termux/app/ux/UxVpnPage;->startVpn(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 425
    return-void

    .line 427
    :cond_1
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 428
    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 429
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

    .line 430
    invoke-virtual {v0}, Lcom/termux/app/ux/UxOvpnConfig;->needsUserPass()Z

    move-result v3

    const-string v4, "\u8d26\u53f7"

    if-eqz v3, :cond_2

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxVpnPage;->field(Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v3

    goto :goto_0

    :cond_2
    move-object v3, v2

    .line 431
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

    .line 432
    :goto_1
    iget-boolean v0, v0, Lcom/termux/app/ux/UxOvpnConfig;->keyEncrypted:Z

    const-string v7, "\u79c1\u94a5\u5bc6\u7801"

    if-eqz v0, :cond_4

    invoke-direct {p0, v7}, Lcom/termux/app/ux/UxVpnPage;->field(Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v2

    .line 433
    :cond_4
    if-eqz v3, :cond_5

    .line 434
    invoke-direct {p0, v4, v3}, Lcom/termux/app/ux/UxVpnPage;->labeled(Ljava/lang/String;Landroid/widget/EditText;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 436
    :cond_5
    if-eqz v5, :cond_6

    .line 437
    invoke-direct {p0, v6, v5}, Lcom/termux/app/ux/UxVpnPage;->labeled(Ljava/lang/String;Landroid/widget/EditText;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 439
    :cond_6
    if-eqz v2, :cond_7

    .line 440
    invoke-direct {p0, v7, v2}, Lcom/termux/app/ux/UxVpnPage;->labeled(Ljava/lang/String;Landroid/widget/EditText;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 442
    :cond_7
    new-instance v0, Lcom/termux/app/ux/UxVpnPage$11;

    invoke-direct {v0, p0, v3, v5, v2}, Lcom/termux/app/ux/UxVpnPage$11;-><init>(Lcom/termux/app/ux/UxVpnPage;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;)V

    const-string v2, "\u8fde\u63a5\u51ed\u636e"

    invoke-direct {p0, v2, v1, v0}, Lcom/termux/app/ux/UxVpnPage;->showInputDialog(Ljava/lang/String;Landroid/view/View;Ljava/lang/Runnable;)V

    .line 450
    return-void
.end method

.method private askVpnPermission()V
    .locals 1

    .line 387
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxVpnPage;->askVpnPermission(Ljava/lang/Runnable;)V

    .line 388
    return-void
.end method

.method private askVpnPermission(Ljava/lang/Runnable;)V
    .locals 3

    .line 394
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v0}, Landroid/net/VpnService;->prepare(Landroid/content/Context;)Landroid/content/Intent;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 398
    nop

    .line 399
    if-nez v0, :cond_1

    .line 400
    if-eqz p1, :cond_0

    .line 401
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 403
    :cond_0
    return-void

    .line 408
    :cond_1
    :try_start_1
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {p1, v0}, Lcom/termux/app/ux/UxShellActivity;->startActivity(Landroid/content/Intent;)V

    .line 409
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v0, "\u6388\u6743\u540e\u56de\u5230\u6b64\u9875\uff0c\u518d\u70b9\u4e00\u6b21\u8fde\u63a5"

    invoke-virtual {p1, v0}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 412
    goto :goto_0

    .line 410
    :catchall_0
    move-exception p1

    .line 411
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

    .line 413
    :goto_0
    return-void

    .line 395
    :catchall_1
    move-exception p1

    .line 396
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

    .line 397
    return-void
.end method

.method private dp(F)I
    .locals 1

    .line 658
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v0, p1}, Lcom/termux/app/ux/UxTokens;->dp(Landroid/content/Context;F)I

    move-result p1

    return p1
.end method

.method private field(Ljava/lang/String;)Landroid/widget/EditText;
    .locals 4

    .line 583
    new-instance v0, Landroid/widget/EditText;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 584
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 585
    const/high16 p1, 0x41600000    # 14.0f

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setTextSize(F)V

    .line 586
    const p1, -0xf5f5f6

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setTextColor(I)V

    .line 587
    const p1, -0x757576

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 588
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {p1}, Lcom/termux/app/ux/UxTokens;->field(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 589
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

    .line 590
    return-object v0
.end method

.method private importConfig(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 533
    invoke-static {p2}, Lcom/termux/app/ux/UxOvpnConfig;->validate(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 534
    if-eqz v0, :cond_0

    .line 535
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {p1, v0}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V

    .line 536
    return-void

    .line 538
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v0, p1, p2}, Lcom/termux/app/ux/UxVpnProfileStore;->save(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 539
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

    .line 540
    invoke-direct {p0}, Lcom/termux/app/ux/UxVpnPage;->refreshState()V

    .line 541
    return-void
.end method

.method private labeled(Ljava/lang/String;Landroid/widget/EditText;)Landroid/widget/LinearLayout;
    .locals 3

    .line 594
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 595
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 596
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 597
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 598
    const/high16 p1, 0x41400000    # 12.0f

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 599
    const p1, -0x757576

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 600
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {p1, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 601
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {p1, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 602
    const/high16 v1, 0x40c00000    # 6.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v1

    iput v1, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 603
    invoke-virtual {v0, p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 604
    return-object v0
.end method

.method private onConnectClick()V
    .locals 4

    .line 363
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxVpnState;->state(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 364
    const-string v1, "on"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "connecting"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 374
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxVpnProfileStore;->active(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    .line 375
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "\u8bf7\u5148\u5bfc\u5165\u5e76\u9009\u62e9\u4e00\u4e2a .ovpn \u914d\u7f6e"

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V

    .line 376
    return-void

    .line 378
    :cond_1
    new-instance v0, Lcom/termux/app/ux/UxVpnPage$10;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/UxVpnPage$10;-><init>(Lcom/termux/app/ux/UxVpnPage;)V

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxVpnPage;->askVpnPermission(Ljava/lang/Runnable;)V

    .line 384
    return-void

    .line 365
    :cond_2
    :goto_0
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-class v2, Lcom/termux/app/ux/UxVpnService;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 366
    const-string v1, "com.termux.app.ux.action.VPN_DISCONNECT"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 368
    :try_start_0
    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v1, v0}, Lcom/termux/app/ux/UxShellActivity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 371
    goto :goto_1

    .line 369
    :catchall_0
    move-exception v0

    .line 370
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

    .line 372
    :goto_1
    return-void
.end method

.method private pill(Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;
    .locals 2

    .line 558
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 559
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 560
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 561
    const/high16 p1, 0x41400000    # 12.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 562
    invoke-static {}, Lcom/termux/app/ux/UxTokens;->titleFace()Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 563
    const p1, -0xf5f5f6

    if-eqz p2, :cond_0

    const/4 v1, -0x1

    goto :goto_0

    :cond_0
    move v1, p1

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 564
    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    .line 565
    if-eqz p2, :cond_1

    goto :goto_1

    :cond_1
    const p1, -0x111112

    .line 564
    :goto_1
    const/16 p2, 0x3e7

    invoke-static {v1, p1, p2}, Lcom/termux/app/ux/UxTokens;->solid(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 566
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 567
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 568
    return-object v0
.end method

.method private refreshState()V
    .locals 9

    .line 243
    const-string v0, "connecting"

    :try_start_0
    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v1}, Lcom/termux/app/ux/UxVpnState;->state(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 244
    iget-object v2, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v2}, Lcom/termux/app/ux/UxVpnState;->message(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    .line 245
    iget-object v3, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v3}, Lcom/termux/app/ux/UxVpnState;->profile(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    .line 246
    nop

    .line 247
    const-string v4, "\u672a\u8fde\u63a5"

    .line 248
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const v6, -0xf5f5f6

    const-string v7, "on"

    if-eqz v5, :cond_0

    .line 249
    nop

    .line 250
    :try_start_1
    const-string v4, "\u8fde\u63a5\u4e2d"

    goto :goto_0

    .line 251
    :cond_0
    invoke-virtual {v7, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 252
    nop

    .line 253
    const-string v4, "\u5df2\u8fde\u63a5 \u00b7 \u5168\u5c40\u4ee3\u7406"

    goto :goto_0

    .line 254
    :cond_1
    const-string v5, "error"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 255
    nop

    .line 256
    const-string v4, "\u8fde\u63a5\u5931\u8d25"

    const v6, -0x94cb

    goto :goto_0

    .line 254
    :cond_2
    const v6, -0x757576

    .line 258
    :goto_0
    iget-object v5, p0, Lcom/termux/app/ux/UxVpnPage;->stateDot:Landroid/widget/TextView;

    iget-object v8, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v8, v6}, Lcom/termux/app/ux/UxTokens;->dot(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 259
    iget-object v5, p0, Lcom/termux/app/ux/UxVpnPage;->stateLabel:Landroid/widget/TextView;

    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 260
    iget-object v4, p0, Lcom/termux/app/ux/UxVpnPage;->stateMessage:Landroid/widget/TextView;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_3

    const-string v6, ""

    goto :goto_1

    :cond_3
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, " \u00b7 "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    :goto_1
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 261
    iget-object v2, p0, Lcom/termux/app/ux/UxVpnPage;->trafficView:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u2191 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v5}, Lcom/termux/app/ux/UxVpnState;->bytesOut(Landroid/content/Context;)J

    move-result-wide v5

    invoke-static {v5, v6}, Lcom/termux/app/ux/UxVpnState;->formatBytes(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "   \u2193 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    .line 262
    invoke-static {v5}, Lcom/termux/app/ux/UxVpnState;->bytesIn(Landroid/content/Context;)J

    move-result-wide v5

    invoke-static {v5, v6}, Lcom/termux/app/ux/UxVpnState;->formatBytes(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 261
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 264
    invoke-virtual {v7, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-nez v2, :cond_5

    .line 265
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_2

    :cond_4
    move v0, v5

    goto :goto_3

    :cond_5
    :goto_2
    move v0, v4

    .line 266
    :goto_3
    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->connectButton:Landroid/widget/TextView;

    if-eqz v0, :cond_6

    const-string v0, "\u65ad\u5f00"

    goto :goto_4

    :cond_6
    const-string v0, "\u8fde\u63a5"

    :goto_4
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 267
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v0}, Landroid/net/VpnService;->prepare(Landroid/content/Context;)Landroid/content/Intent;

    move-result-object v0

    if-nez v0, :cond_7

    goto :goto_5

    :cond_7
    move v4, v5

    .line 268
    :goto_5
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->prepareButton:Landroid/widget/TextView;

    if-eqz v4, :cond_8

    const/16 v5, 0x8

    :cond_8
    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 269
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->prepareButton:Landroid/widget/TextView;

    if-eqz v4, :cond_9

    const-string v1, "\u5df2\u6388\u6743"

    goto :goto_6

    :cond_9
    const-string v1, "\u7cfb\u7edf\u6388\u6743"

    :goto_6
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 271
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxVpnState;->logs(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 272
    if-eqz v0, :cond_b

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_7

    .line 275
    :cond_a
    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->logView:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_8

    .line 273
    :cond_b
    :goto_7
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->logView:Landroid/widget/TextView;

    const-string v1, "\u5c1a\u65e0\u65e5\u5fd7"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 277
    :goto_8
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->logScroll:Landroid/widget/ScrollView;

    new-instance v1, Lcom/termux/app/ux/UxVpnPage$7;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxVpnPage$7;-><init>(Lcom/termux/app/ux/UxVpnPage;)V

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    .line 283
    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxVpnPage;->renderProfiles(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 285
    goto :goto_9

    .line 284
    :catchall_0
    move-exception v0

    .line 286
    :goto_9
    return-void
.end method

.method private renderProfiles(Ljava/lang/String;)V
    .locals 13

    .line 289
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->profileList:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 290
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxVpnProfileStore;->all(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 291
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const v2, -0x757576

    const/high16 v3, 0x41000000    # 8.0f

    const/high16 v4, 0x41400000    # 12.0f

    const/4 v5, 0x0

    if-eqz v1, :cond_0

    .line 292
    new-instance p1, Landroid/widget/TextView;

    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {p1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 293
    const-string v0, "\u8fd8\u6ca1\u6709\u914d\u7f6e\uff0c\u70b9\u51fb\u4e0b\u65b9\u6309\u94ae\u5bfc\u5165 .ovpn\u3002"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 294
    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 295
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 296
    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v0

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v1

    invoke-virtual {p1, v5, v0, v5, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 297
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->profileList:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 298
    return-void

    .line 300
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/termux/app/ux/UxVpnProfileStore$Profile;

    .line 301
    new-instance v6, Landroid/widget/LinearLayout;

    iget-object v7, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v6, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 302
    invoke-virtual {v6, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 303
    const/16 v7, 0x10

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 304
    invoke-static {v6}, Lcom/termux/app/ux/UxTokens;->applyCard(Landroid/view/View;)V

    .line 305
    const/high16 v7, 0x41600000    # 14.0f

    invoke-direct {p0, v7}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v7

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v8

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v9

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v10

    invoke-virtual {v6, v7, v8, v9, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 306
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x1

    const/4 v9, -0x2

    invoke-direct {v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 307
    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v8

    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 308
    iget-object v8, p0, Lcom/termux/app/ux/UxVpnPage;->profileList:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 310
    new-instance v7, Lcom/termux/app/ux/UxVpnPage$LinearLine;

    invoke-direct {v7, p0}, Lcom/termux/app/ux/UxVpnPage$LinearLine;-><init>(Lcom/termux/app/ux/UxVpnPage;)V

    .line 311
    new-instance v8, Landroid/widget/TextView;

    iget-object v10, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v8, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 312
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v11, v1, Lcom/termux/app/ux/UxVpnProfileStore$Profile;->name:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    iget-object v11, v1, Lcom/termux/app/ux/UxVpnProfileStore$Profile;->name:Ljava/lang/String;

    invoke-virtual {v11, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_1

    const-string v11, "  \u00b7 \u5df2\u9009\u4e2d"

    goto :goto_1

    :cond_1
    const-string v11, ""

    :goto_1
    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 313
    const/high16 v10, 0x41880000    # 17.0f

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 314
    invoke-static {}, Lcom/termux/app/ux/UxTokens;->titleFace()Landroid/graphics/Typeface;

    move-result-object v10

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 315
    const v10, -0xf5f5f6

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 316
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v8, v10}, Lcom/termux/app/ux/UxVpnPage$LinearLine;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 318
    iget-object v8, v1, Lcom/termux/app/ux/UxVpnProfileStore$Profile;->config:Ljava/lang/String;

    invoke-static {v8}, Lcom/termux/app/ux/UxOvpnConfig;->parse(Ljava/lang/String;)Lcom/termux/app/ux/UxOvpnConfig;

    move-result-object v8

    .line 319
    new-instance v10, Landroid/widget/TextView;

    iget-object v11, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v10, v11}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 320
    invoke-virtual {v8}, Lcom/termux/app/ux/UxOvpnConfig;->serverSummary()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v10, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 321
    invoke-virtual {v10, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 322
    invoke-virtual {v10, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 323
    const/high16 v8, 0x40400000    # 3.0f

    invoke-direct {p0, v8}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v8

    invoke-virtual {v10, v5, v8, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 324
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v10, v8}, Lcom/termux/app/ux/UxVpnPage$LinearLine;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 325
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v8, v5, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 327
    iget-object v7, v1, Lcom/termux/app/ux/UxVpnProfileStore$Profile;->name:Ljava/lang/String;

    .line 328
    iget-object v1, v1, Lcom/termux/app/ux/UxVpnProfileStore$Profile;->name:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    new-instance v8, Lcom/termux/app/ux/UxVpnPage$8;

    invoke-direct {v8, p0, v7}, Lcom/termux/app/ux/UxVpnPage$8;-><init>(Lcom/termux/app/ux/UxVpnPage;Ljava/lang/String;)V

    const-string v9, "\u9009\u62e9"

    invoke-direct {p0, v9, v1, v8}, Lcom/termux/app/ux/UxVpnPage;->pill(Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    .line 335
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x42500000    # 52.0f

    invoke-direct {p0, v9}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v10

    const/high16 v11, 0x41f00000    # 30.0f

    invoke-direct {p0, v11}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v12

    invoke-direct {v8, v10, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 336
    const/high16 v10, 0x40c00000    # 6.0f

    invoke-direct {p0, v10}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v10

    iput v10, v8, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 337
    invoke-virtual {v6, v1, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 339
    new-instance v1, Lcom/termux/app/ux/UxVpnPage$9;

    invoke-direct {v1, p0, v7}, Lcom/termux/app/ux/UxVpnPage$9;-><init>(Lcom/termux/app/ux/UxVpnPage;Ljava/lang/String;)V

    const-string v7, "\u5220\u9664"

    invoke-direct {p0, v7, v5, v1}, Lcom/termux/app/ux/UxVpnPage;->pill(Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    .line 356
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v9}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v8

    invoke-direct {p0, v11}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v9

    invoke-direct {v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 357
    goto/16 :goto_0

    .line 358
    :cond_2
    return-void
.end method

.method private resDrawable(Ljava/lang/String;)I
    .locals 3

    .line 654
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

    .line 572
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 573
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 574
    const/high16 p1, 0x41400000    # 12.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 575
    const p1, -0x757576

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 576
    invoke-static {}, Lcom/termux/app/ux/UxTokens;->titleFace()Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 577
    const p1, 0x3d75c28f    # 0.06f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 578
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

    .line 579
    return-object v0
.end method

.method private showFileImport()V
    .locals 6

    .line 500
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 501
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 502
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

    .line 503
    const-string v2, "/sdcard/Download/client.ovpn"

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxVpnPage;->field(Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v2

    .line 504
    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 505
    const-string v1, "\u6587\u4ef6\u8def\u5f84"

    invoke-direct {p0, v1, v2}, Lcom/termux/app/ux/UxVpnPage;->labeled(Ljava/lang/String;Landroid/widget/EditText;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 506
    new-instance v1, Lcom/termux/app/ux/UxVpnPage$13;

    invoke-direct {v1, p0, v2}, Lcom/termux/app/ux/UxVpnPage$13;-><init>(Lcom/termux/app/ux/UxVpnPage;Landroid/widget/EditText;)V

    const-string v2, "\u4ece\u6587\u4ef6\u5bfc\u5165"

    invoke-direct {p0, v2, v0, v1}, Lcom/termux/app/ux/UxVpnPage;->showInputDialog(Ljava/lang/String;Landroid/view/View;Ljava/lang/Runnable;)V

    .line 530
    return-void
.end method

.method private showInputDialog(Ljava/lang/String;Landroid/view/View;Ljava/lang/Runnable;)V
    .locals 7

    .line 608
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 609
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 610
    iget-object v2, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v2}, Lcom/termux/app/ux/UxTokens;->cardBg(Landroid/content/Context;)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 611
    const/high16 v2, 0x41900000    # 18.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v4

    .line 612
    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v2

    .line 611
    invoke-virtual {v0, v3, v4, v5, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 613
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 614
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 615
    const/high16 p1, 0x41880000    # 17.0f

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 616
    invoke-static {}, Lcom/termux/app/ux/UxTokens;->titleFace()Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 617
    const p1, -0xf5f5f6

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 618
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 619
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {p1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 620
    const/high16 v4, 0x41600000    # 14.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v4

    iput v4, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 621
    invoke-virtual {v0, p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 623
    new-instance p1, Lcom/termux/app/ux/UxVpnPage$LinearLine;

    invoke-direct {p1, p0}, Lcom/termux/app/ux/UxVpnPage$LinearLine;-><init>(Lcom/termux/app/ux/UxVpnPage;)V

    .line 624
    const p2, 0x800015

    invoke-virtual {p1, p2}, Lcom/termux/app/ux/UxVpnPage$LinearLine;->setGravity(I)V

    .line 625
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p2, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 626
    const/high16 v2, 0x41800000    # 16.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v2

    iput v2, p2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 627
    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 628
    new-instance p2, Lcom/termux/app/ux/UxVpnPage$14;

    invoke-direct {p2, p0}, Lcom/termux/app/ux/UxVpnPage$14;-><init>(Lcom/termux/app/ux/UxVpnPage;)V

    const-string v2, "\u53d6\u6d88"

    const/4 v3, 0x0

    invoke-direct {p0, v2, v3, p2}, Lcom/termux/app/ux/UxVpnPage;->pill(Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object p2

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    .line 633
    const/high16 v3, 0x42800000    # 64.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v4

    const/high16 v5, 0x42080000    # 34.0f

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v6

    invoke-direct {v2, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 628
    invoke-virtual {p1, p2, v2}, Lcom/termux/app/ux/UxVpnPage$LinearLine;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 634
    new-instance p2, Lcom/termux/app/ux/UxVpnPage$15;

    invoke-direct {p2, p0, p3}, Lcom/termux/app/ux/UxVpnPage$15;-><init>(Lcom/termux/app/ux/UxVpnPage;Ljava/lang/Runnable;)V

    const-string p3, "\u786e\u5b9a"

    invoke-direct {p0, p3, v1, p2}, Lcom/termux/app/ux/UxVpnPage;->pill(Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object p2

    .line 641
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v2

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v3

    invoke-direct {p3, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 642
    const/high16 v2, 0x41000000    # 8.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v2

    iput v2, p3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 643
    invoke-virtual {p1, p2, p3}, Lcom/termux/app/ux/UxVpnPage$LinearLine;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 645
    new-instance p1, Landroid/app/Dialog;

    iget-object p2, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {p1, p2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/termux/app/ux/UxVpnPage;->inputDialog:Landroid/app/Dialog;

    .line 646
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnPage;->inputDialog:Landroid/app/Dialog;

    invoke-virtual {p1, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 647
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnPage;->inputDialog:Landroid/app/Dialog;

    invoke-virtual {p1, v1}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 648
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnPage;->inputDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    .line 649
    return-void
.end method

.method private showPasteImport()V
    .locals 6

    .line 475
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 476
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 477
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

    .line 478
    const-string v2, "\u914d\u7f6e\u540d\u79f0"

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxVpnPage;->field(Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v2

    .line 479
    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 480
    const-string v1, "\u540d\u79f0"

    invoke-direct {p0, v1, v2}, Lcom/termux/app/ux/UxVpnPage;->labeled(Ljava/lang/String;Landroid/widget/EditText;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 481
    const-string v1, "\u7c98\u8d34\u5b8c\u6574 .ovpn \u5185\u5bb9"

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxVpnPage;->field(Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v1

    .line 482
    const v3, 0x20001

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setInputType(I)V

    .line 483
    const/16 v3, 0x8

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setLines(I)V

    .line 484
    const v3, 0x800033

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setGravity(I)V

    .line 485
    const-string v3, ".ovpn \u5185\u5bb9"

    invoke-direct {p0, v3, v1}, Lcom/termux/app/ux/UxVpnPage;->labeled(Ljava/lang/String;Landroid/widget/EditText;)Landroid/widget/LinearLayout;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 486
    new-instance v3, Lcom/termux/app/ux/UxVpnPage$12;

    invoke-direct {v3, p0, v1, v2}, Lcom/termux/app/ux/UxVpnPage$12;-><init>(Lcom/termux/app/ux/UxVpnPage;Landroid/widget/EditText;Landroid/widget/EditText;)V

    const-string v1, "\u5bfc\u5165\u914d\u7f6e"

    invoke-direct {p0, v1, v0, v3}, Lcom/termux/app/ux/UxVpnPage;->showInputDialog(Ljava/lang/String;Landroid/view/View;Ljava/lang/Runnable;)V

    .line 497
    return-void
.end method

.method private startVpn(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 454
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-class v2, Lcom/termux/app/ux/UxVpnService;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "com.termux.app.ux.action.VPN_CONNECT"

    .line 455
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 456
    if-eqz p1, :cond_0

    .line 457
    const-string v1, "com.termux.app.ux.extra.VPN_USERNAME"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 459
    :cond_0
    if-eqz p2, :cond_1

    .line 460
    const-string p1, "com.termux.app.ux.extra.VPN_PASSWORD"

    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 462
    :cond_1
    if-eqz p3, :cond_2

    .line 463
    const-string p1, "com.termux.app.ux.extra.VPN_KEY_PASSWORD"

    invoke-virtual {v0, p1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 465
    :cond_2
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {p1, v0}, Lcom/termux/app/ux/UxShellActivity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 466
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string p2, "\u6b63\u5728\u8fde\u63a5 OpenVPN\u2026"

    invoke-virtual {p1, p2}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 469
    goto :goto_0

    .line 467
    :catchall_0
    move-exception p1

    .line 468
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

    .line 470
    :goto_0
    return-void
.end method


# virtual methods
.method public onBackPressed()Z
    .locals 2

    .line 235
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const/4 v1, 0x7

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxShellActivity;->switchTo(I)V

    .line 236
    const/4 v0, 0x1

    return v0
.end method

.method public onCreate(Landroid/content/Context;Landroid/view/ViewGroup;)V
    .locals 16

    .line 60
    move-object/from16 v0, p0

    new-instance v1, Landroid/widget/FrameLayout;

    move-object/from16 v2, p1

    invoke-direct {v1, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 61
    const v2, -0xa0a0b

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 62
    new-instance v3, Landroid/view/ViewGroup$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    move-object/from16 v5, p2

    invoke-virtual {v5, v1, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 63
    iput-object v1, v0, Lcom/termux/app/ux/UxVpnPage;->root:Landroid/view/View;

    .line 65
    new-instance v3, Landroid/widget/ScrollView;

    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v3, v5}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 66
    invoke-virtual {v3, v2}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 67
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 69
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 70
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 71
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

    .line 72
    new-instance v5, Landroid/view/ViewGroup$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v5, v4, v6}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v1, v5}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 75
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v5, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v3, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 76
    const/4 v5, 0x0

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 77
    const/16 v8, 0x10

    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 78
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 80
    new-instance v8, Landroid/widget/TextView;

    iget-object v9, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v8, v9}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 81
    const-string v9, "OpenVPN \u5168\u5c40\u4ee3\u7406"

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 82
    const/high16 v9, 0x41d00000    # 26.0f

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 83
    invoke-static {}, Lcom/termux/app/ux/UxTokens;->titleFace()Landroid/graphics/Typeface;

    move-result-object v10

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 84
    const v10, -0xf5f5f6

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 85
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v11, v5, v6, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v8, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 87
    new-instance v8, Landroid/widget/ImageView;

    iget-object v11, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v8, v11}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 88
    const-string v11, "ux_ic_vpn"

    invoke-direct {v0, v11}, Lcom/termux/app/ux/UxVpnPage;->resDrawable(Ljava/lang/String;)I

    move-result v11

    .line 89
    if-eqz v11, :cond_0

    .line 90
    invoke-virtual {v8, v11}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 91
    invoke-virtual {v8, v10}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 93
    :cond_0
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v9}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v13

    invoke-direct {v0, v9}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v9

    invoke-direct {v11, v13, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v8, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 95
    new-instance v3, Landroid/widget/TextView;

    iget-object v8, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v3, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 96
    const-string v8, "\u4ee3\u7406\u624b\u673a\u6240\u6709 App \u6d41\u91cf \u00b7 \u9700\u8981\u7cfb\u7edf VPN \u6388\u6743"

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 97
    const/high16 v8, 0x41400000    # 12.0f

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 98
    const v9, -0x757576

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 99
    const/high16 v11, 0x40a00000    # 5.0f

    invoke-direct {v0, v11}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v11

    invoke-virtual {v3, v5, v11, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 100
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 103
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v11, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v3, v11}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 104
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 105
    invoke-static {v3}, Lcom/termux/app/ux/UxTokens;->applyCard(Landroid/view/View;)V

    .line 106
    const/high16 v11, 0x41900000    # 18.0f

    invoke-direct {v0, v11}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v13

    invoke-direct {v0, v11}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v14

    .line 107
    invoke-direct {v0, v11}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v15

    invoke-direct {v0, v11}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v12

    .line 106
    invoke-virtual {v3, v13, v14, v15, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 108
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v12, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 109
    invoke-direct {v0, v11}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v11

    iput v11, v12, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 110
    invoke-virtual {v1, v3, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 112
    new-instance v11, Lcom/termux/app/ux/UxVpnPage$LinearLine;

    invoke-direct {v11, v0}, Lcom/termux/app/ux/UxVpnPage$LinearLine;-><init>(Lcom/termux/app/ux/UxVpnPage;)V

    .line 113
    new-instance v12, Landroid/widget/TextView;

    iget-object v13, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v12, v13}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v12, v0, Lcom/termux/app/ux/UxVpnPage;->stateDot:Landroid/widget/TextView;

    .line 114
    iget-object v12, v0, Lcom/termux/app/ux/UxVpnPage;->stateDot:Landroid/widget/TextView;

    iget-object v13, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v13, v9}, Lcom/termux/app/ux/UxTokens;->dot(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v13

    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 115
    iget-object v12, v0, Lcom/termux/app/ux/UxVpnPage;->stateDot:Landroid/widget/TextView;

    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x41000000    # 8.0f

    invoke-direct {v0, v14}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v15

    invoke-direct {v0, v14}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v2

    invoke-direct {v13, v15, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v12, v13}, Lcom/termux/app/ux/UxVpnPage$LinearLine;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 116
    new-instance v2, Landroid/widget/TextView;

    iget-object v12, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v12}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->stateLabel:Landroid/widget/TextView;

    .line 117
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->stateLabel:Landroid/widget/TextView;

    const-string v12, "\u672a\u8fde\u63a5"

    invoke-virtual {v2, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 118
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->stateLabel:Landroid/widget/TextView;

    const/high16 v12, 0x41880000    # 17.0f

    invoke-virtual {v2, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 119
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->stateLabel:Landroid/widget/TextView;

    invoke-static {}, Lcom/termux/app/ux/UxTokens;->titleFace()Landroid/graphics/Typeface;

    move-result-object v12

    invoke-virtual {v2, v12}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 120
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->stateLabel:Landroid/widget/TextView;

    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 121
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->stateLabel:Landroid/widget/TextView;

    const/high16 v10, 0x41200000    # 10.0f

    invoke-direct {v0, v10}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v12

    invoke-virtual {v2, v12, v5, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 122
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->stateLabel:Landroid/widget/TextView;

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v12, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v2, v12}, Lcom/termux/app/ux/UxVpnPage$LinearLine;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 123
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v11, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 125
    new-instance v2, Landroid/widget/TextView;

    iget-object v11, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v11}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->stateMessage:Landroid/widget/TextView;

    .line 126
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->stateMessage:Landroid/widget/TextView;

    const-string v11, "\u5bfc\u5165 .ovpn \u914d\u7f6e\u540e\u70b9\u51fb\u8fde\u63a5"

    invoke-virtual {v2, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 127
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->stateMessage:Landroid/widget/TextView;

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 128
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->stateMessage:Landroid/widget/TextView;

    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 129
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->stateMessage:Landroid/widget/TextView;

    invoke-direct {v0, v14}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v11

    invoke-virtual {v2, v5, v11, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 130
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->stateMessage:Landroid/widget/TextView;

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v2, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 132
    new-instance v2, Landroid/widget/TextView;

    iget-object v11, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v11}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->trafficView:Landroid/widget/TextView;

    .line 133
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->trafficView:Landroid/widget/TextView;

    const-string v11, "\u2191 0 B   \u2193 0 B"

    invoke-virtual {v2, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 134
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->trafficView:Landroid/widget/TextView;

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 135
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->trafficView:Landroid/widget/TextView;

    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 136
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->trafficView:Landroid/widget/TextView;

    invoke-static {v2}, Lcom/termux/app/ux/UxTokens;->tabular(Landroid/widget/TextView;)V

    .line 137
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->trafficView:Landroid/widget/TextView;

    invoke-direct {v0, v14}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v11

    invoke-virtual {v2, v5, v11, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 138
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->trafficView:Landroid/widget/TextView;

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v2, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 141
    new-instance v2, Lcom/termux/app/ux/UxVpnPage$LinearLine;

    invoke-direct {v2, v0}, Lcom/termux/app/ux/UxVpnPage$LinearLine;-><init>(Lcom/termux/app/ux/UxVpnPage;)V

    .line 142
    invoke-direct {v0, v7}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v3

    invoke-virtual {v2, v5, v3, v5, v5}, Lcom/termux/app/ux/UxVpnPage$LinearLine;->setPadding(IIII)V

    .line 143
    new-instance v3, Lcom/termux/app/ux/UxVpnPage$2;

    invoke-direct {v3, v0}, Lcom/termux/app/ux/UxVpnPage$2;-><init>(Lcom/termux/app/ux/UxVpnPage;)V

    const-string v7, "\u8fde\u63a5"

    const/4 v11, 0x1

    invoke-direct {v0, v7, v11, v3}, Lcom/termux/app/ux/UxVpnPage;->pill(Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lcom/termux/app/ux/UxVpnPage;->connectButton:Landroid/widget/TextView;

    .line 149
    iget-object v3, v0, Lcom/termux/app/ux/UxVpnPage;->connectButton:Landroid/widget/TextView;

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x42200000    # 40.0f

    invoke-direct {v0, v11}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v12

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-direct {v7, v5, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v3, v7}, Lcom/termux/app/ux/UxVpnPage$LinearLine;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 151
    new-instance v3, Lcom/termux/app/ux/UxVpnPage$3;

    invoke-direct {v3, v0}, Lcom/termux/app/ux/UxVpnPage$3;-><init>(Lcom/termux/app/ux/UxVpnPage;)V

    const-string v7, "\u7cfb\u7edf\u6388\u6743"

    invoke-direct {v0, v7, v5, v3}, Lcom/termux/app/ux/UxVpnPage;->pill(Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lcom/termux/app/ux/UxVpnPage;->prepareButton:Landroid/widget/TextView;

    .line 157
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v11}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v7

    invoke-direct {v3, v5, v7, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 158
    invoke-direct {v0, v14}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v7

    iput v7, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 159
    iget-object v7, v0, Lcom/termux/app/ux/UxVpnPage;->prepareButton:Landroid/widget/TextView;

    invoke-virtual {v2, v7, v3}, Lcom/termux/app/ux/UxVpnPage$LinearLine;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 160
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 163
    const-string v2, "\u914d\u7f6e"

    invoke-direct {v0, v2}, Lcom/termux/app/ux/UxVpnPage;->sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 164
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->profileList:Landroid/widget/LinearLayout;

    .line 165
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->profileList:Landroid/widget/LinearLayout;

    const/4 v11, 0x1

    invoke-virtual {v2, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 166
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->profileList:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 168
    new-instance v2, Lcom/termux/app/ux/UxVpnPage$LinearLine;

    invoke-direct {v2, v0}, Lcom/termux/app/ux/UxVpnPage$LinearLine;-><init>(Lcom/termux/app/ux/UxVpnPage;)V

    .line 169
    invoke-direct {v0, v10}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v3

    invoke-virtual {v2, v5, v3, v5, v5}, Lcom/termux/app/ux/UxVpnPage$LinearLine;->setPadding(IIII)V

    .line 170
    new-instance v3, Lcom/termux/app/ux/UxVpnPage$4;

    invoke-direct {v3, v0}, Lcom/termux/app/ux/UxVpnPage$4;-><init>(Lcom/termux/app/ux/UxVpnPage;)V

    const-string v7, "\u7c98\u8d34\u5bfc\u5165"

    invoke-direct {v0, v7, v5, v3}, Lcom/termux/app/ux/UxVpnPage;->pill(Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v3

    .line 176
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x42180000    # 38.0f

    invoke-direct {v0, v11}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v12

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-direct {v7, v5, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v3, v7}, Lcom/termux/app/ux/UxVpnPage$LinearLine;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 177
    new-instance v3, Lcom/termux/app/ux/UxVpnPage$5;

    invoke-direct {v3, v0}, Lcom/termux/app/ux/UxVpnPage$5;-><init>(Lcom/termux/app/ux/UxVpnPage;)V

    const-string v7, "\u6587\u4ef6\u5bfc\u5165"

    invoke-direct {v0, v7, v5, v3}, Lcom/termux/app/ux/UxVpnPage;->pill(Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v3

    .line 183
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v11}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v11

    invoke-direct {v7, v5, v11, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 184
    invoke-direct {v0, v14}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v11

    iput v11, v7, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 185
    invoke-virtual {v2, v3, v7}, Lcom/termux/app/ux/UxVpnPage$LinearLine;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 186
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 189
    const-string v2, "\u5f15\u64ce\u65e5\u5fd7"

    invoke-direct {v0, v2}, Lcom/termux/app/ux/UxVpnPage;->sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 190
    new-instance v2, Landroid/widget/ScrollView;

    iget-object v3, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v3}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->logScroll:Landroid/widget/ScrollView;

    .line 191
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->logScroll:Landroid/widget/ScrollView;

    const v3, -0x111112

    invoke-virtual {v2, v3}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 192
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->logScroll:Landroid/widget/ScrollView;

    iget-object v7, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const/16 v11, 0xa

    invoke-static {v7, v3, v11}, Lcom/termux/app/ux/UxTokens;->solid(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/ScrollView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 194
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->logView:Landroid/widget/TextView;

    .line 195
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->logView:Landroid/widget/TextView;

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 196
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->logView:Landroid/widget/TextView;

    const v3, -0xe5e5e6

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 197
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->logView:Landroid/widget/TextView;

    invoke-direct {v0, v8}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v3

    invoke-direct {v0, v10}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v7

    invoke-direct {v0, v8}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v11

    invoke-direct {v0, v10}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v12

    invoke-virtual {v2, v3, v7, v11, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 198
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->logView:Landroid/widget/TextView;

    const-string v3, "\u5c1a\u65e0\u65e5\u5fd7"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 199
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->logScroll:Landroid/widget/ScrollView;

    iget-object v3, v0, Lcom/termux/app/ux/UxVpnPage;->logView:Landroid/widget/TextView;

    new-instance v7, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v7, v4, v6}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v7}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 200
    iget-object v2, v0, Lcom/termux/app/ux/UxVpnPage;->logScroll:Landroid/widget/ScrollView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x433e0000    # 190.0f

    invoke-direct {v0, v7}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v7

    invoke-direct {v3, v4, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 202
    new-instance v2, Lcom/termux/app/ux/UxVpnPage$6;

    invoke-direct {v2, v0}, Lcom/termux/app/ux/UxVpnPage$6;-><init>(Lcom/termux/app/ux/UxVpnPage;)V

    const-string v3, "\u6e05\u7a7a\u65e5\u5fd7"

    invoke-direct {v0, v3, v5, v2}, Lcom/termux/app/ux/UxVpnPage;->pill(Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v2

    .line 209
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x42080000    # 34.0f

    invoke-direct {v0, v7}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v7

    invoke-direct {v3, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 210
    invoke-direct {v0, v10}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v7

    iput v7, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 211
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 213
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, v0, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 214
    const-string v3, "\u4ec5\u652f\u6301\u5185\u8054\u8bc1\u4e66\uff08<ca> / <cert> / <key> / <tls-crypt>\uff09\u914d\u7f6e\uff1b\u5916\u94fe\u8bc1\u4e66\u4e0e\u9759\u6001\u5bc6\u94a5\u4e0d\u652f\u6301\u3002"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 215
    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 216
    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 217
    const/high16 v3, 0x41800000    # 16.0f

    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxVpnPage;->dp(F)I

    move-result v3

    invoke-virtual {v2, v5, v3, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 218
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 219
    return-void
.end method

.method public onHide()V
    .locals 2

    .line 230
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->refresh:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 231
    return-void
.end method

.method public onShow()V
    .locals 2

    .line 223
    invoke-direct {p0}, Lcom/termux/app/ux/UxVpnPage;->refreshState()V

    .line 224
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->refresh:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 225
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage;->refresh:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 226
    return-void
.end method
