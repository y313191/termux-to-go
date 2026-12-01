.class public Lcom/termux/app/ux/UxSigninPanel;
.super Ljava/lang/Object;
.source "UxSigninPanel.java"


# static fields
.field private static final FAIL_COLOR:I = -0x1fcecf

.field private static final IDLE_COLOR:I = -0x655b4e

.field private static final OK_COLOR:I = -0xd057b1

.field private static final TICK_MS:J = 0x1388L


# instance fields
.field private accent:I

.field private final act:Lcom/termux/app/ux/UxShellActivity;

.field private cardBg:I

.field private content:Landroid/widget/LinearLayout;

.field private emptyHint:Landroid/widget/TextView;

.field private fixBtn:Landroid/widget/TextView;

.field private logPreview:Landroid/widget/TextView;

.field private newTaskCard:Landroid/view/View;

.field private final onBack:Ljava/lang/Runnable;

.field private pageBg:I

.field private volatile probing:Z

.field private runAllBtn:Landroid/widget/TextView;

.field private runToken:I

.field private schedValue:Landroid/widget/TextView;

.field private scroll:Landroid/widget/ScrollView;

.field private snap:Lcom/termux/app/ux/UxSigninStore$Snap;

.field private statusDot:Landroid/widget/TextView;

.field private statusSub:Landroid/widget/TextView;

.field private statusText:Landroid/widget/TextView;

.field private stroke:I

.field private taskBox:Landroid/widget/LinearLayout;

.field private taskSig:Ljava/lang/String;

.field private textDim:I

.field private textMain:I

.field private final ticker:Ljava/lang/Runnable;

.field private todayText:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Lcom/termux/app/ux/UxShellActivity;Ljava/lang/Runnable;)V
    .locals 1

    .line 82
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    const-string v0, ""

    iput-object v0, p0, Lcom/termux/app/ux/UxSigninPanel;->taskSig:Ljava/lang/String;

    .line 72
    new-instance v0, Lcom/termux/app/ux/UxSigninPanel$1;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/UxSigninPanel$1;-><init>(Lcom/termux/app/ux/UxSigninPanel;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxSigninPanel;->ticker:Ljava/lang/Runnable;

    .line 83
    iput-object p1, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    .line 84
    iput-object p2, p0, Lcom/termux/app/ux/UxSigninPanel;->onBack:Ljava/lang/Runnable;

    .line 85
    invoke-direct {p0}, Lcom/termux/app/ux/UxSigninPanel;->build()V

    .line 86
    return-void
.end method

.method static synthetic access$000(Lcom/termux/app/ux/UxSigninPanel;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Lcom/termux/app/ux/UxSigninPanel;->refreshAsync()V

    return-void
.end method

.method static synthetic access$100(Lcom/termux/app/ux/UxSigninPanel;)Landroid/widget/ScrollView;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/termux/app/ux/UxSigninPanel;->scroll:Landroid/widget/ScrollView;

    return-object p0
.end method

.method static synthetic access$1002(Lcom/termux/app/ux/UxSigninPanel;Z)Z
    .locals 0

    .line 33
    iput-boolean p1, p0, Lcom/termux/app/ux/UxSigninPanel;->probing:Z

    return p1
.end method

.method static synthetic access$1100(Lcom/termux/app/ux/UxSigninPanel;Lcom/termux/app/ux/UxSigninStore$Snap;)V
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSigninPanel;->apply(Lcom/termux/app/ux/UxSigninStore$Snap;)V

    return-void
.end method

.method static synthetic access$1200(Lcom/termux/app/ux/UxSigninPanel;)Lcom/termux/app/ux/UxShellActivity;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    return-object p0
.end method

.method static synthetic access$1300(Lcom/termux/app/ux/UxSigninPanel;[Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 33
    invoke-direct {p0, p1, p2}, Lcom/termux/app/ux/UxSigninPanel;->startRun([Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1400(Lcom/termux/app/ux/UxSigninPanel;Lcom/termux/app/ux/UxSigninStore$Task;)V
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSigninPanel;->taskMenu(Lcom/termux/app/ux/UxSigninStore$Task;)V

    return-void
.end method

.method static synthetic access$1500(Lcom/termux/app/ux/UxSigninPanel;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSigninPanel;->lastLine(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1600(Lcom/termux/app/ux/UxSigninPanel;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Lcom/termux/app/ux/UxSigninPanel;->doInstall()V

    return-void
.end method

.method static synthetic access$1700(Lcom/termux/app/ux/UxSigninPanel;)I
    .locals 0

    .line 33
    iget p0, p0, Lcom/termux/app/ux/UxSigninPanel;->runToken:I

    return p0
.end method

.method static synthetic access$1800(Lcom/termux/app/ux/UxSigninPanel;F)I
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result p0

    return p0
.end method

.method static synthetic access$1900(Lcom/termux/app/ux/UxSigninPanel;Lcom/termux/app/ux/UxSigninStore$Task;)V
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSigninPanel;->showResult(Lcom/termux/app/ux/UxSigninStore$Task;)V

    return-void
.end method

.method static synthetic access$200(Lcom/termux/app/ux/UxSigninPanel;)Ljava/lang/Runnable;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/termux/app/ux/UxSigninPanel;->onBack:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$2000(Lcom/termux/app/ux/UxSigninPanel;Lcom/termux/app/ux/UxSigninStore$Task;)V
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSigninPanel;->showEditor(Lcom/termux/app/ux/UxSigninStore$Task;)V

    return-void
.end method

.method static synthetic access$2100(Lcom/termux/app/ux/UxSigninPanel;Lcom/termux/app/ux/UxSigninStore$Task;)V
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSigninPanel;->confirmDelete(Lcom/termux/app/ux/UxSigninStore$Task;)V

    return-void
.end method

.method static synthetic access$2200(Lcom/termux/app/ux/UxSigninPanel;Ljava/lang/String;)V
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSigninPanel;->saveSchedule(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$300(Lcom/termux/app/ux/UxSigninPanel;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Lcom/termux/app/ux/UxSigninPanel;->runAll()V

    return-void
.end method

.method static synthetic access$400(Lcom/termux/app/ux/UxSigninPanel;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Lcom/termux/app/ux/UxSigninPanel;->fixSchedule()V

    return-void
.end method

.method static synthetic access$500(Lcom/termux/app/ux/UxSigninPanel;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Lcom/termux/app/ux/UxSigninPanel;->askNewTask()V

    return-void
.end method

.method static synthetic access$600(Lcom/termux/app/ux/UxSigninPanel;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Lcom/termux/app/ux/UxSigninPanel;->showLog()V

    return-void
.end method

.method static synthetic access$700(Lcom/termux/app/ux/UxSigninPanel;)Lcom/termux/app/ux/UxSigninStore$Snap;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/termux/app/ux/UxSigninPanel;->snap:Lcom/termux/app/ux/UxSigninStore$Snap;

    return-object p0
.end method

.method static synthetic access$800(Lcom/termux/app/ux/UxSigninPanel;Ljava/lang/String;)V
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSigninPanel;->toast(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$900(Lcom/termux/app/ux/UxSigninPanel;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Lcom/termux/app/ux/UxSigninPanel;->showScheduleDialog()V

    return-void
.end method

.method private apply(Lcom/termux/app/ux/UxSigninStore$Snap;)V
    .locals 6

    .line 395
    iput-object p1, p0, Lcom/termux/app/ux/UxSigninPanel;->snap:Lcom/termux/app/ux/UxSigninStore$Snap;

    .line 396
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel;->scroll:Landroid/widget/ScrollView;

    if-nez v0, :cond_0

    .line 397
    return-void

    .line 399
    :cond_0
    iget-boolean v0, p1, Lcom/termux/app/ux/UxSigninStore$Snap;->installed:Z

    const v1, -0x1fcecf

    const/16 v2, 0x8

    const/4 v3, 0x0

    if-nez v0, :cond_2

    .line 400
    iget-object p1, p0, Lcom/termux/app/ux/UxSigninPanel;->statusDot:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 401
    iget-object p1, p0, Lcom/termux/app/ux/UxSigninPanel;->statusText:Landroid/widget/TextView;

    const-string v0, "\u7b7e\u5230\u6846\u67b6\u6ca1\u88c5\u597d"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 402
    iget-object p1, p0, Lcom/termux/app/ux/UxSigninPanel;->statusSub:Landroid/widget/TextView;

    const-string v0, "\u7f3a ~/.signin/run.py \u6216 python3"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 403
    iget-object p1, p0, Lcom/termux/app/ux/UxSigninPanel;->todayText:Landroid/widget/TextView;

    const-string v0, "\u70b9\u4e0b\u9762\u7684\u6309\u94ae\u53ef\u4ece App \u5185\u7f6e\u6587\u4ef6\u6062\u590d"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 404
    iget-object p1, p0, Lcom/termux/app/ux/UxSigninPanel;->fixBtn:Landroid/widget/TextView;

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 405
    iget-object p1, p0, Lcom/termux/app/ux/UxSigninPanel;->fixBtn:Landroid/widget/TextView;

    const-string v0, "\u5b89\u88c5\u7b7e\u5230\u6846\u67b6"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 406
    iget-object p1, p0, Lcom/termux/app/ux/UxSigninPanel;->fixBtn:Landroid/widget/TextView;

    const-string v0, "ux_signin_install"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 407
    iget-object p1, p0, Lcom/termux/app/ux/UxSigninPanel;->runAllBtn:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 408
    iget-object p1, p0, Lcom/termux/app/ux/UxSigninPanel;->newTaskCard:Landroid/view/View;

    if-eqz p1, :cond_1

    .line 409
    iget-object p1, p0, Lcom/termux/app/ux/UxSigninPanel;->newTaskCard:Landroid/view/View;

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 411
    :cond_1
    const-string p1, "\u6846\u67b6\u88c5\u597d\u540e\u8fd9\u91cc\u4f1a\u5217\u51fa\u4efb\u52a1"

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSigninPanel;->setTasksEmpty(Ljava/lang/String;)V

    .line 412
    iget-object p1, p0, Lcom/termux/app/ux/UxSigninPanel;->logPreview:Landroid/widget/TextView;

    const-string v0, "\u2014"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 413
    iget-object p1, p0, Lcom/termux/app/ux/UxSigninPanel;->schedValue:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 414
    return-void

    .line 416
    :cond_2
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel;->newTaskCard:Landroid/view/View;

    if-eqz v0, :cond_3

    .line 417
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel;->newTaskCard:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 419
    :cond_3
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel;->fixBtn:Landroid/widget/TextView;

    const-string v4, "ux_signin_fix"

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 420
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel;->fixBtn:Landroid/widget/TextView;

    const-string v4, "\u91cd\u542f\u8c03\u5ea6"

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 421
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel;->runAllBtn:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 423
    iget-object v0, p1, Lcom/termux/app/ux/UxSigninStore$Snap;->schedule:Ljava/lang/String;

    invoke-static {v0}, Lcom/termux/app/ux/UxSigninStore;->describe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 424
    iget-boolean v4, p1, Lcom/termux/app/ux/UxSigninStore$Snap;->crond:Z

    if-eqz v4, :cond_4

    .line 425
    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->statusDot:Landroid/widget/TextView;

    const v3, -0xd057b1

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 426
    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->statusText:Landroid/widget/TextView;

    const-string v3, "\u8c03\u5ea6\u6b63\u5e38"

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 427
    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->fixBtn:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 429
    :cond_4
    iget-object v4, p0, Lcom/termux/app/ux/UxSigninPanel;->statusDot:Landroid/widget/TextView;

    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 430
    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->statusText:Landroid/widget/TextView;

    const-string v4, "\u8c03\u5ea6\u6ca1\u5728\u8dd1"

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 431
    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->fixBtn:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 433
    :goto_0
    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->statusSub:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u5b9a\u65f6 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u00b7 \u4e0b\u6b21 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v4, p1, Lcom/termux/app/ux/UxSigninStore$Snap;->nextAt:J

    invoke-static {v4, v5}, Lcom/termux/app/ux/UxSigninStore;->describeNext(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 434
    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->todayText:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u4eca\u65e5 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, p1, Lcom/termux/app/ux/UxSigninStore$Snap;->okToday:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u6210\u529f \u00b7 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, p1, Lcom/termux/app/ux/UxSigninStore$Snap;->failToday:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u5931\u8d25 \u00b7 \u5171 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p1, Lcom/termux/app/ux/UxSigninStore$Snap;->tasks:[Lcom/termux/app/ux/UxSigninStore$Task;

    array-length v4, v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u4e2a\u4efb\u52a1"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 436
    iget-object v4, p1, Lcom/termux/app/ux/UxSigninStore$Snap;->lastAt:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_5

    const-string v4, " \u00b7 \u8fd8\u6ca1\u8dd1\u8fc7"

    goto :goto_1

    :cond_5
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, " \u00b7 \u6700\u8fd1 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p1, Lcom/termux/app/ux/UxSigninStore$Snap;->lastAt:Ljava/lang/String;

    invoke-static {v5}, Lcom/termux/app/ux/UxSigninPanel;->shortTime(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :goto_1
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 434
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 437
    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->schedValue:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 439
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSigninPanel;->rebuildTasks(Lcom/termux/app/ux/UxSigninStore$Snap;)V

    .line 440
    iget-object p1, p0, Lcom/termux/app/ux/UxSigninPanel;->logPreview:Landroid/widget/TextView;

    invoke-static {}, Lcom/termux/app/ux/UxSigninStore;->readTodayLog()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, v2}, Lcom/termux/app/ux/UxSigninPanel;->previewLines(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 441
    return-void
.end method

.method private askNewTask()V
    .locals 8

    .line 827
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel;->snap:Lcom/termux/app/ux/UxSigninStore$Snap;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel;->snap:Lcom/termux/app/ux/UxSigninStore$Snap;

    iget-boolean v0, v0, Lcom/termux/app/ux/UxSigninStore$Snap;->installed:Z

    if-nez v0, :cond_0

    .line 828
    const-string v0, "\u5148\u5b89\u88c5\u7b7e\u5230\u6846\u67b6"

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxSigninPanel;->toast(Ljava/lang/String;)V

    .line 829
    return-void

    .line 831
    :cond_0
    new-instance v0, Landroid/widget/EditText;

    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 832
    const-string v1, "\u4f8b\u5982 taobao"

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 833
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 834
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setInputType(I)V

    .line 835
    const/high16 v2, 0x41600000    # 14.0f

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setTextSize(F)V

    .line 836
    const/high16 v2, 0x41800000    # 16.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v3

    const/high16 v4, 0x41200000    # 10.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v6

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v4

    invoke-virtual {v0, v3, v5, v6, v4}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 838
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 839
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 840
    const/high16 v1, 0x41000000    # 8.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v4

    const/high16 v5, 0x40800000    # 4.0f

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v6

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v1

    const/4 v7, 0x0

    invoke-virtual {v3, v4, v6, v1, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 841
    new-instance v1, Landroid/widget/TextView;

    iget-object v4, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 842
    const-string v4, "\u540d\u5b57\u53ea\u5f53\u6587\u4ef6\u540d\u7528\uff1a\u5b57\u6bcd\u3001\u6570\u5b57\u3001_ \u548c -\u3002\u5efa\u597d\u540e\u4f1a\u6253\u5f00\u6a21\u677f\u811a\u672c\uff0c\u628a\u63a5\u53e3\u548c\u5224\u5b9a\u6539\u6389\u5c31\u80fd\u8dd1\u3002"

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 844
    const/high16 v4, 0x41400000    # 12.0f

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 845
    iget v4, p0, Lcom/termux/app/ux/UxSigninPanel;->textDim:I

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 846
    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v4

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v2

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v5

    invoke-virtual {v1, v4, v7, v2, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 847
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 848
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 850
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 851
    const-string v2, "\u65b0\u5efa\u4efb\u52a1"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 852
    invoke-virtual {v1, v3}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 853
    const-string v2, "\u53d6\u6d88"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/termux/app/ux/UxSigninPanel$17;

    invoke-direct {v2, p0, v0}, Lcom/termux/app/ux/UxSigninPanel$17;-><init>(Lcom/termux/app/ux/UxSigninPanel;Landroid/widget/EditText;)V

    .line 854
    const-string v3, "\u521b\u5efa"

    invoke-virtual {v1, v3, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 875
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v1

    .line 876
    invoke-virtual {v1}, Landroid/app/AlertDialog;->show()V

    .line 878
    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    .line 879
    invoke-virtual {v1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 880
    invoke-virtual {v1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x14

    invoke-virtual {v0, v1}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 884
    :cond_1
    return-void
.end method

.method private build()V
    .locals 6

    .line 109
    invoke-direct {p0}, Lcom/termux/app/ux/UxSigninPanel;->resolveTheme()V

    .line 111
    new-instance v0, Landroid/widget/ScrollView;

    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxSigninPanel;->scroll:Landroid/widget/ScrollView;

    .line 112
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel;->scroll:Landroid/widget/ScrollView;

    iget v1, p0, Lcom/termux/app/ux/UxSigninPanel;->pageBg:I

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 113
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel;->scroll:Landroid/widget/ScrollView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 114
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel;->scroll:Landroid/widget/ScrollView;

    const-string v2, "ux_signin_panel"

    invoke-virtual {v0, v2}, Landroid/widget/ScrollView;->setTag(Ljava/lang/Object;)V

    .line 116
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxSigninPanel;->content:Landroid/widget/LinearLayout;

    .line 117
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 118
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel;->content:Landroid/widget/LinearLayout;

    const/high16 v2, 0x41800000    # 16.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v2

    const/high16 v4, 0x41f00000    # 30.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {v0, v3, v5, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 119
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel;->scroll:Landroid/widget/ScrollView;

    iget-object v2, p0, Lcom/termux/app/ux/UxSigninPanel;->content:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/view/ViewGroup$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 121
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel;->content:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lcom/termux/app/ux/UxSigninPanel;->buildHead()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 122
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel;->content:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lcom/termux/app/ux/UxSigninPanel;->buildStatusCard()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 124
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel;->content:Landroid/widget/LinearLayout;

    const-string v2, "\u4efb\u52a1"

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxSigninPanel;->sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 125
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxSigninPanel;->taskBox:Landroid/widget/LinearLayout;

    .line 126
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel;->taskBox:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 127
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel;->taskBox:Landroid/widget/LinearLayout;

    const-string v1, "ux_signin_tasks"

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 128
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel;->content:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->taskBox:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 129
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel;->content:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lcom/termux/app/ux/UxSigninPanel;->buildNewTaskCard()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 131
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel;->content:Landroid/widget/LinearLayout;

    const-string v1, "\u65e5\u5fd7"

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxSigninPanel;->sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 132
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel;->content:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lcom/termux/app/ux/UxSigninPanel;->buildLogCard()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 134
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel;->content:Landroid/widget/LinearLayout;

    const-string v1, "\u8bbe\u7f6e"

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxSigninPanel;->sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 135
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel;->content:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lcom/termux/app/ux/UxSigninPanel;->buildScheduleCard()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 136
    return-void
.end method

.method private buildHead()Landroid/view/View;
    .locals 9

    .line 139
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 140
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 141
    const/high16 v2, 0x40800000    # 4.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v3

    const/high16 v4, 0x41600000    # 14.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v4

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v2

    invoke-virtual {v0, v3, v4, v5, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 143
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 144
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 145
    const/16 v4, 0x10

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 147
    new-instance v4, Landroid/widget/ImageView;

    iget-object v5, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v4, v5}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 148
    const-string v5, "\u8fd4\u56de"

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 149
    iget-object v5, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v5}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    iget-object v6, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    .line 150
    invoke-virtual {v6}, Lcom/termux/app/ux/UxShellActivity;->getPackageName()Ljava/lang/String;

    move-result-object v6

    .line 149
    const-string v7, "ux_ic_back_circle"

    const-string v8, "drawable"

    invoke-virtual {v5, v7, v8, v6}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    .line 151
    if-eqz v5, :cond_0

    .line 152
    iget-object v6, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v6}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6, v5}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    .line 153
    if-eqz v5, :cond_0

    .line 154
    invoke-virtual {v5}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    .line 155
    iget v6, p0, Lcom/termux/app/ux/UxSigninPanel;->accent:I

    invoke-virtual {v5, v6}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 156
    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 159
    :cond_0
    new-instance v5, Lcom/termux/app/ux/UxSigninPanel$2;

    invoke-direct {v5, p0}, Lcom/termux/app/ux/UxSigninPanel$2;-><init>(Lcom/termux/app/ux/UxSigninPanel;)V

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 167
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x41d00000    # 26.0f

    invoke-direct {p0, v6}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v7

    invoke-direct {p0, v6}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v6

    invoke-direct {v5, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 169
    new-instance v4, Landroid/widget/TextView;

    iget-object v5, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v4, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 170
    const-string v5, "\u81ea\u52a8\u7b7e\u5230"

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 171
    const/high16 v5, 0x41c00000    # 24.0f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 172
    const-string v5, "sans-serif"

    invoke-static {v5, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 173
    iget v1, p0, Lcom/termux/app/ux/UxSigninPanel;->textMain:I

    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 174
    const/high16 v1, 0x41000000    # 8.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v1

    invoke-virtual {v4, v1, v3, v3, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 175
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 176
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 178
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 179
    const-string v2, "\u811a\u672c\u6309\u70b9\u81ea\u52a8\u8dd1 \u00b7 \u7ed3\u679c\u7559\u5728\u672c\u673a"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 180
    const/high16 v2, 0x41480000    # 12.5f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 181
    iget v2, p0, Lcom/termux/app/ux/UxSigninPanel;->textDim:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 182
    const/high16 v2, 0x42080000    # 34.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v2

    const/high16 v4, 0x40400000    # 3.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v4

    invoke-virtual {v1, v2, v4, v3, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 183
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 184
    return-object v0
.end method

.method private buildLogCard()Landroid/view/View;
    .locals 7

    .line 280
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 281
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 282
    iget v1, p0, Lcom/termux/app/ux/UxSigninPanel;->cardBg:I

    const/high16 v2, 0x41800000    # 16.0f

    iget v3, p0, Lcom/termux/app/ux/UxSigninPanel;->stroke:I

    invoke-direct {p0, v1, v2, v3}, Lcom/termux/app/ux/UxSigninPanel;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 283
    const/high16 v1, 0x41600000    # 14.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v2

    const/high16 v3, 0x41400000    # 12.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v3

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v4

    const/high16 v5, 0x41200000    # 10.0f

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v5

    invoke-virtual {v0, v2, v3, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 285
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 286
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 287
    const/16 v4, 0x10

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 288
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 290
    new-instance v4, Landroid/widget/TextView;

    iget-object v5, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v4, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 291
    const-string v5, "\u4eca\u5929"

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 292
    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 293
    iget v1, p0, Lcom/termux/app/ux/UxSigninPanel;->textMain:I

    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 294
    const-string v1, "sans-serif-medium"

    invoke-static {v1, v3}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 295
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v1, v3, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 297
    iget v1, p0, Lcom/termux/app/ux/UxSigninPanel;->textDim:I

    const/16 v4, 0x1e

    invoke-direct {p0, v1, v4}, Lcom/termux/app/ux/UxSigninPanel;->withAlpha(II)I

    move-result v1

    iget v4, p0, Lcom/termux/app/ux/UxSigninPanel;->textDim:I

    const-string v5, "\u67e5\u770b\u5168\u90e8"

    invoke-direct {p0, v5, v1, v4}, Lcom/termux/app/ux/UxSigninPanel;->pill(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    .line 298
    const-string v4, "ux_signin_log"

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 299
    new-instance v4, Lcom/termux/app/ux/UxSigninPanel$6;

    invoke-direct {v4, p0}, Lcom/termux/app/ux/UxSigninPanel$6;-><init>(Lcom/termux/app/ux/UxSigninPanel;)V

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 305
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 307
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->logPreview:Landroid/widget/TextView;

    .line 308
    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->logPreview:Landroid/widget/TextView;

    const-string v2, "\u2014"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 309
    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->logPreview:Landroid/widget/TextView;

    const/high16 v2, 0x41280000    # 10.5f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 310
    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->logPreview:Landroid/widget/TextView;

    iget v2, p0, Lcom/termux/app/ux/UxSigninPanel;->textDim:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 311
    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->logPreview:Landroid/widget/TextView;

    sget-object v2, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 312
    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->logPreview:Landroid/widget/TextView;

    invoke-direct {p0, v6}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2, v6}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 313
    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->logPreview:Landroid/widget/TextView;

    const/high16 v2, 0x41000000    # 8.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v2

    invoke-virtual {v1, v3, v2, v3, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 314
    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->logPreview:Landroid/widget/TextView;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 315
    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->logPreview:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setVerticalScrollBarEnabled(Z)V

    .line 316
    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->logPreview:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 317
    return-object v0
.end method

.method private buildNewTaskCard()Landroid/view/View;
    .locals 6

    .line 252
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 253
    iput-object v0, p0, Lcom/termux/app/ux/UxSigninPanel;->newTaskCard:Landroid/view/View;

    .line 254
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 255
    const/16 v2, 0x11

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 256
    iget v2, p0, Lcom/termux/app/ux/UxSigninPanel;->accent:I

    const/16 v3, 0x14

    invoke-direct {p0, v2, v3}, Lcom/termux/app/ux/UxSigninPanel;->withAlpha(II)I

    move-result v2

    iget v3, p0, Lcom/termux/app/ux/UxSigninPanel;->accent:I

    const/16 v4, 0x40

    invoke-direct {p0, v3, v4}, Lcom/termux/app/ux/UxSigninPanel;->withAlpha(II)I

    move-result v3

    const/high16 v4, 0x41600000    # 14.0f

    invoke-direct {p0, v2, v4, v3}, Lcom/termux/app/ux/UxSigninPanel;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 257
    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v2

    const/high16 v3, 0x41300000    # 11.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v5

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v4

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v3

    invoke-virtual {v0, v2, v5, v4, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 258
    const-string v2, "ux_signin_new"

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 259
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 260
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 261
    const/high16 v3, 0x41000000    # 8.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 262
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 263
    new-instance v2, Lcom/termux/app/ux/UxSigninPanel$5;

    invoke-direct {v2, p0}, Lcom/termux/app/ux/UxSigninPanel$5;-><init>(Lcom/termux/app/ux/UxSigninPanel;)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 270
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 271
    const-string v3, "\uff0b \u65b0\u5efa\u4efb\u52a1"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 272
    const/high16 v3, 0x41500000    # 13.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 273
    const-string v3, "sans-serif-medium"

    invoke-static {v3, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 274
    iget v1, p0, Lcom/termux/app/ux/UxSigninPanel;->accent:I

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 275
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 276
    return-object v0
.end method

.method private buildScheduleCard()Landroid/view/View;
    .locals 7

    .line 321
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 322
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 323
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 324
    iget v2, p0, Lcom/termux/app/ux/UxSigninPanel;->cardBg:I

    const/high16 v3, 0x41800000    # 16.0f

    iget v4, p0, Lcom/termux/app/ux/UxSigninPanel;->stroke:I

    invoke-direct {p0, v2, v3, v4}, Lcom/termux/app/ux/UxSigninPanel;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 325
    const/high16 v2, 0x41600000    # 14.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v3

    const/high16 v4, 0x41500000    # 13.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v5

    const/high16 v6, 0x41400000    # 12.0f

    invoke-direct {p0, v6}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v6

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v4

    invoke-virtual {v0, v3, v5, v6, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 326
    const-string v3, "ux_signin_sched"

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 327
    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 328
    new-instance v4, Lcom/termux/app/ux/UxSigninPanel$7;

    invoke-direct {v4, p0}, Lcom/termux/app/ux/UxSigninPanel$7;-><init>(Lcom/termux/app/ux/UxSigninPanel;)V

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 339
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v5, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v4, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 340
    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 341
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v3, v1, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 343
    new-instance v3, Landroid/widget/TextView;

    iget-object v5, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v3, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 344
    const-string v5, "\u5b9a\u65f6\u65f6\u95f4"

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 345
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 346
    iget v2, p0, Lcom/termux/app/ux/UxSigninPanel;->textMain:I

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 347
    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 349
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 350
    const-string v3, "\u6539\u5b8c\u7acb\u5373\u5199\u8fdb crontab\uff0c\u4e0d\u7528\u5f00\u7ec8\u7aef"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 351
    const/high16 v3, 0x41380000    # 11.5f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 352
    iget v3, p0, Lcom/termux/app/ux/UxSigninPanel;->textDim:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 353
    const/high16 v3, 0x40000000    # 2.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v3

    invoke-virtual {v2, v1, v3, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 354
    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 356
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/termux/app/ux/UxSigninPanel;->schedValue:Landroid/widget/TextView;

    .line 357
    iget-object v2, p0, Lcom/termux/app/ux/UxSigninPanel;->schedValue:Landroid/widget/TextView;

    const-string v3, "\u2014"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 358
    iget-object v2, p0, Lcom/termux/app/ux/UxSigninPanel;->schedValue:Landroid/widget/TextView;

    const/high16 v3, 0x41480000    # 12.5f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 359
    iget-object v2, p0, Lcom/termux/app/ux/UxSigninPanel;->schedValue:Landroid/widget/TextView;

    const-string v3, "sans-serif-medium"

    invoke-static {v3, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 360
    iget-object v2, p0, Lcom/termux/app/ux/UxSigninPanel;->schedValue:Landroid/widget/TextView;

    iget v3, p0, Lcom/termux/app/ux/UxSigninPanel;->accent:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 361
    iget-object v2, p0, Lcom/termux/app/ux/UxSigninPanel;->schedValue:Landroid/widget/TextView;

    const/high16 v3, 0x41000000    # 8.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v3

    invoke-virtual {v2, v3, v1, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 362
    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->schedValue:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 363
    return-object v0
.end method

.method private buildStatusCard()Landroid/view/View;
    .locals 10

    .line 188
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 189
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 190
    iget v1, p0, Lcom/termux/app/ux/UxSigninPanel;->cardBg:I

    const/high16 v2, 0x41800000    # 16.0f

    iget v3, p0, Lcom/termux/app/ux/UxSigninPanel;->stroke:I

    invoke-direct {p0, v1, v2, v3}, Lcom/termux/app/ux/UxSigninPanel;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 191
    const/high16 v1, 0x41600000    # 14.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v2

    const/high16 v3, 0x41400000    # 12.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v5

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v3

    invoke-virtual {v0, v2, v4, v5, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 193
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 194
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 195
    const/16 v4, 0x10

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 196
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 198
    new-instance v4, Landroid/widget/TextView;

    iget-object v5, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v4, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lcom/termux/app/ux/UxSigninPanel;->statusDot:Landroid/widget/TextView;

    .line 199
    iget-object v4, p0, Lcom/termux/app/ux/UxSigninPanel;->statusDot:Landroid/widget/TextView;

    const-string v5, "\u25cf"

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 200
    iget-object v4, p0, Lcom/termux/app/ux/UxSigninPanel;->statusDot:Landroid/widget/TextView;

    const/high16 v5, 0x41500000    # 13.0f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 201
    iget-object v4, p0, Lcom/termux/app/ux/UxSigninPanel;->statusDot:Landroid/widget/TextView;

    const v5, -0x655b4e

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 202
    iget-object v4, p0, Lcom/termux/app/ux/UxSigninPanel;->statusDot:Landroid/widget/TextView;

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 204
    new-instance v4, Landroid/widget/TextView;

    iget-object v5, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v4, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lcom/termux/app/ux/UxSigninPanel;->statusText:Landroid/widget/TextView;

    .line 205
    iget-object v4, p0, Lcom/termux/app/ux/UxSigninPanel;->statusText:Landroid/widget/TextView;

    const-string v5, "\u6b63\u5728\u8bfb\u53d6\u2026"

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 206
    iget-object v4, p0, Lcom/termux/app/ux/UxSigninPanel;->statusText:Landroid/widget/TextView;

    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 207
    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->statusText:Landroid/widget/TextView;

    iget v4, p0, Lcom/termux/app/ux/UxSigninPanel;->textMain:I

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 208
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, -0x2

    invoke-direct {v1, v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 209
    const/high16 v4, 0x41000000    # 8.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v6

    iput v6, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 210
    iget-object v6, p0, Lcom/termux/app/ux/UxSigninPanel;->statusText:Landroid/widget/TextView;

    invoke-virtual {v2, v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 212
    iget v1, p0, Lcom/termux/app/ux/UxSigninPanel;->accent:I

    const/4 v6, -0x1

    const-string v7, "\u7acb\u5373\u8fd0\u884c"

    invoke-direct {p0, v7, v1, v6}, Lcom/termux/app/ux/UxSigninPanel;->pill(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->runAllBtn:Landroid/widget/TextView;

    .line 213
    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->runAllBtn:Landroid/widget/TextView;

    const-string v6, "ux_signin_run_all"

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 214
    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->runAllBtn:Landroid/widget/TextView;

    new-instance v6, Lcom/termux/app/ux/UxSigninPanel$3;

    invoke-direct {v6, p0}, Lcom/termux/app/ux/UxSigninPanel$3;-><init>(Lcom/termux/app/ux/UxSigninPanel;)V

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 220
    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->runAllBtn:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 222
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->statusSub:Landroid/widget/TextView;

    .line 223
    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->statusSub:Landroid/widget/TextView;

    const-string v2, "\u2014"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 224
    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->statusSub:Landroid/widget/TextView;

    const/high16 v6, 0x41380000    # 11.5f

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 225
    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->statusSub:Landroid/widget/TextView;

    iget v7, p0, Lcom/termux/app/ux/UxSigninPanel;->textDim:I

    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 226
    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->statusSub:Landroid/widget/TextView;

    const/high16 v7, 0x41900000    # 18.0f

    invoke-direct {p0, v7}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v8

    const/high16 v9, 0x40c00000    # 6.0f

    invoke-direct {p0, v9}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v9

    invoke-virtual {v1, v8, v9, v3, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 227
    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->statusSub:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 229
    new-instance v1, Landroid/widget/TextView;

    iget-object v8, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->todayText:Landroid/widget/TextView;

    .line 230
    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->todayText:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 231
    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->todayText:Landroid/widget/TextView;

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 232
    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->todayText:Landroid/widget/TextView;

    iget v2, p0, Lcom/termux/app/ux/UxSigninPanel;->textDim:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 233
    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->todayText:Landroid/widget/TextView;

    invoke-direct {p0, v7}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v2

    const/high16 v6, 0x40400000    # 3.0f

    invoke-direct {p0, v6}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v6

    invoke-virtual {v1, v2, v6, v3, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 234
    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->todayText:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 236
    const/16 v1, 0x1e

    const v2, -0x1fcecf

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/UxSigninPanel;->withAlpha(II)I

    move-result v1

    const-string v3, "\u91cd\u542f\u8c03\u5ea6"

    invoke-direct {p0, v3, v1, v2}, Lcom/termux/app/ux/UxSigninPanel;->pill(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->fixBtn:Landroid/widget/TextView;

    .line 237
    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->fixBtn:Landroid/widget/TextView;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 238
    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->fixBtn:Landroid/widget/TextView;

    new-instance v2, Lcom/termux/app/ux/UxSigninPanel$4;

    invoke-direct {v2, p0}, Lcom/termux/app/ux/UxSigninPanel$4;-><init>(Lcom/termux/app/ux/UxSigninPanel;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 244
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 245
    invoke-direct {p0, v7}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 246
    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 247
    iget-object v2, p0, Lcom/termux/app/ux/UxSigninPanel;->fixBtn:Landroid/widget/TextView;

    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 248
    return-object v0
.end method

.method private confirmDelete(Lcom/termux/app/ux/UxSigninStore$Task;)V
    .locals 3

    .line 810
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5220\u9664 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Lcom/termux/app/ux/UxSigninStore$Task;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\uff1f"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 811
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u811a\u672c\u6587\u4ef6\u4f1a\u88ab\u5220\u6389\uff0c\u8d26\u53f7\u6587\u4ef6 accounts/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Lcom/termux/app/ux/UxSigninStore$Task;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".json \u4fdd\u7559\u3002\u5220\u4e86\u4e0d\u53ef\u6062\u590d\u3002"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 812
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 814
    const-string v1, "\u53d6\u6d88"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/termux/app/ux/UxSigninPanel$16;

    invoke-direct {v1, p0, p1}, Lcom/termux/app/ux/UxSigninPanel$16;-><init>(Lcom/termux/app/ux/UxSigninPanel;Lcom/termux/app/ux/UxSigninStore$Task;)V

    .line 815
    const-string p1, "\u5220\u9664"

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 823
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 824
    return-void
.end method

.method private confirmInstall()V
    .locals 3

    .line 624
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 625
    const-string v1, "\u5b89\u88c5\u7b7e\u5230\u6846\u67b6"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 626
    const-string v1, "\u628a App \u5185\u7f6e\u7684 run.py / lib.py / \u6a21\u677f\u5199\u5230 ~/.signin\uff0c\u518d\u5199 crontab \u5e76\u542f\u52a8 crond\u3002\u5df2\u6709\u7684\u4efb\u52a1\u811a\u672c\u4e0d\u4f1a\u88ab\u8986\u76d6\u3002"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 628
    const-string v1, "\u53d6\u6d88"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/termux/app/ux/UxSigninPanel$12;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxSigninPanel$12;-><init>(Lcom/termux/app/ux/UxSigninPanel;)V

    .line 629
    const-string v2, "\u5b89\u88c5"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 635
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 636
    return-void
.end method

.method private doInstall()V
    .locals 3

    .line 639
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 640
    const-string v1, "\u5b89\u88c5\u4e2d\u2026"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 641
    const-string v1, "\u6b63\u5728\u89e3\u538b\u6846\u67b6\u6587\u4ef6\uff0c\u8bf7\u7a0d\u7b49"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 642
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 643
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 644
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 645
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/termux/app/ux/UxSigninPanel$13;

    invoke-direct {v2, p0, v0}, Lcom/termux/app/ux/UxSigninPanel$13;-><init>(Lcom/termux/app/ux/UxSigninPanel;Landroid/app/AlertDialog;)V

    const-string v0, "ux-signin-install"

    invoke-direct {v1, v2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 666
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 667
    return-void
.end method

.method private dp(F)I
    .locals 1

    .line 1145
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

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

.method private fixSchedule()V
    .locals 3

    .line 596
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel;->snap:Lcom/termux/app/ux/UxSigninStore$Snap;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel;->snap:Lcom/termux/app/ux/UxSigninStore$Snap;

    iget-boolean v0, v0, Lcom/termux/app/ux/UxSigninStore$Snap;->installed:Z

    if-nez v0, :cond_0

    .line 597
    invoke-direct {p0}, Lcom/termux/app/ux/UxSigninPanel;->confirmInstall()V

    .line 598
    return-void

    .line 600
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel;->snap:Lcom/termux/app/ux/UxSigninStore$Snap;

    if-nez v0, :cond_1

    const-string v0, "10 8 * * *"

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel;->snap:Lcom/termux/app/ux/UxSigninStore$Snap;

    iget-object v0, v0, Lcom/termux/app/ux/UxSigninStore$Snap;->schedule:Ljava/lang/String;

    .line 601
    :goto_0
    const-string v1, "\u6b63\u5728\u91cd\u542f\u8c03\u5ea6\u2026"

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxSigninPanel;->toast(Ljava/lang/String;)V

    .line 602
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/termux/app/ux/UxSigninPanel$11;

    invoke-direct {v2, p0, v0}, Lcom/termux/app/ux/UxSigninPanel$11;-><init>(Lcom/termux/app/ux/UxSigninPanel;Ljava/lang/String;)V

    const-string v0, "ux-signin-fix"

    invoke-direct {v1, v2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 620
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 621
    return-void
.end method

.method private lastLine(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 1064
    if-nez p1, :cond_0

    .line 1065
    const-string p1, ""

    return-object p1

    .line 1067
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 1068
    array-length v1, v0

    add-int/lit8 v1, v1, -0x1

    :goto_0
    if-ltz v1, :cond_2

    .line 1069
    aget-object v2, v0, v1

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    .line 1070
    aget-object p1, v0, v1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1068
    :cond_1
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    .line 1073
    :cond_2
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private pill(Ljava/lang/String;II)Landroid/widget/TextView;
    .locals 2

    .line 1119
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1120
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1121
    const/high16 p1, 0x41480000    # 12.5f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1122
    const-string p1, "sans-serif-medium"

    const/4 v1, 0x0

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1123
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1124
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 1125
    const/high16 p1, 0x41600000    # 14.0f

    invoke-direct {p0, p2, p1, v1}, Lcom/termux/app/ux/UxSigninPanel;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1126
    const/high16 p1, 0x41200000    # 10.0f

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result p2

    const/high16 p3, 0x40e00000    # 7.0f

    invoke-direct {p0, p3}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v1

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result p1

    invoke-direct {p0, p3}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result p3

    invoke-virtual {v0, p2, v1, p1, p3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1127
    return-object v0
.end method

.method private previewLines(Ljava/lang/String;I)Ljava/lang/String;
    .locals 2

    .line 566
    if-eqz p1, :cond_3

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 569
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    const-string v0, "\n"

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 570
    array-length v0, p1

    sub-int/2addr v0, p2

    const/4 p2, 0x0

    invoke-static {p2, v0}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 571
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 572
    nop

    :goto_0
    array-length v1, p1

    if-ge p2, v1, :cond_2

    .line 573
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_1

    .line 574
    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 576
    :cond_1
    aget-object v1, p1, p2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 572
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 578
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 567
    :cond_3
    :goto_1
    const-string p1, "\u4eca\u5929\u8fd8\u6ca1\u6709\u8bb0\u5f55\u3002\u70b9\u300c\u7acb\u5373\u8fd0\u884c\u300d\u8dd1\u4e00\u6b21\u3002"

    return-object p1
.end method

.method private rebuildTasks(Lcom/termux/app/ux/UxSigninStore$Snap;)V
    .locals 9

    .line 456
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 457
    iget-object v1, p1, Lcom/termux/app/ux/UxSigninStore$Snap;->tasks:[Lcom/termux/app/ux/UxSigninStore$Task;

    array-length v2, v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    const/4 v5, 0x1

    if-ge v4, v2, :cond_2

    aget-object v6, v1, v4

    .line 458
    iget-object v7, v6, Lcom/termux/app/ux/UxSigninStore$Task;->name:Ljava/lang/String;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-boolean v8, v6, Lcom/termux/app/ux/UxSigninStore$Task;->disabled:Z

    if-eqz v8, :cond_0

    const/16 v8, 0x64

    goto :goto_1

    :cond_0
    const/16 v8, 0x65

    :goto_1
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-boolean v8, v6, Lcom/termux/app/ux/UxSigninStore$Task;->ok:Z

    if-eqz v8, :cond_1

    const/16 v8, 0x31

    goto :goto_2

    :cond_1
    const/16 v8, 0x30

    :goto_2
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v8, v6, Lcom/termux/app/ux/UxSigninStore$Task;->at:Ljava/lang/String;

    .line 459
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v6, v6, Lcom/termux/app/ux/UxSigninStore$Task;->msg:Ljava/lang/String;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 457
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 461
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/termux/app/ux/UxSigninPanel;->taskSig:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 462
    return-void

    .line 464
    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/app/ux/UxSigninPanel;->taskSig:Ljava/lang/String;

    .line 465
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel;->taskBox:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 466
    iget-object v0, p1, Lcom/termux/app/ux/UxSigninStore$Snap;->tasks:[Lcom/termux/app/ux/UxSigninStore$Task;

    array-length v0, v0

    if-nez v0, :cond_4

    .line 467
    new-instance p1, Landroid/widget/TextView;

    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {p1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/termux/app/ux/UxSigninPanel;->emptyHint:Landroid/widget/TextView;

    .line 468
    iget-object p1, p0, Lcom/termux/app/ux/UxSigninPanel;->emptyHint:Landroid/widget/TextView;

    const-string v0, "\u8fd8\u6ca1\u6709\u4efb\u52a1\u3002\u70b9\u300c\u65b0\u5efa\u4efb\u52a1\u300d\u4ece\u6a21\u677f\u5f00\u59cb\u3002"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 469
    iget-object p1, p0, Lcom/termux/app/ux/UxSigninPanel;->emptyHint:Landroid/widget/TextView;

    const/high16 v0, 0x41400000    # 12.0f

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 470
    iget-object p1, p0, Lcom/termux/app/ux/UxSigninPanel;->emptyHint:Landroid/widget/TextView;

    iget v0, p0, Lcom/termux/app/ux/UxSigninPanel;->textDim:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 471
    iget-object p1, p0, Lcom/termux/app/ux/UxSigninPanel;->emptyHint:Landroid/widget/TextView;

    const/high16 v0, 0x40800000    # 4.0f

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v1

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v2

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v0

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v3

    invoke-virtual {p1, v1, v2, v0, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 472
    iget-object p1, p0, Lcom/termux/app/ux/UxSigninPanel;->taskBox:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel;->emptyHint:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 473
    return-void

    .line 475
    :cond_4
    const/4 v0, 0x0

    :goto_3
    iget-object v1, p1, Lcom/termux/app/ux/UxSigninStore$Snap;->tasks:[Lcom/termux/app/ux/UxSigninStore$Task;

    array-length v1, v1

    if-ge v0, v1, :cond_6

    .line 476
    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->taskBox:Landroid/widget/LinearLayout;

    iget-object v2, p1, Lcom/termux/app/ux/UxSigninStore$Snap;->tasks:[Lcom/termux/app/ux/UxSigninStore$Task;

    aget-object v2, v2, v0

    iget-object v4, p1, Lcom/termux/app/ux/UxSigninStore$Snap;->tasks:[Lcom/termux/app/ux/UxSigninStore$Task;

    array-length v4, v4

    sub-int/2addr v4, v5

    if-ne v0, v4, :cond_5

    const/4 v4, 0x1

    goto :goto_4

    :cond_5
    const/4 v4, 0x0

    :goto_4
    invoke-direct {p0, v2, v4}, Lcom/termux/app/ux/UxSigninPanel;->taskCard(Lcom/termux/app/ux/UxSigninStore$Task;Z)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 475
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 478
    :cond_6
    return-void
.end method

.method private refreshAsync()V
    .locals 3

    .line 369
    iget-boolean v0, p0, Lcom/termux/app/ux/UxSigninPanel;->probing:Z

    if-eqz v0, :cond_0

    .line 370
    return-void

    .line 372
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/UxSigninPanel;->probing:Z

    .line 373
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/termux/app/ux/UxSigninPanel$8;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxSigninPanel$8;-><init>(Lcom/termux/app/ux/UxSigninPanel;)V

    const-string v2, "ux-signin-probe"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 391
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 392
    return-void
.end method

.method private resolveTheme()V
    .locals 3

    .line 1077
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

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

    .line 1079
    :goto_0
    if-eqz v0, :cond_1

    const v1, -0xf1efed

    goto :goto_1

    :cond_1
    const v1, -0xa0908

    :goto_1
    const-string v2, "uxBg"

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/UxSigninPanel;->themeColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/termux/app/ux/UxSigninPanel;->pageBg:I

    .line 1080
    if-eqz v0, :cond_2

    const v1, -0xe8e5e1

    goto :goto_2

    :cond_2
    const/4 v1, -0x1

    :goto_2
    const-string v2, "uxSurface"

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/UxSigninPanel;->themeColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/termux/app/ux/UxSigninPanel;->cardBg:I

    .line 1081
    if-eqz v0, :cond_3

    const v1, -0xd9d4cd

    goto :goto_3

    :cond_3
    const v1, -0x191714

    :goto_3
    const-string v2, "uxDivider"

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/UxSigninPanel;->themeColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/termux/app/ux/UxSigninPanel;->stroke:I

    .line 1082
    if-eqz v0, :cond_4

    const v1, -0xd0b09

    goto :goto_4

    :cond_4
    const v1, -0xeeebe8

    :goto_4
    const-string v2, "uxText"

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/UxSigninPanel;->themeColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/termux/app/ux/UxSigninPanel;->textMain:I

    .line 1083
    if-eqz v0, :cond_5

    const v0, -0x675d4d

    goto :goto_5

    :cond_5
    const v0, -0x948d80

    :goto_5
    const-string v1, "uxTextSecondary"

    invoke-direct {p0, v1, v0}, Lcom/termux/app/ux/UxSigninPanel;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxSigninPanel;->textDim:I

    .line 1084
    const-string v0, "colorPrimary"

    const v1, -0xc47d0a

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxSigninPanel;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxSigninPanel;->accent:I

    .line 1085
    return-void
.end method

.method private round(IFI)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 1131
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1132
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1133
    invoke-direct {p0, p2}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1134
    if-eqz p3, :cond_0

    .line 1135
    const/high16 p1, 0x3f800000    # 1.0f

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result p1

    const/4 p2, 0x1

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-virtual {v0, p1, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1137
    :cond_0
    return-object v0
.end method

.method private runAll()V
    .locals 2

    .line 584
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel;->snap:Lcom/termux/app/ux/UxSigninStore$Snap;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel;->snap:Lcom/termux/app/ux/UxSigninStore$Snap;

    iget-boolean v0, v0, Lcom/termux/app/ux/UxSigninStore$Snap;->installed:Z

    if-nez v0, :cond_0

    goto :goto_0

    .line 588
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel;->snap:Lcom/termux/app/ux/UxSigninStore$Snap;

    iget-object v0, v0, Lcom/termux/app/ux/UxSigninStore$Snap;->tasks:[Lcom/termux/app/ux/UxSigninStore$Task;

    array-length v0, v0

    if-nez v0, :cond_1

    .line 589
    const-string v0, "\u8fd8\u6ca1\u6709\u4efb\u52a1\uff0c\u5148\u65b0\u5efa\u4e00\u4e2a"

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxSigninPanel;->toast(Ljava/lang/String;)V

    .line 590
    return-void

    .line 592
    :cond_1
    const/4 v0, 0x0

    const-string v1, "\u5168\u90e8\u4efb\u52a1"

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxSigninPanel;->startRun([Ljava/lang/String;Ljava/lang/String;)V

    .line 593
    return-void

    .line 585
    :cond_2
    :goto_0
    const-string v0, "\u5148\u8ba9\u7b7e\u5230\u6846\u67b6\u8dd1\u8d77\u6765"

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxSigninPanel;->toast(Ljava/lang/String;)V

    .line 586
    return-void
.end method

.method private saveSchedule(Ljava/lang/String;)V
    .locals 2

    .line 1031
    const-string v0, "\u6b63\u5728\u5199\u5165 crontab\u2026"

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxSigninPanel;->toast(Ljava/lang/String;)V

    .line 1032
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/termux/app/ux/UxSigninPanel$22;

    invoke-direct {v1, p0, p1}, Lcom/termux/app/ux/UxSigninPanel$22;-><init>(Lcom/termux/app/ux/UxSigninPanel;Ljava/lang/String;)V

    const-string p1, "ux-signin-sched"

    invoke-direct {v0, v1, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1051
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 1052
    return-void
.end method

.method private sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 4

    .line 1109
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1110
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1111
    const/high16 p1, 0x41400000    # 12.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1112
    iget p1, p0, Lcom/termux/app/ux/UxSigninPanel;->textDim:I

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1113
    const-string p1, "sans-serif-medium"

    const/4 v1, 0x0

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1114
    const/high16 p1, 0x40800000    # 4.0f

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v1

    const/high16 v2, 0x41800000    # 16.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v2

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result p1

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v3

    invoke-virtual {v0, v1, v2, p1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1115
    return-object v0
.end method

.method private setTasksEmpty(Ljava/lang/String;)V
    .locals 4

    .line 444
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "!"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/app/ux/UxSigninPanel;->taskSig:Ljava/lang/String;

    .line 445
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel;->taskBox:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 446
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxSigninPanel;->emptyHint:Landroid/widget/TextView;

    .line 447
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel;->emptyHint:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 448
    iget-object p1, p0, Lcom/termux/app/ux/UxSigninPanel;->emptyHint:Landroid/widget/TextView;

    const/high16 v0, 0x41400000    # 12.0f

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 449
    iget-object p1, p0, Lcom/termux/app/ux/UxSigninPanel;->emptyHint:Landroid/widget/TextView;

    iget v0, p0, Lcom/termux/app/ux/UxSigninPanel;->textDim:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 450
    iget-object p1, p0, Lcom/termux/app/ux/UxSigninPanel;->emptyHint:Landroid/widget/TextView;

    const/high16 v0, 0x40800000    # 4.0f

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v1

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v2

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v0

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v3

    invoke-virtual {p1, v1, v2, v0, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 451
    iget-object p1, p0, Lcom/termux/app/ux/UxSigninPanel;->taskBox:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel;->emptyHint:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 452
    return-void
.end method

.method private static shortTime(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 556
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x10

    if-ge v0, v1, :cond_0

    goto :goto_0

    .line 559
    :cond_0
    invoke-static {}, Lcom/termux/app/ux/UxSigninStore;->today()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/16 v2, 0xb

    if-eqz v0, :cond_1

    .line 560
    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 562
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x5

    const/16 v4, 0xa

    invoke-virtual {p0, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 557
    :cond_2
    :goto_0
    if-nez p0, :cond_3

    const-string p0, ""

    :cond_3
    return-object p0
.end method

.method private showEditor(Lcom/termux/app/ux/UxSigninStore$Task;)V
    .locals 6

    .line 887
    invoke-virtual {p1}, Lcom/termux/app/ux/UxSigninStore$Task;->file()Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lcom/termux/app/ux/UxSigninStore;->read(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    .line 888
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 889
    const-string p1, "\u8bfb\u4e0d\u5230\u811a\u672c\u6587\u4ef6"

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSigninPanel;->toast(Ljava/lang/String;)V

    .line 890
    return-void

    .line 892
    :cond_0
    new-instance v1, Landroid/widget/EditText;

    iget-object v2, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v2}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 893
    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 894
    const/high16 v0, 0x41380000    # 11.5f

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setTextSize(F)V

    .line 895
    sget-object v0, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    .line 896
    const v0, 0x800033

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setGravity(I)V

    .line 897
    const v0, 0x20001

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setInputType(I)V

    .line 899
    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setHorizontallyScrolling(Z)V

    .line 900
    iget v0, p0, Lcom/termux/app/ux/UxSigninPanel;->textDim:I

    const/16 v2, 0x12

    invoke-direct {p0, v0, v2}, Lcom/termux/app/ux/UxSigninPanel;->withAlpha(II)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setBackgroundColor(I)V

    .line 901
    const/high16 v0, 0x41200000    # 10.0f

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v2

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v3

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v4

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v0

    invoke-virtual {v1, v2, v3, v4, v0}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 903
    new-instance v0, Landroid/widget/ScrollView;

    iget-object v2, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v2}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 904
    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    const/4 v3, -0x2

    const/4 v4, -0x1

    invoke-direct {v2, v4, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 905
    iget v2, p0, Lcom/termux/app/ux/UxSigninPanel;->textDim:I

    const/4 v3, 0x6

    invoke-direct {p0, v2, v3}, Lcom/termux/app/ux/UxSigninPanel;->withAlpha(II)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 908
    new-instance v2, Landroid/app/AlertDialog$Builder;

    iget-object v3, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p1, Lcom/termux/app/ux/UxSigninStore$Task;->name:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, ".py"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 909
    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    .line 910
    invoke-virtual {v2, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 911
    const-string v2, "\u53d6\u6d88"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v2, Lcom/termux/app/ux/UxSigninPanel$18;

    invoke-direct {v2, p0, p1, v1}, Lcom/termux/app/ux/UxSigninPanel$18;-><init>(Lcom/termux/app/ux/UxSigninPanel;Lcom/termux/app/ux/UxSigninStore$Task;Landroid/widget/EditText;)V

    .line 912
    const-string p1, "\u4fdd\u5b58"

    invoke-virtual {v0, p1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 923
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 924
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    .line 925
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 926
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v4, v4}, Landroid/view/Window;->setLayout(II)V

    .line 928
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x10

    invoke-virtual {p1, v0}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 931
    :cond_1
    return-void
.end method

.method private showLog()V
    .locals 6

    .line 934
    new-instance v0, Landroid/widget/ScrollView;

    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 935
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 936
    const/high16 v2, 0x41280000    # 10.5f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 937
    sget-object v2, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 938
    iget v2, p0, Lcom/termux/app/ux/UxSigninPanel;->textMain:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 939
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 940
    const/high16 v2, 0x41800000    # 16.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v3

    const/high16 v4, 0x41000000    # 8.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v2

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v4

    invoke-virtual {v1, v3, v5, v2, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 941
    invoke-static {}, Lcom/termux/app/ux/UxSigninStore;->readTodayLog()Ljava/lang/String;

    move-result-object v2

    .line 942
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v2, "\u4eca\u5929\u8fd8\u6ca1\u6709\u8bb0\u5f55\u3002"

    :cond_0
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 943
    iget v2, p0, Lcom/termux/app/ux/UxSigninPanel;->pageBg:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 944
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 945
    iget v1, p0, Lcom/termux/app/ux/UxSigninPanel;->pageBg:I

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 947
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u65e5\u5fd7 \u00b7 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 948
    invoke-static {}, Lcom/termux/app/ux/UxSigninStore;->today()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 949
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 950
    const-string v2, "\u5173\u95ed"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 951
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v1

    .line 952
    invoke-virtual {v1}, Landroid/app/AlertDialog;->show()V

    .line 954
    invoke-virtual {v1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 955
    invoke-virtual {v1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    const/4 v2, -0x1

    invoke-virtual {v1, v2, v2}, Landroid/view/Window;->setLayout(II)V

    .line 958
    :cond_1
    new-instance v1, Lcom/termux/app/ux/UxSigninPanel$19;

    invoke-direct {v1, p0, v0}, Lcom/termux/app/ux/UxSigninPanel$19;-><init>(Lcom/termux/app/ux/UxSigninPanel;Landroid/widget/ScrollView;)V

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    .line 964
    return-void
.end method

.method private showResult(Lcom/termux/app/ux/UxSigninStore$Task;)V
    .locals 3

    .line 794
    iget-boolean v0, p1, Lcom/termux/app/ux/UxSigninStore$Task;->hasState:Z

    if-nez v0, :cond_0

    .line 795
    const-string v0, "\u8fd8\u6ca1\u6709\u6267\u884c\u8bb0\u5f55\u3002"

    goto :goto_1

    .line 797
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-boolean v1, p1, Lcom/termux/app/ux/UxSigninStore$Task;->ok:Z

    if-eqz v1, :cond_1

    const-string v1, "\u6210\u529f"

    goto :goto_0

    :cond_1
    const-string v1, "\u5931\u8d25"

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n\u65f6\u95f4\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p1, Lcom/termux/app/ux/UxSigninStore$Task;->at:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n\u8017\u65f6\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p1, Lcom/termux/app/ux/UxSigninStore$Task;->ms:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "ms\n\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p1, Lcom/termux/app/ux/UxSigninStore$Task;->msg:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 802
    :goto_1
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object p1, p1, Lcom/termux/app/ux/UxSigninStore$Task;->name:Ljava/lang/String;

    .line 803
    invoke-virtual {v1, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 804
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 805
    const-string v0, "\u77e5\u9053\u4e86"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 806
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 807
    return-void
.end method

.method private showScheduleDialog()V
    .locals 11

    .line 967
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel;->snap:Lcom/termux/app/ux/UxSigninStore$Snap;

    const-string v1, "10 8 * * *"

    if-nez v0, :cond_0

    move-object v0, v1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel;->snap:Lcom/termux/app/ux/UxSigninStore$Snap;

    iget-object v0, v0, Lcom/termux/app/ux/UxSigninStore$Snap;->schedule:Ljava/lang/String;

    .line 969
    :goto_0
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 970
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 971
    const/high16 v4, 0x41800000    # 16.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v5

    const/high16 v6, 0x40800000    # 4.0f

    invoke-direct {p0, v6}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v6

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v4

    const/4 v7, 0x0

    invoke-virtual {v2, v5, v6, v4, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 973
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v5, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v4, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 974
    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 975
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 977
    new-instance v5, Landroid/widget/EditText;

    iget-object v6, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v5, v6}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 978
    invoke-virtual {v5, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 979
    invoke-virtual {v5, v3}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 980
    const/high16 v0, 0x41600000    # 14.0f

    invoke-virtual {v5, v0}, Landroid/widget/EditText;->setTextSize(F)V

    .line 981
    sget-object v0, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v5, v0}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    .line 982
    const-string v0, "ux_signin_sched_input"

    invoke-virtual {v5, v0}, Landroid/widget/EditText;->setTag(Ljava/lang/Object;)V

    .line 984
    const-string v0, "0 12 * * *"

    const-string v3, "0 20 * * *"

    const-string v6, "30 7 * * *"

    filled-new-array {v6, v1, v0, v3}, [Ljava/lang/String;

    move-result-object v0

    .line 985
    const-string v1, "12:00"

    const-string v3, "20:00"

    const-string v6, "07:30"

    const-string v8, "08:10"

    filled-new-array {v6, v8, v1, v3}, [Ljava/lang/String;

    move-result-object v1

    .line 986
    const/4 v3, 0x0

    :goto_1
    const/4 v6, 0x4

    if-ge v3, v6, :cond_2

    .line 987
    aget-object v6, v0, v3

    .line 988
    aget-object v8, v1, v3

    iget v9, p0, Lcom/termux/app/ux/UxSigninPanel;->accent:I

    const/16 v10, 0x1a

    invoke-direct {p0, v9, v10}, Lcom/termux/app/ux/UxSigninPanel;->withAlpha(II)I

    move-result v9

    iget v10, p0, Lcom/termux/app/ux/UxSigninPanel;->accent:I

    invoke-direct {p0, v8, v9, v10}, Lcom/termux/app/ux/UxSigninPanel;->pill(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v8

    .line 989
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x2

    invoke-direct {v9, v10, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 990
    if-lez v3, :cond_1

    .line 991
    const/high16 v10, 0x40c00000    # 6.0f

    invoke-direct {p0, v10}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v10

    iput v10, v9, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 993
    :cond_1
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 994
    new-instance v9, Lcom/termux/app/ux/UxSigninPanel$20;

    invoke-direct {v9, p0, v5, v6}, Lcom/termux/app/ux/UxSigninPanel$20;-><init>(Lcom/termux/app/ux/UxSigninPanel;Landroid/widget/EditText;Ljava/lang/String;)V

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1000
    invoke-virtual {v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 986
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 1003
    :cond_2
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1004
    const-string v1, "crontab \u4e94\u6bb5\uff1a\u5206 \u65f6 \u65e5 \u6708 \u5468\u3002\n\u6bcf\u5929 8:10 \u2192 10 8 * * *\uff1b\u6bcf 2 \u5c0f\u65f6 \u2192 0 */2 * * *"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1006
    const/high16 v1, 0x41380000    # 11.5f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1007
    iget v1, p0, Lcom/termux/app/ux/UxSigninPanel;->textDim:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1008
    const/high16 v1, 0x41200000    # 10.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v1

    const/high16 v3, 0x40000000    # 2.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v3

    invoke-virtual {v0, v7, v1, v7, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1009
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1010
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1012
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1013
    const-string v1, "\u5b9a\u65f6\u65f6\u95f4"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1014
    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1015
    const-string v1, "\u53d6\u6d88"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/termux/app/ux/UxSigninPanel$21;

    invoke-direct {v1, p0, v5}, Lcom/termux/app/ux/UxSigninPanel$21;-><init>(Lcom/termux/app/ux/UxSigninPanel;Landroid/widget/EditText;)V

    .line 1016
    const-string v2, "\u4fdd\u5b58"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1027
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 1028
    return-void
.end method

.method private startRun([Ljava/lang/String;Ljava/lang/String;)V
    .locals 12

    .line 671
    iget v0, p0, Lcom/termux/app/ux/UxSigninPanel;->runToken:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/termux/app/ux/UxSigninPanel;->runToken:I

    .line 672
    iget v5, p0, Lcom/termux/app/ux/UxSigninPanel;->runToken:I

    .line 673
    const/4 v0, 0x0

    if-eqz p1, :cond_0

    array-length v2, p1

    if-ne v2, v1, :cond_0

    const/4 v10, 0x1

    goto :goto_0

    :cond_0
    const/4 v10, 0x0

    .line 675
    :goto_0
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 676
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 677
    const/high16 v1, 0x41800000    # 16.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v3

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v1

    invoke-virtual {v2, v3, v4, v1, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 679
    new-instance v9, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v9, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 680
    const-string v1, "\u8fd0\u884c\u4e2d\u2026"

    invoke-virtual {v9, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 681
    const/high16 v1, 0x41480000    # 12.5f

    invoke-virtual {v9, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 682
    iget v1, p0, Lcom/termux/app/ux/UxSigninPanel;->textDim:I

    invoke-virtual {v9, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 683
    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 685
    new-instance v8, Landroid/widget/ScrollView;

    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v8, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 687
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    .line 688
    const/high16 v1, 0x42380000    # 46.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v1

    const/4 v3, -0x1

    invoke-direct {v7, v3, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 689
    const/high16 v1, 0x41000000    # 8.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v1

    iput v1, v7, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 690
    invoke-virtual {v2, v8, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 692
    new-instance v6, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v6, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 693
    const/high16 v1, 0x41280000    # 10.5f

    invoke-virtual {v6, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 694
    sget-object v1, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v6, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 695
    iget v1, p0, Lcom/termux/app/ux/UxSigninPanel;->textMain:I

    invoke-virtual {v6, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 696
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v6, v4, v1}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 697
    const-string v1, "\uff08\u7b49\u5f85\u8f93\u51fa\u2026\uff09"

    invoke-virtual {v6, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 698
    invoke-virtual {v8, v6}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 700
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v4, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v4}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "\u8fd0\u884c \u00b7 "

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 701
    invoke-virtual {v1, p2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    .line 702
    invoke-virtual {p2, v2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    .line 703
    const-string v1, "\u540e\u53f0\u8fd0\u884c"

    const/4 v2, 0x0

    invoke-virtual {p2, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    .line 704
    invoke-virtual {p2}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v11

    .line 705
    invoke-virtual {v11}, Landroid/app/AlertDialog;->show()V

    .line 706
    invoke-virtual {v11, v3}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p2

    if-eqz p2, :cond_1

    .line 707
    invoke-virtual {v11, v3}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p2

    invoke-virtual {p2, v0}, Landroid/widget/Button;->setEnabled(Z)V

    .line 710
    :cond_1
    new-instance p2, Ljava/lang/Thread;

    new-instance v2, Lcom/termux/app/ux/UxSigninPanel$14;

    move-object v3, p0

    move-object v4, p1

    invoke-direct/range {v2 .. v11}, Lcom/termux/app/ux/UxSigninPanel$14;-><init>(Lcom/termux/app/ux/UxSigninPanel;[Ljava/lang/String;ILandroid/widget/TextView;Landroid/widget/LinearLayout$LayoutParams;Landroid/widget/ScrollView;Landroid/widget/TextView;ZLandroid/app/AlertDialog;)V

    const-string p1, "ux-signin-run"

    invoke-direct {p2, v2, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 764
    invoke-virtual {p2}, Ljava/lang/Thread;->start()V

    .line 765
    return-void
.end method

.method private taskCard(Lcom/termux/app/ux/UxSigninStore$Task;Z)Landroid/view/View;
    .locals 7

    .line 481
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 482
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 483
    iget v1, p0, Lcom/termux/app/ux/UxSigninPanel;->cardBg:I

    const/high16 v2, 0x41800000    # 16.0f

    iget v3, p0, Lcom/termux/app/ux/UxSigninPanel;->stroke:I

    invoke-direct {p0, v1, v2, v3}, Lcom/termux/app/ux/UxSigninPanel;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 484
    const/high16 v1, 0x41600000    # 14.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v1

    const/high16 v2, 0x41400000    # 12.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v3

    const/high16 v4, 0x41200000    # 10.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v4

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v2

    invoke-virtual {v0, v1, v3, v4, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 485
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ux_signin_task_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Lcom/termux/app/ux/UxSigninStore$Task;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 486
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 487
    const/4 v2, 0x0

    if-eqz p2, :cond_0

    const/4 p2, 0x0

    goto :goto_0

    :cond_0
    const/high16 p2, 0x41000000    # 8.0f

    invoke-direct {p0, p2}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result p2

    :goto_0
    iput p2, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 488
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 490
    new-instance p2, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {p2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 491
    invoke-virtual {p2, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 492
    const/16 v1, 0x10

    invoke-virtual {p2, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 493
    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 495
    new-instance v1, Landroid/widget/TextView;

    iget-object v4, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 496
    const-string v4, "\u25cf"

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 497
    const/high16 v4, 0x41300000    # 11.0f

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 499
    iget-boolean v4, p1, Lcom/termux/app/ux/UxSigninStore$Task;->disabled:Z

    const v5, -0x655b4e

    if-eqz v4, :cond_1

    goto :goto_1

    .line 500
    :cond_1
    iget-boolean v4, p1, Lcom/termux/app/ux/UxSigninStore$Task;->hasState:Z

    if-nez v4, :cond_2

    goto :goto_1

    :cond_2
    iget-boolean v4, p1, Lcom/termux/app/ux/UxSigninStore$Task;->ok:Z

    if-eqz v4, :cond_3

    const v5, -0xd057b1

    goto :goto_1

    :cond_3
    const v5, -0x1fcecf

    .line 499
    :goto_1
    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 501
    invoke-virtual {p2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 503
    new-instance v1, Landroid/widget/TextView;

    iget-object v4, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 504
    iget-object v4, p1, Lcom/termux/app/ux/UxSigninStore$Task;->name:Ljava/lang/String;

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 505
    const/high16 v4, 0x41680000    # 14.5f

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 506
    iget-boolean v4, p1, Lcom/termux/app/ux/UxSigninStore$Task;->disabled:Z

    if-eqz v4, :cond_4

    iget v4, p0, Lcom/termux/app/ux/UxSigninPanel;->textDim:I

    goto :goto_2

    :cond_4
    iget v4, p0, Lcom/termux/app/ux/UxSigninPanel;->textMain:I

    :goto_2
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 507
    const-string v4, "sans-serif-medium"

    invoke-static {v4, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 508
    const/high16 v4, 0x40c00000    # 6.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v5

    invoke-virtual {v1, v5, v2, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 509
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v5, v2, v3, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p2, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 511
    iget v1, p0, Lcom/termux/app/ux/UxSigninPanel;->accent:I

    const/16 v5, 0x22

    invoke-direct {p0, v1, v5}, Lcom/termux/app/ux/UxSigninPanel;->withAlpha(II)I

    move-result v1

    iget v5, p0, Lcom/termux/app/ux/UxSigninPanel;->accent:I

    const-string v6, "\u25b6 \u8fd0\u884c"

    invoke-direct {p0, v6, v1, v5}, Lcom/termux/app/ux/UxSigninPanel;->pill(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    .line 512
    new-instance v5, Lcom/termux/app/ux/UxSigninPanel$9;

    invoke-direct {v5, p0, p1}, Lcom/termux/app/ux/UxSigninPanel$9;-><init>(Lcom/termux/app/ux/UxSigninPanel;Lcom/termux/app/ux/UxSigninStore$Task;)V

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 518
    invoke-virtual {p2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 520
    iget v1, p0, Lcom/termux/app/ux/UxSigninPanel;->textDim:I

    const/16 v5, 0x1e

    invoke-direct {p0, v1, v5}, Lcom/termux/app/ux/UxSigninPanel;->withAlpha(II)I

    move-result v1

    iget v5, p0, Lcom/termux/app/ux/UxSigninPanel;->textDim:I

    const-string v6, "\u22ef"

    invoke-direct {p0, v6, v1, v5}, Lcom/termux/app/ux/UxSigninPanel;->pill(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    .line 521
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 522
    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v3

    iput v3, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 523
    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 524
    new-instance v3, Lcom/termux/app/ux/UxSigninPanel$10;

    invoke-direct {v3, p0, p1}, Lcom/termux/app/ux/UxSigninPanel$10;-><init>(Lcom/termux/app/ux/UxSigninPanel;Lcom/termux/app/ux/UxSigninStore$Task;)V

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 530
    invoke-virtual {p2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 532
    new-instance p2, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {p2, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 533
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSigninPanel;->taskMeta(Lcom/termux/app/ux/UxSigninStore$Task;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 534
    const/high16 p1, 0x41380000    # 11.5f

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 535
    iget p1, p0, Lcom/termux/app/ux/UxSigninPanel;->textDim:I

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 536
    const/high16 p1, 0x41880000    # 17.0f

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result p1

    const/high16 v1, 0x40400000    # 3.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxSigninPanel;->dp(F)I

    move-result v1

    invoke-virtual {p2, p1, v1, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 537
    const/4 p1, 0x3

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 538
    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 539
    return-object v0
.end method

.method private taskMenu(Lcom/termux/app/ux/UxSigninStore$Task;)V
    .locals 9

    .line 768
    iget-boolean v0, p1, Lcom/termux/app/ux/UxSigninStore$Task;->disabled:Z

    const-string v1, "\u5220\u9664"

    const/4 v2, 0x3

    const/4 v3, 0x2

    const-string v4, "\u7f16\u8f91\u811a\u672c"

    const/4 v5, 0x1

    const-string v6, "\u4e0a\u6b21\u7ed3\u679c"

    const/4 v7, 0x0

    const/4 v8, 0x4

    if-eqz v0, :cond_0

    .line 769
    new-array v0, v8, [Ljava/lang/String;

    aput-object v6, v0, v7

    aput-object v4, v0, v5

    const-string v4, "\u542f\u7528"

    aput-object v4, v0, v3

    aput-object v1, v0, v2

    goto :goto_0

    .line 770
    :cond_0
    new-array v0, v8, [Ljava/lang/String;

    aput-object v6, v0, v7

    aput-object v4, v0, v5

    const-string v4, "\u505c\u7528"

    aput-object v4, v0, v3

    aput-object v1, v0, v2

    .line 771
    :goto_0
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v2, p1, Lcom/termux/app/ux/UxSigninStore$Task;->name:Ljava/lang/String;

    .line 772
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/termux/app/ux/UxSigninPanel$15;

    invoke-direct {v2, p0, p1}, Lcom/termux/app/ux/UxSigninPanel$15;-><init>(Lcom/termux/app/ux/UxSigninPanel;Lcom/termux/app/ux/UxSigninStore$Task;)V

    .line 773
    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 789
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 790
    return-void
.end method

.method private taskMeta(Lcom/termux/app/ux/UxSigninStore$Task;)Ljava/lang/String;
    .locals 4

    .line 543
    iget-boolean v0, p1, Lcom/termux/app/ux/UxSigninStore$Task;->disabled:Z

    const-string v1, "\u6210\u529f"

    const-string v2, "\u5931\u8d25"

    if-eqz v0, :cond_2

    .line 544
    iget-boolean v0, p1, Lcom/termux/app/ux/UxSigninStore$Task;->hasState:Z

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5df2\u505c\u7528 \u00b7 \u4e0a\u6b21 "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p1, Lcom/termux/app/ux/UxSigninStore$Task;->at:Ljava/lang/String;

    invoke-static {v3}, Lcom/termux/app/ux/UxSigninPanel;->shortTime(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean p1, p1, Lcom/termux/app/ux/UxSigninStore$Task;->ok:Z

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    move-object v1, v2

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    .line 545
    :cond_1
    const-string p1, "\u5df2\u505c\u7528\uff0c\u4e0d\u4f1a\u88ab\u5b9a\u65f6\u4efb\u52a1\u6267\u884c"

    .line 544
    :goto_1
    return-object p1

    .line 547
    :cond_2
    iget-boolean v0, p1, Lcom/termux/app/ux/UxSigninStore$Task;->hasState:Z

    if-nez v0, :cond_3

    .line 548
    const-string p1, "\u8fd8\u6ca1\u8dd1\u8fc7"

    return-object p1

    .line 550
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-boolean v3, p1, Lcom/termux/app/ux/UxSigninStore$Task;->ok:Z

    if-eqz v3, :cond_4

    goto :goto_2

    :cond_4
    move-object v1, v2

    :goto_2
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u00b7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p1, Lcom/termux/app/ux/UxSigninStore$Task;->at:Ljava/lang/String;

    invoke-static {v2}, Lcom/termux/app/ux/UxSigninPanel;->shortTime(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 551
    iget v2, p1, Lcom/termux/app/ux/UxSigninStore$Task;->ms:I

    if-lez v2, :cond_5

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p1, Lcom/termux/app/ux/UxSigninStore$Task;->ms:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "ms"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_3

    :cond_5
    const-string v2, ""

    :goto_3
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p1, p1, Lcom/termux/app/ux/UxSigninStore$Task;->msg:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 550
    return-object p1
.end method

.method private themeColor(Ljava/lang/String;I)I
    .locals 3

    .line 1089
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "attr"

    iget-object v2, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v2}, Lcom/termux/app/ux/UxShellActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 1090
    if-nez p1, :cond_0

    .line 1091
    return p2

    .line 1093
    :cond_0
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 1094
    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v1}, Lcom/termux/app/ux/UxShellActivity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, p1, v0, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 1095
    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1c

    if-lt p1, v1, :cond_1

    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1f

    if-gt p1, v1, :cond_1

    .line 1097
    iget p1, v0, Landroid/util/TypedValue;->data:I

    return p1

    .line 1099
    :cond_1
    iget p1, v0, Landroid/util/TypedValue;->resourceId:I

    if-eqz p1, :cond_2

    .line 1100
    iget-object p1, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {p1}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    iget v0, v0, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    .line 1104
    :cond_2
    goto :goto_0

    .line 1103
    :catchall_0
    move-exception p1

    .line 1105
    :goto_0
    return p2
.end method

.method private toast(Ljava/lang/String;)V
    .locals 2

    .line 1057
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1060
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel;->act:Lcom/termux/app/ux/UxShellActivity;

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1061
    return-void

    .line 1058
    :cond_1
    :goto_0
    return-void
.end method

.method private withAlpha(II)I
    .locals 1

    .line 1141
    const v0, 0xffffff

    and-int/2addr p1, v0

    shl-int/lit8 p2, p2, 0x18

    or-int/2addr p1, p2

    return p1
.end method


# virtual methods
.method public getView()Landroid/view/View;
    .locals 1

    .line 89
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel;->scroll:Landroid/widget/ScrollView;

    return-object v0
.end method

.method public onHide()V
    .locals 2

    .line 101
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel;->scroll:Landroid/widget/ScrollView;

    if-eqz v0, :cond_0

    .line 102
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel;->scroll:Landroid/widget/ScrollView;

    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->ticker:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 104
    :cond_0
    return-void
.end method

.method public onShow()V
    .locals 4

    .line 93
    invoke-direct {p0}, Lcom/termux/app/ux/UxSigninPanel;->refreshAsync()V

    .line 94
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel;->scroll:Landroid/widget/ScrollView;

    if-eqz v0, :cond_0

    .line 95
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel;->scroll:Landroid/widget/ScrollView;

    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->ticker:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 96
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel;->scroll:Landroid/widget/ScrollView;

    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel;->ticker:Ljava/lang/Runnable;

    const-wide/16 v2, 0x1388

    invoke-virtual {v0, v1, v2, v3}, Landroid/widget/ScrollView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 98
    :cond_0
    return-void
.end method
