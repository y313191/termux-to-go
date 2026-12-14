.class public Lcom/termux/app/ux/UxClickService;
.super Landroid/accessibilityservice/AccessibilityService;
.source "UxClickService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/termux/app/ux/UxClickService$Ui;,
        Lcom/termux/app/ux/UxClickService$CaptureView;
    }
.end annotation


# static fields
.field private static final COUNTDOWN_STEPS:I = 0x3

.field private static final FLAG_ACCESSIBILITY_EVENT:I = 0x800

.field private static final MAX_GAP:I = 0x4e20

.field private static final MIN_GAP:I = 0x28

.field public static final TAP_MS:I = 0x3c

.field private static volatile instance:Lcom/termux/app/ux/UxClickService;

.field private static volatile lastInjectUptime:J

.field private static volatile lastInjectX:I

.field private static volatile lastInjectY:I

.field private static volatile ui:Lcom/termux/app/ux/UxClickService$Ui;


# instance fields
.field private activeScript:Lcom/termux/app/ux/UxClickStore$Script;

.field private adSkip:Lcom/termux/app/ux/UxAdSkipEngine;

.field private capture:Lcom/termux/app/ux/UxClickService$CaptureView;

.field private captureAligned:Z

.field private countdownPill:Landroid/view/View;

.field private current:Lcom/termux/app/ux/UxClickStore$Script;

.field private final handler:Landroid/os/Handler;

.field private lastOverlayError:Ljava/lang/String;

.field private lastTapAt:J

.field private loopDone:I

.field private loopsLeft:I

.field private menuVisibleBeforeRecording:Z

.field private overlay:Lcom/termux/app/ux/UxClickOverlay;

.field private paused:Z

.field private playing:Z

.field private pointIndex:I

.field private recordBar:Landroid/widget/LinearLayout;

.field private final recorded:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/termux/app/ux/UxClickStore$Point;",
            ">;"
        }
    .end annotation
.end field

.field private recording:Z

.field private settings:Lcom/termux/app/ux/UxClickStore$Settings;

.field private singleMode:Z

.field private singleRuns:I

.field private final singleStep:Ljava/lang/Runnable;

.field private final step:Ljava/lang/Runnable;

.field private uiCtx:Landroid/content/Context;

.field private wm:Landroid/view/WindowManager;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 64
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/termux/app/ux/UxClickService;->lastInjectUptime:J

    .line 66
    const/4 v0, -0x1

    sput v0, Lcom/termux/app/ux/UxClickService;->lastInjectX:I

    .line 67
    sput v0, Lcom/termux/app/ux/UxClickService;->lastInjectY:I

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 49
    invoke-direct {p0}, Landroid/accessibilityservice/AccessibilityService;-><init>()V

    .line 81
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->handler:Landroid/os/Handler;

    .line 98
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->recorded:Ljava/util/List;

    .line 493
    new-instance v0, Lcom/termux/app/ux/UxClickService$2;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/UxClickService$2;-><init>(Lcom/termux/app/ux/UxClickService;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->singleStep:Ljava/lang/Runnable;

    .line 1317
    new-instance v0, Lcom/termux/app/ux/UxClickService$10;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/UxClickService$10;-><init>(Lcom/termux/app/ux/UxClickService;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->step:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic access$000(Lcom/termux/app/ux/UxClickService;)Lcom/termux/app/ux/UxClickStore$Settings;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    return-object p0
.end method

.method static synthetic access$100(Lcom/termux/app/ux/UxClickService;IILjava/lang/Runnable;)Z
    .locals 0

    .line 49
    invoke-direct {p0, p1, p2, p3}, Lcom/termux/app/ux/UxClickService;->tap(IILjava/lang/Runnable;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$1000(Lcom/termux/app/ux/UxClickService;)V
    .locals 0

    .line 49
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->alignCaptureToScreen()V

    return-void
.end method

.method static synthetic access$1100(Lcom/termux/app/ux/UxClickService;)V
    .locals 0

    .line 49
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->togglePause()V

    return-void
.end method

.method static synthetic access$1200(Lcom/termux/app/ux/UxClickService;)V
    .locals 0

    .line 49
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->afterScriptsChanged()V

    return-void
.end method

.method static synthetic access$1300(Lcom/termux/app/ux/UxClickService;)Landroid/content/Context;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/termux/app/ux/UxClickService;->uiCtx:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$1400(Lcom/termux/app/ux/UxClickService;F)I
    .locals 0

    .line 49
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxClickService;->dp(F)I

    move-result p0

    return p0
.end method

.method static synthetic access$1500(Lcom/termux/app/ux/UxClickService;)V
    .locals 0

    .line 49
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->onCaptureSized()V

    return-void
.end method

.method static synthetic access$1600(Lcom/termux/app/ux/UxClickService;Ljava/util/List;I)V
    .locals 0

    .line 49
    invoke-direct {p0, p1, p2}, Lcom/termux/app/ux/UxClickService;->onCapturedMultiSwipe(Ljava/util/List;I)V

    return-void
.end method

.method static synthetic access$1700(Lcom/termux/app/ux/UxClickService;FFFFI[I)V
    .locals 0

    .line 49
    invoke-direct/range {p0 .. p6}, Lcom/termux/app/ux/UxClickService;->onCapturedSwipe(FFFFI[I)V

    return-void
.end method

.method static synthetic access$1800(Lcom/termux/app/ux/UxClickService;FF)V
    .locals 0

    .line 49
    invoke-direct {p0, p1, p2}, Lcom/termux/app/ux/UxClickService;->onCapturedTap(FF)V

    return-void
.end method

.method static synthetic access$1900(Lcom/termux/app/ux/UxClickService;)Z
    .locals 0

    .line 49
    iget-boolean p0, p0, Lcom/termux/app/ux/UxClickService;->playing:Z

    return p0
.end method

.method static synthetic access$2000(Lcom/termux/app/ux/UxClickService;)Lcom/termux/app/ux/UxClickStore$Script;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/termux/app/ux/UxClickService;->current:Lcom/termux/app/ux/UxClickStore$Script;

    return-object p0
.end method

.method static synthetic access$202(Lcom/termux/app/ux/UxClickService;Lcom/termux/app/ux/UxClickStore$Script;)Lcom/termux/app/ux/UxClickStore$Script;
    .locals 0

    .line 49
    iput-object p1, p0, Lcom/termux/app/ux/UxClickService;->activeScript:Lcom/termux/app/ux/UxClickStore$Script;

    return-object p1
.end method

.method static synthetic access$2100(Lcom/termux/app/ux/UxClickService;)I
    .locals 0

    .line 49
    iget p0, p0, Lcom/termux/app/ux/UxClickService;->pointIndex:I

    return p0
.end method

.method static synthetic access$2102(Lcom/termux/app/ux/UxClickService;I)I
    .locals 0

    .line 49
    iput p1, p0, Lcom/termux/app/ux/UxClickService;->pointIndex:I

    return p1
.end method

.method static synthetic access$2108(Lcom/termux/app/ux/UxClickService;)I
    .locals 2

    .line 49
    iget v0, p0, Lcom/termux/app/ux/UxClickService;->pointIndex:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/termux/app/ux/UxClickService;->pointIndex:I

    return v0
.end method

.method static synthetic access$2200(Lcom/termux/app/ux/UxClickService;)I
    .locals 0

    .line 49
    iget p0, p0, Lcom/termux/app/ux/UxClickService;->loopDone:I

    return p0
.end method

.method static synthetic access$2208(Lcom/termux/app/ux/UxClickService;)I
    .locals 2

    .line 49
    iget v0, p0, Lcom/termux/app/ux/UxClickService;->loopDone:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/termux/app/ux/UxClickService;->loopDone:I

    return v0
.end method

.method static synthetic access$2300(Lcom/termux/app/ux/UxClickService;)I
    .locals 0

    .line 49
    iget p0, p0, Lcom/termux/app/ux/UxClickService;->loopsLeft:I

    return p0
.end method

.method static synthetic access$2400(Lcom/termux/app/ux/UxClickService;)Ljava/lang/Runnable;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/termux/app/ux/UxClickService;->step:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$2500(Lcom/termux/app/ux/UxClickService;)I
    .locals 0

    .line 49
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->nextWaitMs()I

    move-result p0

    return p0
.end method

.method static synthetic access$2600(Lcom/termux/app/ux/UxClickService;Lcom/termux/app/ux/UxClickStore$Point;Ljava/lang/Runnable;)Z
    .locals 0

    .line 49
    invoke-direct {p0, p1, p2}, Lcom/termux/app/ux/UxClickService;->swipe(Lcom/termux/app/ux/UxClickStore$Point;Ljava/lang/Runnable;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$2700(Lcom/termux/app/ux/UxClickService;Ljava/lang/Runnable;)V
    .locals 0

    .line 49
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxClickService;->runAfter(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic access$300(Lcom/termux/app/ux/UxClickService;)Lcom/termux/app/ux/UxClickOverlay;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    return-object p0
.end method

.method static synthetic access$400(Lcom/termux/app/ux/UxClickService;)V
    .locals 0

    .line 49
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->toggleRun()V

    return-void
.end method

.method static synthetic access$500(Lcom/termux/app/ux/UxClickService;)Z
    .locals 0

    .line 49
    iget-boolean p0, p0, Lcom/termux/app/ux/UxClickService;->singleMode:Z

    return p0
.end method

.method static synthetic access$600(Lcom/termux/app/ux/UxClickService;)I
    .locals 0

    .line 49
    iget p0, p0, Lcom/termux/app/ux/UxClickService;->singleRuns:I

    return p0
.end method

.method static synthetic access$608(Lcom/termux/app/ux/UxClickService;)I
    .locals 2

    .line 49
    iget v0, p0, Lcom/termux/app/ux/UxClickService;->singleRuns:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/termux/app/ux/UxClickService;->singleRuns:I

    return v0
.end method

.method static synthetic access$700(Lcom/termux/app/ux/UxClickService;Ljava/lang/String;)V
    .locals 0

    .line 49
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxClickService;->toast(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$800(Lcom/termux/app/ux/UxClickService;)Landroid/os/Handler;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/termux/app/ux/UxClickService;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$900(Lcom/termux/app/ux/UxClickService;I)V
    .locals 0

    .line 49
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxClickService;->countdown(I)V

    return-void
.end method

.method private addWindow(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;)V
    .locals 1

    .line 1643
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->wm:Landroid/view/WindowManager;

    if-nez v0, :cond_0

    .line 1644
    const-string v0, "window"

    invoke-virtual {p0, v0}, Lcom/termux/app/ux/UxClickService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->wm:Landroid/view/WindowManager;

    .line 1646
    :cond_0
    invoke-virtual {p1, p2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1647
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->wm:Landroid/view/WindowManager;

    invoke-interface {v0, p1, p2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1650
    goto :goto_0

    .line 1648
    :catchall_0
    move-exception p1

    .line 1649
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u60ac\u6d6e\u5c42\u65e0\u6cd5\u663e\u793a\uff1a"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxClickService;->toast(Ljava/lang/String;)V

    .line 1651
    :goto_0
    return-void
.end method

.method private afterScriptsChanged()V
    .locals 2

    .line 1007
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    if-eqz v0, :cond_0

    .line 1008
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {p0}, Lcom/termux/app/ux/UxClickStore;->load(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxClickOverlay;->setScripts(Ljava/util/List;)V

    .line 1009
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->pushSettingsToOverlay()V

    .line 1011
    :cond_0
    sget-object v0, Lcom/termux/app/ux/UxClickService;->ui:Lcom/termux/app/ux/UxClickService$Ui;

    .line 1012
    if-eqz v0, :cond_1

    .line 1013
    invoke-interface {v0}, Lcom/termux/app/ux/UxClickService$Ui;->onScriptsChanged()V

    .line 1015
    :cond_1
    return-void
.end method

.method private alignCaptureToScreen()V
    .locals 5

    .line 693
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->capture:Lcom/termux/app/ux/UxClickService$CaptureView;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->wm:Landroid/view/WindowManager;

    if-eqz v0, :cond_4

    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->captureAligned:Z

    if-eqz v0, :cond_0

    goto :goto_3

    .line 697
    :cond_0
    const/4 v0, 0x2

    :try_start_0
    new-array v0, v0, [I

    .line 698
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->capture:Lcom/termux/app/ux/UxClickService$CaptureView;

    invoke-virtual {v1, v0}, Lcom/termux/app/ux/UxClickService$CaptureView;->getLocationOnScreen([I)V

    .line 699
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->capture:Lcom/termux/app/ux/UxClickService$CaptureView;

    .line 700
    invoke-virtual {v1}, Lcom/termux/app/ux/UxClickService$CaptureView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/view/WindowManager$LayoutParams;

    .line 701
    if-nez v1, :cond_1

    .line 702
    return-void

    .line 704
    :cond_1
    const/4 v2, 0x0

    aget v3, v0, v2

    const/4 v4, 0x1

    if-nez v3, :cond_3

    aget v3, v0, v4

    if-eqz v3, :cond_2

    goto :goto_0

    .line 711
    :cond_2
    iput-boolean v4, p0, Lcom/termux/app/ux/UxClickService;->captureAligned:Z

    goto :goto_1

    .line 707
    :cond_3
    :goto_0
    iget v3, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    aget v2, v0, v2

    sub-int/2addr v3, v2

    iput v3, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 708
    iget v2, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    aget v0, v0, v4

    sub-int/2addr v2, v0

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 709
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->wm:Landroid/view/WindowManager;

    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->capture:Lcom/termux/app/ux/UxClickService$CaptureView;

    invoke-interface {v0, v2, v1}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 714
    :goto_1
    goto :goto_2

    .line 713
    :catchall_0
    move-exception v0

    .line 715
    :goto_2
    return-void

    .line 694
    :cond_4
    :goto_3
    return-void
.end method

.method private armCapture()V
    .locals 4

    .line 723
    new-instance v0, Lcom/termux/app/ux/UxClickService$CaptureView;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/UxClickService$CaptureView;-><init>(Lcom/termux/app/ux/UxClickService;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->capture:Lcom/termux/app/ux/UxClickService$CaptureView;

    .line 724
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->captureAligned:Z

    .line 735
    invoke-static {p0}, Lcom/termux/app/ux/UxClickOverlay;->realScreenSize(Landroid/content/Context;)[I

    move-result-object v1

    .line 736
    aget v2, v1, v0

    const/4 v3, 0x1

    aget v1, v1, v3

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/UxClickService;->baseLp(II)Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    .line 737
    const v2, 0x800033

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 738
    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 739
    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 740
    iget v2, v1, Landroid/view/WindowManager$LayoutParams;->flags:I

    or-int/lit16 v2, v2, 0x200

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 743
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1e

    if-lt v2, v3, :cond_0

    .line 745
    :try_start_0
    invoke-virtual {v1, v0}, Landroid/view/WindowManager$LayoutParams;->setFitInsetsTypes(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 747
    goto :goto_0

    .line 746
    :catchall_0
    move-exception v0

    .line 749
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->capture:Lcom/termux/app/ux/UxClickService$CaptureView;

    const/high16 v2, 0x14000000

    invoke-virtual {v0, v2}, Lcom/termux/app/ux/UxClickService$CaptureView;->setBackgroundColor(I)V

    .line 750
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->capture:Lcom/termux/app/ux/UxClickService$CaptureView;

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxClickService;->addWindow(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;)V

    .line 753
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->capture:Lcom/termux/app/ux/UxClickService$CaptureView;

    new-instance v1, Lcom/termux/app/ux/UxClickService$4;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxClickService$4;-><init>(Lcom/termux/app/ux/UxClickService;)V

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxClickService$CaptureView;->post(Ljava/lang/Runnable;)Z

    .line 759
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/termux/app/ux/UxClickService$5;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxClickService$5;-><init>(Lcom/termux/app/ux/UxClickService;)V

    const-wide/16 v2, 0x12c

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 766
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->buildRecordBar()Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->recordBar:Landroid/widget/LinearLayout;

    .line 767
    const/4 v0, -0x2

    invoke-direct {p0, v0, v0}, Lcom/termux/app/ux/UxClickService;->baseLp(II)Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 769
    const/16 v1, 0x31

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 770
    const/high16 v1, 0x428c0000    # 70.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxClickService;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 771
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->recordBar:Landroid/widget/LinearLayout;

    invoke-direct {p0, v1, v0}, Lcom/termux/app/ux/UxClickService;->addWindow(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;)V

    .line 773
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/termux/app/ux/UxClickService;->lastTapAt:J

    .line 774
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->updateBarText()V

    .line 775
    return-void
.end method

.method private barButton(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;
    .locals 4

    .line 815
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->uiCtx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 816
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 817
    const/high16 p1, 0x41480000    # 12.5f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 818
    const-string p1, "sans-serif-medium"

    const/4 v1, 0x0

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 819
    const/4 p1, -0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 820
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 821
    const v1, 0x1fffffff

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 822
    const/high16 v1, 0x41800000    # 16.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxClickService;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 823
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 824
    const/high16 p1, 0x41400000    # 12.0f

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxClickService;->dp(F)I

    move-result v1

    const/high16 v2, 0x40c00000    # 6.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxClickService;->dp(F)I

    move-result v3

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxClickService;->dp(F)I

    move-result p1

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxClickService;->dp(F)I

    move-result v2

    invoke-virtual {v0, v1, v3, p1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 825
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {p1, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 826
    const/high16 v1, 0x41000000    # 8.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxClickService;->dp(F)I

    move-result v1

    iput v1, p1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 827
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 828
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 829
    return-object v0
.end method

.method private baseLp(II)Landroid/view/WindowManager$LayoutParams;
    .locals 6

    .line 1633
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    const/16 v4, 0x108

    const/4 v5, -0x3

    const/16 v3, 0x7f0

    move v1, p1

    move v2, p2

    invoke-direct/range {v0 .. v5}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 1638
    return-object v0
.end method

.method public static bindUi(Lcom/termux/app/ux/UxClickService$Ui;)V
    .locals 0

    .line 128
    sput-object p0, Lcom/termux/app/ux/UxClickService;->ui:Lcom/termux/app/ux/UxClickService$Ui;

    .line 129
    return-void
.end method

.method private buildRecordBar()Landroid/widget/LinearLayout;
    .locals 5

    .line 777
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->uiCtx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 778
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 779
    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 780
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 781
    const v2, -0xdefece8

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 782
    const/high16 v2, 0x41b00000    # 22.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxClickService;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 783
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 784
    const/high16 v1, 0x41600000    # 14.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxClickService;->dp(F)I

    move-result v1

    const/high16 v2, 0x41000000    # 8.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxClickService;->dp(F)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxClickService;->dp(F)I

    move-result v4

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxClickService;->dp(F)I

    move-result v2

    invoke-virtual {v0, v1, v3, v4, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 786
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->uiCtx:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 787
    const-string v2, "uxclick_count"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 788
    const/high16 v2, 0x41480000    # 12.5f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 789
    sget v2, Lcom/termux/app/ux/UxTokens;->SURFACE_2:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 790
    const-string v2, "0 \u70b9"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 791
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 793
    new-instance v1, Lcom/termux/app/ux/UxClickService$6;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxClickService$6;-><init>(Lcom/termux/app/ux/UxClickService;)V

    const-string v2, "\u6682\u505c"

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/UxClickService;->barButton(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 799
    new-instance v1, Lcom/termux/app/ux/UxClickService$7;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxClickService$7;-><init>(Lcom/termux/app/ux/UxClickService;)V

    const-string v2, "\u5b8c\u6210"

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/UxClickService;->barButton(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 805
    new-instance v1, Lcom/termux/app/ux/UxClickService$8;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxClickService$8;-><init>(Lcom/termux/app/ux/UxClickService;)V

    const-string v2, "\u53d6\u6d88"

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/UxClickService;->barButton(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 811
    return-object v0
.end method

.method private buildSmoothPath([ILjava/lang/Integer;Ljava/lang/Integer;)Landroid/graphics/Path;
    .locals 8

    .line 1500
    new-instance p2, Landroid/graphics/Path;

    invoke-direct {p2}, Landroid/graphics/Path;-><init>()V

    .line 1501
    array-length p3, p1

    const/4 v0, 0x2

    div-int/2addr p3, v0

    .line 1502
    if-nez p3, :cond_0

    .line 1503
    return-object p2

    .line 1505
    :cond_0
    const/4 v1, 0x0

    aget v1, p1, v1

    int-to-float v1, v1

    .line 1506
    const/4 v2, 0x1

    aget v3, p1, v2

    int-to-float v3, v3

    .line 1507
    if-ne p3, v2, :cond_1

    .line 1508
    invoke-virtual {p2, v1, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1509
    return-object p2

    .line 1511
    :cond_1
    invoke-virtual {p2, v1, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1512
    if-ne p3, v0, :cond_2

    .line 1513
    aget p3, p1, v0

    int-to-float p3, p3

    const/4 v0, 0x3

    aget p1, p1, v0

    int-to-float p1, p1

    invoke-virtual {p2, p3, p1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1514
    return-object p2

    .line 1517
    :cond_2
    move v1, v2

    :goto_0
    add-int/lit8 v3, p3, -0x1

    if-ge v1, v3, :cond_3

    .line 1518
    mul-int/lit8 v3, v1, 0x2

    aget v4, p1, v3

    int-to-float v4, v4

    .line 1519
    add-int/2addr v3, v2

    aget v3, p1, v3

    int-to-float v3, v3

    .line 1520
    add-int/lit8 v1, v1, 0x1

    mul-int/lit8 v5, v1, 0x2

    aget v6, p1, v5

    int-to-float v6, v6

    add-float/2addr v6, v4

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v6, v7

    .line 1521
    add-int/2addr v5, v2

    aget v5, p1, v5

    int-to-float v5, v5

    add-float/2addr v5, v3

    div-float/2addr v5, v7

    .line 1522
    invoke-virtual {p2, v4, v3, v6, v5}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 1517
    goto :goto_0

    .line 1525
    :cond_3
    mul-int/2addr v3, v0

    aget p3, p1, v3

    int-to-float p3, p3

    add-int/2addr v3, v2

    aget p1, p1, v3

    int-to-float p1, p1

    invoke-virtual {p2, p3, p1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1526
    return-object p2
.end method

.method private countdown(I)V
    .locals 4

    .line 630
    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->recording:Z

    if-nez v0, :cond_0

    .line 631
    return-void

    .line 633
    :cond_0
    if-gtz p1, :cond_1

    .line 634
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->removeCountdown()V

    .line 635
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->armCapture()V

    .line 636
    return-void

    .line 638
    :cond_1
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxClickService;->showCountdown(I)V

    .line 639
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/termux/app/ux/UxClickService$3;

    invoke-direct {v1, p0, p1}, Lcom/termux/app/ux/UxClickService$3;-><init>(Lcom/termux/app/ux/UxClickService;I)V

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 645
    return-void
.end method

.method private dispatch(Landroid/accessibilityservice/GestureDescription$Builder;IIILjava/lang/Runnable;)Z
    .locals 2

    .line 1543
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    if-eqz v0, :cond_0

    .line 1544
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxClickOverlay;->setMarkerTouchThrough(Z)V

    .line 1547
    :cond_0
    :try_start_0
    invoke-virtual {p1}, Landroid/accessibilityservice/GestureDescription$Builder;->build()Landroid/accessibilityservice/GestureDescription;

    move-result-object p1

    .line 1550
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/termux/app/ux/UxClickService;->lastInjectUptime:J

    .line 1551
    sput p3, Lcom/termux/app/ux/UxClickService;->lastInjectX:I

    .line 1552
    sput p4, Lcom/termux/app/ux/UxClickService;->lastInjectY:I

    .line 1553
    if-nez p5, :cond_1

    const/4 p3, 0x0

    goto :goto_0

    :cond_1
    new-instance p3, Lcom/termux/app/ux/UxClickService$11;

    invoke-direct {p3, p0, p5}, Lcom/termux/app/ux/UxClickService$11;-><init>(Lcom/termux/app/ux/UxClickService;Ljava/lang/Runnable;)V

    .line 1564
    :goto_0
    iget-object p4, p0, Lcom/termux/app/ux/UxClickService;->handler:Landroid/os/Handler;

    invoke-virtual {p0, p1, p3, p4}, Lcom/termux/app/ux/UxClickService;->dispatchGesture(Landroid/accessibilityservice/GestureDescription;Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;Landroid/os/Handler;)Z

    move-result p1

    .line 1565
    if-nez p1, :cond_2

    .line 1567
    invoke-direct {p0, p5}, Lcom/termux/app/ux/UxClickService;->runAfter(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1569
    :cond_2
    nop

    .line 1574
    iget-object p3, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    if-eqz p3, :cond_3

    .line 1575
    iget-object p3, p0, Lcom/termux/app/ux/UxClickService;->handler:Landroid/os/Handler;

    new-instance p4, Lcom/termux/app/ux/UxClickService$12;

    invoke-direct {p4, p0}, Lcom/termux/app/ux/UxClickService$12;-><init>(Lcom/termux/app/ux/UxClickService;)V

    add-int/lit8 p2, p2, 0x3c

    int-to-long v0, p2

    invoke-virtual {p3, p4, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1569
    :cond_3
    return p1

    .line 1570
    :catchall_0
    move-exception p1

    .line 1571
    :try_start_1
    invoke-direct {p0, p5}, Lcom/termux/app/ux/UxClickService;->runAfter(Ljava/lang/Runnable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1572
    nop

    .line 1574
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    if-eqz p1, :cond_4

    .line 1575
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService;->handler:Landroid/os/Handler;

    new-instance p3, Lcom/termux/app/ux/UxClickService$12;

    invoke-direct {p3, p0}, Lcom/termux/app/ux/UxClickService$12;-><init>(Lcom/termux/app/ux/UxClickService;)V

    add-int/lit8 p2, p2, 0x3c

    int-to-long p4, p2

    invoke-virtual {p1, p3, p4, p5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1572
    :cond_4
    const/4 p1, 0x0

    return p1

    .line 1574
    :catchall_1
    move-exception p1

    iget-object p3, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    if-eqz p3, :cond_5

    .line 1575
    iget-object p3, p0, Lcom/termux/app/ux/UxClickService;->handler:Landroid/os/Handler;

    new-instance p4, Lcom/termux/app/ux/UxClickService$12;

    invoke-direct {p4, p0}, Lcom/termux/app/ux/UxClickService$12;-><init>(Lcom/termux/app/ux/UxClickService;)V

    add-int/lit8 p2, p2, 0x3c

    int-to-long v0, p2

    invoke-virtual {p3, p4, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1588
    :cond_5
    throw p1
.end method

.method private dp(F)I
    .locals 1

    .line 1670
    invoke-virtual {p0}, Lcom/termux/app/ux/UxClickService;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p1, v0

    float-to-int p1, p1

    return p1
.end method

.method public static get()Lcom/termux/app/ux/UxClickService;
    .locals 1

    .line 124
    sget-object v0, Lcom/termux/app/ux/UxClickService;->instance:Lcom/termux/app/ux/UxClickService;

    return-object v0
.end method

.method private inject(Landroid/graphics/Path;IIILjava/lang/Runnable;)Z
    .locals 8

    .line 1611
    new-instance v1, Landroid/accessibilityservice/GestureDescription$Builder;

    invoke-direct {v1}, Landroid/accessibilityservice/GestureDescription$Builder;-><init>()V

    .line 1612
    new-instance v2, Landroid/accessibilityservice/GestureDescription$StrokeDescription;

    const-wide/16 v4, 0x0

    int-to-long v6, p2

    move-object v3, p1

    invoke-direct/range {v2 .. v7}, Landroid/accessibilityservice/GestureDescription$StrokeDescription;-><init>(Landroid/graphics/Path;JJ)V

    invoke-virtual {v1, v2}, Landroid/accessibilityservice/GestureDescription$Builder;->addStroke(Landroid/accessibilityservice/GestureDescription$StrokeDescription;)Landroid/accessibilityservice/GestureDescription$Builder;

    .line 1613
    move-object v0, p0

    move v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/termux/app/ux/UxClickService;->dispatch(Landroid/accessibilityservice/GestureDescription$Builder;IIILjava/lang/Runnable;)Z

    move-result p1

    return p1
.end method

.method public static isEnabled(Landroid/content/Context;)Z
    .locals 3

    .line 132
    sget-object v0, Lcom/termux/app/ux/UxClickService;->instance:Lcom/termux/app/ux/UxClickService;

    if-eqz v0, :cond_0

    .line 133
    const/4 p0, 0x1

    return p0

    .line 136
    :cond_0
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "enabled_accessibility_services"

    invoke-static {v1, v2}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 138
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 139
    return v0

    .line 141
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, "/com.termux.app.ux.UxClickService"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 142
    invoke-virtual {v1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 143
    :catchall_0
    move-exception p0

    .line 144
    return v0
.end method

.method public static isInjectedEvent(Landroid/view/MotionEvent;)Z
    .locals 7

    .line 1405
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 1406
    return v0

    .line 1410
    :cond_0
    sget-object v1, Lcom/termux/app/ux/UxClickService;->instance:Lcom/termux/app/ux/UxClickService;

    .line 1411
    if-eqz v1, :cond_8

    iget-boolean v2, v1, Lcom/termux/app/ux/UxClickService;->singleMode:Z

    if-nez v2, :cond_1

    iget-boolean v1, v1, Lcom/termux/app/ux/UxClickService;->playing:Z

    if-nez v1, :cond_1

    goto :goto_2

    .line 1414
    :cond_1
    sget-wide v1, Lcom/termux/app/ux/UxClickService;->lastInjectUptime:J

    .line 1415
    const-wide/16 v3, 0x0

    cmp-long v3, v1, v3

    if-gtz v3, :cond_2

    .line 1416
    return v0

    .line 1418
    :cond_2
    invoke-virtual {p0}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v3

    sub-long/2addr v3, v1

    .line 1419
    invoke-virtual {p0}, Landroid/view/MotionEvent;->getFlags()I

    move-result v1

    and-int/lit16 v1, v1, 0x800

    const/4 v2, 0x1

    if-eqz v1, :cond_3

    move v1, v2

    goto :goto_0

    :cond_3
    move v1, v0

    .line 1420
    :goto_0
    if-eqz v1, :cond_5

    .line 1424
    const-wide/16 v5, -0x1f4

    cmp-long p0, v3, v5

    if-lez p0, :cond_4

    const-wide/16 v5, 0x1388

    cmp-long p0, v3, v5

    if-gez p0, :cond_4

    move v0, v2

    :cond_4
    return v0

    .line 1428
    :cond_5
    invoke-virtual {p0}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    sget v5, Lcom/termux/app/ux/UxClickService;->lastInjectX:I

    int-to-float v5, v5

    sub-float/2addr v1, v5

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const/high16 v5, 0x41c00000    # 24.0f

    cmpg-float v1, v1, v5

    if-gtz v1, :cond_6

    .line 1429
    invoke-virtual {p0}, Landroid/view/MotionEvent;->getRawY()F

    move-result p0

    sget v1, Lcom/termux/app/ux/UxClickService;->lastInjectY:I

    int-to-float v1, v1

    sub-float/2addr p0, v1

    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    cmpg-float p0, p0, v5

    if-gtz p0, :cond_6

    move p0, v2

    goto :goto_1

    :cond_6
    move p0, v0

    .line 1430
    :goto_1
    if-eqz p0, :cond_7

    const-wide/16 v5, -0xc8

    cmp-long p0, v3, v5

    if-lez p0, :cond_7

    const-wide/16 v5, 0x258

    cmp-long p0, v3, v5

    if-gez p0, :cond_7

    move v0, v2

    :cond_7
    return v0

    .line 1412
    :cond_8
    :goto_2
    return v0
.end method

.method private nextWaitMs()I
    .locals 3

    .line 1380
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->current:Lcom/termux/app/ux/UxClickStore$Script;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->current:Lcom/termux/app/ux/UxClickStore$Script;

    iget-object v0, v0, Lcom/termux/app/ux/UxClickStore$Script;->points:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 1383
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->current:Lcom/termux/app/ux/UxClickStore$Script;

    iget-object v0, v0, Lcom/termux/app/ux/UxClickStore$Script;->points:Ljava/util/List;

    iget v1, p0, Lcom/termux/app/ux/UxClickService;->pointIndex:I

    add-int/lit8 v1, v1, -0x1

    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->current:Lcom/termux/app/ux/UxClickStore$Script;

    iget-object v2, v2, Lcom/termux/app/ux/UxClickStore$Script;->points:Ljava/util/List;

    .line 1384
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int/2addr v1, v2

    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->current:Lcom/termux/app/ux/UxClickStore$Script;

    iget-object v2, v2, Lcom/termux/app/ux/UxClickStore$Script;->points:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    rem-int/2addr v1, v2

    .line 1383
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/termux/app/ux/UxClickStore$Point;

    .line 1385
    invoke-virtual {v0}, Lcom/termux/app/ux/UxClickStore$Point;->isSwipe()Z

    move-result v1

    if-eqz v1, :cond_1

    const/16 v1, 0xbb8

    iget v2, v0, Lcom/termux/app/ux/UxClickStore$Point;->dur:I

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/16 v2, 0x50

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    goto :goto_0

    :cond_1
    const/16 v1, 0x3c

    .line 1386
    :goto_0
    iget v0, v0, Lcom/termux/app/ux/UxClickStore$Point;->d:I

    sub-int/2addr v0, v1

    .line 1387
    const/16 v1, 0x28

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0

    .line 1381
    :cond_2
    :goto_1
    const/16 v0, 0x190

    return v0
.end method

.method private onCaptureSized()V
    .locals 0

    .line 719
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->alignCaptureToScreen()V

    .line 720
    return-void
.end method

.method private onCapturedMultiSwipe(Ljava/util/List;I)V
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "[I>;I)V"
        }
    .end annotation

    .line 904
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    if-eqz v1, :cond_1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x2

    if-ge v2, v3, :cond_0

    goto :goto_0

    .line 907
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    .line 908
    iget-wide v6, v0, Lcom/termux/app/ux/UxClickService;->lastTapAt:J

    sub-long v6, v4, v6

    const-wide/16 v8, 0x4e20

    invoke-static {v8, v9, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v6

    const-wide/16 v8, 0x28

    invoke-static {v8, v9, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    long-to-int v11, v6

    .line 909
    iput-wide v4, v0, Lcom/termux/app/ux/UxClickService;->lastTapAt:J

    .line 910
    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [I

    .line 911
    new-instance v8, Lcom/termux/app/ux/UxClickStore$Point;

    aget v9, v4, v2

    const/4 v2, 0x1

    aget v10, v4, v2

    array-length v5, v4

    sub-int/2addr v5, v3

    aget v13, v4, v5

    array-length v3, v4

    sub-int/2addr v3, v2

    aget v14, v4, v3

    .line 914
    const/16 v2, 0xbb8

    move/from16 v3, p2

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/16 v3, 0x50

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v15

    const/4 v12, 0x1

    invoke-direct/range {v8 .. v15}, Lcom/termux/app/ux/UxClickStore$Point;-><init>(IIIIIII)V

    .line 915
    iput-object v4, v8, Lcom/termux/app/ux/UxClickStore$Point;->trail:[I

    .line 916
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    new-array v2, v2, [[I

    invoke-interface {v1, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[I

    iput-object v1, v8, Lcom/termux/app/ux/UxClickStore$Point;->multiTrail:[[I

    .line 917
    iget-object v1, v0, Lcom/termux/app/ux/UxClickService;->recorded:Ljava/util/List;

    invoke-interface {v1, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 918
    invoke-direct {v0}, Lcom/termux/app/ux/UxClickService;->updateBarText()V

    .line 919
    return-void

    .line 905
    :cond_1
    :goto_0
    return-void
.end method

.method private onCapturedSwipe(FFFFI[I)V
    .locals 13

    .line 889
    move-object/from16 v0, p6

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 890
    iget-wide v3, p0, Lcom/termux/app/ux/UxClickService;->lastTapAt:J

    sub-long v3, v1, v3

    const-wide/16 v5, 0x4e20

    invoke-static {v5, v6, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    const-wide/16 v5, 0x28

    invoke-static {v5, v6, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    long-to-int v8, v3

    .line 891
    iput-wide v1, p0, Lcom/termux/app/ux/UxClickService;->lastTapAt:J

    .line 892
    new-instance v5, Lcom/termux/app/ux/UxClickStore$Point;

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result v7

    .line 893
    invoke-static/range {p3 .. p3}, Ljava/lang/Math;->round(F)I

    move-result v10

    invoke-static/range {p4 .. p4}, Ljava/lang/Math;->round(F)I

    move-result v11

    .line 894
    const/16 p1, 0xbb8

    move/from16 p2, p5

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/16 p2, 0x50

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result v12

    const/4 v9, 0x1

    invoke-direct/range {v5 .. v12}, Lcom/termux/app/ux/UxClickStore$Point;-><init>(IIIIIII)V

    .line 895
    if-eqz v0, :cond_0

    array-length p1, v0

    const/4 p2, 0x4

    if-lt p1, p2, :cond_0

    .line 896
    iput-object v0, v5, Lcom/termux/app/ux/UxClickStore$Point;->trail:[I

    .line 898
    :cond_0
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService;->recorded:Ljava/util/List;

    invoke-interface {p1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 899
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->updateBarText()V

    .line 900
    return-void
.end method

.method private onCapturedTap(FF)V
    .locals 6

    .line 874
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 875
    iget-wide v2, p0, Lcom/termux/app/ux/UxClickService;->lastTapAt:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x4e20

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    const-wide/16 v4, 0x28

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    long-to-int v2, v2

    .line 876
    iput-wide v0, p0, Lcom/termux/app/ux/UxClickService;->lastTapAt:J

    .line 877
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->recorded:Ljava/util/List;

    new-instance v1, Lcom/termux/app/ux/UxClickStore$Point;

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-direct {v1, p1, p2, v2}, Lcom/termux/app/ux/UxClickStore$Point;-><init>(III)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 878
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->updateBarText()V

    .line 879
    return-void
.end method

.method public static openSettings(Landroid/content/Context;)V
    .locals 3

    .line 150
    const/high16 v0, 0x10000000

    :try_start_0
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.ACCESSIBILITY_SETTINGS"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 151
    invoke-virtual {v1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 152
    invoke-virtual {p0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 160
    goto :goto_0

    .line 153
    :catchall_0
    move-exception v1

    .line 155
    :try_start_1
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.SETTINGS"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 156
    invoke-virtual {v1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 157
    invoke-virtual {p0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 159
    goto :goto_0

    .line 158
    :catchall_1
    move-exception p0

    .line 161
    :goto_0
    return-void
.end method

.method private pushSettingsToOverlay()V
    .locals 10

    .line 380
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    if-nez v0, :cond_0

    goto :goto_1

    .line 385
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget v0, v0, Lcom/termux/app/ux/UxClickStore$Settings;->mode:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 386
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget-boolean v0, v0, Lcom/termux/app/ux/UxClickStore$Settings;->loopForever:Z

    .line 387
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget v1, v1, Lcom/termux/app/ux/UxClickStore$Settings;->loopCount:I

    move v6, v0

    move v7, v1

    goto :goto_0

    .line 389
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget-boolean v0, v0, Lcom/termux/app/ux/UxClickStore$Settings;->singleLoopForever:Z

    .line 390
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget v1, v1, Lcom/termux/app/ux/UxClickStore$Settings;->singleLoopCount:I

    move v6, v0

    move v7, v1

    .line 392
    :goto_0
    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget-wide v3, v0, Lcom/termux/app/ux/UxClickStore$Settings;->intervalMs:J

    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget-boolean v5, v0, Lcom/termux/app/ux/UxClickStore$Settings;->unitIsMs:Z

    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget-wide v8, v0, Lcom/termux/app/ux/UxClickStore$Settings;->selectedConfigId:J

    invoke-virtual/range {v2 .. v9}, Lcom/termux/app/ux/UxClickOverlay;->applySettings(JZZIJ)V

    .line 394
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget-boolean v1, v1, Lcom/termux/app/ux/UxClickStore$Settings;->showMarker:Z

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxClickOverlay;->setMarkerVisible(Z)V

    .line 395
    return-void

    .line 381
    :cond_2
    :goto_1
    return-void
.end method

.method private removeCountdown()V
    .locals 1

    .line 672
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->countdownPill:Landroid/view/View;

    if-eqz v0, :cond_0

    .line 673
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->countdownPill:Landroid/view/View;

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxClickService;->removeWindow(Landroid/view/View;)V

    .line 674
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->countdownPill:Landroid/view/View;

    .line 676
    :cond_0
    return-void
.end method

.method private removeWindow(Landroid/view/View;)V
    .locals 1

    .line 1655
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->wm:Landroid/view/WindowManager;

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1656
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->wm:Landroid/view/WindowManager;

    invoke-interface {v0, p1}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1659
    :cond_0
    goto :goto_0

    .line 1658
    :catchall_0
    move-exception p1

    .line 1660
    :goto_0
    return-void
.end method

.method private runAfter(Ljava/lang/Runnable;)V
    .locals 2

    .line 1593
    if-nez p1, :cond_0

    .line 1594
    return-void

    .line 1596
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/termux/app/ux/UxClickService$13;

    invoke-direct {v1, p0, p1}, Lcom/termux/app/ux/UxClickService$13;-><init>(Lcom/termux/app/ux/UxClickService;Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1602
    return-void
.end method

.method private showCountdown(I)V
    .locals 4

    .line 648
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->removeCountdown()V

    .line 649
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->uiCtx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 650
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " \u79d2\u540e\u5f00\u59cb\u5f55\u5236\n\u70b9\u4e00\u4e0b=\u70b9\u51fb \u00b7 \u5212\u4e00\u4e0b=\u6ed1\u52a8"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 651
    const/high16 p1, 0x41500000    # 13.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 652
    const/4 p1, -0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 653
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 654
    const/high16 p1, 0x40000000    # 2.0f

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxClickService;->dp(F)I

    move-result p1

    int-to-float p1, p1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 655
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 656
    const v1, -0x19efece8

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 657
    const/high16 v1, 0x41800000    # 16.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxClickService;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 658
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 659
    const/high16 p1, 0x41900000    # 18.0f

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxClickService;->dp(F)I

    move-result v1

    const/high16 v2, 0x41400000    # 12.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxClickService;->dp(F)I

    move-result v3

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxClickService;->dp(F)I

    move-result p1

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxClickService;->dp(F)I

    move-result v2

    invoke-virtual {v0, v1, v3, p1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 661
    const/4 p1, -0x2

    invoke-direct {p0, p1, p1}, Lcom/termux/app/ux/UxClickService;->baseLp(II)Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    .line 663
    const/16 v1, 0x31

    iput v1, p1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 664
    const/high16 v1, 0x42dc0000    # 110.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxClickService;->dp(F)I

    move-result v1

    iput v1, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 666
    iget v1, p1, Landroid/view/WindowManager$LayoutParams;->flags:I

    or-int/lit8 v1, v1, 0x10

    iput v1, p1, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 667
    invoke-direct {p0, v0, p1}, Lcom/termux/app/ux/UxClickService;->addWindow(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;)V

    .line 668
    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->countdownPill:Landroid/view/View;

    .line 669
    return-void
.end method

.method private startSingle()V
    .locals 6

    .line 458
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    if-nez v0, :cond_0

    .line 459
    invoke-static {p0}, Lcom/termux/app/ux/UxClickStore;->loadSettings(Landroid/content/Context;)Lcom/termux/app/ux/UxClickStore$Settings;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    .line 461
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget v0, v0, Lcom/termux/app/ux/UxClickStore$Settings;->markerX:I

    .line 462
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget v1, v1, Lcom/termux/app/ux/UxClickStore$Settings;->markerY:I

    .line 463
    if-ltz v0, :cond_1

    if-gez v1, :cond_2

    .line 464
    :cond_1
    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    if-eqz v2, :cond_2

    .line 465
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxClickOverlay;->getMarkerX()I

    move-result v0

    .line 466
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-virtual {v1}, Lcom/termux/app/ux/UxClickOverlay;->getMarkerY()I

    move-result v1

    .line 469
    :cond_2
    if-ltz v0, :cond_8

    if-gez v1, :cond_3

    goto :goto_0

    .line 476
    :cond_3
    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget v2, v2, Lcom/termux/app/ux/UxClickStore$Settings;->markerX:I

    if-ne v2, v0, :cond_4

    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget v2, v2, Lcom/termux/app/ux/UxClickStore$Settings;->markerY:I

    if-eq v2, v1, :cond_5

    .line 477
    :cond_4
    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iput v0, v2, Lcom/termux/app/ux/UxClickStore$Settings;->markerX:I

    .line 478
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iput v1, v0, Lcom/termux/app/ux/UxClickStore$Settings;->markerY:I

    .line 479
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    invoke-static {p0, v0}, Lcom/termux/app/ux/UxClickStore;->saveSettings(Landroid/content/Context;Lcom/termux/app/ux/UxClickStore$Settings;)V

    .line 481
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->singleMode:Z

    .line 482
    const/4 v1, 0x0

    iput v1, p0, Lcom/termux/app/ux/UxClickService;->singleRuns:I

    .line 483
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    if-eqz v1, :cond_6

    .line 484
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-virtual {v1, v0}, Lcom/termux/app/ux/UxClickOverlay;->setRunning(Z)V

    .line 486
    :cond_6
    sget-object v1, Lcom/termux/app/ux/UxClickService;->ui:Lcom/termux/app/ux/UxClickService$Ui;

    .line 487
    if-eqz v1, :cond_7

    .line 488
    invoke-interface {v1, v0}, Lcom/termux/app/ux/UxClickService$Ui;->onPlayStateChanged(Z)V

    .line 490
    :cond_7
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->singleStep:Ljava/lang/Runnable;

    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget-wide v2, v2, Lcom/termux/app/ux/UxClickStore$Settings;->intervalMs:J

    const-wide/16 v4, 0x32

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 491
    return-void

    .line 470
    :cond_8
    :goto_0
    const-string v0, "\u8fd8\u6ca1\u6709\u8bbe\u7f6e\u70b9\u51fb\u4f4d\u7f6e"

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxClickService;->toast(Ljava/lang/String;)V

    .line 471
    return-void
.end method

.method private straightPath(IIII)Landroid/graphics/Path;
    .locals 1

    .line 1480
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    .line 1481
    int-to-float p1, p1

    int-to-float p2, p2

    invoke-virtual {v0, p1, p2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1482
    int-to-float p1, p3

    int-to-float p2, p4

    invoke-virtual {v0, p1, p2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1483
    return-object v0
.end method

.method private swipe(Lcom/termux/app/ux/UxClickStore$Point;Ljava/lang/Runnable;)Z
    .locals 14

    .line 1456
    const/16 v1, 0xbb8

    iget v2, p1, Lcom/termux/app/ux/UxClickStore$Point;->dur:I

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/16 v2, 0x50

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 1457
    new-instance v4, Landroid/accessibilityservice/GestureDescription$Builder;

    invoke-direct {v4}, Landroid/accessibilityservice/GestureDescription$Builder;-><init>()V

    .line 1458
    invoke-virtual {p1}, Lcom/termux/app/ux/UxClickStore$Point;->hasMultiTrail()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1459
    iget-object v1, p1, Lcom/termux/app/ux/UxClickStore$Point;->multiTrail:[[I

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v6, v1, v3

    .line 1460
    const/4 v7, 0x0

    invoke-direct {p0, v6, v7, v7}, Lcom/termux/app/ux/UxClickService;->buildSmoothPath([ILjava/lang/Integer;Ljava/lang/Integer;)Landroid/graphics/Path;

    move-result-object v9

    .line 1461
    invoke-virtual {v9}, Landroid/graphics/Path;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_0

    .line 1462
    goto :goto_1

    .line 1464
    :cond_0
    new-instance v8, Landroid/accessibilityservice/GestureDescription$StrokeDescription;

    const-wide/16 v10, 0x0

    int-to-long v12, v5

    invoke-direct/range {v8 .. v13}, Landroid/accessibilityservice/GestureDescription$StrokeDescription;-><init>(Landroid/graphics/Path;JJ)V

    invoke-virtual {v4, v8}, Landroid/accessibilityservice/GestureDescription$Builder;->addStroke(Landroid/accessibilityservice/GestureDescription$StrokeDescription;)Landroid/accessibilityservice/GestureDescription$Builder;

    .line 1459
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1466
    :cond_1
    iget-object v1, p1, Lcom/termux/app/ux/UxClickStore$Point;->multiTrail:[[I

    iget-object v0, p1, Lcom/termux/app/ux/UxClickStore$Point;->multiTrail:[[I

    array-length v0, v0

    add-int/lit8 v0, v0, -0x1

    aget-object v0, v1, v0

    .line 1467
    array-length v1, v0

    add-int/lit8 v1, v1, -0x2

    aget v6, v0, v1

    array-length v1, v0

    add-int/lit8 v1, v1, -0x1

    aget v7, v0, v1

    move-object v3, p0

    move-object/from16 v8, p2

    invoke-direct/range {v3 .. v8}, Lcom/termux/app/ux/UxClickService;->dispatch(Landroid/accessibilityservice/GestureDescription$Builder;IIILjava/lang/Runnable;)Z

    move-result v0

    return v0

    .line 1469
    :cond_2
    invoke-virtual {p1}, Lcom/termux/app/ux/UxClickStore$Point;->hasTrail()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 1470
    iget-object v1, p1, Lcom/termux/app/ux/UxClickStore$Point;->trail:[I

    iget v2, p1, Lcom/termux/app/ux/UxClickStore$Point;->x:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v6, p1, Lcom/termux/app/ux/UxClickStore$Point;->y:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-direct {p0, v1, v2, v6}, Lcom/termux/app/ux/UxClickService;->buildSmoothPath([ILjava/lang/Integer;Ljava/lang/Integer;)Landroid/graphics/Path;

    move-result-object v1

    goto :goto_2

    .line 1471
    :cond_3
    iget v1, p1, Lcom/termux/app/ux/UxClickStore$Point;->x:I

    iget v2, p1, Lcom/termux/app/ux/UxClickStore$Point;->y:I

    iget v6, p1, Lcom/termux/app/ux/UxClickStore$Point;->ex:I

    iget v7, p1, Lcom/termux/app/ux/UxClickStore$Point;->ey:I

    invoke-direct {p0, v1, v2, v6, v7}, Lcom/termux/app/ux/UxClickService;->straightPath(IIII)Landroid/graphics/Path;

    move-result-object v1

    .line 1472
    :goto_2
    invoke-virtual {v1}, Landroid/graphics/Path;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 1473
    iget v1, p1, Lcom/termux/app/ux/UxClickStore$Point;->x:I

    iget v2, p1, Lcom/termux/app/ux/UxClickStore$Point;->y:I

    iget v6, p1, Lcom/termux/app/ux/UxClickStore$Point;->ex:I

    iget v7, p1, Lcom/termux/app/ux/UxClickStore$Point;->ey:I

    invoke-direct {p0, v1, v2, v6, v7}, Lcom/termux/app/ux/UxClickService;->straightPath(IIII)Landroid/graphics/Path;

    move-result-object v1

    move-object v7, v1

    goto :goto_3

    .line 1472
    :cond_4
    move-object v7, v1

    .line 1475
    :goto_3
    new-instance v6, Landroid/accessibilityservice/GestureDescription$StrokeDescription;

    const-wide/16 v8, 0x0

    int-to-long v10, v5

    invoke-direct/range {v6 .. v11}, Landroid/accessibilityservice/GestureDescription$StrokeDescription;-><init>(Landroid/graphics/Path;JJ)V

    invoke-virtual {v4, v6}, Landroid/accessibilityservice/GestureDescription$Builder;->addStroke(Landroid/accessibilityservice/GestureDescription$StrokeDescription;)Landroid/accessibilityservice/GestureDescription$Builder;

    .line 1476
    iget v6, p1, Lcom/termux/app/ux/UxClickStore$Point;->ex:I

    iget v7, p1, Lcom/termux/app/ux/UxClickStore$Point;->ey:I

    move-object v3, p0

    move-object/from16 v8, p2

    invoke-direct/range {v3 .. v8}, Lcom/termux/app/ux/UxClickService;->dispatch(Landroid/accessibilityservice/GestureDescription$Builder;IIILjava/lang/Runnable;)Z

    move-result v0

    return v0
.end method

.method private tap(IILjava/lang/Runnable;)Z
    .locals 6

    .line 1439
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    .line 1440
    int-to-float v0, p1

    int-to-float v2, p2

    invoke-virtual {v1, v0, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1441
    const/16 v2, 0x3c

    move-object v0, p0

    move v3, p1

    move v4, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/termux/app/ux/UxClickService;->inject(Landroid/graphics/Path;IIILjava/lang/Runnable;)Z

    move-result p1

    return p1
.end method

.method private toast(Ljava/lang/String;)V
    .locals 2

    .line 1664
    :try_start_0
    invoke-virtual {p0}, Lcom/termux/app/ux/UxClickService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1666
    goto :goto_0

    .line 1665
    :catchall_0
    move-exception p1

    .line 1667
    :goto_0
    return-void
.end method

.method private togglePause()V
    .locals 4

    .line 833
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->capture:Lcom/termux/app/ux/UxClickService$CaptureView;

    if-nez v0, :cond_0

    .line 834
    return-void

    .line 836
    :cond_0
    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->paused:Z

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    iput-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->paused:Z

    .line 837
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->capture:Lcom/termux/app/ux/UxClickService$CaptureView;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxClickService$CaptureView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager$LayoutParams;

    .line 838
    iget-boolean v2, p0, Lcom/termux/app/ux/UxClickService;->paused:Z

    if-eqz v2, :cond_1

    .line 839
    iget v2, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    or-int/lit8 v2, v2, 0x10

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    goto :goto_0

    .line 841
    :cond_1
    iget v2, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    and-int/lit8 v2, v2, -0x11

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 842
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/termux/app/ux/UxClickService;->lastTapAt:J

    .line 845
    :goto_0
    :try_start_0
    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->wm:Landroid/view/WindowManager;

    iget-object v3, p0, Lcom/termux/app/ux/UxClickService;->capture:Lcom/termux/app/ux/UxClickService$CaptureView;

    invoke-interface {v2, v3, v0}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 847
    goto :goto_1

    .line 846
    :catchall_0
    move-exception v0

    .line 848
    :goto_1
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->recordBar:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->recordBar:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    if-le v0, v1, :cond_3

    .line 849
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->recordBar:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/termux/app/ux/UxClickService;->paused:Z

    if-eqz v1, :cond_2

    const-string v1, "\u7ee7\u7eed"

    goto :goto_2

    :cond_2
    const-string v1, "\u6682\u505c"

    :goto_2
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 851
    :cond_3
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->updateBarText()V

    .line 852
    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->paused:Z

    if-eqz v0, :cond_4

    const-string v0, "\u5df2\u6682\u505c\uff0c\u53ef\u81ea\u7531\u5207\u6362\u9875\u9762"

    goto :goto_3

    :cond_4
    const-string v0, "\u7ee7\u7eed\u5f55\u5236"

    :goto_3
    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxClickService;->toast(Ljava/lang/String;)V

    .line 853
    return-void
.end method

.method private toggleRun()V
    .locals 2

    .line 441
    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->playing:Z

    if-nez v0, :cond_5

    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->singleMode:Z

    if-eqz v0, :cond_0

    goto :goto_2

    .line 445
    :cond_0
    invoke-virtual {p0}, Lcom/termux/app/ux/UxClickService;->getMode()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_4

    .line 446
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->activeScript:Lcom/termux/app/ux/UxClickStore$Script;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->activeScript:Lcom/termux/app/ux/UxClickStore$Script;

    iget-object v0, v0, Lcom/termux/app/ux/UxClickStore$Script;->points:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    .line 450
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->activeScript:Lcom/termux/app/ux/UxClickStore$Script;

    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget-boolean v1, v1, Lcom/termux/app/ux/UxClickStore$Settings;->loopForever:Z

    if-eqz v1, :cond_2

    const/4 v1, 0x0

    goto :goto_0

    :cond_2
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget v1, v1, Lcom/termux/app/ux/UxClickStore$Settings;->loopCount:I

    :goto_0
    invoke-virtual {p0, v0, v1}, Lcom/termux/app/ux/UxClickService;->play(Lcom/termux/app/ux/UxClickStore$Script;I)V

    .line 451
    return-void

    .line 447
    :cond_3
    :goto_1
    const-string v0, "\u8bf7\u5148\u9009\u4e00\u4e2a\u914d\u7f6e\uff0c\u6216\u5f55\u5236\u4e00\u4e2a\u65b0\u7684"

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxClickService;->toast(Ljava/lang/String;)V

    .line 448
    return-void

    .line 453
    :cond_4
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->startSingle()V

    .line 454
    return-void

    .line 442
    :cond_5
    :goto_2
    invoke-virtual {p0}, Lcom/termux/app/ux/UxClickService;->stopRun()V

    .line 443
    return-void
.end method

.method private updateBarText()V
    .locals 6

    .line 856
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->recordBar:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    .line 857
    return-void

    .line 859
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->recordBar:Landroid/widget/LinearLayout;

    const-string v1, "uxclick_count"

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 860
    if-eqz v0, :cond_5

    .line 861
    nop

    .line 862
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->recorded:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/termux/app/ux/UxClickStore$Point;

    .line 863
    invoke-virtual {v3}, Lcom/termux/app/ux/UxClickStore$Point;->isSwipe()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 864
    add-int/lit8 v2, v2, 0x1

    .line 866
    :cond_1
    goto :goto_0

    .line 867
    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/termux/app/ux/UxClickService;->recorded:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " \u6b65"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ""

    if-lez v2, :cond_3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\uff08"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " \u6ed1\uff09"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_3
    move-object v2, v3

    :goto_1
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 868
    iget-boolean v2, p0, Lcom/termux/app/ux/UxClickService;->paused:Z

    if-eqz v2, :cond_4

    const-string v3, " \u00b7 \u5df2\u6682\u505c"

    :cond_4
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 869
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 871
    :cond_5
    return-void
.end method


# virtual methods
.method public applyInterval(JZ)V
    .locals 1

    .line 341
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    if-nez v0, :cond_0

    .line 342
    invoke-static {p0}, Lcom/termux/app/ux/UxClickStore;->loadSettings(Landroid/content/Context;)Lcom/termux/app/ux/UxClickStore$Settings;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    .line 344
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iput-wide p1, v0, Lcom/termux/app/ux/UxClickStore$Settings;->intervalMs:J

    .line 345
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iput-boolean p3, p1, Lcom/termux/app/ux/UxClickStore$Settings;->unitIsMs:Z

    .line 346
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    invoke-static {p0, p1}, Lcom/termux/app/ux/UxClickStore;->saveSettings(Landroid/content/Context;Lcom/termux/app/ux/UxClickStore$Settings;)V

    .line 347
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->pushSettingsToOverlay()V

    .line 348
    return-void
.end method

.method public applyLoop(ZI)V
    .locals 1

    .line 352
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    if-nez v0, :cond_0

    .line 353
    invoke-static {p0}, Lcom/termux/app/ux/UxClickStore;->loadSettings(Landroid/content/Context;)Lcom/termux/app/ux/UxClickStore$Settings;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    .line 355
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iput-boolean p1, v0, Lcom/termux/app/ux/UxClickStore$Settings;->loopForever:Z

    .line 356
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iput p2, p1, Lcom/termux/app/ux/UxClickStore$Settings;->loopCount:I

    .line 357
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    invoke-static {p0, p1}, Lcom/termux/app/ux/UxClickStore;->saveSettings(Landroid/content/Context;Lcom/termux/app/ux/UxClickStore$Settings;)V

    .line 358
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->pushSettingsToOverlay()V

    .line 359
    return-void
.end method

.method public applySingleLoop(ZI)V
    .locals 1

    .line 363
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    if-nez v0, :cond_0

    .line 364
    invoke-static {p0}, Lcom/termux/app/ux/UxClickStore;->loadSettings(Landroid/content/Context;)Lcom/termux/app/ux/UxClickStore$Settings;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    .line 366
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iput-boolean p1, v0, Lcom/termux/app/ux/UxClickStore$Settings;->singleLoopForever:Z

    .line 367
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iput p2, p1, Lcom/termux/app/ux/UxClickStore$Settings;->singleLoopCount:I

    .line 368
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    invoke-static {p0, p1}, Lcom/termux/app/ux/UxClickStore;->saveSettings(Landroid/content/Context;Lcom/termux/app/ux/UxClickStore$Settings;)V

    .line 369
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->pushSettingsToOverlay()V

    .line 370
    return-void
.end method

.method public getMode()I
    .locals 1

    .line 428
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    if-nez v0, :cond_0

    .line 429
    invoke-static {p0}, Lcom/termux/app/ux/UxClickStore;->loadSettings(Landroid/content/Context;)Lcom/termux/app/ux/UxClickStore$Settings;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    .line 431
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget v0, v0, Lcom/termux/app/ux/UxClickStore$Settings;->mode:I

    return v0
.end method

.method public getOverlayError()Ljava/lang/String;
    .locals 1

    .line 318
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->lastOverlayError:Ljava/lang/String;

    return-object v0
.end method

.method public hideOverlay()V
    .locals 1

    .line 329
    invoke-virtual {p0}, Lcom/termux/app/ux/UxClickService;->stopRun()V

    .line 330
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    if-eqz v0, :cond_0

    .line 331
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxClickOverlay;->hide()V

    .line 333
    :cond_0
    return-void
.end method

.method public isOverlayVisible()Z
    .locals 1

    .line 336
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxClickOverlay;->isVisible()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isPlaying()Z
    .locals 1

    .line 597
    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->playing:Z

    return v0
.end method

.method public isRecording()Z
    .locals 1

    .line 593
    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->recording:Z

    return v0
.end method

.method public isRunning()Z
    .locals 1

    .line 608
    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->playing:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->singleMode:Z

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

.method public onAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V
    .locals 1

    .line 555
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->adSkip:Lcom/termux/app/ux/UxAdSkipEngine;

    if-eqz v0, :cond_0

    .line 556
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->adSkip:Lcom/termux/app/ux/UxAdSkipEngine;

    invoke-virtual {v0, p1}, Lcom/termux/app/ux/UxAdSkipEngine;->onEvent(Landroid/view/accessibility/AccessibilityEvent;)V

    .line 558
    :cond_0
    return-void
.end method

.method public onInterrupt()V
    .locals 1

    .line 569
    invoke-virtual {p0}, Lcom/termux/app/ux/UxClickService;->stopRun()V

    .line 570
    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->recording:Z

    if-eqz v0, :cond_0

    .line 571
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/termux/app/ux/UxClickService;->stopRecording(Z)V

    .line 573
    :cond_0
    return-void
.end method

.method protected onServiceConnected()V
    .locals 2

    .line 167
    invoke-super {p0}, Landroid/accessibilityservice/AccessibilityService;->onServiceConnected()V

    .line 168
    sput-object p0, Lcom/termux/app/ux/UxClickService;->instance:Lcom/termux/app/ux/UxClickService;

    .line 169
    const-string v0, "window"

    invoke-virtual {p0, v0}, Lcom/termux/app/ux/UxClickService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->wm:Landroid/view/WindowManager;

    .line 170
    iput-object p0, p0, Lcom/termux/app/ux/UxClickService;->uiCtx:Landroid/content/Context;

    .line 171
    invoke-static {p0}, Lcom/termux/app/ux/UxClickStore;->loadSettings(Landroid/content/Context;)Lcom/termux/app/ux/UxClickStore$Settings;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    .line 174
    invoke-static {p0}, Lcom/termux/app/ux/UxAdSkipEngine;->applyServiceInfo(Landroid/accessibilityservice/AccessibilityService;)V

    .line 175
    new-instance v0, Lcom/termux/app/ux/UxAdSkipEngine;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/UxAdSkipEngine;-><init>(Landroid/accessibilityservice/AccessibilityService;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->adSkip:Lcom/termux/app/ux/UxAdSkipEngine;

    .line 176
    new-instance v0, Lcom/termux/app/ux/UxClickOverlay;

    new-instance v1, Lcom/termux/app/ux/UxClickService$1;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxClickService$1;-><init>(Lcom/termux/app/ux/UxClickService;)V

    invoke-direct {v0, p0, v1}, Lcom/termux/app/ux/UxClickOverlay;-><init>(Landroid/content/Context;Lcom/termux/app/ux/UxClickOverlay$Host;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    .line 249
    return-void
.end method

.method public onUnbind(Landroid/content/Intent;)Z
    .locals 2

    .line 577
    const/4 v0, 0x0

    sput-object v0, Lcom/termux/app/ux/UxClickService;->instance:Lcom/termux/app/ux/UxClickService;

    .line 578
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->adSkip:Lcom/termux/app/ux/UxAdSkipEngine;

    if-eqz v1, :cond_0

    .line 579
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->adSkip:Lcom/termux/app/ux/UxAdSkipEngine;

    invoke-virtual {v1}, Lcom/termux/app/ux/UxAdSkipEngine;->shutdown()V

    .line 580
    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->adSkip:Lcom/termux/app/ux/UxAdSkipEngine;

    .line 582
    :cond_0
    invoke-virtual {p0}, Lcom/termux/app/ux/UxClickService;->stopRun()V

    .line 583
    invoke-virtual {p0}, Lcom/termux/app/ux/UxClickService;->hideOverlay()V

    .line 584
    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->recording:Z

    if-eqz v0, :cond_1

    .line 585
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/termux/app/ux/UxClickService;->stopRecording(Z)V

    .line 587
    :cond_1
    invoke-super {p0, p1}, Landroid/accessibilityservice/AccessibilityService;->onUnbind(Landroid/content/Intent;)Z

    move-result p1

    return p1
.end method

.method public play(Lcom/termux/app/ux/UxClickStore$Script;I)V
    .locals 3

    .line 1281
    if-eqz p1, :cond_6

    iget-object v0, p1, Lcom/termux/app/ux/UxClickStore$Script;->points:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 1285
    :cond_0
    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->recording:Z

    if-eqz v0, :cond_1

    .line 1286
    const-string p1, "\u8bf7\u5148\u7ed3\u675f\u5f55\u5236"

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxClickService;->toast(Ljava/lang/String;)V

    .line 1287
    return-void

    .line 1291
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxClickOverlay;->isVisible()Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    .line 1297
    :cond_2
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->singleMode:Z

    .line 1298
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->handler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->singleStep:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1299
    invoke-virtual {p0}, Lcom/termux/app/ux/UxClickService;->stopPlay()V

    .line 1300
    invoke-static {p1}, Lcom/termux/app/ux/UxClickStore;->copyOf(Lcom/termux/app/ux/UxClickStore$Script;)Lcom/termux/app/ux/UxClickStore$Script;

    move-result-object p1

    iput-object p1, p0, Lcom/termux/app/ux/UxClickService;->current:Lcom/termux/app/ux/UxClickStore$Script;

    .line 1301
    iput p2, p0, Lcom/termux/app/ux/UxClickService;->loopsLeft:I

    .line 1302
    iput v0, p0, Lcom/termux/app/ux/UxClickService;->loopDone:I

    .line 1303
    iput v0, p0, Lcom/termux/app/ux/UxClickService;->pointIndex:I

    .line 1304
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/termux/app/ux/UxClickService;->playing:Z

    .line 1305
    iget-object p2, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    if-eqz p2, :cond_3

    .line 1308
    iget-object p2, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-virtual {p2, p1}, Lcom/termux/app/ux/UxClickOverlay;->setRunning(Z)V

    .line 1310
    :cond_3
    sget-object p2, Lcom/termux/app/ux/UxClickService;->ui:Lcom/termux/app/ux/UxClickService$Ui;

    .line 1311
    if-eqz p2, :cond_4

    .line 1312
    invoke-interface {p2, p1}, Lcom/termux/app/ux/UxClickService$Ui;->onPlayStateChanged(Z)V

    .line 1314
    :cond_4
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService;->handler:Landroid/os/Handler;

    iget-object p2, p0, Lcom/termux/app/ux/UxClickService;->step:Ljava/lang/Runnable;

    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->current:Lcom/termux/app/ux/UxClickStore$Script;

    iget-object v1, v1, Lcom/termux/app/ux/UxClickStore$Script;->points:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/termux/app/ux/UxClickStore$Point;

    iget v0, v0, Lcom/termux/app/ux/UxClickStore$Point;->d:I

    const/16 v1, 0xc8

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-long v0, v0

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1315
    return-void

    .line 1292
    :cond_5
    :goto_0
    const-string p1, "\u8bf7\u5148\u542f\u52a8\u60ac\u6d6e\u63a7\u5236\u5668"

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxClickService;->toast(Ljava/lang/String;)V

    .line 1293
    return-void

    .line 1282
    :cond_6
    :goto_1
    const-string p1, "\u811a\u672c\u662f\u7a7a\u7684"

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxClickService;->toast(Ljava/lang/String;)V

    .line 1283
    return-void
.end method

.method public reloadAdSkip()V
    .locals 1

    .line 562
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->adSkip:Lcom/termux/app/ux/UxAdSkipEngine;

    if-eqz v0, :cond_0

    .line 563
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->adSkip:Lcom/termux/app/ux/UxAdSkipEngine;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxAdSkipEngine;->reload()V

    .line 565
    :cond_0
    return-void
.end method

.method public showOverlay()Z
    .locals 4

    .line 256
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 257
    const-string v0, "\u65e0\u969c\u788d\u670d\u52a1\u8fd8\u6ca1\u8fde\u4e0a"

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->lastOverlayError:Ljava/lang/String;

    .line 258
    return v1

    .line 260
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    if-nez v0, :cond_1

    .line 261
    invoke-static {p0}, Lcom/termux/app/ux/UxClickStore;->loadSettings(Landroid/content/Context;)Lcom/termux/app/ux/UxClickStore$Settings;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    .line 263
    :cond_1
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->lastOverlayError:Ljava/lang/String;

    .line 265
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget v2, v2, Lcom/termux/app/ux/UxClickStore$Settings;->markerX:I

    iget-object v3, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget v3, v3, Lcom/termux/app/ux/UxClickStore$Settings;->markerY:I

    invoke-virtual {v0, v2, v3}, Lcom/termux/app/ux/UxClickOverlay;->show(II)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 269
    nop

    .line 270
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxClickOverlay;->isVisible()Z

    move-result v0

    if-nez v0, :cond_3

    .line 271
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxClickOverlay;->getLastError()Ljava/lang/String;

    move-result-object v0

    .line 272
    if-nez v0, :cond_2

    const-string v0, "\u7a97\u53e3\u6ca1\u6709\u771f\u6b63\u6dfb\u52a0\u5230\u5c4f\u5e55\u4e0a"

    :cond_2
    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->lastOverlayError:Ljava/lang/String;

    .line 273
    return v1

    .line 275
    :cond_3
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->pushSettingsToOverlay()V

    .line 276
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget v2, v2, Lcom/termux/app/ux/UxClickStore$Settings;->mode:I

    invoke-virtual {v0, v2}, Lcom/termux/app/ux/UxClickOverlay;->setMode(I)V

    .line 277
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {p0}, Lcom/termux/app/ux/UxClickStore;->load(Landroid/content/Context;)Ljava/util/List;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/termux/app/ux/UxClickOverlay;->setScripts(Ljava/util/List;)V

    .line 278
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxClickOverlay;->setRunning(Z)V

    .line 279
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget-wide v0, v0, Lcom/termux/app/ux/UxClickStore$Settings;->selectedConfigId:J

    invoke-static {p0, v0, v1}, Lcom/termux/app/ux/UxClickStore;->find(Landroid/content/Context;J)Lcom/termux/app/ux/UxClickStore$Script;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->activeScript:Lcom/termux/app/ux/UxClickStore$Script;

    .line 280
    const/4 v0, 0x1

    return v0

    .line 266
    :catchall_0
    move-exception v0

    .line 267
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5185\u90e8\u9519\u8bef\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->lastOverlayError:Ljava/lang/String;

    .line 268
    return v1
.end method

.method public startMultiMode()Z
    .locals 4

    .line 301
    nop

    .line 302
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxClickOverlay;->isVisible()Z

    move-result v0

    if-nez v0, :cond_1

    .line 303
    :cond_0
    invoke-virtual {p0}, Lcom/termux/app/ux/UxClickService;->showOverlay()Z

    move-result v0

    if-nez v0, :cond_1

    .line 304
    return v1

    .line 307
    :cond_1
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/termux/app/ux/UxClickService;->switchMode(I)V

    .line 308
    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->activeScript:Lcom/termux/app/ux/UxClickStore$Script;

    if-eqz v2, :cond_4

    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->activeScript:Lcom/termux/app/ux/UxClickStore$Script;

    iget-object v2, v2, Lcom/termux/app/ux/UxClickStore$Script;->points:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_1

    .line 312
    :cond_2
    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->activeScript:Lcom/termux/app/ux/UxClickStore$Script;

    iget-object v3, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget-boolean v3, v3, Lcom/termux/app/ux/UxClickStore$Settings;->loopForever:Z

    if-eqz v3, :cond_3

    goto :goto_0

    :cond_3
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget v1, v1, Lcom/termux/app/ux/UxClickStore$Settings;->loopCount:I

    :goto_0
    invoke-virtual {p0, v2, v1}, Lcom/termux/app/ux/UxClickService;->play(Lcom/termux/app/ux/UxClickStore$Script;I)V

    .line 313
    return v0

    .line 309
    :cond_4
    :goto_1
    const-string v0, "\u8bf7\u5148\u9009\u4e00\u4e2a\u914d\u7f6e\uff0c\u6216\u5f55\u5236\u4e00\u4e2a\u65b0\u7684"

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxClickService;->toast(Ljava/lang/String;)V

    .line 310
    return v1
.end method

.method public startRecording()V
    .locals 3

    .line 613
    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->recording:Z

    if-nez v0, :cond_3

    invoke-virtual {p0}, Lcom/termux/app/ux/UxClickService;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 617
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->recording:Z

    .line 618
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/termux/app/ux/UxClickService;->paused:Z

    .line 619
    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->recorded:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 622
    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-virtual {v2}, Lcom/termux/app/ux/UxClickOverlay;->isVisible()Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_0

    :cond_1
    move v0, v1

    :goto_0
    iput-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->menuVisibleBeforeRecording:Z

    .line 623
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    if-eqz v0, :cond_2

    .line 624
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxClickOverlay;->hide()V

    .line 626
    :cond_2
    const/4 v0, 0x3

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxClickService;->countdown(I)V

    .line 627
    return-void

    .line 614
    :cond_3
    :goto_1
    invoke-virtual {p0}, Lcom/termux/app/ux/UxClickService;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v0, "\u6b63\u5728\u81ea\u52a8\u70b9\u51fb\uff0c\u5148\u505c\u6b62\u518d\u5f55\u5236"

    goto :goto_2

    :cond_4
    const-string v0, "\u5df2\u7ecf\u5728\u5f55\u5236\u4e2d"

    :goto_2
    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxClickService;->toast(Ljava/lang/String;)V

    .line 615
    return-void
.end method

.method public startSingleMode()Z
    .locals 2

    .line 288
    nop

    .line 289
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxClickOverlay;->isVisible()Z

    move-result v0

    if-nez v0, :cond_1

    .line 290
    :cond_0
    invoke-virtual {p0}, Lcom/termux/app/ux/UxClickService;->showOverlay()Z

    move-result v0

    if-nez v0, :cond_1

    .line 291
    return v1

    .line 294
    :cond_1
    invoke-virtual {p0, v1}, Lcom/termux/app/ux/UxClickService;->switchMode(I)V

    .line 295
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->startSingle()V

    .line 296
    const/4 v0, 0x1

    return v0
.end method

.method public stopPlay()V
    .locals 4

    .line 1617
    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->playing:Z

    .line 1618
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/termux/app/ux/UxClickService;->playing:Z

    .line 1619
    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->handler:Landroid/os/Handler;

    iget-object v3, p0, Lcom/termux/app/ux/UxClickService;->step:Ljava/lang/Runnable;

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1620
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/termux/app/ux/UxClickService;->current:Lcom/termux/app/ux/UxClickStore$Script;

    .line 1621
    iput v1, p0, Lcom/termux/app/ux/UxClickService;->pointIndex:I

    .line 1622
    if-eqz v0, :cond_0

    .line 1623
    sget-object v0, Lcom/termux/app/ux/UxClickService;->ui:Lcom/termux/app/ux/UxClickService$Ui;

    .line 1624
    if-eqz v0, :cond_0

    .line 1625
    invoke-interface {v0, v1}, Lcom/termux/app/ux/UxClickService$Ui;->onPlayStateChanged(Z)V

    .line 1628
    :cond_0
    return-void
.end method

.method public stopRecording(Z)V
    .locals 9

    .line 922
    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->recording:Z

    if-nez v0, :cond_0

    .line 923
    return-void

    .line 925
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->recording:Z

    .line 926
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->removeCountdown()V

    .line 927
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->capture:Lcom/termux/app/ux/UxClickService$CaptureView;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 928
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->capture:Lcom/termux/app/ux/UxClickService$CaptureView;

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxClickService;->removeWindow(Landroid/view/View;)V

    .line 929
    iput-object v2, p0, Lcom/termux/app/ux/UxClickService;->capture:Lcom/termux/app/ux/UxClickService$CaptureView;

    .line 931
    :cond_1
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->recordBar:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_2

    .line 932
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->recordBar:Landroid/widget/LinearLayout;

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxClickService;->removeWindow(Landroid/view/View;)V

    .line 933
    iput-object v2, p0, Lcom/termux/app/ux/UxClickService;->recordBar:Landroid/widget/LinearLayout;

    .line 936
    :cond_2
    iget-boolean v1, p0, Lcom/termux/app/ux/UxClickService;->menuVisibleBeforeRecording:Z

    if-eqz v1, :cond_6

    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    if-eqz v1, :cond_6

    .line 937
    iput-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->menuVisibleBeforeRecording:Z

    .line 938
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    const/4 v3, -0x1

    if-eqz v2, :cond_3

    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget v2, v2, Lcom/termux/app/ux/UxClickStore$Settings;->markerX:I

    goto :goto_0

    :cond_3
    move v2, v3

    .line 939
    :goto_0
    iget-object v4, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    if-eqz v4, :cond_4

    iget-object v3, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget v3, v3, Lcom/termux/app/ux/UxClickStore$Settings;->markerY:I

    .line 938
    :cond_4
    invoke-virtual {v1, v2, v3}, Lcom/termux/app/ux/UxClickOverlay;->show(II)Z

    .line 940
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-virtual {v1}, Lcom/termux/app/ux/UxClickOverlay;->isVisible()Z

    move-result v1

    if-nez v1, :cond_5

    .line 941
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u60ac\u6d6e\u5c42\u6ca1\u80fd\u6062\u590d\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-virtual {v2}, Lcom/termux/app/ux/UxClickOverlay;->getLastError()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxClickService;->toast(Ljava/lang/String;)V

    .line 944
    :cond_5
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-virtual {v1, v0}, Lcom/termux/app/ux/UxClickOverlay;->setTouchThrough(Z)V

    .line 945
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->pushSettingsToOverlay()V

    .line 946
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {p0}, Lcom/termux/app/ux/UxClickStore;->load(Landroid/content/Context;)Ljava/util/List;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/termux/app/ux/UxClickOverlay;->setScripts(Ljava/util/List;)V

    .line 948
    :cond_6
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->recorded:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    .line 949
    if-eqz p1, :cond_8

    if-lez v1, :cond_8

    .line 951
    new-instance p1, Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->recorded:Ljava/util/List;

    invoke-direct {p1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 952
    invoke-static {p0}, Lcom/termux/app/ux/UxClickOverlay;->realScreenSize(Landroid/content/Context;)[I

    move-result-object v2

    .line 953
    aget v3, v2, v0

    .line 954
    const/4 v4, 0x1

    aget v2, v2, v4

    .line 955
    iget-object v5, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    const-string v6, "\u914d\u7f6e "

    if-eqz v5, :cond_7

    .line 956
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {p0}, Lcom/termux/app/ux/UxClickStore;->load(Landroid/content/Context;)Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    add-int/2addr v6, v4

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lcom/termux/app/ux/UxClickService$9;

    invoke-direct {v5, p0, v3, v2, p1}, Lcom/termux/app/ux/UxClickService$9;-><init>(Lcom/termux/app/ux/UxClickService;IILjava/util/List;)V

    invoke-virtual {v1, v4, v5}, Lcom/termux/app/ux/UxClickOverlay;->showNamePrompt(Ljava/lang/String;Lcom/termux/app/ux/UxClickOverlay$NameListener;)V

    goto :goto_1

    .line 987
    :cond_7
    new-instance p1, Lcom/termux/app/ux/UxClickStore$Script;

    invoke-direct {p1}, Lcom/termux/app/ux/UxClickStore$Script;-><init>()V

    .line 988
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    iput-wide v7, p1, Lcom/termux/app/ux/UxClickStore$Script;->id:J

    .line 989
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {p0}, Lcom/termux/app/ux/UxClickStore;->load(Landroid/content/Context;)Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    add-int/2addr v6, v4

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, p1, Lcom/termux/app/ux/UxClickStore$Script;->name:Ljava/lang/String;

    .line 990
    iput v3, p1, Lcom/termux/app/ux/UxClickStore$Script;->w:I

    .line 991
    iput v2, p1, Lcom/termux/app/ux/UxClickStore$Script;->h:I

    .line 992
    iget-object v2, p1, Lcom/termux/app/ux/UxClickStore$Script;->points:Ljava/util/List;

    iget-object v3, p0, Lcom/termux/app/ux/UxClickService;->recorded:Ljava/util/List;

    invoke-interface {v2, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 993
    invoke-static {p0, p1}, Lcom/termux/app/ux/UxClickStore;->add(Landroid/content/Context;Lcom/termux/app/ux/UxClickStore$Script;)V

    .line 994
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5df2\u4fdd\u5b58\uff1a"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " \u4e2a\u70b9"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxClickService;->toast(Ljava/lang/String;)V

    .line 995
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->afterScriptsChanged()V

    goto :goto_1

    .line 997
    :cond_8
    if-eqz p1, :cond_9

    .line 998
    const-string p1, "\u6ca1\u6709\u5f55\u5236\u5230\u70b9\u51fb"

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxClickService;->toast(Ljava/lang/String;)V

    goto :goto_2

    .line 997
    :cond_9
    :goto_1
    nop

    .line 1000
    :goto_2
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService;->recorded:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 1001
    iput-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->paused:Z

    .line 1002
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->afterScriptsChanged()V

    .line 1003
    return-void
.end method

.method public stopRun()V
    .locals 4

    .line 535
    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->playing:Z

    const/4 v1, 0x0

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->singleMode:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    .line 536
    :goto_1
    iput-boolean v1, p0, Lcom/termux/app/ux/UxClickService;->singleMode:Z

    .line 537
    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->handler:Landroid/os/Handler;

    iget-object v3, p0, Lcom/termux/app/ux/UxClickService;->singleStep:Ljava/lang/Runnable;

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 538
    invoke-virtual {p0}, Lcom/termux/app/ux/UxClickService;->stopPlay()V

    .line 539
    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    if-eqz v2, :cond_2

    .line 540
    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-virtual {v2, v1}, Lcom/termux/app/ux/UxClickOverlay;->setRunning(Z)V

    .line 543
    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-virtual {v2, v1}, Lcom/termux/app/ux/UxClickOverlay;->setMenuTouchThrough(Z)V

    .line 545
    :cond_2
    if-eqz v0, :cond_3

    .line 546
    sget-object v0, Lcom/termux/app/ux/UxClickService;->ui:Lcom/termux/app/ux/UxClickService$Ui;

    .line 547
    if-eqz v0, :cond_3

    .line 548
    invoke-interface {v0, v1}, Lcom/termux/app/ux/UxClickService$Ui;->onPlayStateChanged(Z)V

    .line 551
    :cond_3
    return-void
.end method

.method public switchMode(I)V
    .locals 2

    .line 404
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ne p1, v1, :cond_0

    goto :goto_0

    .line 405
    :cond_0
    move v1, v0

    .line 406
    :goto_0
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    if-nez p1, :cond_1

    .line 407
    invoke-static {p0}, Lcom/termux/app/ux/UxClickStore;->loadSettings(Landroid/content/Context;)Lcom/termux/app/ux/UxClickStore$Settings;

    move-result-object p1

    iput-object p1, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    .line 409
    :cond_1
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget p1, p1, Lcom/termux/app/ux/UxClickStore$Settings;->mode:I

    if-ne p1, v1, :cond_2

    iget-object p1, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-virtual {p1}, Lcom/termux/app/ux/UxClickOverlay;->getMode()I

    move-result p1

    if-ne p1, v1, :cond_2

    .line 410
    return-void

    .line 412
    :cond_2
    invoke-virtual {p0}, Lcom/termux/app/ux/UxClickService;->stopRun()V

    .line 413
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iput v1, p1, Lcom/termux/app/ux/UxClickStore$Settings;->mode:I

    .line 414
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    invoke-static {p0, p1}, Lcom/termux/app/ux/UxClickStore;->saveSettings(Landroid/content/Context;Lcom/termux/app/ux/UxClickStore$Settings;)V

    .line 415
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    if-eqz p1, :cond_3

    .line 416
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-virtual {p1, v1}, Lcom/termux/app/ux/UxClickOverlay;->setMode(I)V

    .line 418
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->pushSettingsToOverlay()V

    .line 420
    :cond_3
    sget-object p1, Lcom/termux/app/ux/UxClickService;->ui:Lcom/termux/app/ux/UxClickService$Ui;

    .line 421
    if-eqz p1, :cond_4

    .line 422
    invoke-interface {p1, v0}, Lcom/termux/app/ux/UxClickService$Ui;->onPlayStateChanged(Z)V

    .line 424
    :cond_4
    return-void
.end method

.method public tapAt(II)Z
    .locals 1

    .line 1435
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/termux/app/ux/UxClickService;->tap(IILjava/lang/Runnable;)Z

    move-result p1

    return p1
.end method
