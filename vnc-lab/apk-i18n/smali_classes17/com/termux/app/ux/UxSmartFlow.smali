.class public Lcom/termux/app/ux/UxSmartFlow;
.super Ljava/lang/Object;
.source "UxSmartFlow.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/termux/app/ux/UxSmartFlow$Ui;,
        Lcom/termux/app/ux/UxSmartFlow$Snap;,
        Lcom/termux/app/ux/UxSmartFlow$GestureCapture;,
        Lcom/termux/app/ux/UxSmartFlow$Holder;
    }
.end annotation


# static fields
.field private static final DEDUPE_MS:I = 0x140

.field private static final MAX_SWIPE_MS:I = 0xbb8

.field private static final POLL_MS:I = 0xfa

.field private static final TAG:Ljava/lang/String; = "UxSmart"

.field private static volatile ui:Lcom/termux/app/ux/UxSmartFlow$Ui;


# instance fields
.field private final ctx:Landroid/content/Context;

.field private curTask:Lcom/termux/app/ux/UxSmartStore$Task;

.field private curWin:Ljava/lang/String;

.field private gestureLayer:Landroid/view/View;

.field private final handler:Landroid/os/Handler;

.field private lastSnapAt:J

.field private lastStepAt:J

.field private loopDone:I

.field private loopsLeft:I

.field private playBar:Landroid/widget/LinearLayout;

.field private playText:Landroid/widget/TextView;

.field private final playTick:Ljava/lang/Runnable;

.field private playing:Z

.field private recBar:Landroid/widget/LinearLayout;

.field private recCount:Landroid/widget/TextView;

.field private recPkg:Ljava/lang/String;

.field private final recSteps:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/termux/app/ux/UxSmartStore$Step;",
            ">;"
        }
    .end annotation
.end field

.field private recording:Z

.field private snapScheduled:Z

.field private final snaps:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/termux/app/ux/UxSmartFlow$Snap;",
            ">;"
        }
    .end annotation
.end field

.field private stepIdx:I

.field private final svc:Lcom/termux/app/ux/UxClickService;

.field private wm:Landroid/view/WindowManager;


# direct methods
.method public constructor <init>(Lcom/termux/app/ux/UxClickService;)V
    .locals 2

    .line 131
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 72
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxSmartFlow;->handler:Landroid/os/Handler;

    .line 84
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/termux/app/ux/UxSmartFlow;->recSteps:Ljava/util/List;

    .line 86
    const-string v0, ""

    iput-object v0, p0, Lcom/termux/app/ux/UxSmartFlow;->recPkg:Ljava/lang/String;

    .line 88
    iput-object v0, p0, Lcom/termux/app/ux/UxSmartFlow;->curWin:Ljava/lang/String;

    .line 103
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/termux/app/ux/UxSmartFlow;->snaps:Ljava/util/List;

    .line 631
    new-instance v0, Lcom/termux/app/ux/UxSmartFlow$2;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/UxSmartFlow$2;-><init>(Lcom/termux/app/ux/UxSmartFlow;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxSmartFlow;->playTick:Ljava/lang/Runnable;

    .line 132
    iput-object p1, p0, Lcom/termux/app/ux/UxSmartFlow;->svc:Lcom/termux/app/ux/UxClickService;

    .line 133
    iput-object p1, p0, Lcom/termux/app/ux/UxSmartFlow;->ctx:Landroid/content/Context;

    .line 134
    const-string v0, "window"

    invoke-virtual {p1, v0}, Lcom/termux/app/ux/UxClickService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/WindowManager;

    iput-object p1, p0, Lcom/termux/app/ux/UxSmartFlow;->wm:Landroid/view/WindowManager;

    .line 135
    return-void
.end method

.method static synthetic access$002(Lcom/termux/app/ux/UxSmartFlow;Z)Z
    .locals 0

    .line 51
    iput-boolean p1, p0, Lcom/termux/app/ux/UxSmartFlow;->snapScheduled:Z

    return p1
.end method

.method static synthetic access$100(Lcom/termux/app/ux/UxSmartFlow;)Z
    .locals 0

    .line 51
    iget-boolean p0, p0, Lcom/termux/app/ux/UxSmartFlow;->recording:Z

    return p0
.end method

.method static synthetic access$1000(Lcom/termux/app/ux/UxSmartFlow;Ljava/lang/String;)V
    .locals 0

    .line 51
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSmartFlow;->setPlayText(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1100(Lcom/termux/app/ux/UxSmartFlow;Lcom/termux/app/ux/UxSmartStore$Step;)I
    .locals 0

    .line 51
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSmartFlow;->timeoutOf(Lcom/termux/app/ux/UxSmartStore$Step;)I

    move-result p0

    return p0
.end method

.method static synthetic access$1200(Lcom/termux/app/ux/UxSmartFlow;Lcom/termux/app/ux/UxSmartStore$Step;J)V
    .locals 0

    .line 51
    invoke-direct {p0, p1, p2, p3}, Lcom/termux/app/ux/UxSmartFlow;->awaitStep(Lcom/termux/app/ux/UxSmartStore$Step;J)V

    return-void
.end method

.method static synthetic access$1400(Lcom/termux/app/ux/UxSmartFlow;)J
    .locals 2

    .line 51
    iget-wide v0, p0, Lcom/termux/app/ux/UxSmartFlow;->lastStepAt:J

    return-wide v0
.end method

.method static synthetic access$1402(Lcom/termux/app/ux/UxSmartFlow;J)J
    .locals 0

    .line 51
    iput-wide p1, p0, Lcom/termux/app/ux/UxSmartFlow;->lastStepAt:J

    return-wide p1
.end method

.method static synthetic access$1500(I)I
    .locals 0

    .line 51
    invoke-static {p0}, Lcom/termux/app/ux/UxSmartFlow;->clampDelay(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$1600(Lcom/termux/app/ux/UxSmartFlow;)Ljava/lang/String;
    .locals 0

    .line 51
    invoke-direct {p0}, Lcom/termux/app/ux/UxSmartFlow;->curPkg()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1700(Lcom/termux/app/ux/UxSmartFlow;)Ljava/lang/String;
    .locals 0

    .line 51
    iget-object p0, p0, Lcom/termux/app/ux/UxSmartFlow;->curWin:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1800(Lcom/termux/app/ux/UxSmartFlow;)Ljava/util/List;
    .locals 0

    .line 51
    iget-object p0, p0, Lcom/termux/app/ux/UxSmartFlow;->recSteps:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$1900(Lcom/termux/app/ux/UxSmartFlow;)V
    .locals 0

    .line 51
    invoke-direct {p0}, Lcom/termux/app/ux/UxSmartFlow;->updateRecBar()V

    return-void
.end method

.method static synthetic access$200(Lcom/termux/app/ux/UxSmartFlow;)V
    .locals 0

    .line 51
    invoke-direct {p0}, Lcom/termux/app/ux/UxSmartFlow;->takeSnapshot()V

    return-void
.end method

.method static synthetic access$2000(Lcom/termux/app/ux/UxSmartFlow;F)I
    .locals 0

    .line 51
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSmartFlow;->dp(F)I

    move-result p0

    return p0
.end method

.method static synthetic access$2100(Lcom/termux/app/ux/UxSmartFlow;)Landroid/view/WindowManager;
    .locals 0

    .line 51
    iget-object p0, p0, Lcom/termux/app/ux/UxSmartFlow;->wm:Landroid/view/WindowManager;

    return-object p0
.end method

.method static synthetic access$2200(Lcom/termux/app/ux/UxSmartFlow;)Landroid/content/Context;
    .locals 0

    .line 51
    iget-object p0, p0, Lcom/termux/app/ux/UxSmartFlow;->ctx:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$2300(Lcom/termux/app/ux/UxSmartFlow;FFFFIZ)V
    .locals 0

    .line 51
    invoke-direct/range {p0 .. p6}, Lcom/termux/app/ux/UxSmartFlow;->onGestureCaptured(FFFFIZ)V

    return-void
.end method

.method static synthetic access$400(Lcom/termux/app/ux/UxSmartFlow;)Z
    .locals 0

    .line 51
    iget-boolean p0, p0, Lcom/termux/app/ux/UxSmartFlow;->playing:Z

    return p0
.end method

.method static synthetic access$500(Lcom/termux/app/ux/UxSmartFlow;)Lcom/termux/app/ux/UxSmartStore$Task;
    .locals 0

    .line 51
    iget-object p0, p0, Lcom/termux/app/ux/UxSmartFlow;->curTask:Lcom/termux/app/ux/UxSmartStore$Task;

    return-object p0
.end method

.method static synthetic access$600(Lcom/termux/app/ux/UxSmartFlow;)I
    .locals 0

    .line 51
    iget p0, p0, Lcom/termux/app/ux/UxSmartFlow;->stepIdx:I

    return p0
.end method

.method static synthetic access$602(Lcom/termux/app/ux/UxSmartFlow;I)I
    .locals 0

    .line 51
    iput p1, p0, Lcom/termux/app/ux/UxSmartFlow;->stepIdx:I

    return p1
.end method

.method static synthetic access$700(Lcom/termux/app/ux/UxSmartFlow;)I
    .locals 0

    .line 51
    iget p0, p0, Lcom/termux/app/ux/UxSmartFlow;->loopDone:I

    return p0
.end method

.method static synthetic access$708(Lcom/termux/app/ux/UxSmartFlow;)I
    .locals 2

    .line 51
    iget v0, p0, Lcom/termux/app/ux/UxSmartFlow;->loopDone:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/termux/app/ux/UxSmartFlow;->loopDone:I

    return v0
.end method

.method static synthetic access$800(Lcom/termux/app/ux/UxSmartFlow;)I
    .locals 0

    .line 51
    iget p0, p0, Lcom/termux/app/ux/UxSmartFlow;->loopsLeft:I

    return p0
.end method

.method static synthetic access$900(Lcom/termux/app/ux/UxSmartFlow;Ljava/lang/String;)V
    .locals 0

    .line 51
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSmartFlow;->toast(Ljava/lang/String;)V

    return-void
.end method

.method private activePackage()Ljava/lang/String;
    .locals 3

    .line 604
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartFlow;->svc:Lcom/termux/app/ux/UxClickService;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxClickService;->getRootInActiveWindow()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    .line 605
    if-eqz v0, :cond_0

    .line 606
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Lcom/termux/app/ux/UxSmartFlow;->str(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 607
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-lez v1, :cond_0

    .line 608
    return-object v0

    .line 612
    :cond_0
    goto :goto_0

    .line 611
    :catchall_0
    move-exception v0

    .line 613
    :goto_0
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartFlow;->curWin:Ljava/lang/String;

    if-nez v0, :cond_1

    const/4 v0, -0x1

    goto :goto_1

    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartFlow;->curWin:Ljava/lang/String;

    const/16 v1, 0x2f

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 614
    :goto_1
    if-lez v0, :cond_2

    iget-object v1, p0, Lcom/termux/app/ux/UxSmartFlow;->curWin:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_2
    const-string v0, ""

    :goto_2
    return-object v0
.end method

.method private addView(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;)V
    .locals 1

    .line 1266
    invoke-virtual {p1, p2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1267
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartFlow;->wm:Landroid/view/WindowManager;

    invoke-interface {v0, p1, p2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1268
    return-void
.end method

.method private advance(I)V
    .locals 4

    .line 738
    iget v0, p0, Lcom/termux/app/ux/UxSmartFlow;->stepIdx:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/termux/app/ux/UxSmartFlow;->stepIdx:I

    .line 739
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartFlow;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/termux/app/ux/UxSmartFlow;->playTick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 740
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartFlow;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/termux/app/ux/UxSmartFlow;->playTick:Ljava/lang/Runnable;

    const/16 v2, 0x3c

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    int-to-long v2, p1

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 741
    return-void
.end method

.method private awaitStep(Lcom/termux/app/ux/UxSmartStore$Step;J)V
    .locals 6

    .line 669
    iget-boolean v0, p0, Lcom/termux/app/ux/UxSmartFlow;->playing:Z

    if-nez v0, :cond_0

    .line 670
    return-void

    .line 672
    :cond_0
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSmartFlow;->windowMatches(Lcom/termux/app/ux/UxSmartStore$Step;)Z

    move-result v0

    .line 673
    iget v1, p1, Lcom/termux/app/ux/UxSmartStore$Step;->type:I

    const/4 v2, 0x2

    const/16 v3, 0xc8

    if-ne v1, v2, :cond_1

    .line 674
    iget p1, p1, Lcom/termux/app/ux/UxSmartStore$Step;->delay:I

    invoke-static {v3, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSmartFlow;->advance(I)V

    .line 675
    return-void

    .line 677
    :cond_1
    iget v1, p1, Lcom/termux/app/ux/UxSmartStore$Step;->type:I

    const/4 v2, 0x3

    const/4 v4, 0x1

    if-ne v1, v2, :cond_3

    .line 678
    if-nez v0, :cond_2

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    cmp-long v2, v0, p2

    if-gez v2, :cond_2

    .line 679
    invoke-direct {p0, p1, p2, p3}, Lcom/termux/app/ux/UxSmartFlow;->retry(Lcom/termux/app/ux/UxSmartStore$Step;J)V

    .line 680
    return-void

    .line 682
    :cond_2
    iget-object p2, p0, Lcom/termux/app/ux/UxSmartFlow;->svc:Lcom/termux/app/ux/UxClickService;

    invoke-virtual {p2, v4}, Lcom/termux/app/ux/UxClickService;->performGlobalAction(I)Z

    .line 683
    const/16 p2, 0x12c

    iget p1, p1, Lcom/termux/app/ux/UxSmartStore$Step;->delay:I

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSmartFlow;->advance(I)V

    .line 684
    return-void

    .line 686
    :cond_3
    iget v1, p1, Lcom/termux/app/ux/UxSmartStore$Step;->type:I

    if-ne v1, v4, :cond_5

    .line 687
    if-nez v0, :cond_4

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    cmp-long v2, v0, p2

    if-gez v2, :cond_4

    .line 688
    invoke-direct {p0, p1, p2, p3}, Lcom/termux/app/ux/UxSmartFlow;->retry(Lcom/termux/app/ux/UxSmartStore$Step;J)V

    .line 689
    return-void

    .line 691
    :cond_4
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSmartFlow;->doSwipe(Lcom/termux/app/ux/UxSmartStore$Step;)V

    .line 692
    iget p1, p1, Lcom/termux/app/ux/UxSmartStore$Step;->delay:I

    invoke-static {v3, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSmartFlow;->advance(I)V

    .line 693
    return-void

    .line 696
    :cond_5
    if-nez v0, :cond_6

    .line 697
    invoke-direct {p0, p1, p2, p3}, Lcom/termux/app/ux/UxSmartFlow;->retry(Lcom/termux/app/ux/UxSmartStore$Step;J)V

    .line 698
    return-void

    .line 700
    :cond_6
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSmartFlow;->findNode(Lcom/termux/app/ux/UxSmartStore$Step;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    .line 701
    const-string v1, "step "

    const-string v2, "UxSmart"

    if-eqz v0, :cond_7

    invoke-direct {p0, v0, p1}, Lcom/termux/app/ux/UxSmartFlow;->clickNode(Landroid/view/accessibility/AccessibilityNodeInfo;Lcom/termux/app/ux/UxSmartStore$Step;)Z

    move-result v4

    if-eqz v4, :cond_7

    .line 702
    new-instance p2, Landroid/graphics/Rect;

    invoke-direct {p2}, Landroid/graphics/Rect;-><init>()V

    .line 703
    invoke-virtual {v0, p2}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 704
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    iget v0, p0, Lcom/termux/app/ux/UxSmartFlow;->stepIdx:I

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, " click by widget "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p1}, Lcom/termux/app/ux/UxSmartStore$Step;->selector()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, " @ "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v2, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 705
    const/16 p2, 0x78

    iget p1, p1, Lcom/termux/app/ux/UxSmartStore$Step;->delay:I

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSmartFlow;->advance(I)V

    .line 706
    return-void

    .line 708
    :cond_7
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    cmp-long v0, v4, p2

    if-gez v0, :cond_8

    .line 709
    invoke-direct {p0, p1, p2, p3}, Lcom/termux/app/ux/UxSmartFlow;->retry(Lcom/termux/app/ux/UxSmartStore$Step;J)V

    .line 710
    return-void

    .line 714
    :cond_8
    iget-object p2, p0, Lcom/termux/app/ux/UxSmartFlow;->curTask:Lcom/termux/app/ux/UxSmartStore$Task;

    if-eqz p2, :cond_a

    iget-object p2, p0, Lcom/termux/app/ux/UxSmartFlow;->curTask:Lcom/termux/app/ux/UxSmartStore$Task;

    iget-boolean p2, p2, Lcom/termux/app/ux/UxSmartStore$Task;->fallbackCoord:Z

    if-eqz p2, :cond_a

    iget p2, p1, Lcom/termux/app/ux/UxSmartStore$Step;->x:I

    if-gtz p2, :cond_9

    iget p2, p1, Lcom/termux/app/ux/UxSmartStore$Step;->y:I

    if-lez p2, :cond_a

    .line 715
    :cond_9
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget p3, p0, Lcom/termux/app/ux/UxSmartFlow;->stepIdx:I

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " widget not found, fallback to "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget p3, p1, Lcom/termux/app/ux/UxSmartStore$Step;->x:I

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, ","

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget p3, p1, Lcom/termux/app/ux/UxSmartStore$Step;->y:I

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " ("

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    .line 716
    invoke-virtual {p1}, Lcom/termux/app/ux/UxSmartStore$Step;->selector()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, ")"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 715
    invoke-static {v2, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 717
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "\u672a\u627e\u5230\u300c"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p1}, Lcom/termux/app/ux/UxSmartStore$Step;->describe()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, "\u300d\uff0c\u6309\u5750\u6807\u70b9\u51fb"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/termux/app/ux/UxSmartFlow;->setPlayText(Ljava/lang/String;)V

    .line 718
    iget p2, p1, Lcom/termux/app/ux/UxSmartStore$Step;->x:I

    iget p3, p1, Lcom/termux/app/ux/UxSmartStore$Step;->y:I

    invoke-direct {p0, p2, p3}, Lcom/termux/app/ux/UxSmartFlow;->tap(II)Z

    .line 719
    iget p1, p1, Lcom/termux/app/ux/UxSmartStore$Step;->delay:I

    invoke-static {v3, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSmartFlow;->advance(I)V

    goto :goto_1

    .line 721
    :cond_a
    iget-object p2, p0, Lcom/termux/app/ux/UxSmartFlow;->curTask:Lcom/termux/app/ux/UxSmartStore$Task;

    if-nez p2, :cond_b

    const-string p2, "\u4efb\u52a1"

    goto :goto_0

    :cond_b
    iget-object p2, p0, Lcom/termux/app/ux/UxSmartFlow;->curTask:Lcom/termux/app/ux/UxSmartStore$Task;

    iget-object p2, p2, Lcom/termux/app/ux/UxSmartStore$Task;->name:Ljava/lang/String;

    .line 722
    :goto_0
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    iget v0, p0, Lcom/termux/app/ux/UxSmartFlow;->stepIdx:I

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, " widget not found and fallback is off, stopping"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {v2, p3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 723
    invoke-virtual {p0}, Lcom/termux/app/ux/UxSmartFlow;->stopPlay()V

    .line 724
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u627e\u4e0d\u5230\u300c"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p1}, Lcom/termux/app/ux/UxSmartStore$Step;->describe()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, "\u300d\uff0c\u5df2\u505c\u6b62\uff1a"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSmartFlow;->toast(Ljava/lang/String;)V

    .line 726
    :goto_1
    return-void
.end method

.method private barButton(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;
    .locals 4

    .line 1201
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxSmartFlow;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1202
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1203
    const/high16 p1, 0x41400000    # 12.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1204
    const-string p1, "sans-serif-medium"

    const/4 v1, 0x0

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1205
    const/4 p1, -0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1206
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1207
    const v1, 0x1fffffff

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1208
    const/high16 v1, 0x41800000    # 16.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxSmartFlow;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1209
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1210
    const/high16 p1, 0x41200000    # 10.0f

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSmartFlow;->dp(F)I

    move-result v1

    const/high16 v2, 0x40a00000    # 5.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxSmartFlow;->dp(F)I

    move-result v3

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSmartFlow;->dp(F)I

    move-result p1

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxSmartFlow;->dp(F)I

    move-result v2

    invoke-virtual {v0, v1, v3, p1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1211
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {p1, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1212
    const/high16 v1, 0x40e00000    # 7.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxSmartFlow;->dp(F)I

    move-result v1

    iput v1, p1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1213
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1214
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1215
    return-object v0
.end method

.method private baseLp(II)Landroid/view/WindowManager$LayoutParams;
    .locals 6

    .line 1258
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    const/16 v4, 0x108

    const/4 v5, -0x3

    const/16 v3, 0x7f0

    move v1, p1

    move v2, p2

    invoke-direct/range {v0 .. v5}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    return-object v0
.end method

.method public static bindUi(Lcom/termux/app/ux/UxSmartFlow$Ui;)V
    .locals 0

    .line 78
    sput-object p0, Lcom/termux/app/ux/UxSmartFlow;->ui:Lcom/termux/app/ux/UxSmartFlow$Ui;

    .line 79
    return-void
.end method

.method private static clampDelay(I)I
    .locals 1

    .line 551
    const/16 v0, 0x78

    if-ge p0, v0, :cond_0

    .line 552
    return v0

    .line 554
    :cond_0
    const/16 v0, 0xfa0

    invoke-static {p0, v0}, Ljava/lang/Math;->min(II)I

    move-result p0

    return p0
.end method

.method private clickNode(Landroid/view/accessibility/AccessibilityNodeInfo;Lcom/termux/app/ux/UxSmartStore$Step;)Z
    .locals 5

    .line 968
    nop

    .line 969
    const/4 v0, 0x0

    move-object v2, p1

    const/4 v1, 0x0

    :goto_0
    const/16 v3, 0x8

    const/4 v4, 0x1

    if-ge v1, v3, :cond_1

    if-eqz v2, :cond_1

    .line 971
    :try_start_0
    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->isClickable()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->isEnabled()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 972
    const/16 v3, 0x10

    invoke-virtual {v2, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->performAction(I)Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v3, :cond_0

    .line 973
    return v4

    .line 977
    :cond_0
    goto :goto_1

    .line 976
    :catchall_0
    move-exception v3

    .line 979
    :goto_1
    :try_start_1
    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->getParent()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 982
    goto :goto_2

    .line 980
    :catchall_1
    move-exception v2

    .line 981
    const/4 v2, 0x0

    .line 969
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 984
    :cond_1
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    .line 985
    invoke-virtual {p1, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 986
    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result p1

    if-lez p1, :cond_2

    invoke-virtual {v1}, Landroid/graphics/Rect;->centerX()I

    move-result p1

    goto :goto_3

    :cond_2
    iget p1, p2, Lcom/termux/app/ux/UxSmartStore$Step;->x:I

    .line 987
    :goto_3
    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v2

    if-lez v2, :cond_3

    invoke-virtual {v1}, Landroid/graphics/Rect;->centerY()I

    move-result p2

    goto :goto_4

    :cond_3
    iget p2, p2, Lcom/termux/app/ux/UxSmartStore$Step;->y:I

    .line 988
    :goto_4
    if-lez p1, :cond_4

    if-lez p2, :cond_4

    invoke-direct {p0, p1, p2}, Lcom/termux/app/ux/UxSmartFlow;->tap(II)Z

    move-result p1

    if-eqz p1, :cond_4

    const/4 v0, 0x1

    :cond_4
    return v0
.end method

.method private collectByDesc(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;Ljava/util/List;II)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/accessibility/AccessibilityNodeInfo;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Landroid/view/accessibility/AccessibilityNodeInfo;",
            ">;II)V"
        }
    .end annotation

    .line 937
    if-eqz p1, :cond_3

    const/16 v0, 0x18

    if-gt p4, v0, :cond_3

    const/16 v0, 0x1f4

    if-gt p5, v0, :cond_3

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0x28

    if-le v0, v1, :cond_0

    goto :goto_1

    .line 940
    :cond_0
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Lcom/termux/app/ux/UxSmartFlow;->str(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 941
    invoke-interface {p3, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 943
    :cond_1
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 944
    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChild(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v3

    add-int/lit8 v6, p4, 0x1

    add-int/lit8 v7, p5, 0x1

    move-object v2, p0

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v2 .. v7}, Lcom/termux/app/ux/UxSmartFlow;->collectByDesc(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;Ljava/util/List;II)V

    .line 943
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 946
    :cond_2
    return-void

    .line 938
    :cond_3
    :goto_1
    return-void
.end method

.method private collectByText(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;Ljava/util/List;II)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/accessibility/AccessibilityNodeInfo;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Landroid/view/accessibility/AccessibilityNodeInfo;",
            ">;II)V"
        }
    .end annotation

    .line 950
    if-eqz p1, :cond_4

    const/16 v0, 0x18

    if-gt p4, v0, :cond_4

    const/16 v0, 0x1f4

    if-gt p5, v0, :cond_4

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0x28

    if-le v0, v1, :cond_0

    goto :goto_1

    .line 953
    :cond_0
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Lcom/termux/app/ux/UxSmartFlow;->str(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 954
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_2

    invoke-virtual {v0, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 955
    :cond_1
    invoke-interface {p3, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 957
    :cond_2
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_3

    .line 958
    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChild(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v3

    add-int/lit8 v6, p4, 0x1

    add-int/lit8 v7, p5, 0x1

    move-object v2, p0

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v2 .. v7}, Lcom/termux/app/ux/UxSmartFlow;->collectByText(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;Ljava/util/List;II)V

    .line 957
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 960
    :cond_3
    return-void

    .line 951
    :cond_4
    :goto_1
    return-void
.end method

.method private collectSnaps(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;II)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/accessibility/AccessibilityNodeInfo;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/termux/app/ux/UxSmartFlow$Snap;",
            ">;II)V"
        }
    .end annotation

    .line 295
    if-eqz p1, :cond_4

    const/16 v0, 0x1e

    if-gt p5, v0, :cond_4

    const/16 v0, 0x320

    if-gt p6, v0, :cond_4

    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0x12c

    if-le v0, v1, :cond_0

    goto/16 :goto_1

    .line 298
    :cond_0
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 299
    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 300
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getViewIdResourceName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/termux/app/ux/UxSmartFlow;->str(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    .line 301
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-static {v2}, Lcom/termux/app/ux/UxSmartFlow;->str(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    .line 302
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-static {v3}, Lcom/termux/app/ux/UxSmartFlow;->str(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    .line 303
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v4

    if-lez v4, :cond_2

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v4

    if-lez v4, :cond_2

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    if-gtz v4, :cond_1

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    if-gtz v4, :cond_1

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_2

    .line 304
    :cond_1
    new-instance v4, Lcom/termux/app/ux/UxSmartFlow$Snap;

    const/4 v5, 0x0

    invoke-direct {v4, v5}, Lcom/termux/app/ux/UxSmartFlow$Snap;-><init>(Lcom/termux/app/ux/UxSmartFlow$1;)V

    .line 305
    iget v5, v0, Landroid/graphics/Rect;->left:I

    iput v5, v4, Lcom/termux/app/ux/UxSmartFlow$Snap;->l:I

    .line 306
    iget v5, v0, Landroid/graphics/Rect;->top:I

    iput v5, v4, Lcom/termux/app/ux/UxSmartFlow$Snap;->t:I

    .line 307
    iget v5, v0, Landroid/graphics/Rect;->right:I

    iput v5, v4, Lcom/termux/app/ux/UxSmartFlow$Snap;->r:I

    .line 308
    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    iput v0, v4, Lcom/termux/app/ux/UxSmartFlow$Snap;->b:I

    .line 309
    iput-object p2, v4, Lcom/termux/app/ux/UxSmartFlow$Snap;->pkg:Ljava/lang/String;

    .line 310
    iput-object p3, v4, Lcom/termux/app/ux/UxSmartFlow$Snap;->win:Ljava/lang/String;

    .line 311
    iput-object v1, v4, Lcom/termux/app/ux/UxSmartFlow$Snap;->viewId:Ljava/lang/String;

    .line 312
    iput-object v2, v4, Lcom/termux/app/ux/UxSmartFlow$Snap;->text:Ljava/lang/String;

    .line 313
    iput-object v3, v4, Lcom/termux/app/ux/UxSmartFlow$Snap;->desc:Ljava/lang/String;

    .line 314
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getClassName()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Lcom/termux/app/ux/UxSmartFlow;->str(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v4, Lcom/termux/app/ux/UxSmartFlow$Snap;->cls:Ljava/lang/String;

    .line 315
    invoke-interface {p4, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 317
    :cond_2
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_3

    .line 318
    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChild(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v3

    add-int/lit8 v7, p5, 0x1

    add-int/lit8 v8, p6, 0x1

    move-object v2, p0

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    invoke-direct/range {v2 .. v8}, Lcom/termux/app/ux/UxSmartFlow;->collectSnaps(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;II)V

    .line 317
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 320
    :cond_3
    return-void

    .line 296
    :cond_4
    :goto_1
    return-void
.end method

.method private curPkg()Ljava/lang/String;
    .locals 3

    .line 534
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartFlow;->curWin:Ljava/lang/String;

    const/16 v1, 0x2f

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 535
    if-lez v0, :cond_0

    iget-object v1, p0, Lcom/termux/app/ux/UxSmartFlow;->curWin:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartFlow;->recPkg:Ljava/lang/String;

    :goto_0
    return-object v0
.end method

.method private dispatch(Landroid/graphics/Path;I)Z
    .locals 6

    .line 1001
    :try_start_0
    new-instance v0, Landroid/accessibilityservice/GestureDescription$StrokeDescription;

    const-wide/16 v2, 0x0

    int-to-long v4, p2

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Landroid/accessibilityservice/GestureDescription$StrokeDescription;-><init>(Landroid/graphics/Path;JJ)V

    .line 1003
    iget-object p1, p0, Lcom/termux/app/ux/UxSmartFlow;->svc:Lcom/termux/app/ux/UxClickService;

    new-instance p2, Landroid/accessibilityservice/GestureDescription$Builder;

    invoke-direct {p2}, Landroid/accessibilityservice/GestureDescription$Builder;-><init>()V

    .line 1004
    invoke-virtual {p2, v0}, Landroid/accessibilityservice/GestureDescription$Builder;->addStroke(Landroid/accessibilityservice/GestureDescription$StrokeDescription;)Landroid/accessibilityservice/GestureDescription$Builder;

    move-result-object p2

    invoke-virtual {p2}, Landroid/accessibilityservice/GestureDescription$Builder;->build()Landroid/accessibilityservice/GestureDescription;

    move-result-object p2

    .line 1003
    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0, v0}, Lcom/termux/app/ux/UxClickService;->dispatchGesture(Landroid/accessibilityservice/GestureDescription;Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;Landroid/os/Handler;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    .line 1005
    :catchall_0
    move-exception v0

    .line 1006
    const/4 p1, 0x0

    return p1
.end method

.method private doSwipe(Lcom/termux/app/ux/UxSmartStore$Step;)V
    .locals 3

    .line 756
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    .line 757
    iget v1, p1, Lcom/termux/app/ux/UxSmartStore$Step;->x:I

    int-to-float v1, v1

    iget v2, p1, Lcom/termux/app/ux/UxSmartStore$Step;->y:I

    int-to-float v2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 758
    iget v1, p1, Lcom/termux/app/ux/UxSmartStore$Step;->x2:I

    int-to-float v1, v1

    iget v2, p1, Lcom/termux/app/ux/UxSmartStore$Step;->y2:I

    int-to-float v2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 759
    const/16 v1, 0xbb8

    iget p1, p1, Lcom/termux/app/ux/UxSmartStore$Step;->dur:I

    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/16 v1, 0x50

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-direct {p0, v0, p1}, Lcom/termux/app/ux/UxSmartFlow;->dispatch(Landroid/graphics/Path;I)Z

    .line 760
    return-void
.end method

.method private dp(F)I
    .locals 1

    .line 1287
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartFlow;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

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

.method private enableDrag(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;)V
    .locals 1

    .line 1220
    new-instance v0, Lcom/termux/app/ux/UxSmartFlow$10;

    invoke-direct {v0, p0, p2, p1}, Lcom/termux/app/ux/UxSmartFlow$10;-><init>(Lcom/termux/app/ux/UxSmartFlow;Landroid/view/WindowManager$LayoutParams;Landroid/view/View;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 1253
    return-void
.end method

.method private findNode(Lcom/termux/app/ux/UxSmartStore$Step;)Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 10

    .line 819
    invoke-direct {p0}, Lcom/termux/app/ux/UxSmartFlow;->roots()Ljava/util/List;

    move-result-object v0

    .line 820
    nop

    .line 821
    nop

    .line 822
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    const/high16 v2, -0x80000000

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v5, v3

    check-cast v5, Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 823
    if-nez v5, :cond_0

    .line 824
    goto :goto_0

    .line 826
    :cond_0
    invoke-virtual {v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-static {v3}, Lcom/termux/app/ux/UxSmartFlow;->str(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    .line 827
    iget-object v4, p1, Lcom/termux/app/ux/UxSmartStore$Step;->pkg:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_1

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_1

    iget-object v4, p1, Lcom/termux/app/ux/UxSmartStore$Step;->pkg:Ljava/lang/String;

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 828
    goto :goto_0

    .line 830
    :cond_1
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 831
    iget-object v3, p1, Lcom/termux/app/ux/UxSmartStore$Step;->viewId:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_2

    .line 832
    iget-object v3, p1, Lcom/termux/app/ux/UxSmartStore$Step;->viewId:Ljava/lang/String;

    invoke-direct {p0, v5, v3}, Lcom/termux/app/ux/UxSmartFlow;->safeFindById(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v7, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 834
    :cond_2
    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_3

    iget-object v3, p1, Lcom/termux/app/ux/UxSmartStore$Step;->text:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_3

    .line 835
    iget-object v3, p1, Lcom/termux/app/ux/UxSmartStore$Step;->text:Ljava/lang/String;

    invoke-direct {p0, v5, v3}, Lcom/termux/app/ux/UxSmartFlow;->safeFindByText(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v7, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 837
    :cond_3
    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_4

    iget-object v3, p1, Lcom/termux/app/ux/UxSmartStore$Step;->desc:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_4

    .line 838
    iget-object v6, p1, Lcom/termux/app/ux/UxSmartStore$Step;->desc:Ljava/lang/String;

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v4, p0

    invoke-direct/range {v4 .. v9}, Lcom/termux/app/ux/UxSmartFlow;->collectByDesc(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;Ljava/util/List;II)V

    .line 840
    :cond_4
    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_5

    iget-object v3, p1, Lcom/termux/app/ux/UxSmartStore$Step;->text:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_5

    .line 841
    iget-object v6, p1, Lcom/termux/app/ux/UxSmartStore$Step;->text:Ljava/lang/String;

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v4, p0

    invoke-direct/range {v4 .. v9}, Lcom/termux/app/ux/UxSmartFlow;->collectByText(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;Ljava/util/List;II)V

    goto :goto_1

    .line 840
    :cond_5
    move-object v4, p0

    .line 843
    :goto_1
    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_7

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 844
    invoke-direct {p0, v5, p1}, Lcom/termux/app/ux/UxSmartFlow;->scoreNode(Landroid/view/accessibility/AccessibilityNodeInfo;Lcom/termux/app/ux/UxSmartStore$Step;)I

    move-result v6

    .line 845
    if-le v6, v2, :cond_6

    .line 846
    nop

    .line 847
    move-object v1, v5

    move v2, v6

    .line 849
    :cond_6
    goto :goto_2

    .line 850
    :cond_7
    goto/16 :goto_0

    .line 851
    :cond_8
    move-object v4, p0

    return-object v1
.end method

.method private hideRecBar()V
    .locals 2

    .line 1121
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartFlow;->recBar:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    .line 1122
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartFlow;->recBar:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1124
    :cond_0
    return-void
.end method

.method private isDuplicate(Lcom/termux/app/ux/UxSmartStore$Step;J)Z
    .locals 6

    .line 439
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartFlow;->recSteps:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 440
    return v1

    .line 442
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartFlow;->recSteps:Ljava/util/List;

    iget-object v2, p0, Lcom/termux/app/ux/UxSmartFlow;->recSteps:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/termux/app/ux/UxSmartStore$Step;

    .line 443
    iget-wide v4, p0, Lcom/termux/app/ux/UxSmartFlow;->lastStepAt:J

    sub-long/2addr p2, v4

    const-wide/16 v4, 0x140

    cmp-long v2, p2, v4

    if-lez v2, :cond_1

    .line 444
    return v1

    .line 446
    :cond_1
    iget p2, v0, Lcom/termux/app/ux/UxSmartStore$Step;->x:I

    iget p3, p1, Lcom/termux/app/ux/UxSmartStore$Step;->x:I

    if-ne p2, p3, :cond_2

    iget p2, v0, Lcom/termux/app/ux/UxSmartStore$Step;->y:I

    iget p3, p1, Lcom/termux/app/ux/UxSmartStore$Step;->y:I

    if-ne p2, p3, :cond_2

    .line 447
    return v3

    .line 449
    :cond_2
    iget-object p2, v0, Lcom/termux/app/ux/UxSmartStore$Step;->viewId:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    if-lez p2, :cond_3

    iget-object p2, v0, Lcom/termux/app/ux/UxSmartStore$Step;->viewId:Ljava/lang/String;

    iget-object p1, p1, Lcom/termux/app/ux/UxSmartStore$Step;->viewId:Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    const/4 v1, 0x1

    :cond_3
    return v1
.end method

.method private launchApp(Ljava/lang/String;)Z
    .locals 2

    .line 619
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/termux/app/ux/UxSmartFlow;->ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 620
    if-nez p1, :cond_0

    .line 621
    return v0

    .line 623
    :cond_0
    const/high16 v1, 0x10000000

    invoke-virtual {p1, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 624
    iget-object v1, p0, Lcom/termux/app/ux/UxSmartFlow;->ctx:Landroid/content/Context;

    invoke-virtual {v1, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 625
    const/4 p1, 0x1

    return p1

    .line 626
    :catchall_0
    move-exception p1

    .line 627
    return v0
.end method

.method private nearbyLabel(Landroid/view/accessibility/AccessibilityNodeInfo;I)Ljava/lang/String;
    .locals 4

    .line 453
    const-string v0, ""

    if-eqz p1, :cond_5

    const/4 v1, 0x2

    if-le p2, v1, :cond_0

    goto :goto_1

    .line 456
    :cond_0
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-static {v1}, Lcom/termux/app/ux/UxSmartFlow;->str(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    .line 457
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_1

    .line 458
    return-object v1

    .line 460
    :cond_1
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-static {v1}, Lcom/termux/app/ux/UxSmartFlow;->str(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    .line 461
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_2

    .line 462
    return-object v1

    .line 464
    :cond_2
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_4

    .line 465
    invoke-virtual {p1, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChild(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v2

    add-int/lit8 v3, p2, 0x1

    invoke-direct {p0, v2, v3}, Lcom/termux/app/ux/UxSmartFlow;->nearbyLabel(Landroid/view/accessibility/AccessibilityNodeInfo;I)Ljava/lang/String;

    move-result-object v2

    .line 466
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_3

    .line 467
    return-object v2

    .line 464
    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 470
    :cond_4
    return-object v0

    .line 454
    :cond_5
    :goto_1
    return-object v0
.end method

.method private nodeAt(IILjava/lang/String;)Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 8

    .line 777
    new-instance v4, Lcom/termux/app/ux/UxSmartFlow$Holder;

    const/4 v0, 0x0

    invoke-direct {v4, v0}, Lcom/termux/app/ux/UxSmartFlow$Holder;-><init>(Lcom/termux/app/ux/UxSmartFlow$1;)V

    .line 778
    invoke-direct {p0}, Lcom/termux/app/ux/UxSmartFlow;->roots()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 779
    if-nez v1, :cond_0

    .line 780
    goto :goto_0

    .line 782
    :cond_0
    invoke-virtual {v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Lcom/termux/app/ux/UxSmartFlow;->str(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 783
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_1

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 784
    goto :goto_0

    .line 786
    :cond_1
    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    move v2, p1

    move v3, p2

    invoke-direct/range {v0 .. v6}, Lcom/termux/app/ux/UxSmartFlow;->scanAt(Landroid/view/accessibility/AccessibilityNodeInfo;IILcom/termux/app/ux/UxSmartFlow$Holder;II)V

    .line 787
    goto :goto_0

    .line 788
    :cond_2
    iget-object p1, v4, Lcom/termux/app/ux/UxSmartFlow$Holder;->node:Landroid/view/accessibility/AccessibilityNodeInfo;

    return-object p1
.end method

.method private onGestureCaptured(FFFFIZ)V
    .locals 2

    .line 510
    new-instance v0, Lcom/termux/app/ux/UxSmartStore$Step;

    .line 511
    invoke-direct {v0, p6}, Lcom/termux/app/ux/UxSmartStore$Step;-><init>(I)V

    .line 512
    invoke-direct {p0}, Lcom/termux/app/ux/UxSmartFlow;->curPkg()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/termux/app/ux/UxSmartStore$Step;->pkg:Ljava/lang/String;

    .line 513
    iget-object v1, p0, Lcom/termux/app/ux/UxSmartFlow;->curWin:Ljava/lang/String;

    iput-object v1, v0, Lcom/termux/app/ux/UxSmartStore$Step;->win:Ljava/lang/String;

    .line 514
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    iput p1, v0, Lcom/termux/app/ux/UxSmartStore$Step;->x:I

    .line 515
    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p1

    iput p1, v0, Lcom/termux/app/ux/UxSmartStore$Step;->y:I

    .line 516
    if-eqz p6, :cond_0

    .line 517
    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result p1

    iput p1, v0, Lcom/termux/app/ux/UxSmartStore$Step;->x2:I

    .line 518
    invoke-static {p4}, Ljava/lang/Math;->round(F)I

    move-result p1

    iput p1, v0, Lcom/termux/app/ux/UxSmartStore$Step;->y2:I

    .line 519
    const/16 p1, 0xbb8

    invoke-static {p1, p5}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/16 p2, 0x50

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, v0, Lcom/termux/app/ux/UxSmartStore$Step;->dur:I

    .line 521
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    .line 522
    iget-object p3, p0, Lcom/termux/app/ux/UxSmartFlow;->recSteps:Ljava/util/List;

    invoke-interface {p3}, Ljava/util/List;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_1

    const/16 p3, 0x258

    goto :goto_0

    :cond_1
    iget-wide p3, p0, Lcom/termux/app/ux/UxSmartFlow;->lastStepAt:J

    sub-long p3, p1, p3

    long-to-int p4, p3

    invoke-static {p4}, Lcom/termux/app/ux/UxSmartFlow;->clampDelay(I)I

    move-result p3

    :goto_0
    iput p3, v0, Lcom/termux/app/ux/UxSmartStore$Step;->delay:I

    .line 523
    iput-wide p1, p0, Lcom/termux/app/ux/UxSmartFlow;->lastStepAt:J

    .line 524
    iget-object p1, p0, Lcom/termux/app/ux/UxSmartFlow;->recSteps:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 525
    iget-object p1, p0, Lcom/termux/app/ux/UxSmartFlow;->recPkg:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-nez p1, :cond_2

    .line 526
    iget-object p1, v0, Lcom/termux/app/ux/UxSmartStore$Step;->pkg:Ljava/lang/String;

    iput-object p1, p0, Lcom/termux/app/ux/UxSmartFlow;->recPkg:Ljava/lang/String;

    .line 528
    :cond_2
    invoke-direct {p0}, Lcom/termux/app/ux/UxSmartFlow;->removeGestureLayer()V

    .line 529
    invoke-direct {p0}, Lcom/termux/app/ux/UxSmartFlow;->showRecBarAgain()V

    .line 530
    invoke-direct {p0}, Lcom/termux/app/ux/UxSmartFlow;->updateRecBar()V

    .line 531
    return-void
.end method

.method private pickSnap(IILjava/lang/String;)Lcom/termux/app/ux/UxSmartFlow$Snap;
    .locals 19

    .line 331
    nop

    .line 332
    nop

    .line 333
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/termux/app/ux/UxSmartFlow;->snaps:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    const-wide v3, 0x7fefffffffffffffL    # Double.MAX_VALUE

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/termux/app/ux/UxSmartFlow$Snap;

    .line 334
    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_0

    iget-object v6, v5, Lcom/termux/app/ux/UxSmartFlow$Snap;->pkg:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_0

    iget-object v6, v5, Lcom/termux/app/ux/UxSmartFlow$Snap;->pkg:Ljava/lang/String;

    move-object/from16 v7, p3

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1

    .line 335
    move/from16 v8, p1

    move/from16 v9, p2

    move-object v6, v1

    goto/16 :goto_3

    .line 334
    :cond_0
    move-object/from16 v7, p3

    .line 337
    :cond_1
    iget v6, v5, Lcom/termux/app/ux/UxSmartFlow$Snap;->r:I

    iget v8, v5, Lcom/termux/app/ux/UxSmartFlow$Snap;->l:I

    sub-int/2addr v6, v8

    .line 338
    iget v8, v5, Lcom/termux/app/ux/UxSmartFlow$Snap;->b:I

    iget v9, v5, Lcom/termux/app/ux/UxSmartFlow$Snap;->t:I

    sub-int/2addr v8, v9

    .line 339
    if-lez v6, :cond_9

    if-gtz v8, :cond_2

    .line 340
    move/from16 v8, p1

    move/from16 v9, p2

    move-object v6, v1

    goto/16 :goto_3

    .line 342
    :cond_2
    iget v9, v5, Lcom/termux/app/ux/UxSmartFlow$Snap;->l:I

    int-to-double v9, v9

    int-to-double v11, v6

    const-wide/high16 v13, 0x4000000000000000L    # 2.0

    div-double/2addr v11, v13

    add-double/2addr v9, v11

    .line 343
    iget v6, v5, Lcom/termux/app/ux/UxSmartFlow$Snap;->t:I

    move-wide v15, v13

    int-to-double v13, v6

    move-object v6, v1

    int-to-double v0, v8

    div-double/2addr v0, v15

    add-double/2addr v13, v0

    .line 344
    move/from16 v8, p1

    move-wide v15, v0

    int-to-double v0, v8

    sub-double/2addr v9, v0

    invoke-static {v9, v10}, Ljava/lang/Math;->abs(D)D

    move-result-wide v0

    .line 345
    move/from16 v9, p2

    move-wide/from16 v17, v0

    int-to-double v0, v9

    sub-double/2addr v13, v0

    invoke-static {v13, v14}, Ljava/lang/Math;->abs(D)D

    move-result-wide v0

    .line 347
    const-wide v13, 0x406b800000000000L    # 220.0

    add-double/2addr v11, v13

    cmpl-double v10, v17, v11

    if-gtz v10, :cond_a

    const-wide v10, 0x4056800000000000L    # 90.0

    add-double/2addr v10, v15

    cmpl-double v12, v0, v10

    if-lez v12, :cond_3

    .line 348
    goto :goto_3

    .line 350
    :cond_3
    const-wide/high16 v10, 0x3fe0000000000000L    # 0.5

    mul-double v10, v10, v17

    add-double/2addr v0, v10

    .line 355
    iget-object v10, v5, Lcom/termux/app/ux/UxSmartFlow$Snap;->viewId:Ljava/lang/String;

    invoke-virtual {v10}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v10

    .line 356
    const-string v11, "/title"

    invoke-virtual {v10, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_6

    const-string v11, ":id/title"

    invoke-virtual {v10, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_6

    const-string v11, "_title"

    invoke-virtual {v10, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_4

    goto :goto_1

    .line 358
    :cond_4
    const-string v11, "/summary"

    invoke-virtual {v10, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_5

    const-string v11, "_summary"

    invoke-virtual {v10, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_5

    .line 359
    const-string v11, "/description"

    invoke-virtual {v10, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_7

    .line 360
    :cond_5
    const-wide/high16 v10, 0x404e000000000000L    # 60.0

    add-double/2addr v0, v10

    goto :goto_2

    .line 357
    :cond_6
    :goto_1
    const-wide/high16 v10, 0x405e000000000000L    # 120.0

    sub-double/2addr v0, v10

    .line 362
    :cond_7
    :goto_2
    cmpg-double v10, v0, v3

    if-gez v10, :cond_8

    .line 363
    nop

    .line 364
    move-wide v3, v0

    move-object v2, v5

    .line 366
    :cond_8
    move-object/from16 v0, p0

    move-object v1, v6

    goto/16 :goto_0

    .line 339
    :cond_9
    move/from16 v8, p1

    move/from16 v9, p2

    move-object v6, v1

    .line 333
    :cond_a
    :goto_3
    move-object/from16 v0, p0

    move-object v1, v6

    goto/16 :goto_0

    .line 367
    :cond_b
    return-object v2
.end method

.method private recordClick(Landroid/view/accessibility/AccessibilityEvent;)V
    .locals 6

    .line 371
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v0

    .line 372
    if-nez v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    .line 375
    :goto_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_a

    iget-object v1, p0, Lcom/termux/app/ux/UxSmartFlow;->ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto/16 :goto_3

    .line 378
    :cond_1
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getSource()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p1

    .line 379
    if-nez p1, :cond_2

    .line 380
    return-void

    .line 382
    :cond_2
    new-instance v1, Lcom/termux/app/ux/UxSmartStore$Step;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/termux/app/ux/UxSmartStore$Step;-><init>(I)V

    .line 383
    iput-object v0, v1, Lcom/termux/app/ux/UxSmartStore$Step;->pkg:Ljava/lang/String;

    .line 384
    iget-object v3, p0, Lcom/termux/app/ux/UxSmartFlow;->curWin:Ljava/lang/String;

    iput-object v3, v1, Lcom/termux/app/ux/UxSmartStore$Step;->win:Ljava/lang/String;

    .line 385
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getViewIdResourceName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/termux/app/ux/UxSmartFlow;->str(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v1, Lcom/termux/app/ux/UxSmartStore$Step;->viewId:Ljava/lang/String;

    .line 386
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-static {v3}, Lcom/termux/app/ux/UxSmartFlow;->str(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v1, Lcom/termux/app/ux/UxSmartStore$Step;->text:Ljava/lang/String;

    .line 387
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-static {v3}, Lcom/termux/app/ux/UxSmartFlow;->str(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v1, Lcom/termux/app/ux/UxSmartStore$Step;->desc:Ljava/lang/String;

    .line 388
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getClassName()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-static {v3}, Lcom/termux/app/ux/UxSmartFlow;->str(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v1, Lcom/termux/app/ux/UxSmartStore$Step;->cls:Ljava/lang/String;

    .line 389
    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    .line 390
    invoke-virtual {p1, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 391
    invoke-virtual {v3}, Landroid/graphics/Rect;->centerX()I

    move-result p1

    iput p1, v1, Lcom/termux/app/ux/UxSmartStore$Step;->x:I

    .line 392
    invoke-virtual {v3}, Landroid/graphics/Rect;->centerY()I

    move-result p1

    iput p1, v1, Lcom/termux/app/ux/UxSmartStore$Step;->y:I

    .line 395
    iget p1, v1, Lcom/termux/app/ux/UxSmartStore$Step;->x:I

    iget v3, v1, Lcom/termux/app/ux/UxSmartStore$Step;->y:I

    invoke-direct {p0, p1, v3, v0}, Lcom/termux/app/ux/UxSmartFlow;->pickSnap(IILjava/lang/String;)Lcom/termux/app/ux/UxSmartFlow$Snap;

    move-result-object p1

    .line 396
    if-eqz p1, :cond_5

    iget-object v3, p1, Lcom/termux/app/ux/UxSmartFlow$Snap;->viewId:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-gtz v3, :cond_3

    iget-object v3, p1, Lcom/termux/app/ux/UxSmartFlow$Snap;->text:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-gtz v3, :cond_3

    iget-object v3, p1, Lcom/termux/app/ux/UxSmartFlow$Snap;->desc:Ljava/lang/String;

    .line 397
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_5

    .line 398
    :cond_3
    iget-object v3, p1, Lcom/termux/app/ux/UxSmartFlow$Snap;->viewId:Ljava/lang/String;

    iput-object v3, v1, Lcom/termux/app/ux/UxSmartStore$Step;->viewId:Ljava/lang/String;

    .line 399
    iget-object v3, p1, Lcom/termux/app/ux/UxSmartFlow$Snap;->text:Ljava/lang/String;

    iput-object v3, v1, Lcom/termux/app/ux/UxSmartStore$Step;->text:Ljava/lang/String;

    .line 400
    iget-object v3, p1, Lcom/termux/app/ux/UxSmartFlow$Snap;->desc:Ljava/lang/String;

    iput-object v3, v1, Lcom/termux/app/ux/UxSmartStore$Step;->desc:Ljava/lang/String;

    .line 401
    iget-object v3, p1, Lcom/termux/app/ux/UxSmartFlow$Snap;->cls:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_4

    iget-object v3, p1, Lcom/termux/app/ux/UxSmartFlow$Snap;->cls:Ljava/lang/String;

    goto :goto_1

    :cond_4
    iget-object v3, v1, Lcom/termux/app/ux/UxSmartStore$Step;->cls:Ljava/lang/String;

    :goto_1
    iput-object v3, v1, Lcom/termux/app/ux/UxSmartStore$Step;->cls:Ljava/lang/String;

    .line 402
    iget-object v3, p1, Lcom/termux/app/ux/UxSmartFlow$Snap;->win:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_5

    .line 403
    iget-object p1, p1, Lcom/termux/app/ux/UxSmartFlow$Snap;->win:Ljava/lang/String;

    iput-object p1, v1, Lcom/termux/app/ux/UxSmartStore$Step;->win:Ljava/lang/String;

    .line 406
    :cond_5
    iget-object p1, v1, Lcom/termux/app/ux/UxSmartStore$Step;->viewId:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-nez p1, :cond_6

    iget-object p1, v1, Lcom/termux/app/ux/UxSmartStore$Step;->text:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-nez p1, :cond_6

    iget-object p1, v1, Lcom/termux/app/ux/UxSmartStore$Step;->desc:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-nez p1, :cond_6

    .line 410
    iget p1, v1, Lcom/termux/app/ux/UxSmartStore$Step;->x:I

    iget v3, v1, Lcom/termux/app/ux/UxSmartStore$Step;->y:I

    invoke-direct {p0, p1, v3, v0}, Lcom/termux/app/ux/UxSmartFlow;->nodeAt(IILjava/lang/String;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p1

    .line 411
    if-eqz p1, :cond_6

    .line 412
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getViewIdResourceName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/termux/app/ux/UxSmartFlow;->str(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v1, Lcom/termux/app/ux/UxSmartStore$Step;->viewId:Ljava/lang/String;

    .line 413
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-static {v3}, Lcom/termux/app/ux/UxSmartFlow;->str(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v1, Lcom/termux/app/ux/UxSmartStore$Step;->text:Ljava/lang/String;

    .line 414
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-static {v3}, Lcom/termux/app/ux/UxSmartFlow;->str(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v1, Lcom/termux/app/ux/UxSmartStore$Step;->desc:Ljava/lang/String;

    .line 415
    iget-object v3, v1, Lcom/termux/app/ux/UxSmartStore$Step;->text:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_6

    iget-object v3, v1, Lcom/termux/app/ux/UxSmartStore$Step;->desc:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_6

    .line 416
    invoke-direct {p0, p1, v2}, Lcom/termux/app/ux/UxSmartFlow;->nearbyLabel(Landroid/view/accessibility/AccessibilityNodeInfo;I)Ljava/lang/String;

    move-result-object p1

    .line 417
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_6

    .line 418
    iput-object p1, v1, Lcom/termux/app/ux/UxSmartStore$Step;->text:Ljava/lang/String;

    .line 423
    :cond_6
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 424
    iget-object p1, p0, Lcom/termux/app/ux/UxSmartFlow;->recSteps:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_7

    const/16 p1, 0x258

    goto :goto_2

    :cond_7
    iget-wide v4, p0, Lcom/termux/app/ux/UxSmartFlow;->lastStepAt:J

    sub-long v4, v2, v4

    long-to-int p1, v4

    invoke-static {p1}, Lcom/termux/app/ux/UxSmartFlow;->clampDelay(I)I

    move-result p1

    :goto_2
    iput p1, v1, Lcom/termux/app/ux/UxSmartStore$Step;->delay:I

    .line 425
    invoke-direct {p0, v1, v2, v3}, Lcom/termux/app/ux/UxSmartFlow;->isDuplicate(Lcom/termux/app/ux/UxSmartStore$Step;J)Z

    move-result p1

    if-eqz p1, :cond_8

    .line 426
    return-void

    .line 428
    :cond_8
    iput-wide v2, p0, Lcom/termux/app/ux/UxSmartFlow;->lastStepAt:J

    .line 429
    iget-object p1, p0, Lcom/termux/app/ux/UxSmartFlow;->recSteps:Ljava/util/List;

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 430
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "record "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {v1}, Lcom/termux/app/ux/UxSmartStore$Step;->describe()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " win="

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v2, v1, Lcom/termux/app/ux/UxSmartStore$Step;->win:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " sel="

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {v1}, Lcom/termux/app/ux/UxSmartStore$Step;->selector()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "UxSmart"

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 431
    iget-object p1, p0, Lcom/termux/app/ux/UxSmartFlow;->recPkg:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-nez p1, :cond_9

    .line 432
    iput-object v0, p0, Lcom/termux/app/ux/UxSmartFlow;->recPkg:Ljava/lang/String;

    .line 434
    :cond_9
    invoke-direct {p0}, Lcom/termux/app/ux/UxSmartFlow;->updateRecBar()V

    .line 435
    return-void

    .line 376
    :cond_a
    :goto_3
    return-void
.end method

.method private removeGestureLayer()V
    .locals 1

    .line 539
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartFlow;->gestureLayer:Landroid/view/View;

    if-eqz v0, :cond_0

    .line 540
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartFlow;->gestureLayer:Landroid/view/View;

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxSmartFlow;->removeView(Landroid/view/View;)V

    .line 541
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/termux/app/ux/UxSmartFlow;->gestureLayer:Landroid/view/View;

    .line 543
    :cond_0
    return-void
.end method

.method private removePlayBar()V
    .locals 1

    .line 1193
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartFlow;->playBar:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    .line 1194
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartFlow;->playBar:Landroid/widget/LinearLayout;

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxSmartFlow;->removeView(Landroid/view/View;)V

    .line 1195
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/termux/app/ux/UxSmartFlow;->playBar:Landroid/widget/LinearLayout;

    .line 1196
    iput-object v0, p0, Lcom/termux/app/ux/UxSmartFlow;->playText:Landroid/widget/TextView;

    .line 1198
    :cond_0
    return-void
.end method

.method private removeRecBar()V
    .locals 1

    .line 1139
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartFlow;->recBar:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    .line 1140
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartFlow;->recBar:Landroid/widget/LinearLayout;

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxSmartFlow;->removeView(Landroid/view/View;)V

    .line 1141
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/termux/app/ux/UxSmartFlow;->recBar:Landroid/widget/LinearLayout;

    .line 1142
    iput-object v0, p0, Lcom/termux/app/ux/UxSmartFlow;->recCount:Landroid/widget/TextView;

    .line 1144
    :cond_0
    return-void
.end method

.method private removeView(Landroid/view/View;)V
    .locals 1

    .line 1272
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartFlow;->wm:Landroid/view/WindowManager;

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1273
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartFlow;->wm:Landroid/view/WindowManager;

    invoke-interface {v0, p1}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1276
    :cond_0
    goto :goto_0

    .line 1275
    :catchall_0
    move-exception p1

    .line 1277
    :goto_0
    return-void
.end method

.method private retry(Lcom/termux/app/ux/UxSmartStore$Step;J)V
    .locals 2

    .line 729
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartFlow;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/termux/app/ux/UxSmartFlow$3;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/termux/app/ux/UxSmartFlow$3;-><init>(Lcom/termux/app/ux/UxSmartFlow;Lcom/termux/app/ux/UxSmartStore$Step;J)V

    const-wide/16 p1, 0xfa

    invoke-virtual {v0, v1, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 735
    return-void
.end method

.method private roots()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/view/accessibility/AccessibilityNodeInfo;",
            ">;"
        }
    .end annotation

    .line 894
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 896
    :try_start_0
    iget-object v1, p0, Lcom/termux/app/ux/UxSmartFlow;->svc:Lcom/termux/app/ux/UxClickService;

    invoke-virtual {v1}, Lcom/termux/app/ux/UxClickService;->getWindows()Ljava/util/List;

    move-result-object v1

    .line 897
    if-eqz v1, :cond_2

    .line 898
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/accessibility/AccessibilityWindowInfo;

    .line 899
    if-nez v2, :cond_0

    const/4 v2, 0x0

    goto :goto_1

    :cond_0
    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityWindowInfo;->getRoot()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v2

    .line 900
    :goto_1
    if-eqz v2, :cond_1

    .line 901
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 903
    :cond_1
    goto :goto_0

    .line 906
    :cond_2
    goto :goto_2

    .line 905
    :catchall_0
    move-exception v1

    .line 908
    :goto_2
    :try_start_1
    iget-object v1, p0, Lcom/termux/app/ux/UxSmartFlow;->svc:Lcom/termux/app/ux/UxClickService;

    invoke-virtual {v1}, Lcom/termux/app/ux/UxClickService;->getRootInActiveWindow()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v1

    .line 909
    if-eqz v1, :cond_3

    .line 910
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 913
    :cond_3
    goto :goto_3

    .line 912
    :catchall_1
    move-exception v1

    .line 914
    :goto_3
    return-object v0
.end method

.method private safeFindById(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/accessibility/AccessibilityNodeInfo;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Landroid/view/accessibility/AccessibilityNodeInfo;",
            ">;"
        }
    .end annotation

    .line 919
    :try_start_0
    invoke-virtual {p1, p2}, Landroid/view/accessibility/AccessibilityNodeInfo;->findAccessibilityNodeInfosByViewId(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    .line 920
    if-nez p1, :cond_0

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-object p1

    .line 921
    :catchall_0
    move-exception p1

    .line 922
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method private safeFindByText(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/accessibility/AccessibilityNodeInfo;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Landroid/view/accessibility/AccessibilityNodeInfo;",
            ">;"
        }
    .end annotation

    .line 928
    :try_start_0
    invoke-virtual {p1, p2}, Landroid/view/accessibility/AccessibilityNodeInfo;->findAccessibilityNodeInfosByText(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    .line 929
    if-nez p1, :cond_0

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-object p1

    .line 930
    :catchall_0
    move-exception p1

    .line 931
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method private scanAt(Landroid/view/accessibility/AccessibilityNodeInfo;IILcom/termux/app/ux/UxSmartFlow$Holder;II)V
    .locals 15

    .line 797
    move-object/from16 v0, p1

    move-object/from16 v5, p4

    move/from16 v8, p5

    move/from16 v9, p6

    if-eqz v0, :cond_5

    const/16 v1, 0x1e

    if-gt v8, v1, :cond_5

    const/16 v1, 0x320

    if-le v9, v1, :cond_0

    goto/16 :goto_3

    .line 800
    :cond_0
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    .line 801
    invoke-virtual {v0, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 802
    move/from16 v3, p2

    move/from16 v4, p3

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Rect;->contains(II)Z

    move-result v2

    .line 803
    const/4 v6, 0x0

    const/4 v10, 0x1

    if-eqz v2, :cond_3

    .line 804
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-static {v2}, Lcom/termux/app/ux/UxSmartFlow;->str(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-gtz v2, :cond_2

    .line 805
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-static {v2}, Lcom/termux/app/ux/UxSmartFlow;->str(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-gtz v2, :cond_2

    .line 806
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getViewIdResourceName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/termux/app/ux/UxSmartFlow;->str(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v2, 0x1

    .line 807
    :goto_1
    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v7

    int-to-long v11, v7

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    int-to-long v13, v1

    mul-long v11, v11, v13

    .line 808
    if-eqz v2, :cond_3

    const-wide/16 v1, 0x0

    cmp-long v7, v11, v1

    if-lez v7, :cond_3

    iget-wide v1, v5, Lcom/termux/app/ux/UxSmartFlow$Holder;->area:J

    cmp-long v7, v11, v1

    if-gez v7, :cond_3

    .line 809
    iput-wide v11, v5, Lcom/termux/app/ux/UxSmartFlow$Holder;->area:J

    .line 810
    iput-object v0, v5, Lcom/termux/app/ux/UxSmartFlow$Holder;->node:Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 813
    :cond_3
    const/4 v11, 0x0

    :goto_2
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChildCount()I

    move-result v1

    if-ge v11, v1, :cond_4

    .line 814
    invoke-virtual {v0, v11}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChild(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v2

    add-int/lit8 v6, v8, 0x1

    add-int/lit8 v7, v9, 0x1

    move-object v1, p0

    invoke-direct/range {v1 .. v7}, Lcom/termux/app/ux/UxSmartFlow;->scanAt(Landroid/view/accessibility/AccessibilityNodeInfo;IILcom/termux/app/ux/UxSmartFlow$Holder;II)V

    .line 813
    add-int/lit8 v11, v11, 0x1

    move/from16 v3, p2

    move/from16 v4, p3

    move-object/from16 v5, p4

    goto :goto_2

    .line 816
    :cond_4
    return-void

    .line 798
    :cond_5
    :goto_3
    return-void
.end method

.method private scheduleSnapshot()V
    .locals 5

    .line 256
    iget-boolean v0, p0, Lcom/termux/app/ux/UxSmartFlow;->snapScheduled:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/termux/app/ux/UxSmartFlow;->recording:Z

    if-nez v0, :cond_0

    goto :goto_1

    .line 259
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/termux/app/ux/UxSmartFlow;->lastSnapAt:J

    sub-long/2addr v0, v2

    .line 260
    const-wide/16 v2, 0x96

    cmp-long v4, v0, v2

    if-ltz v4, :cond_1

    const-wide/16 v0, 0x0

    goto :goto_0

    :cond_1
    sub-long v0, v2, v0

    .line 261
    :goto_0
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/termux/app/ux/UxSmartFlow;->snapScheduled:Z

    .line 262
    iget-object v2, p0, Lcom/termux/app/ux/UxSmartFlow;->handler:Landroid/os/Handler;

    new-instance v3, Lcom/termux/app/ux/UxSmartFlow$1;

    invoke-direct {v3, p0}, Lcom/termux/app/ux/UxSmartFlow$1;-><init>(Lcom/termux/app/ux/UxSmartFlow;)V

    invoke-virtual {v2, v3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 272
    return-void

    .line 257
    :cond_2
    :goto_1
    return-void
.end method

.method private scoreNode(Landroid/view/accessibility/AccessibilityNodeInfo;Lcom/termux/app/ux/UxSmartStore$Step;)I
    .locals 4

    .line 855
    nop

    .line 856
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->isVisibleToUser()Z

    move-result v0

    if-nez v0, :cond_0

    .line 857
    const/16 v0, -0x64

    goto :goto_0

    .line 856
    :cond_0
    const/4 v0, 0x0

    .line 859
    :goto_0
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->isClickable()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 860
    add-int/lit8 v0, v0, 0x3

    .line 862
    :cond_1
    iget-object v1, p2, Lcom/termux/app/ux/UxSmartStore$Step;->viewId:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_2

    iget-object v1, p2, Lcom/termux/app/ux/UxSmartStore$Step;->viewId:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getViewIdResourceName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/termux/app/ux/UxSmartFlow;->str(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 863
    add-int/lit8 v0, v0, 0x28

    .line 865
    :cond_2
    iget-object v1, p2, Lcom/termux/app/ux/UxSmartStore$Step;->text:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_5

    .line 866
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-static {v1}, Lcom/termux/app/ux/UxSmartFlow;->str(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    .line 867
    iget-object v2, p2, Lcom/termux/app/ux/UxSmartStore$Step;->text:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 868
    add-int/lit8 v0, v0, 0x19

    goto :goto_1

    .line 869
    :cond_3
    iget-object v2, p2, Lcom/termux/app/ux/UxSmartStore$Step;->text:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 870
    add-int/lit8 v0, v0, 0xa

    goto :goto_1

    .line 871
    :cond_4
    iget-object v2, p2, Lcom/termux/app/ux/UxSmartStore$Step;->text:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_5

    .line 872
    add-int/lit8 v0, v0, 0x5

    .line 875
    :cond_5
    :goto_1
    iget-object v1, p2, Lcom/termux/app/ux/UxSmartStore$Step;->desc:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_6

    iget-object v1, p2, Lcom/termux/app/ux/UxSmartStore$Step;->desc:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-static {v2}, Lcom/termux/app/ux/UxSmartFlow;->str(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 876
    add-int/lit8 v0, v0, 0x12

    .line 878
    :cond_6
    iget-object v1, p2, Lcom/termux/app/ux/UxSmartStore$Step;->cls:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_7

    iget-object v1, p2, Lcom/termux/app/ux/UxSmartStore$Step;->cls:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getClassName()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-static {v2}, Lcom/termux/app/ux/UxSmartFlow;->str(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 879
    add-int/lit8 v0, v0, 0x4

    .line 881
    :cond_7
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    .line 882
    invoke-virtual {p1, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 883
    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result p1

    if-lez p1, :cond_a

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result p1

    if-gtz p1, :cond_8

    goto :goto_2

    .line 885
    :cond_8
    iget p1, p2, Lcom/termux/app/ux/UxSmartStore$Step;->x:I

    if-gtz p1, :cond_9

    iget p1, p2, Lcom/termux/app/ux/UxSmartStore$Step;->y:I

    if-lez p1, :cond_b

    .line 886
    :cond_9
    invoke-virtual {v1}, Landroid/graphics/Rect;->centerX()I

    move-result p1

    iget v2, p2, Lcom/termux/app/ux/UxSmartStore$Step;->x:I

    sub-int/2addr p1, v2

    int-to-double v2, p1

    invoke-virtual {v1}, Landroid/graphics/Rect;->centerY()I

    move-result p1

    iget p2, p2, Lcom/termux/app/ux/UxSmartStore$Step;->y:I

    sub-int/2addr p1, p2

    int-to-double p1, p1

    invoke-static {v2, v3, p1, p2}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide p1

    .line 888
    const-wide/high16 v1, 0x4044000000000000L    # 40.0

    div-double/2addr p1, v1

    const-wide/high16 v1, 0x4034000000000000L    # 20.0

    sub-double/2addr v1, p1

    const-wide/high16 p1, -0x3fcc000000000000L    # -20.0

    invoke-static {p1, p2, v1, v2}, Ljava/lang/Math;->max(DD)D

    move-result-wide p1

    double-to-int p1, p1

    add-int/2addr v0, p1

    goto :goto_3

    .line 884
    :cond_a
    :goto_2
    add-int/lit8 v0, v0, -0x32

    .line 890
    :cond_b
    :goto_3
    return v0
.end method

.method private setPlayText(Ljava/lang/String;)V
    .locals 3

    .line 1187
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartFlow;->playText:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 1188
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartFlow;->playText:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u25b6 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1190
    :cond_0
    return-void
.end method

.method private showPlayBar(Ljava/lang/String;)V
    .locals 5

    .line 1147
    invoke-direct {p0}, Lcom/termux/app/ux/UxSmartFlow;->removePlayBar()V

    .line 1148
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxSmartFlow;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1149
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1150
    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1151
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1152
    const v2, -0xdefece8

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1153
    const/high16 v2, 0x41b00000    # 22.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxSmartFlow;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1154
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1155
    const/high16 v1, 0x41600000    # 14.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxSmartFlow;->dp(F)I

    move-result v1

    const/high16 v2, 0x40e00000    # 7.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxSmartFlow;->dp(F)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxSmartFlow;->dp(F)I

    move-result v4

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxSmartFlow;->dp(F)I

    move-result v2

    invoke-virtual {v0, v1, v3, v4, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1157
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/termux/app/ux/UxSmartFlow;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/termux/app/ux/UxSmartFlow;->playText:Landroid/widget/TextView;

    .line 1158
    iget-object v1, p0, Lcom/termux/app/ux/UxSmartFlow;->playText:Landroid/widget/TextView;

    const/high16 v2, 0x41400000    # 12.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1159
    iget-object v1, p0, Lcom/termux/app/ux/UxSmartFlow;->playText:Landroid/widget/TextView;

    const v2, -0x1a1815

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1160
    iget-object v1, p0, Lcom/termux/app/ux/UxSmartFlow;->playText:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u25b6 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1161
    iget-object p1, p0, Lcom/termux/app/ux/UxSmartFlow;->playText:Landroid/widget/TextView;

    const/high16 v1, 0x43520000    # 210.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxSmartFlow;->dp(F)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setMaxWidth(I)V

    .line 1162
    iget-object p1, p0, Lcom/termux/app/ux/UxSmartFlow;->playText:Landroid/widget/TextView;

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1163
    iget-object p1, p0, Lcom/termux/app/ux/UxSmartFlow;->playText:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1165
    new-instance p1, Lcom/termux/app/ux/UxSmartFlow$9;

    invoke-direct {p1, p0}, Lcom/termux/app/ux/UxSmartFlow$9;-><init>(Lcom/termux/app/ux/UxSmartFlow;)V

    const-string v1, "\u505c\u6b62"

    invoke-direct {p0, v1, p1}, Lcom/termux/app/ux/UxSmartFlow;->barButton(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1172
    const/4 p1, -0x2

    invoke-direct {p0, p1, p1}, Lcom/termux/app/ux/UxSmartFlow;->baseLp(II)Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    .line 1174
    const/16 v1, 0x31

    iput v1, p1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 1175
    const/high16 v1, 0x428c0000    # 70.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxSmartFlow;->dp(F)I

    move-result v1

    iput v1, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 1176
    invoke-direct {p0, v0, p1}, Lcom/termux/app/ux/UxSmartFlow;->enableDrag(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;)V

    .line 1178
    :try_start_0
    invoke-direct {p0, v0, p1}, Lcom/termux/app/ux/UxSmartFlow;->addView(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1182
    nop

    .line 1183
    iput-object v0, p0, Lcom/termux/app/ux/UxSmartFlow;->playBar:Landroid/widget/LinearLayout;

    .line 1184
    return-void

    .line 1179
    :catchall_0
    move-exception p1

    .line 1180
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u8fd0\u884c\u6761\u65e0\u6cd5\u663e\u793a\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSmartFlow;->toast(Ljava/lang/String;)V

    .line 1181
    return-void
.end method

.method private showRecBar()V
    .locals 5

    .line 1038
    invoke-direct {p0}, Lcom/termux/app/ux/UxSmartFlow;->removeRecBar()V

    .line 1039
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxSmartFlow;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1040
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1041
    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1042
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1043
    const v2, -0xdefece8

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1044
    const/high16 v2, 0x41b00000    # 22.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxSmartFlow;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1045
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1046
    const/high16 v1, 0x41600000    # 14.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxSmartFlow;->dp(F)I

    move-result v1

    const/high16 v2, 0x40e00000    # 7.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxSmartFlow;->dp(F)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxSmartFlow;->dp(F)I

    move-result v4

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxSmartFlow;->dp(F)I

    move-result v2

    invoke-virtual {v0, v1, v3, v4, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1048
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/termux/app/ux/UxSmartFlow;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/termux/app/ux/UxSmartFlow;->recCount:Landroid/widget/TextView;

    .line 1049
    iget-object v1, p0, Lcom/termux/app/ux/UxSmartFlow;->recCount:Landroid/widget/TextView;

    const/high16 v2, 0x41400000    # 12.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1050
    iget-object v1, p0, Lcom/termux/app/ux/UxSmartFlow;->recCount:Landroid/widget/TextView;

    const v2, -0x1a1815

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1051
    iget-object v1, p0, Lcom/termux/app/ux/UxSmartFlow;->recCount:Landroid/widget/TextView;

    const-string v2, "\u25cf \u5f55\u5236\u4e2d 0 \u6b65"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1052
    iget-object v1, p0, Lcom/termux/app/ux/UxSmartFlow;->recCount:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1054
    new-instance v1, Lcom/termux/app/ux/UxSmartFlow$4;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxSmartFlow$4;-><init>(Lcom/termux/app/ux/UxSmartFlow;)V

    const-string v2, "\u8bb0\u624b\u52bf"

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/UxSmartFlow;->barButton(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1060
    new-instance v1, Lcom/termux/app/ux/UxSmartFlow$5;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxSmartFlow$5;-><init>(Lcom/termux/app/ux/UxSmartFlow;)V

    const-string v2, "\u8fd4\u56de"

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/UxSmartFlow;->barButton(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1078
    new-instance v1, Lcom/termux/app/ux/UxSmartFlow$6;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxSmartFlow$6;-><init>(Lcom/termux/app/ux/UxSmartFlow;)V

    const-string v2, "\u7b49 2s"

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/UxSmartFlow;->barButton(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1093
    new-instance v1, Lcom/termux/app/ux/UxSmartFlow$7;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxSmartFlow$7;-><init>(Lcom/termux/app/ux/UxSmartFlow;)V

    const-string v2, "\u5b8c\u6210"

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/UxSmartFlow;->barButton(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1099
    new-instance v1, Lcom/termux/app/ux/UxSmartFlow$8;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxSmartFlow$8;-><init>(Lcom/termux/app/ux/UxSmartFlow;)V

    const-string v2, "\u53d6\u6d88"

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/UxSmartFlow;->barButton(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1106
    const/4 v1, -0x2

    invoke-direct {p0, v1, v1}, Lcom/termux/app/ux/UxSmartFlow;->baseLp(II)Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    .line 1108
    const/16 v2, 0x31

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 1109
    const/high16 v2, 0x428c0000    # 70.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxSmartFlow;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 1110
    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxSmartFlow;->enableDrag(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;)V

    .line 1112
    :try_start_0
    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxSmartFlow;->addView(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1116
    nop

    .line 1117
    iput-object v0, p0, Lcom/termux/app/ux/UxSmartFlow;->recBar:Landroid/widget/LinearLayout;

    .line 1118
    return-void

    .line 1113
    :catchall_0
    move-exception v0

    .line 1114
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5f55\u5236\u6761\u65e0\u6cd5\u663e\u793a\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxSmartFlow;->toast(Ljava/lang/String;)V

    .line 1115
    return-void
.end method

.method private showRecBarAgain()V
    .locals 2

    .line 1127
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartFlow;->recBar:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    .line 1128
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartFlow;->recBar:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1130
    :cond_0
    return-void
.end method

.method private static str(Ljava/lang/CharSequence;)Ljava/lang/String;
    .locals 0

    .line 1291
    if-nez p0, :cond_0

    const-string p0, ""

    goto :goto_0

    :cond_0
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method private takeSnapshot()V
    .locals 8

    .line 275
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 276
    invoke-direct {p0}, Lcom/termux/app/ux/UxSmartFlow;->roots()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 277
    if-nez v1, :cond_0

    .line 278
    goto :goto_0

    .line 280
    :cond_0
    invoke-virtual {v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Lcom/termux/app/ux/UxSmartFlow;->str(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    .line 281
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartFlow;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 282
    goto :goto_0

    .line 284
    :cond_1
    iget-object v3, p0, Lcom/termux/app/ux/UxSmartFlow;->curWin:Ljava/lang/String;

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/termux/app/ux/UxSmartFlow;->collectSnaps(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;II)V

    .line 285
    goto :goto_0

    .line 286
    :cond_2
    move-object v0, p0

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    .line 287
    iget-object v1, v0, Lcom/termux/app/ux/UxSmartFlow;->snaps:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 288
    iget-object v1, v0, Lcom/termux/app/ux/UxSmartFlow;->snaps:Ljava/util/List;

    invoke-interface {v1, v4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 289
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/termux/app/ux/UxSmartFlow;->lastSnapAt:J

    .line 291
    :cond_3
    return-void
.end method

.method private tap(II)Z
    .locals 1

    .line 994
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    .line 995
    int-to-float p1, p1

    int-to-float p2, p2

    invoke-virtual {v0, p1, p2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 996
    const/16 p1, 0x3c

    invoke-direct {p0, v0, p1}, Lcom/termux/app/ux/UxSmartFlow;->dispatch(Landroid/graphics/Path;I)Z

    move-result p1

    return p1
.end method

.method private timeoutOf(Lcom/termux/app/ux/UxSmartStore$Step;)I
    .locals 1

    .line 655
    iget v0, p1, Lcom/termux/app/ux/UxSmartStore$Step;->timeout:I

    if-lez v0, :cond_0

    .line 656
    iget p1, p1, Lcom/termux/app/ux/UxSmartStore$Step;->timeout:I

    return p1

    .line 658
    :cond_0
    iget-object p1, p0, Lcom/termux/app/ux/UxSmartFlow;->curTask:Lcom/termux/app/ux/UxSmartStore$Task;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/termux/app/ux/UxSmartFlow;->curTask:Lcom/termux/app/ux/UxSmartStore$Task;

    iget p1, p1, Lcom/termux/app/ux/UxSmartStore$Task;->timeout:I

    if-lez p1, :cond_1

    iget-object p1, p0, Lcom/termux/app/ux/UxSmartFlow;->curTask:Lcom/termux/app/ux/UxSmartStore$Task;

    iget p1, p1, Lcom/termux/app/ux/UxSmartStore$Task;->timeout:I

    goto :goto_0

    :cond_1
    const/16 p1, 0x1770

    :goto_0
    return p1
.end method

.method private toast(Ljava/lang/String;)V
    .locals 2

    .line 1281
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartFlow;->ctx:Landroid/content/Context;

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1283
    goto :goto_0

    .line 1282
    :catchall_0
    move-exception p1

    .line 1284
    :goto_0
    return-void
.end method

.method private updateRecBar()V
    .locals 3

    .line 1133
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartFlow;->recCount:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 1134
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartFlow;->recCount:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u25cf \u5f55\u5236\u4e2d "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/termux/app/ux/UxSmartFlow;->recSteps:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u6b65"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1136
    :cond_0
    return-void
.end method

.method private static windowKeyOf(Landroid/view/accessibility/AccessibilityEvent;)Ljava/lang/String;
    .locals 3

    .line 1295
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityEvent;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v0

    const-string v1, ""

    if-nez v0, :cond_0

    move-object v0, v1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityEvent;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1296
    :goto_0
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityEvent;->getClassName()Ljava/lang/CharSequence;

    move-result-object v2

    if-nez v2, :cond_1

    move-object p0, v1

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityEvent;->getClassName()Ljava/lang/CharSequence;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1297
    :goto_1
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_2

    .line 1298
    return-object v1

    .line 1300
    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private windowMatches(Lcom/termux/app/ux/UxSmartStore$Step;)Z
    .locals 2

    .line 744
    iget-object v0, p1, Lcom/termux/app/ux/UxSmartStore$Step;->win:Ljava/lang/String;

    const/4 v1, 0x1

    if-eqz v0, :cond_3

    iget-object v0, p1, Lcom/termux/app/ux/UxSmartStore$Step;->win:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 747
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartFlow;->curWin:Ljava/lang/String;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/termux/app/ux/UxSmartFlow;->curWin:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 752
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartFlow;->curWin:Ljava/lang/String;

    iget-object p1, p1, Lcom/termux/app/ux/UxSmartStore$Step;->win:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1

    .line 750
    :cond_2
    :goto_0
    return v1

    .line 745
    :cond_3
    :goto_1
    return v1
.end method


# virtual methods
.method public captureGesture()V
    .locals 4

    .line 481
    iget-boolean v0, p0, Lcom/termux/app/ux/UxSmartFlow;->recording:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/termux/app/ux/UxSmartFlow;->gestureLayer:Landroid/view/View;

    if-eqz v0, :cond_0

    goto :goto_1

    .line 484
    :cond_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxSmartFlow;->hideRecBar()V

    .line 485
    new-instance v0, Lcom/termux/app/ux/UxSmartFlow$GestureCapture;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/UxSmartFlow$GestureCapture;-><init>(Lcom/termux/app/ux/UxSmartFlow;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxSmartFlow;->gestureLayer:Landroid/view/View;

    .line 486
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartFlow;->ctx:Landroid/content/Context;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickOverlay;->realScreenSize(Landroid/content/Context;)[I

    move-result-object v0

    .line 487
    const/4 v1, 0x0

    aget v2, v0, v1

    const/4 v3, 0x1

    aget v0, v0, v3

    invoke-direct {p0, v2, v0}, Lcom/termux/app/ux/UxSmartFlow;->baseLp(II)Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 488
    const v2, 0x800033

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 489
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 490
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 491
    iget v2, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    or-int/lit16 v2, v2, 0x200

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 492
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1e

    if-lt v2, v3, :cond_1

    .line 494
    :try_start_0
    invoke-virtual {v0, v1}, Landroid/view/WindowManager$LayoutParams;->setFitInsetsTypes(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 496
    goto :goto_0

    .line 495
    :catchall_0
    move-exception v1

    .line 499
    :cond_1
    :goto_0
    :try_start_1
    iget-object v1, p0, Lcom/termux/app/ux/UxSmartFlow;->gestureLayer:Landroid/view/View;

    invoke-direct {p0, v1, v0}, Lcom/termux/app/ux/UxSmartFlow;->addView(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 505
    nop

    .line 506
    const-string v0, "\u5728\u5c4f\u5e55\u4e0a\u70b9\u4e00\u4e0b\u6216\u5212\u4e00\u4e0b"

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxSmartFlow;->toast(Ljava/lang/String;)V

    .line 507
    return-void

    .line 500
    :catchall_1
    move-exception v0

    .line 501
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/termux/app/ux/UxSmartFlow;->gestureLayer:Landroid/view/View;

    .line 502
    invoke-direct {p0}, Lcom/termux/app/ux/UxSmartFlow;->showRecBarAgain()V

    .line 503
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u624b\u52bf\u5c42\u65e0\u6cd5\u663e\u793a\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxSmartFlow;->toast(Ljava/lang/String;)V

    .line 504
    return-void

    .line 482
    :cond_2
    :goto_1
    return-void
.end method

.method public dispose()V
    .locals 1

    .line 1027
    iget-boolean v0, p0, Lcom/termux/app/ux/UxSmartFlow;->recording:Z

    if-eqz v0, :cond_0

    .line 1028
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/termux/app/ux/UxSmartFlow;->stopRecording(Z)V

    .line 1030
    :cond_0
    invoke-virtual {p0}, Lcom/termux/app/ux/UxSmartFlow;->stopPlay()V

    .line 1031
    invoke-direct {p0}, Lcom/termux/app/ux/UxSmartFlow;->removeRecBar()V

    .line 1032
    invoke-direct {p0}, Lcom/termux/app/ux/UxSmartFlow;->removeGestureLayer()V

    .line 1033
    return-void
.end method

.method public isBusy()Z
    .locals 1

    .line 148
    iget-boolean v0, p0, Lcom/termux/app/ux/UxSmartFlow;->recording:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/termux/app/ux/UxSmartFlow;->playing:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public isPlaying()Z
    .locals 1

    .line 144
    iget-boolean v0, p0, Lcom/termux/app/ux/UxSmartFlow;->playing:Z

    return v0
.end method

.method public isRecording()Z
    .locals 1

    .line 140
    iget-boolean v0, p0, Lcom/termux/app/ux/UxSmartFlow;->recording:Z

    return v0
.end method

.method public onEvent(Landroid/view/accessibility/AccessibilityEvent;)V
    .locals 4

    .line 221
    if-nez p1, :cond_0

    .line 222
    return-void

    .line 225
    :cond_0
    :try_start_0
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getEventType()I

    move-result v0

    const/4 v1, 0x1

    const/16 v2, 0x20

    if-ne v0, v2, :cond_3

    .line 226
    invoke-static {p1}, Lcom/termux/app/ux/UxSmartFlow;->windowKeyOf(Landroid/view/accessibility/AccessibilityEvent;)Ljava/lang/String;

    move-result-object v0

    .line 231
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getPackageName()Ljava/lang/CharSequence;

    move-result-object p1

    .line 232
    if-eqz p1, :cond_1

    iget-object v2, p0, Lcom/termux/app/ux/UxSmartFlow;->ctx:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    .line 233
    :goto_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_2

    if-nez v1, :cond_2

    .line 234
    iput-object v0, p0, Lcom/termux/app/ux/UxSmartFlow;->curWin:Ljava/lang/String;

    .line 236
    :cond_2
    return-void

    .line 238
    :cond_3
    iget-boolean v0, p0, Lcom/termux/app/ux/UxSmartFlow;->recording:Z

    if-nez v0, :cond_4

    .line 239
    return-void

    .line 241
    :cond_4
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getEventType()I

    move-result v0

    const/16 v3, 0x800

    if-eq v0, v3, :cond_7

    .line 242
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getEventType()I

    move-result v0

    if-ne v0, v2, :cond_5

    goto :goto_1

    .line 246
    :cond_5
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getEventType()I

    move-result v0

    if-eq v0, v1, :cond_6

    .line 247
    return-void

    .line 249
    :cond_6
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSmartFlow;->recordClick(Landroid/view/accessibility/AccessibilityEvent;)V

    .line 251
    goto :goto_2

    .line 243
    :cond_7
    :goto_1
    invoke-direct {p0}, Lcom/termux/app/ux/UxSmartFlow;->scheduleSnapshot()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 244
    return-void

    .line 250
    :catchall_0
    move-exception p1

    .line 252
    :goto_2
    return-void
.end method

.method public play(Lcom/termux/app/ux/UxSmartStore$Task;I)Z
    .locals 3

    .line 561
    const/4 v0, 0x0

    if-eqz p1, :cond_7

    iget-object v1, p1, Lcom/termux/app/ux/UxSmartStore$Task;->steps:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_2

    .line 565
    :cond_0
    iget-boolean v1, p0, Lcom/termux/app/ux/UxSmartFlow;->recording:Z

    if-eqz v1, :cond_1

    .line 566
    const-string p1, "\u5148\u7ed3\u675f\u5f55\u5236"

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSmartFlow;->toast(Ljava/lang/String;)V

    .line 567
    return v0

    .line 569
    :cond_1
    iget-boolean v1, p0, Lcom/termux/app/ux/UxSmartFlow;->playing:Z

    if-eqz v1, :cond_2

    .line 570
    invoke-virtual {p0}, Lcom/termux/app/ux/UxSmartFlow;->stopPlay()V

    .line 572
    :cond_2
    invoke-static {p1}, Lcom/termux/app/ux/UxSmartStore;->copyOf(Lcom/termux/app/ux/UxSmartStore$Task;)Lcom/termux/app/ux/UxSmartStore$Task;

    move-result-object p1

    iput-object p1, p0, Lcom/termux/app/ux/UxSmartFlow;->curTask:Lcom/termux/app/ux/UxSmartStore$Task;

    .line 573
    iput v0, p0, Lcom/termux/app/ux/UxSmartFlow;->stepIdx:I

    .line 574
    iput v0, p0, Lcom/termux/app/ux/UxSmartFlow;->loopDone:I

    .line 575
    iput p2, p0, Lcom/termux/app/ux/UxSmartFlow;->loopsLeft:I

    .line 576
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/termux/app/ux/UxSmartFlow;->playing:Z

    .line 577
    iget-object p2, p0, Lcom/termux/app/ux/UxSmartFlow;->curTask:Lcom/termux/app/ux/UxSmartStore$Task;

    iget-object p2, p2, Lcom/termux/app/ux/UxSmartStore$Task;->name:Ljava/lang/String;

    invoke-direct {p0, p2}, Lcom/termux/app/ux/UxSmartFlow;->showPlayBar(Ljava/lang/String;)V

    .line 578
    sget-object p2, Lcom/termux/app/ux/UxSmartFlow;->ui:Lcom/termux/app/ux/UxSmartFlow$Ui;

    .line 579
    if-eqz p2, :cond_3

    .line 580
    iget-object v1, p0, Lcom/termux/app/ux/UxSmartFlow;->curTask:Lcom/termux/app/ux/UxSmartStore$Task;

    iget-object v1, v1, Lcom/termux/app/ux/UxSmartStore$Task;->name:Ljava/lang/String;

    invoke-interface {p2, p1, v1}, Lcom/termux/app/ux/UxSmartFlow$Ui;->onPlayStateChanged(ZLjava/lang/String;)V

    .line 582
    :cond_3
    iget-object p2, p0, Lcom/termux/app/ux/UxSmartFlow;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/termux/app/ux/UxSmartFlow;->playTick:Ljava/lang/Runnable;

    invoke-virtual {p2, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 587
    iget-object p2, p0, Lcom/termux/app/ux/UxSmartFlow;->curTask:Lcom/termux/app/ux/UxSmartStore$Task;

    iget-object p2, p2, Lcom/termux/app/ux/UxSmartStore$Task;->pkg:Ljava/lang/String;

    if-nez p2, :cond_4

    const-string p2, ""

    goto :goto_0

    :cond_4
    iget-object p2, p0, Lcom/termux/app/ux/UxSmartFlow;->curTask:Lcom/termux/app/ux/UxSmartStore$Task;

    iget-object p2, p2, Lcom/termux/app/ux/UxSmartStore$Task;->pkg:Ljava/lang/String;

    .line 588
    :goto_0
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_6

    invoke-direct {p0}, Lcom/termux/app/ux/UxSmartFlow;->activePackage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    .line 589
    invoke-direct {p0, p2}, Lcom/termux/app/ux/UxSmartFlow;->launchApp(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5

    .line 590
    invoke-virtual {p0}, Lcom/termux/app/ux/UxSmartFlow;->stopPlay()V

    .line 591
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u6253\u4e0d\u5f00 "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\uff0c\u8bf7\u5148\u624b\u52a8\u6253\u5f00\u76ee\u6807\u5e94\u7528"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSmartFlow;->toast(Ljava/lang/String;)V

    .line 592
    return v0

    .line 594
    :cond_5
    iget-object p2, p0, Lcom/termux/app/ux/UxSmartFlow;->handler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/termux/app/ux/UxSmartFlow;->playTick:Ljava/lang/Runnable;

    const-wide/16 v1, 0x708

    invoke-virtual {p2, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_1

    .line 596
    :cond_6
    iget-object p2, p0, Lcom/termux/app/ux/UxSmartFlow;->handler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/termux/app/ux/UxSmartFlow;->playTick:Ljava/lang/Runnable;

    const-wide/16 v1, 0x190

    invoke-virtual {p2, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 598
    :goto_1
    return p1

    .line 562
    :cond_7
    :goto_2
    const-string p1, "\u4efb\u52a1\u6ca1\u6709\u6b65\u9aa4"

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSmartFlow;->toast(Ljava/lang/String;)V

    .line 563
    return v0
.end method

.method public startRecording()Z
    .locals 4

    .line 155
    iget-boolean v0, p0, Lcom/termux/app/ux/UxSmartFlow;->recording:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 156
    const-string v0, "\u5df2\u7ecf\u5728\u5f55\u5236"

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxSmartFlow;->toast(Ljava/lang/String;)V

    .line 157
    return v1

    .line 159
    :cond_0
    iget-boolean v0, p0, Lcom/termux/app/ux/UxSmartFlow;->playing:Z

    if-eqz v0, :cond_1

    .line 160
    const-string v0, "\u4efb\u52a1\u6b63\u5728\u56de\u653e\uff0c\u5148\u505c\u6b62"

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxSmartFlow;->toast(Ljava/lang/String;)V

    .line 161
    return v1

    .line 163
    :cond_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/UxSmartFlow;->recording:Z

    .line 164
    iget-object v1, p0, Lcom/termux/app/ux/UxSmartFlow;->recSteps:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 165
    iget-object v1, p0, Lcom/termux/app/ux/UxSmartFlow;->snaps:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 166
    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/termux/app/ux/UxSmartFlow;->lastSnapAt:J

    .line 167
    const-string v1, ""

    iput-object v1, p0, Lcom/termux/app/ux/UxSmartFlow;->recPkg:Ljava/lang/String;

    .line 168
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/termux/app/ux/UxSmartFlow;->lastStepAt:J

    .line 169
    iput-object v1, p0, Lcom/termux/app/ux/UxSmartFlow;->curWin:Ljava/lang/String;

    .line 170
    invoke-direct {p0}, Lcom/termux/app/ux/UxSmartFlow;->showRecBar()V

    .line 171
    invoke-direct {p0}, Lcom/termux/app/ux/UxSmartFlow;->scheduleSnapshot()V

    .line 172
    sget-object v1, Lcom/termux/app/ux/UxSmartFlow;->ui:Lcom/termux/app/ux/UxSmartFlow$Ui;

    .line 173
    if-eqz v1, :cond_2

    .line 174
    invoke-interface {v1, v0}, Lcom/termux/app/ux/UxSmartFlow$Ui;->onRecordStateChanged(Z)V

    .line 176
    :cond_2
    const-string v1, "\u5f00\u59cb\u5f55\u5236\uff1a\u5207\u5230\u76ee\u6807 App \u6b63\u5e38\u64cd\u4f5c\uff0c\u5b8c\u6210\u540e\u70b9\u300c\u5b8c\u6210\u300d"

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxSmartFlow;->toast(Ljava/lang/String;)V

    .line 177
    return v0
.end method

.method public stopPlay()V
    .locals 4

    .line 1011
    iget-boolean v0, p0, Lcom/termux/app/ux/UxSmartFlow;->playing:Z

    .line 1012
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/termux/app/ux/UxSmartFlow;->playing:Z

    .line 1013
    iget-object v2, p0, Lcom/termux/app/ux/UxSmartFlow;->handler:Landroid/os/Handler;

    iget-object v3, p0, Lcom/termux/app/ux/UxSmartFlow;->playTick:Ljava/lang/Runnable;

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1014
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/termux/app/ux/UxSmartFlow;->curTask:Lcom/termux/app/ux/UxSmartStore$Task;

    .line 1015
    iput v1, p0, Lcom/termux/app/ux/UxSmartFlow;->stepIdx:I

    .line 1016
    invoke-direct {p0}, Lcom/termux/app/ux/UxSmartFlow;->removePlayBar()V

    .line 1017
    if-eqz v0, :cond_0

    .line 1018
    sget-object v0, Lcom/termux/app/ux/UxSmartFlow;->ui:Lcom/termux/app/ux/UxSmartFlow$Ui;

    .line 1019
    if-eqz v0, :cond_0

    .line 1020
    const-string v2, ""

    invoke-interface {v0, v1, v2}, Lcom/termux/app/ux/UxSmartFlow$Ui;->onPlayStateChanged(ZLjava/lang/String;)V

    .line 1023
    :cond_0
    return-void
.end method

.method public stopRecording(Z)V
    .locals 6

    .line 182
    iget-boolean v0, p0, Lcom/termux/app/ux/UxSmartFlow;->recording:Z

    if-nez v0, :cond_0

    .line 183
    return-void

    .line 185
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxSmartFlow;->recording:Z

    .line 186
    iget-object v1, p0, Lcom/termux/app/ux/UxSmartFlow;->snaps:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 187
    invoke-direct {p0}, Lcom/termux/app/ux/UxSmartFlow;->removeGestureLayer()V

    .line 188
    invoke-direct {p0}, Lcom/termux/app/ux/UxSmartFlow;->removeRecBar()V

    .line 189
    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/termux/app/ux/UxSmartFlow;->recSteps:Ljava/util/List;

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 190
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    .line 191
    iget-object v3, p0, Lcom/termux/app/ux/UxSmartFlow;->recSteps:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->clear()V

    .line 192
    sget-object v3, Lcom/termux/app/ux/UxSmartFlow;->ui:Lcom/termux/app/ux/UxSmartFlow$Ui;

    .line 193
    if-eqz v3, :cond_1

    .line 194
    invoke-interface {v3, v0}, Lcom/termux/app/ux/UxSmartFlow$Ui;->onRecordStateChanged(Z)V

    .line 196
    :cond_1
    if-nez p1, :cond_2

    .line 197
    const-string p1, "\u5df2\u653e\u5f03\u5f55\u5236"

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSmartFlow;->toast(Ljava/lang/String;)V

    .line 198
    return-void

    .line 200
    :cond_2
    if-nez v2, :cond_3

    .line 201
    const-string p1, "\u6ca1\u6709\u5f55\u5230\u4efb\u4f55\u64cd\u4f5c\uff1a\u76ee\u6807 App \u53ef\u80fd\u6ca1\u66b4\u9732\u53ef\u70b9\u51fb\u63a7\u4ef6\uff0c\u8bd5\u8bd5\u300c\u8bb0\u624b\u52bf\u300d"

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSmartFlow;->toast(Ljava/lang/String;)V

    .line 202
    return-void

    .line 204
    :cond_3
    new-instance p1, Lcom/termux/app/ux/UxSmartStore$Task;

    invoke-direct {p1}, Lcom/termux/app/ux/UxSmartStore$Task;-><init>()V

    .line 205
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    iput-wide v4, p1, Lcom/termux/app/ux/UxSmartStore$Task;->id:J

    .line 206
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u4efb\u52a1 "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v4, p0, Lcom/termux/app/ux/UxSmartFlow;->svc:Lcom/termux/app/ux/UxClickService;

    invoke-static {v4}, Lcom/termux/app/ux/UxSmartStore;->load(Landroid/content/Context;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/termux/app/ux/UxSmartStore$Task;->name:Ljava/lang/String;

    .line 207
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartFlow;->recPkg:Ljava/lang/String;

    iput-object v0, p1, Lcom/termux/app/ux/UxSmartStore$Task;->pkg:Ljava/lang/String;

    .line 208
    iget-object v0, p1, Lcom/termux/app/ux/UxSmartStore$Task;->steps:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 209
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartFlow;->svc:Lcom/termux/app/ux/UxClickService;

    invoke-static {v0, p1}, Lcom/termux/app/ux/UxSmartStore;->add(Landroid/content/Context;Lcom/termux/app/ux/UxSmartStore$Task;)V

    .line 210
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5df2\u4fdd\u5b58\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p1, p1, Lcom/termux/app/ux/UxSmartStore$Task;->name:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " \u00b7 "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " \u6b65"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxSmartFlow;->toast(Ljava/lang/String;)V

    .line 211
    if-eqz v3, :cond_4

    .line 212
    invoke-interface {v3}, Lcom/termux/app/ux/UxSmartFlow$Ui;->onTasksChanged()V

    .line 214
    :cond_4
    return-void
.end method
