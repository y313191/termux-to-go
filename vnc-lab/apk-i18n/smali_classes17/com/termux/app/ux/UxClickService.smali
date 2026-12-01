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

.field private smart:Lcom/termux/app/ux/UxSmartFlow;

.field private final step:Ljava/lang/Runnable;

.field private uiCtx:Landroid/content/Context;

.field private wm:Landroid/view/WindowManager;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 63
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/termux/app/ux/UxClickService;->lastInjectUptime:J

    .line 65
    const/4 v0, -0x1

    sput v0, Lcom/termux/app/ux/UxClickService;->lastInjectX:I

    .line 66
    sput v0, Lcom/termux/app/ux/UxClickService;->lastInjectY:I

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 48
    invoke-direct {p0}, Landroid/accessibilityservice/AccessibilityService;-><init>()V

    .line 80
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->handler:Landroid/os/Handler;

    .line 97
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->recorded:Ljava/util/List;

    .line 500
    new-instance v0, Lcom/termux/app/ux/UxClickService$2;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/UxClickService$2;-><init>(Lcom/termux/app/ux/UxClickService;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->singleStep:Ljava/lang/Runnable;

    .line 1188
    new-instance v0, Lcom/termux/app/ux/UxClickService$10;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/UxClickService$10;-><init>(Lcom/termux/app/ux/UxClickService;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->step:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic access$000(Lcom/termux/app/ux/UxClickService;)Lcom/termux/app/ux/UxClickStore$Settings;
    .locals 0

    .line 48
    iget-object p0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    return-object p0
.end method

.method static synthetic access$100(Lcom/termux/app/ux/UxClickService;II)Z
    .locals 0

    .line 48
    invoke-direct {p0, p1, p2}, Lcom/termux/app/ux/UxClickService;->tap(II)Z

    move-result p0

    return p0
.end method

.method static synthetic access$1000(Lcom/termux/app/ux/UxClickService;)V
    .locals 0

    .line 48
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->alignCaptureToScreen()V

    return-void
.end method

.method static synthetic access$1100(Lcom/termux/app/ux/UxClickService;)V
    .locals 0

    .line 48
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->togglePause()V

    return-void
.end method

.method static synthetic access$1200(Lcom/termux/app/ux/UxClickService;)V
    .locals 0

    .line 48
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->afterScriptsChanged()V

    return-void
.end method

.method static synthetic access$1300(Lcom/termux/app/ux/UxClickService;)Landroid/content/Context;
    .locals 0

    .line 48
    iget-object p0, p0, Lcom/termux/app/ux/UxClickService;->uiCtx:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$1400(Lcom/termux/app/ux/UxClickService;F)I
    .locals 0

    .line 48
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxClickService;->dp(F)I

    move-result p0

    return p0
.end method

.method static synthetic access$1500(Lcom/termux/app/ux/UxClickService;)V
    .locals 0

    .line 48
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->onCaptureSized()V

    return-void
.end method

.method static synthetic access$1600(Lcom/termux/app/ux/UxClickService;FFFFI)V
    .locals 0

    .line 48
    invoke-direct/range {p0 .. p5}, Lcom/termux/app/ux/UxClickService;->onCapturedSwipe(FFFFI)V

    return-void
.end method

.method static synthetic access$1700(Lcom/termux/app/ux/UxClickService;FF)V
    .locals 0

    .line 48
    invoke-direct {p0, p1, p2}, Lcom/termux/app/ux/UxClickService;->onCapturedTap(FF)V

    return-void
.end method

.method static synthetic access$1800(Lcom/termux/app/ux/UxClickService;)Z
    .locals 0

    .line 48
    iget-boolean p0, p0, Lcom/termux/app/ux/UxClickService;->playing:Z

    return p0
.end method

.method static synthetic access$1900(Lcom/termux/app/ux/UxClickService;)Lcom/termux/app/ux/UxClickStore$Script;
    .locals 0

    .line 48
    iget-object p0, p0, Lcom/termux/app/ux/UxClickService;->current:Lcom/termux/app/ux/UxClickStore$Script;

    return-object p0
.end method

.method static synthetic access$2000(Lcom/termux/app/ux/UxClickService;)I
    .locals 0

    .line 48
    iget p0, p0, Lcom/termux/app/ux/UxClickService;->pointIndex:I

    return p0
.end method

.method static synthetic access$2002(Lcom/termux/app/ux/UxClickService;I)I
    .locals 0

    .line 48
    iput p1, p0, Lcom/termux/app/ux/UxClickService;->pointIndex:I

    return p1
.end method

.method static synthetic access$2008(Lcom/termux/app/ux/UxClickService;)I
    .locals 2

    .line 48
    iget v0, p0, Lcom/termux/app/ux/UxClickService;->pointIndex:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/termux/app/ux/UxClickService;->pointIndex:I

    return v0
.end method

.method static synthetic access$202(Lcom/termux/app/ux/UxClickService;Lcom/termux/app/ux/UxClickStore$Script;)Lcom/termux/app/ux/UxClickStore$Script;
    .locals 0

    .line 48
    iput-object p1, p0, Lcom/termux/app/ux/UxClickService;->activeScript:Lcom/termux/app/ux/UxClickStore$Script;

    return-object p1
.end method

.method static synthetic access$2100(Lcom/termux/app/ux/UxClickService;)I
    .locals 0

    .line 48
    iget p0, p0, Lcom/termux/app/ux/UxClickService;->loopDone:I

    return p0
.end method

.method static synthetic access$2108(Lcom/termux/app/ux/UxClickService;)I
    .locals 2

    .line 48
    iget v0, p0, Lcom/termux/app/ux/UxClickService;->loopDone:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/termux/app/ux/UxClickService;->loopDone:I

    return v0
.end method

.method static synthetic access$2200(Lcom/termux/app/ux/UxClickService;)I
    .locals 0

    .line 48
    iget p0, p0, Lcom/termux/app/ux/UxClickService;->loopsLeft:I

    return p0
.end method

.method static synthetic access$2300(Lcom/termux/app/ux/UxClickService;IIIII)Z
    .locals 0

    .line 48
    invoke-direct/range {p0 .. p5}, Lcom/termux/app/ux/UxClickService;->swipe(IIIII)Z

    move-result p0

    return p0
.end method

.method static synthetic access$2400(Lcom/termux/app/ux/UxClickService;)I
    .locals 0

    .line 48
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->nextGap()I

    move-result p0

    return p0
.end method

.method static synthetic access$300(Lcom/termux/app/ux/UxClickService;)Lcom/termux/app/ux/UxClickOverlay;
    .locals 0

    .line 48
    iget-object p0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    return-object p0
.end method

.method static synthetic access$400(Lcom/termux/app/ux/UxClickService;)V
    .locals 0

    .line 48
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->toggleRun()V

    return-void
.end method

.method static synthetic access$500(Lcom/termux/app/ux/UxClickService;)Z
    .locals 0

    .line 48
    iget-boolean p0, p0, Lcom/termux/app/ux/UxClickService;->singleMode:Z

    return p0
.end method

.method static synthetic access$600(Lcom/termux/app/ux/UxClickService;)I
    .locals 0

    .line 48
    iget p0, p0, Lcom/termux/app/ux/UxClickService;->singleRuns:I

    return p0
.end method

.method static synthetic access$608(Lcom/termux/app/ux/UxClickService;)I
    .locals 2

    .line 48
    iget v0, p0, Lcom/termux/app/ux/UxClickService;->singleRuns:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/termux/app/ux/UxClickService;->singleRuns:I

    return v0
.end method

.method static synthetic access$700(Lcom/termux/app/ux/UxClickService;Ljava/lang/String;)V
    .locals 0

    .line 48
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxClickService;->toast(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$800(Lcom/termux/app/ux/UxClickService;)Landroid/os/Handler;
    .locals 0

    .line 48
    iget-object p0, p0, Lcom/termux/app/ux/UxClickService;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$900(Lcom/termux/app/ux/UxClickService;I)V
    .locals 0

    .line 48
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxClickService;->countdown(I)V

    return-void
.end method

.method private addWindow(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;)V
    .locals 1

    .line 1363
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->wm:Landroid/view/WindowManager;

    if-nez v0, :cond_0

    .line 1364
    const-string v0, "window"

    invoke-virtual {p0, v0}, Lcom/termux/app/ux/UxClickService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->wm:Landroid/view/WindowManager;

    .line 1366
    :cond_0
    invoke-virtual {p1, p2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1367
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->wm:Landroid/view/WindowManager;

    invoke-interface {v0, p1, p2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1370
    goto :goto_0

    .line 1368
    :catchall_0
    move-exception p1

    .line 1369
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

    .line 1371
    :goto_0
    return-void
.end method

.method private afterScriptsChanged()V
    .locals 2

    .line 1009
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    if-eqz v0, :cond_0

    .line 1010
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {p0}, Lcom/termux/app/ux/UxClickStore;->load(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxClickOverlay;->setScripts(Ljava/util/List;)V

    .line 1011
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->pushSettingsToOverlay()V

    .line 1013
    :cond_0
    sget-object v0, Lcom/termux/app/ux/UxClickService;->ui:Lcom/termux/app/ux/UxClickService$Ui;

    .line 1014
    if-eqz v0, :cond_1

    .line 1015
    invoke-interface {v0}, Lcom/termux/app/ux/UxClickService$Ui;->onScriptsChanged()V

    .line 1017
    :cond_1
    return-void
.end method

.method private alignCaptureToScreen()V
    .locals 5

    .line 724
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->capture:Lcom/termux/app/ux/UxClickService$CaptureView;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->wm:Landroid/view/WindowManager;

    if-eqz v0, :cond_4

    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->captureAligned:Z

    if-eqz v0, :cond_0

    goto :goto_3

    .line 728
    :cond_0
    const/4 v0, 0x2

    :try_start_0
    new-array v0, v0, [I

    .line 729
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->capture:Lcom/termux/app/ux/UxClickService$CaptureView;

    invoke-virtual {v1, v0}, Lcom/termux/app/ux/UxClickService$CaptureView;->getLocationOnScreen([I)V

    .line 730
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->capture:Lcom/termux/app/ux/UxClickService$CaptureView;

    .line 731
    invoke-virtual {v1}, Lcom/termux/app/ux/UxClickService$CaptureView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/view/WindowManager$LayoutParams;

    .line 732
    if-nez v1, :cond_1

    .line 733
    return-void

    .line 735
    :cond_1
    const/4 v2, 0x0

    aget v3, v0, v2

    const/4 v4, 0x1

    if-nez v3, :cond_3

    aget v3, v0, v4

    if-eqz v3, :cond_2

    goto :goto_0

    .line 742
    :cond_2
    iput-boolean v4, p0, Lcom/termux/app/ux/UxClickService;->captureAligned:Z

    goto :goto_1

    .line 738
    :cond_3
    :goto_0
    iget v3, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    aget v2, v0, v2

    sub-int/2addr v3, v2

    iput v3, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 739
    iget v2, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    aget v0, v0, v4

    sub-int/2addr v2, v0

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 740
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->wm:Landroid/view/WindowManager;

    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->capture:Lcom/termux/app/ux/UxClickService$CaptureView;

    invoke-interface {v0, v2, v1}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 745
    :goto_1
    goto :goto_2

    .line 744
    :catchall_0
    move-exception v0

    .line 746
    :goto_2
    return-void

    .line 725
    :cond_4
    :goto_3
    return-void
.end method

.method private armCapture()V
    .locals 4

    .line 754
    new-instance v0, Lcom/termux/app/ux/UxClickService$CaptureView;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/UxClickService$CaptureView;-><init>(Lcom/termux/app/ux/UxClickService;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->capture:Lcom/termux/app/ux/UxClickService$CaptureView;

    .line 755
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->captureAligned:Z

    .line 766
    invoke-static {p0}, Lcom/termux/app/ux/UxClickOverlay;->realScreenSize(Landroid/content/Context;)[I

    move-result-object v1

    .line 767
    aget v2, v1, v0

    const/4 v3, 0x1

    aget v1, v1, v3

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/UxClickService;->baseLp(II)Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    .line 768
    const v2, 0x800033

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 769
    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 770
    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 771
    iget v2, v1, Landroid/view/WindowManager$LayoutParams;->flags:I

    or-int/lit16 v2, v2, 0x200

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 774
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1e

    if-lt v2, v3, :cond_0

    .line 776
    :try_start_0
    invoke-virtual {v1, v0}, Landroid/view/WindowManager$LayoutParams;->setFitInsetsTypes(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 778
    goto :goto_0

    .line 777
    :catchall_0
    move-exception v0

    .line 780
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->capture:Lcom/termux/app/ux/UxClickService$CaptureView;

    const/high16 v2, 0x14000000

    invoke-virtual {v0, v2}, Lcom/termux/app/ux/UxClickService$CaptureView;->setBackgroundColor(I)V

    .line 781
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->capture:Lcom/termux/app/ux/UxClickService$CaptureView;

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxClickService;->addWindow(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;)V

    .line 784
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->capture:Lcom/termux/app/ux/UxClickService$CaptureView;

    new-instance v1, Lcom/termux/app/ux/UxClickService$4;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxClickService$4;-><init>(Lcom/termux/app/ux/UxClickService;)V

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxClickService$CaptureView;->post(Ljava/lang/Runnable;)Z

    .line 790
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/termux/app/ux/UxClickService$5;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxClickService$5;-><init>(Lcom/termux/app/ux/UxClickService;)V

    const-wide/16 v2, 0x12c

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 797
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->buildRecordBar()Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->recordBar:Landroid/widget/LinearLayout;

    .line 798
    const/4 v0, -0x2

    invoke-direct {p0, v0, v0}, Lcom/termux/app/ux/UxClickService;->baseLp(II)Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 800
    const/16 v1, 0x31

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 801
    const/high16 v1, 0x428c0000    # 70.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxClickService;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 802
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->recordBar:Landroid/widget/LinearLayout;

    invoke-direct {p0, v1, v0}, Lcom/termux/app/ux/UxClickService;->addWindow(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;)V

    .line 804
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/termux/app/ux/UxClickService;->lastTapAt:J

    .line 805
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->updateBarText()V

    .line 806
    return-void
.end method

.method private barButton(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;
    .locals 4

    .line 846
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->uiCtx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 847
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 848
    const/high16 p1, 0x41480000    # 12.5f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 849
    const-string p1, "sans-serif-medium"

    const/4 v1, 0x0

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 850
    const/4 p1, -0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 851
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 852
    const v1, 0x1fffffff

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 853
    const/high16 v1, 0x41800000    # 16.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxClickService;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 854
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 855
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

    .line 856
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {p1, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 857
    const/high16 v1, 0x41000000    # 8.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxClickService;->dp(F)I

    move-result v1

    iput v1, p1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 858
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 859
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 860
    return-object v0
.end method

.method private baseLp(II)Landroid/view/WindowManager$LayoutParams;
    .locals 6

    .line 1353
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    const/16 v4, 0x108

    const/4 v5, -0x3

    const/16 v3, 0x7f0

    move v1, p1

    move v2, p2

    invoke-direct/range {v0 .. v5}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 1358
    return-object v0
.end method

.method public static bindUi(Lcom/termux/app/ux/UxClickService$Ui;)V
    .locals 0

    .line 134
    sput-object p0, Lcom/termux/app/ux/UxClickService;->ui:Lcom/termux/app/ux/UxClickService$Ui;

    .line 135
    return-void
.end method

.method private buildRecordBar()Landroid/widget/LinearLayout;
    .locals 5

    .line 808
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->uiCtx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 809
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 810
    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 811
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 812
    const v2, -0xdefece8

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 813
    const/high16 v2, 0x41b00000    # 22.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxClickService;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 814
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 815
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

    .line 817
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->uiCtx:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 818
    const-string v2, "uxclick_count"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 819
    const/high16 v2, 0x41480000    # 12.5f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 820
    const v2, -0x1a1815

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 821
    const-string v2, "0 \u70b9"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 822
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 824
    new-instance v1, Lcom/termux/app/ux/UxClickService$6;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxClickService$6;-><init>(Lcom/termux/app/ux/UxClickService;)V

    const-string v2, "\u6682\u505c"

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/UxClickService;->barButton(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 830
    new-instance v1, Lcom/termux/app/ux/UxClickService$7;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxClickService$7;-><init>(Lcom/termux/app/ux/UxClickService;)V

    const-string v2, "\u5b8c\u6210"

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/UxClickService;->barButton(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 836
    new-instance v1, Lcom/termux/app/ux/UxClickService$8;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxClickService$8;-><init>(Lcom/termux/app/ux/UxClickService;)V

    const-string v2, "\u53d6\u6d88"

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/UxClickService;->barButton(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 842
    return-object v0
.end method

.method private countdown(I)V
    .locals 4

    .line 661
    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->recording:Z

    if-nez v0, :cond_0

    .line 662
    return-void

    .line 664
    :cond_0
    if-gtz p1, :cond_1

    .line 665
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->removeCountdown()V

    .line 666
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->armCapture()V

    .line 667
    return-void

    .line 669
    :cond_1
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxClickService;->showCountdown(I)V

    .line 670
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/termux/app/ux/UxClickService$3;

    invoke-direct {v1, p0, p1}, Lcom/termux/app/ux/UxClickService$3;-><init>(Lcom/termux/app/ux/UxClickService;I)V

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 676
    return-void
.end method

.method private dp(F)I
    .locals 1

    .line 1390
    invoke-virtual {p0}, Lcom/termux/app/ux/UxClickService;->getResources()Landroid/content/res/Resources;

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

.method public static get()Lcom/termux/app/ux/UxClickService;
    .locals 1

    .line 130
    sget-object v0, Lcom/termux/app/ux/UxClickService;->instance:Lcom/termux/app/ux/UxClickService;

    return-object v0
.end method

.method private inject(Landroid/graphics/Path;III)Z
    .locals 8

    .line 1303
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    if-eqz v0, :cond_0

    .line 1304
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxClickOverlay;->setMarkerTouchThrough(Z)V

    .line 1307
    :cond_0
    :try_start_0
    new-instance v2, Landroid/accessibilityservice/GestureDescription$StrokeDescription;

    const-wide/16 v4, 0x0

    int-to-long v6, p2

    move-object v3, p1

    invoke-direct/range {v2 .. v7}, Landroid/accessibilityservice/GestureDescription$StrokeDescription;-><init>(Landroid/graphics/Path;JJ)V

    .line 1309
    new-instance p1, Landroid/accessibilityservice/GestureDescription$Builder;

    invoke-direct {p1}, Landroid/accessibilityservice/GestureDescription$Builder;-><init>()V

    invoke-virtual {p1, v2}, Landroid/accessibilityservice/GestureDescription$Builder;->addStroke(Landroid/accessibilityservice/GestureDescription$StrokeDescription;)Landroid/accessibilityservice/GestureDescription$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/accessibilityservice/GestureDescription$Builder;->build()Landroid/accessibilityservice/GestureDescription;

    move-result-object p1

    .line 1312
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/termux/app/ux/UxClickService;->lastInjectUptime:J

    .line 1313
    sput p3, Lcom/termux/app/ux/UxClickService;->lastInjectX:I

    .line 1314
    sput p4, Lcom/termux/app/ux/UxClickService;->lastInjectY:I

    .line 1315
    const/4 p3, 0x0

    invoke-virtual {p0, p1, p3, p3}, Lcom/termux/app/ux/UxClickService;->dispatchGesture(Landroid/accessibilityservice/GestureDescription;Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;Landroid/os/Handler;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1319
    iget-object p3, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    if-eqz p3, :cond_1

    .line 1320
    iget-object p3, p0, Lcom/termux/app/ux/UxClickService;->handler:Landroid/os/Handler;

    new-instance p4, Lcom/termux/app/ux/UxClickService$11;

    invoke-direct {p4, p0}, Lcom/termux/app/ux/UxClickService$11;-><init>(Lcom/termux/app/ux/UxClickService;)V

    add-int/lit8 p2, p2, 0x3c

    int-to-long v0, p2

    invoke-virtual {p3, p4, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1315
    :cond_1
    return p1

    .line 1316
    :catchall_0
    move-exception v0

    .line 1317
    nop

    .line 1319
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    if-eqz p1, :cond_2

    .line 1320
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService;->handler:Landroid/os/Handler;

    new-instance p3, Lcom/termux/app/ux/UxClickService$11;

    invoke-direct {p3, p0}, Lcom/termux/app/ux/UxClickService$11;-><init>(Lcom/termux/app/ux/UxClickService;)V

    add-int/lit8 p2, p2, 0x3c

    int-to-long v0, p2

    invoke-virtual {p1, p3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1317
    :cond_2
    const/4 p1, 0x0

    return p1
.end method

.method public static isEnabled(Landroid/content/Context;)Z
    .locals 3

    .line 138
    sget-object v0, Lcom/termux/app/ux/UxClickService;->instance:Lcom/termux/app/ux/UxClickService;

    if-eqz v0, :cond_0

    .line 139
    const/4 p0, 0x1

    return p0

    .line 142
    :cond_0
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "enabled_accessibility_services"

    invoke-static {v1, v2}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 144
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 145
    return v0

    .line 147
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

    .line 148
    invoke-virtual {v1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 149
    :catchall_0
    move-exception p0

    .line 150
    return v0
.end method

.method public static isInjectedEvent(Landroid/view/MotionEvent;)Z
    .locals 7

    .line 1247
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 1248
    return v0

    .line 1252
    :cond_0
    sget-object v1, Lcom/termux/app/ux/UxClickService;->instance:Lcom/termux/app/ux/UxClickService;

    .line 1253
    if-eqz v1, :cond_8

    iget-boolean v2, v1, Lcom/termux/app/ux/UxClickService;->singleMode:Z

    if-nez v2, :cond_1

    iget-boolean v1, v1, Lcom/termux/app/ux/UxClickService;->playing:Z

    if-nez v1, :cond_1

    goto :goto_2

    .line 1256
    :cond_1
    sget-wide v1, Lcom/termux/app/ux/UxClickService;->lastInjectUptime:J

    .line 1257
    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-gtz v5, :cond_2

    .line 1258
    return v0

    .line 1260
    :cond_2
    invoke-virtual {p0}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v3

    sub-long/2addr v3, v1

    .line 1261
    invoke-virtual {p0}, Landroid/view/MotionEvent;->getFlags()I

    move-result v1

    and-int/lit16 v1, v1, 0x800

    const/4 v2, 0x1

    if-eqz v1, :cond_3

    const/4 v1, 0x1

    goto :goto_0

    :cond_3
    const/4 v1, 0x0

    .line 1262
    :goto_0
    if-eqz v1, :cond_5

    .line 1266
    const-wide/16 v5, -0x1f4

    cmp-long p0, v3, v5

    if-lez p0, :cond_4

    const-wide/16 v5, 0x1388

    cmp-long p0, v3, v5

    if-gez p0, :cond_4

    const/4 v0, 0x1

    :cond_4
    return v0

    .line 1270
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

    .line 1271
    invoke-virtual {p0}, Landroid/view/MotionEvent;->getRawY()F

    move-result p0

    sget v1, Lcom/termux/app/ux/UxClickService;->lastInjectY:I

    int-to-float v1, v1

    sub-float/2addr p0, v1

    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    cmpg-float p0, p0, v5

    if-gtz p0, :cond_6

    const/4 p0, 0x1

    goto :goto_1

    :cond_6
    const/4 p0, 0x0

    .line 1272
    :goto_1
    if-eqz p0, :cond_7

    const-wide/16 v5, -0xc8

    cmp-long p0, v3, v5

    if-lez p0, :cond_7

    const-wide/16 v5, 0x258

    cmp-long p0, v3, v5

    if-gez p0, :cond_7

    const/4 v0, 0x1

    :cond_7
    return v0

    .line 1254
    :cond_8
    :goto_2
    return v0
.end method

.method private nextGap()I
    .locals 3

    .line 1224
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->current:Lcom/termux/app/ux/UxClickStore$Script;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->current:Lcom/termux/app/ux/UxClickStore$Script;

    iget-object v0, v0, Lcom/termux/app/ux/UxClickStore$Script;->points:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1227
    :cond_0
    iget v0, p0, Lcom/termux/app/ux/UxClickService;->pointIndex:I

    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->current:Lcom/termux/app/ux/UxClickStore$Script;

    iget-object v1, v1, Lcom/termux/app/ux/UxClickStore$Script;->points:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/16 v2, 0x28

    if-ge v0, v1, :cond_1

    .line 1228
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->current:Lcom/termux/app/ux/UxClickStore$Script;

    iget-object v0, v0, Lcom/termux/app/ux/UxClickStore$Script;->points:Ljava/util/List;

    iget v1, p0, Lcom/termux/app/ux/UxClickService;->pointIndex:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/termux/app/ux/UxClickStore$Point;

    iget v0, v0, Lcom/termux/app/ux/UxClickStore$Point;->d:I

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0

    .line 1230
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->current:Lcom/termux/app/ux/UxClickStore$Script;

    iget-object v0, v0, Lcom/termux/app/ux/UxClickStore$Script;->points:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/termux/app/ux/UxClickStore$Point;

    iget v0, v0, Lcom/termux/app/ux/UxClickStore$Point;->d:I

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0

    .line 1225
    :cond_2
    :goto_0
    const/16 v0, 0x190

    return v0
.end method

.method private onCaptureSized()V
    .locals 0

    .line 750
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->alignCaptureToScreen()V

    .line 751
    return-void
.end method

.method private onCapturedSwipe(FFFFI)V
    .locals 12

    .line 914
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 915
    iget-wide v2, p0, Lcom/termux/app/ux/UxClickService;->lastTapAt:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x4e20

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    const-wide/16 v4, 0x28

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    long-to-int v7, v2

    .line 916
    iput-wide v0, p0, Lcom/termux/app/ux/UxClickService;->lastTapAt:J

    .line 917
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->recorded:Ljava/util/List;

    new-instance v4, Lcom/termux/app/ux/UxClickStore$Point;

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result v6

    .line 918
    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result v9

    invoke-static/range {p4 .. p4}, Ljava/lang/Math;->round(F)I

    move-result v10

    .line 919
    const/16 p1, 0xbb8

    move/from16 p2, p5

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/16 p2, 0x50

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result v11

    const/4 v8, 0x1

    invoke-direct/range {v4 .. v11}, Lcom/termux/app/ux/UxClickStore$Point;-><init>(IIIIIII)V

    .line 917
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 920
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->updateBarText()V

    .line 921
    return-void
.end method

.method private onCapturedTap(FF)V
    .locals 6

    .line 905
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 906
    iget-wide v2, p0, Lcom/termux/app/ux/UxClickService;->lastTapAt:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x4e20

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    const-wide/16 v4, 0x28

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    long-to-int v3, v2

    .line 907
    iput-wide v0, p0, Lcom/termux/app/ux/UxClickService;->lastTapAt:J

    .line 908
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->recorded:Ljava/util/List;

    new-instance v1, Lcom/termux/app/ux/UxClickStore$Point;

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-direct {v1, p1, p2, v3}, Lcom/termux/app/ux/UxClickStore$Point;-><init>(III)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 909
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->updateBarText()V

    .line 910
    return-void
.end method

.method public static openSettings(Landroid/content/Context;)V
    .locals 3

    .line 156
    const/high16 v0, 0x10000000

    :try_start_0
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.ACCESSIBILITY_SETTINGS"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 157
    invoke-virtual {v1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 158
    invoke-virtual {p0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 166
    goto :goto_0

    .line 159
    :catchall_0
    move-exception v1

    .line 161
    :try_start_1
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.SETTINGS"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 162
    invoke-virtual {v1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 163
    invoke-virtual {p0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 165
    goto :goto_0

    .line 164
    :catchall_1
    move-exception p0

    .line 167
    :goto_0
    return-void
.end method

.method private pushSettingsToOverlay()V
    .locals 10

    .line 387
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    if-nez v0, :cond_0

    goto :goto_1

    .line 392
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget v0, v0, Lcom/termux/app/ux/UxClickStore$Settings;->mode:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 393
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget-boolean v0, v0, Lcom/termux/app/ux/UxClickStore$Settings;->loopForever:Z

    .line 394
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget v1, v1, Lcom/termux/app/ux/UxClickStore$Settings;->loopCount:I

    move v6, v0

    move v7, v1

    goto :goto_0

    .line 396
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget-boolean v0, v0, Lcom/termux/app/ux/UxClickStore$Settings;->singleLoopForever:Z

    .line 397
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget v1, v1, Lcom/termux/app/ux/UxClickStore$Settings;->singleLoopCount:I

    move v6, v0

    move v7, v1

    .line 399
    :goto_0
    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget-wide v3, v0, Lcom/termux/app/ux/UxClickStore$Settings;->intervalMs:J

    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget-boolean v5, v0, Lcom/termux/app/ux/UxClickStore$Settings;->unitIsMs:Z

    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget-wide v8, v0, Lcom/termux/app/ux/UxClickStore$Settings;->selectedConfigId:J

    invoke-virtual/range {v2 .. v9}, Lcom/termux/app/ux/UxClickOverlay;->applySettings(JZZIJ)V

    .line 401
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget-boolean v1, v1, Lcom/termux/app/ux/UxClickStore$Settings;->showMarker:Z

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxClickOverlay;->setMarkerVisible(Z)V

    .line 402
    return-void

    .line 388
    :cond_2
    :goto_1
    return-void
.end method

.method private removeCountdown()V
    .locals 1

    .line 703
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->countdownPill:Landroid/view/View;

    if-eqz v0, :cond_0

    .line 704
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->countdownPill:Landroid/view/View;

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxClickService;->removeWindow(Landroid/view/View;)V

    .line 705
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->countdownPill:Landroid/view/View;

    .line 707
    :cond_0
    return-void
.end method

.method private removeWindow(Landroid/view/View;)V
    .locals 1

    .line 1375
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->wm:Landroid/view/WindowManager;

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1376
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->wm:Landroid/view/WindowManager;

    invoke-interface {v0, p1}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1379
    :cond_0
    goto :goto_0

    .line 1378
    :catchall_0
    move-exception p1

    .line 1380
    :goto_0
    return-void
.end method

.method private showCountdown(I)V
    .locals 4

    .line 679
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->removeCountdown()V

    .line 680
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->uiCtx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 681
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

    .line 682
    const/high16 p1, 0x41500000    # 13.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 683
    const/4 p1, -0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 684
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 685
    const/high16 p1, 0x40000000    # 2.0f

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxClickService;->dp(F)I

    move-result p1

    int-to-float p1, p1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 686
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 687
    const v1, -0x19efece8

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 688
    const/high16 v1, 0x41800000    # 16.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxClickService;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 689
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 690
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

    .line 692
    const/4 p1, -0x2

    invoke-direct {p0, p1, p1}, Lcom/termux/app/ux/UxClickService;->baseLp(II)Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    .line 694
    const/16 v1, 0x31

    iput v1, p1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 695
    const/high16 v1, 0x42dc0000    # 110.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxClickService;->dp(F)I

    move-result v1

    iput v1, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 697
    iget v1, p1, Landroid/view/WindowManager$LayoutParams;->flags:I

    or-int/lit8 v1, v1, 0x10

    iput v1, p1, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 698
    invoke-direct {p0, v0, p1}, Lcom/termux/app/ux/UxClickService;->addWindow(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;)V

    .line 699
    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->countdownPill:Landroid/view/View;

    .line 700
    return-void
.end method

.method private startSingle()V
    .locals 6

    .line 465
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    if-nez v0, :cond_0

    .line 466
    invoke-static {p0}, Lcom/termux/app/ux/UxClickStore;->loadSettings(Landroid/content/Context;)Lcom/termux/app/ux/UxClickStore$Settings;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    .line 468
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget v0, v0, Lcom/termux/app/ux/UxClickStore$Settings;->markerX:I

    .line 469
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget v1, v1, Lcom/termux/app/ux/UxClickStore$Settings;->markerY:I

    .line 470
    if-ltz v0, :cond_1

    if-gez v1, :cond_2

    .line 471
    :cond_1
    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    if-eqz v2, :cond_2

    .line 472
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxClickOverlay;->getMarkerX()I

    move-result v0

    .line 473
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-virtual {v1}, Lcom/termux/app/ux/UxClickOverlay;->getMarkerY()I

    move-result v1

    .line 476
    :cond_2
    if-ltz v0, :cond_8

    if-gez v1, :cond_3

    goto :goto_0

    .line 483
    :cond_3
    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget v2, v2, Lcom/termux/app/ux/UxClickStore$Settings;->markerX:I

    if-ne v2, v0, :cond_4

    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget v2, v2, Lcom/termux/app/ux/UxClickStore$Settings;->markerY:I

    if-eq v2, v1, :cond_5

    .line 484
    :cond_4
    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iput v0, v2, Lcom/termux/app/ux/UxClickStore$Settings;->markerX:I

    .line 485
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iput v1, v0, Lcom/termux/app/ux/UxClickStore$Settings;->markerY:I

    .line 486
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    invoke-static {p0, v0}, Lcom/termux/app/ux/UxClickStore;->saveSettings(Landroid/content/Context;Lcom/termux/app/ux/UxClickStore$Settings;)V

    .line 488
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->singleMode:Z

    .line 489
    const/4 v1, 0x0

    iput v1, p0, Lcom/termux/app/ux/UxClickService;->singleRuns:I

    .line 490
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    if-eqz v1, :cond_6

    .line 491
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-virtual {v1, v0}, Lcom/termux/app/ux/UxClickOverlay;->setRunning(Z)V

    .line 493
    :cond_6
    sget-object v1, Lcom/termux/app/ux/UxClickService;->ui:Lcom/termux/app/ux/UxClickService$Ui;

    .line 494
    if-eqz v1, :cond_7

    .line 495
    invoke-interface {v1, v0}, Lcom/termux/app/ux/UxClickService$Ui;->onPlayStateChanged(Z)V

    .line 497
    :cond_7
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->singleStep:Ljava/lang/Runnable;

    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget-wide v2, v2, Lcom/termux/app/ux/UxClickStore$Settings;->intervalMs:J

    const-wide/16 v4, 0x32

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 498
    return-void

    .line 477
    :cond_8
    :goto_0
    const-string v0, "\u8fd8\u6ca1\u6709\u8bbe\u7f6e\u70b9\u51fb\u4f4d\u7f6e"

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxClickService;->toast(Ljava/lang/String;)V

    .line 478
    return-void
.end method

.method private swipe(IIIII)Z
    .locals 1

    .line 1288
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    .line 1289
    int-to-float p1, p1

    int-to-float p2, p2

    invoke-virtual {v0, p1, p2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1290
    int-to-float p1, p3

    int-to-float p2, p4

    invoke-virtual {v0, p1, p2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1291
    const/16 p1, 0xbb8

    invoke-static {p1, p5}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/16 p2, 0x50

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-direct {p0, v0, p1, p3, p4}, Lcom/termux/app/ux/UxClickService;->inject(Landroid/graphics/Path;III)Z

    move-result p1

    return p1
.end method

.method private tap(II)Z
    .locals 3

    .line 1281
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    .line 1282
    int-to-float v1, p1

    int-to-float v2, p2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1283
    const/16 v1, 0x3c

    invoke-direct {p0, v0, v1, p1, p2}, Lcom/termux/app/ux/UxClickService;->inject(Landroid/graphics/Path;III)Z

    move-result p1

    return p1
.end method

.method private toast(Ljava/lang/String;)V
    .locals 2

    .line 1384
    :try_start_0
    invoke-virtual {p0}, Lcom/termux/app/ux/UxClickService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1386
    goto :goto_0

    .line 1385
    :catchall_0
    move-exception p1

    .line 1387
    :goto_0
    return-void
.end method

.method private togglePause()V
    .locals 4

    .line 864
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->capture:Lcom/termux/app/ux/UxClickService$CaptureView;

    if-nez v0, :cond_0

    .line 865
    return-void

    .line 867
    :cond_0
    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->paused:Z

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    iput-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->paused:Z

    .line 868
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->capture:Lcom/termux/app/ux/UxClickService$CaptureView;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxClickService$CaptureView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager$LayoutParams;

    .line 869
    iget-boolean v2, p0, Lcom/termux/app/ux/UxClickService;->paused:Z

    if-eqz v2, :cond_1

    .line 870
    iget v2, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    or-int/lit8 v2, v2, 0x10

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    goto :goto_0

    .line 872
    :cond_1
    iget v2, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    and-int/lit8 v2, v2, -0x11

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 873
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/termux/app/ux/UxClickService;->lastTapAt:J

    .line 876
    :goto_0
    :try_start_0
    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->wm:Landroid/view/WindowManager;

    iget-object v3, p0, Lcom/termux/app/ux/UxClickService;->capture:Lcom/termux/app/ux/UxClickService$CaptureView;

    invoke-interface {v2, v3, v0}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 878
    goto :goto_1

    .line 877
    :catchall_0
    move-exception v0

    .line 879
    :goto_1
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->recordBar:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->recordBar:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    if-le v0, v1, :cond_3

    .line 880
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

    .line 882
    :cond_3
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->updateBarText()V

    .line 883
    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->paused:Z

    if-eqz v0, :cond_4

    const-string v0, "\u5df2\u6682\u505c\uff0c\u53ef\u81ea\u7531\u5207\u6362\u9875\u9762"

    goto :goto_3

    :cond_4
    const-string v0, "\u7ee7\u7eed\u5f55\u5236"

    :goto_3
    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxClickService;->toast(Ljava/lang/String;)V

    .line 884
    return-void
.end method

.method private toggleRun()V
    .locals 2

    .line 448
    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->playing:Z

    if-nez v0, :cond_5

    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->singleMode:Z

    if-eqz v0, :cond_0

    goto :goto_2

    .line 452
    :cond_0
    invoke-virtual {p0}, Lcom/termux/app/ux/UxClickService;->getMode()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_4

    .line 453
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->activeScript:Lcom/termux/app/ux/UxClickStore$Script;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->activeScript:Lcom/termux/app/ux/UxClickStore$Script;

    iget-object v0, v0, Lcom/termux/app/ux/UxClickStore$Script;->points:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    .line 457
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

    .line 458
    return-void

    .line 454
    :cond_3
    :goto_1
    const-string v0, "\u8bf7\u5148\u9009\u4e00\u4e2a\u914d\u7f6e\uff0c\u6216\u5f55\u5236\u4e00\u4e2a\u65b0\u7684"

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxClickService;->toast(Ljava/lang/String;)V

    .line 455
    return-void

    .line 460
    :cond_4
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->startSingle()V

    .line 461
    return-void

    .line 449
    :cond_5
    :goto_2
    invoke-virtual {p0}, Lcom/termux/app/ux/UxClickService;->stopRun()V

    .line 450
    return-void
.end method

.method private updateBarText()V
    .locals 6

    .line 887
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->recordBar:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    .line 888
    return-void

    .line 890
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->recordBar:Landroid/widget/LinearLayout;

    const-string v1, "uxclick_count"

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 891
    if-eqz v0, :cond_5

    .line 892
    nop

    .line 893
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

    .line 894
    invoke-virtual {v3}, Lcom/termux/app/ux/UxClickStore$Point;->isSwipe()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 895
    add-int/lit8 v2, v2, 0x1

    .line 897
    :cond_1
    goto :goto_0

    .line 898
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

    .line 899
    iget-boolean v2, p0, Lcom/termux/app/ux/UxClickService;->paused:Z

    if-eqz v2, :cond_4

    const-string v3, " \u00b7 \u5df2\u6682\u505c"

    :cond_4
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 900
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 902
    :cond_5
    return-void
.end method


# virtual methods
.method public applyInterval(JZ)V
    .locals 1

    .line 348
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    if-nez v0, :cond_0

    .line 349
    invoke-static {p0}, Lcom/termux/app/ux/UxClickStore;->loadSettings(Landroid/content/Context;)Lcom/termux/app/ux/UxClickStore$Settings;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    .line 351
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iput-wide p1, v0, Lcom/termux/app/ux/UxClickStore$Settings;->intervalMs:J

    .line 352
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iput-boolean p3, p1, Lcom/termux/app/ux/UxClickStore$Settings;->unitIsMs:Z

    .line 353
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    invoke-static {p0, p1}, Lcom/termux/app/ux/UxClickStore;->saveSettings(Landroid/content/Context;Lcom/termux/app/ux/UxClickStore$Settings;)V

    .line 354
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->pushSettingsToOverlay()V

    .line 355
    return-void
.end method

.method public applyLoop(ZI)V
    .locals 1

    .line 359
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    if-nez v0, :cond_0

    .line 360
    invoke-static {p0}, Lcom/termux/app/ux/UxClickStore;->loadSettings(Landroid/content/Context;)Lcom/termux/app/ux/UxClickStore$Settings;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    .line 362
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iput-boolean p1, v0, Lcom/termux/app/ux/UxClickStore$Settings;->loopForever:Z

    .line 363
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iput p2, p1, Lcom/termux/app/ux/UxClickStore$Settings;->loopCount:I

    .line 364
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    invoke-static {p0, p1}, Lcom/termux/app/ux/UxClickStore;->saveSettings(Landroid/content/Context;Lcom/termux/app/ux/UxClickStore$Settings;)V

    .line 365
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->pushSettingsToOverlay()V

    .line 366
    return-void
.end method

.method public applySingleLoop(ZI)V
    .locals 1

    .line 370
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    if-nez v0, :cond_0

    .line 371
    invoke-static {p0}, Lcom/termux/app/ux/UxClickStore;->loadSettings(Landroid/content/Context;)Lcom/termux/app/ux/UxClickStore$Settings;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    .line 373
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iput-boolean p1, v0, Lcom/termux/app/ux/UxClickStore$Settings;->singleLoopForever:Z

    .line 374
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iput p2, p1, Lcom/termux/app/ux/UxClickStore$Settings;->singleLoopCount:I

    .line 375
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    invoke-static {p0, p1}, Lcom/termux/app/ux/UxClickStore;->saveSettings(Landroid/content/Context;Lcom/termux/app/ux/UxClickStore$Settings;)V

    .line 376
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->pushSettingsToOverlay()V

    .line 377
    return-void
.end method

.method public getMode()I
    .locals 1

    .line 435
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    if-nez v0, :cond_0

    .line 436
    invoke-static {p0}, Lcom/termux/app/ux/UxClickStore;->loadSettings(Landroid/content/Context;)Lcom/termux/app/ux/UxClickStore$Settings;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    .line 438
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget v0, v0, Lcom/termux/app/ux/UxClickStore$Settings;->mode:I

    return v0
.end method

.method public getOverlayError()Ljava/lang/String;
    .locals 1

    .line 325
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->lastOverlayError:Ljava/lang/String;

    return-object v0
.end method

.method public hideOverlay()V
    .locals 1

    .line 336
    invoke-virtual {p0}, Lcom/termux/app/ux/UxClickService;->stopRun()V

    .line 337
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    if-eqz v0, :cond_0

    .line 338
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxClickOverlay;->hide()V

    .line 340
    :cond_0
    return-void
.end method

.method public isOverlayVisible()Z
    .locals 1

    .line 343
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

    .line 624
    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->playing:Z

    return v0
.end method

.method public isRecording()Z
    .locals 1

    .line 620
    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->recording:Z

    return v0
.end method

.method public isRunning()Z
    .locals 1

    .line 635
    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->playing:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->singleMode:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->smart:Lcom/termux/app/ux/UxSmartFlow;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->smart:Lcom/termux/app/ux/UxSmartFlow;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxSmartFlow;->isPlaying()Z

    move-result v0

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

    .line 567
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->smart:Lcom/termux/app/ux/UxSmartFlow;

    if-eqz v0, :cond_0

    .line 568
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->smart:Lcom/termux/app/ux/UxSmartFlow;

    invoke-virtual {v0, p1}, Lcom/termux/app/ux/UxSmartFlow;->onEvent(Landroid/view/accessibility/AccessibilityEvent;)V

    .line 570
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->adSkip:Lcom/termux/app/ux/UxAdSkipEngine;

    if-eqz v0, :cond_1

    .line 571
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->adSkip:Lcom/termux/app/ux/UxAdSkipEngine;

    invoke-virtual {v0, p1}, Lcom/termux/app/ux/UxAdSkipEngine;->onEvent(Landroid/view/accessibility/AccessibilityEvent;)V

    .line 573
    :cond_1
    return-void
.end method

.method public onInterrupt()V
    .locals 1

    .line 589
    invoke-virtual {p0}, Lcom/termux/app/ux/UxClickService;->stopRun()V

    .line 590
    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->recording:Z

    if-eqz v0, :cond_0

    .line 591
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/termux/app/ux/UxClickService;->stopRecording(Z)V

    .line 593
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->smart:Lcom/termux/app/ux/UxSmartFlow;

    if-eqz v0, :cond_1

    .line 594
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->smart:Lcom/termux/app/ux/UxSmartFlow;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxSmartFlow;->dispose()V

    .line 596
    :cond_1
    return-void
.end method

.method protected onServiceConnected()V
    .locals 2

    .line 173
    invoke-super {p0}, Landroid/accessibilityservice/AccessibilityService;->onServiceConnected()V

    .line 174
    sput-object p0, Lcom/termux/app/ux/UxClickService;->instance:Lcom/termux/app/ux/UxClickService;

    .line 175
    const-string v0, "window"

    invoke-virtual {p0, v0}, Lcom/termux/app/ux/UxClickService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->wm:Landroid/view/WindowManager;

    .line 176
    iput-object p0, p0, Lcom/termux/app/ux/UxClickService;->uiCtx:Landroid/content/Context;

    .line 177
    invoke-static {p0}, Lcom/termux/app/ux/UxClickStore;->loadSettings(Landroid/content/Context;)Lcom/termux/app/ux/UxClickStore$Settings;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    .line 180
    invoke-static {p0}, Lcom/termux/app/ux/UxAdSkipEngine;->applyServiceInfo(Landroid/accessibilityservice/AccessibilityService;)V

    .line 181
    new-instance v0, Lcom/termux/app/ux/UxAdSkipEngine;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/UxAdSkipEngine;-><init>(Landroid/accessibilityservice/AccessibilityService;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->adSkip:Lcom/termux/app/ux/UxAdSkipEngine;

    .line 182
    new-instance v0, Lcom/termux/app/ux/UxSmartFlow;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/UxSmartFlow;-><init>(Lcom/termux/app/ux/UxClickService;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->smart:Lcom/termux/app/ux/UxSmartFlow;

    .line 183
    new-instance v0, Lcom/termux/app/ux/UxClickOverlay;

    new-instance v1, Lcom/termux/app/ux/UxClickService$1;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxClickService$1;-><init>(Lcom/termux/app/ux/UxClickService;)V

    invoke-direct {v0, p0, v1}, Lcom/termux/app/ux/UxClickOverlay;-><init>(Landroid/content/Context;Lcom/termux/app/ux/UxClickOverlay$Host;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    .line 256
    return-void
.end method

.method public onUnbind(Landroid/content/Intent;)Z
    .locals 2

    .line 600
    const/4 v0, 0x0

    sput-object v0, Lcom/termux/app/ux/UxClickService;->instance:Lcom/termux/app/ux/UxClickService;

    .line 601
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->adSkip:Lcom/termux/app/ux/UxAdSkipEngine;

    if-eqz v1, :cond_0

    .line 602
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->adSkip:Lcom/termux/app/ux/UxAdSkipEngine;

    invoke-virtual {v1}, Lcom/termux/app/ux/UxAdSkipEngine;->shutdown()V

    .line 603
    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->adSkip:Lcom/termux/app/ux/UxAdSkipEngine;

    .line 605
    :cond_0
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->smart:Lcom/termux/app/ux/UxSmartFlow;

    if-eqz v1, :cond_1

    .line 606
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->smart:Lcom/termux/app/ux/UxSmartFlow;

    invoke-virtual {v1}, Lcom/termux/app/ux/UxSmartFlow;->dispose()V

    .line 607
    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->smart:Lcom/termux/app/ux/UxSmartFlow;

    .line 609
    :cond_1
    invoke-virtual {p0}, Lcom/termux/app/ux/UxClickService;->stopRun()V

    .line 610
    invoke-virtual {p0}, Lcom/termux/app/ux/UxClickService;->hideOverlay()V

    .line 611
    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->recording:Z

    if-eqz v0, :cond_2

    .line 612
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/termux/app/ux/UxClickService;->stopRecording(Z)V

    .line 614
    :cond_2
    invoke-super {p0, p1}, Landroid/accessibilityservice/AccessibilityService;->onUnbind(Landroid/content/Intent;)Z

    move-result p1

    return p1
.end method

.method public play(Lcom/termux/app/ux/UxClickStore$Script;I)V
    .locals 3

    .line 1152
    if-eqz p1, :cond_6

    iget-object v0, p1, Lcom/termux/app/ux/UxClickStore$Script;->points:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 1156
    :cond_0
    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->recording:Z

    if-eqz v0, :cond_1

    .line 1157
    const-string p1, "\u8bf7\u5148\u7ed3\u675f\u5f55\u5236"

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxClickService;->toast(Ljava/lang/String;)V

    .line 1158
    return-void

    .line 1162
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxClickOverlay;->isVisible()Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    .line 1168
    :cond_2
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->singleMode:Z

    .line 1169
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->handler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->singleStep:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1170
    invoke-virtual {p0}, Lcom/termux/app/ux/UxClickService;->stopPlay()V

    .line 1171
    invoke-static {p1}, Lcom/termux/app/ux/UxClickStore;->copyOf(Lcom/termux/app/ux/UxClickStore$Script;)Lcom/termux/app/ux/UxClickStore$Script;

    move-result-object p1

    iput-object p1, p0, Lcom/termux/app/ux/UxClickService;->current:Lcom/termux/app/ux/UxClickStore$Script;

    .line 1172
    iput p2, p0, Lcom/termux/app/ux/UxClickService;->loopsLeft:I

    .line 1173
    iput v0, p0, Lcom/termux/app/ux/UxClickService;->loopDone:I

    .line 1174
    iput v0, p0, Lcom/termux/app/ux/UxClickService;->pointIndex:I

    .line 1175
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/termux/app/ux/UxClickService;->playing:Z

    .line 1176
    iget-object p2, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    if-eqz p2, :cond_3

    .line 1179
    iget-object p2, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-virtual {p2, p1}, Lcom/termux/app/ux/UxClickOverlay;->setRunning(Z)V

    .line 1181
    :cond_3
    sget-object p2, Lcom/termux/app/ux/UxClickService;->ui:Lcom/termux/app/ux/UxClickService$Ui;

    .line 1182
    if-eqz p2, :cond_4

    .line 1183
    invoke-interface {p2, p1}, Lcom/termux/app/ux/UxClickService$Ui;->onPlayStateChanged(Z)V

    .line 1185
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

    .line 1186
    return-void

    .line 1163
    :cond_5
    :goto_0
    const-string p1, "\u8bf7\u5148\u542f\u52a8\u60ac\u6d6e\u63a7\u5236\u5668"

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxClickService;->toast(Ljava/lang/String;)V

    .line 1164
    return-void

    .line 1153
    :cond_6
    :goto_1
    const-string p1, "\u811a\u672c\u662f\u7a7a\u7684"

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxClickService;->toast(Ljava/lang/String;)V

    .line 1154
    return-void
.end method

.method public reloadAdSkip()V
    .locals 1

    .line 582
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->adSkip:Lcom/termux/app/ux/UxAdSkipEngine;

    if-eqz v0, :cond_0

    .line 583
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->adSkip:Lcom/termux/app/ux/UxAdSkipEngine;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxAdSkipEngine;->reload()V

    .line 585
    :cond_0
    return-void
.end method

.method public showOverlay()Z
    .locals 4

    .line 263
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 264
    const-string v0, "\u65e0\u969c\u788d\u670d\u52a1\u8fd8\u6ca1\u8fde\u4e0a"

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->lastOverlayError:Ljava/lang/String;

    .line 265
    return v1

    .line 267
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    if-nez v0, :cond_1

    .line 268
    invoke-static {p0}, Lcom/termux/app/ux/UxClickStore;->loadSettings(Landroid/content/Context;)Lcom/termux/app/ux/UxClickStore$Settings;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    .line 270
    :cond_1
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->lastOverlayError:Ljava/lang/String;

    .line 272
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget v2, v2, Lcom/termux/app/ux/UxClickStore$Settings;->markerX:I

    iget-object v3, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget v3, v3, Lcom/termux/app/ux/UxClickStore$Settings;->markerY:I

    invoke-virtual {v0, v2, v3}, Lcom/termux/app/ux/UxClickOverlay;->show(II)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 276
    nop

    .line 277
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxClickOverlay;->isVisible()Z

    move-result v0

    if-nez v0, :cond_3

    .line 278
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxClickOverlay;->getLastError()Ljava/lang/String;

    move-result-object v0

    .line 279
    if-nez v0, :cond_2

    const-string v0, "\u7a97\u53e3\u6ca1\u6709\u771f\u6b63\u6dfb\u52a0\u5230\u5c4f\u5e55\u4e0a"

    :cond_2
    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->lastOverlayError:Ljava/lang/String;

    .line 280
    return v1

    .line 282
    :cond_3
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->pushSettingsToOverlay()V

    .line 283
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget v2, v2, Lcom/termux/app/ux/UxClickStore$Settings;->mode:I

    invoke-virtual {v0, v2}, Lcom/termux/app/ux/UxClickOverlay;->setMode(I)V

    .line 284
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {p0}, Lcom/termux/app/ux/UxClickStore;->load(Landroid/content/Context;)Ljava/util/List;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/termux/app/ux/UxClickOverlay;->setScripts(Ljava/util/List;)V

    .line 285
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxClickOverlay;->setRunning(Z)V

    .line 286
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget-wide v0, v0, Lcom/termux/app/ux/UxClickStore$Settings;->selectedConfigId:J

    invoke-static {p0, v0, v1}, Lcom/termux/app/ux/UxClickStore;->find(Landroid/content/Context;J)Lcom/termux/app/ux/UxClickStore$Script;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->activeScript:Lcom/termux/app/ux/UxClickStore$Script;

    .line 287
    const/4 v0, 0x1

    return v0

    .line 273
    :catchall_0
    move-exception v0

    .line 274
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

    .line 275
    return v1
.end method

.method public smart()Lcom/termux/app/ux/UxSmartFlow;
    .locals 1

    .line 577
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->smart:Lcom/termux/app/ux/UxSmartFlow;

    return-object v0
.end method

.method public startMultiMode()Z
    .locals 4

    .line 308
    nop

    .line 309
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxClickOverlay;->isVisible()Z

    move-result v0

    if-nez v0, :cond_1

    .line 310
    :cond_0
    invoke-virtual {p0}, Lcom/termux/app/ux/UxClickService;->showOverlay()Z

    move-result v0

    if-nez v0, :cond_1

    .line 311
    return v1

    .line 314
    :cond_1
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/termux/app/ux/UxClickService;->switchMode(I)V

    .line 315
    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->activeScript:Lcom/termux/app/ux/UxClickStore$Script;

    if-eqz v2, :cond_4

    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->activeScript:Lcom/termux/app/ux/UxClickStore$Script;

    iget-object v2, v2, Lcom/termux/app/ux/UxClickStore$Script;->points:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_1

    .line 319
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

    .line 320
    return v0

    .line 316
    :cond_4
    :goto_1
    const-string v0, "\u8bf7\u5148\u9009\u4e00\u4e2a\u914d\u7f6e\uff0c\u6216\u5f55\u5236\u4e00\u4e2a\u65b0\u7684"

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxClickService;->toast(Ljava/lang/String;)V

    .line 317
    return v1
.end method

.method public startRecording()V
    .locals 3

    .line 640
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->smart:Lcom/termux/app/ux/UxSmartFlow;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->smart:Lcom/termux/app/ux/UxSmartFlow;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxSmartFlow;->isBusy()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 641
    const-string v0, "\u667a\u80fd\u5f55\u5236\u6b63\u5728\u8fd0\u884c\uff0c\u5148\u7ed3\u675f\u5b83"

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxClickService;->toast(Ljava/lang/String;)V

    .line 642
    return-void

    .line 644
    :cond_0
    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->recording:Z

    if-nez v0, :cond_4

    invoke-virtual {p0}, Lcom/termux/app/ux/UxClickService;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    .line 648
    :cond_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->recording:Z

    .line 649
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/termux/app/ux/UxClickService;->paused:Z

    .line 650
    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->recorded:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 653
    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-virtual {v2}, Lcom/termux/app/ux/UxClickOverlay;->isVisible()Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->menuVisibleBeforeRecording:Z

    .line 654
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    if-eqz v0, :cond_3

    .line 655
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxClickOverlay;->hide()V

    .line 657
    :cond_3
    const/4 v0, 0x3

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxClickService;->countdown(I)V

    .line 658
    return-void

    .line 645
    :cond_4
    :goto_1
    invoke-virtual {p0}, Lcom/termux/app/ux/UxClickService;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_5

    const-string v0, "\u6b63\u5728\u81ea\u52a8\u70b9\u51fb\uff0c\u5148\u505c\u6b62\u518d\u5f55\u5236"

    goto :goto_2

    :cond_5
    const-string v0, "\u5df2\u7ecf\u5728\u5f55\u5236\u4e2d"

    :goto_2
    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxClickService;->toast(Ljava/lang/String;)V

    .line 646
    return-void
.end method

.method public startSingleMode()Z
    .locals 2

    .line 295
    nop

    .line 296
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxClickOverlay;->isVisible()Z

    move-result v0

    if-nez v0, :cond_1

    .line 297
    :cond_0
    invoke-virtual {p0}, Lcom/termux/app/ux/UxClickService;->showOverlay()Z

    move-result v0

    if-nez v0, :cond_1

    .line 298
    return v1

    .line 301
    :cond_1
    invoke-virtual {p0, v1}, Lcom/termux/app/ux/UxClickService;->switchMode(I)V

    .line 302
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->startSingle()V

    .line 303
    const/4 v0, 0x1

    return v0
.end method

.method public stopPlay()V
    .locals 4

    .line 1337
    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->playing:Z

    .line 1338
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/termux/app/ux/UxClickService;->playing:Z

    .line 1339
    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->handler:Landroid/os/Handler;

    iget-object v3, p0, Lcom/termux/app/ux/UxClickService;->step:Ljava/lang/Runnable;

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1340
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/termux/app/ux/UxClickService;->current:Lcom/termux/app/ux/UxClickStore$Script;

    .line 1341
    iput v1, p0, Lcom/termux/app/ux/UxClickService;->pointIndex:I

    .line 1342
    if-eqz v0, :cond_0

    .line 1343
    sget-object v0, Lcom/termux/app/ux/UxClickService;->ui:Lcom/termux/app/ux/UxClickService$Ui;

    .line 1344
    if-eqz v0, :cond_0

    .line 1345
    invoke-interface {v0, v1}, Lcom/termux/app/ux/UxClickService$Ui;->onPlayStateChanged(Z)V

    .line 1348
    :cond_0
    return-void
.end method

.method public stopRecording(Z)V
    .locals 9

    .line 924
    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->recording:Z

    if-nez v0, :cond_0

    .line 925
    return-void

    .line 927
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->recording:Z

    .line 928
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->removeCountdown()V

    .line 929
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->capture:Lcom/termux/app/ux/UxClickService$CaptureView;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 930
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->capture:Lcom/termux/app/ux/UxClickService$CaptureView;

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxClickService;->removeWindow(Landroid/view/View;)V

    .line 931
    iput-object v2, p0, Lcom/termux/app/ux/UxClickService;->capture:Lcom/termux/app/ux/UxClickService$CaptureView;

    .line 933
    :cond_1
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->recordBar:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_2

    .line 934
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->recordBar:Landroid/widget/LinearLayout;

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxClickService;->removeWindow(Landroid/view/View;)V

    .line 935
    iput-object v2, p0, Lcom/termux/app/ux/UxClickService;->recordBar:Landroid/widget/LinearLayout;

    .line 938
    :cond_2
    iget-boolean v1, p0, Lcom/termux/app/ux/UxClickService;->menuVisibleBeforeRecording:Z

    if-eqz v1, :cond_6

    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    if-eqz v1, :cond_6

    .line 939
    iput-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->menuVisibleBeforeRecording:Z

    .line 940
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    const/4 v3, -0x1

    if-eqz v2, :cond_3

    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget v2, v2, Lcom/termux/app/ux/UxClickStore$Settings;->markerX:I

    goto :goto_0

    :cond_3
    const/4 v2, -0x1

    .line 941
    :goto_0
    iget-object v4, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    if-eqz v4, :cond_4

    iget-object v3, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget v3, v3, Lcom/termux/app/ux/UxClickStore$Settings;->markerY:I

    .line 940
    :cond_4
    invoke-virtual {v1, v2, v3}, Lcom/termux/app/ux/UxClickOverlay;->show(II)Z

    .line 942
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-virtual {v1}, Lcom/termux/app/ux/UxClickOverlay;->isVisible()Z

    move-result v1

    if-nez v1, :cond_5

    .line 943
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

    .line 946
    :cond_5
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-virtual {v1, v0}, Lcom/termux/app/ux/UxClickOverlay;->setTouchThrough(Z)V

    .line 947
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->pushSettingsToOverlay()V

    .line 948
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {p0}, Lcom/termux/app/ux/UxClickStore;->load(Landroid/content/Context;)Ljava/util/List;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/termux/app/ux/UxClickOverlay;->setScripts(Ljava/util/List;)V

    .line 950
    :cond_6
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->recorded:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    .line 951
    if-eqz p1, :cond_8

    if-lez v1, :cond_8

    .line 953
    new-instance p1, Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->recorded:Ljava/util/List;

    invoke-direct {p1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 954
    invoke-static {p0}, Lcom/termux/app/ux/UxClickOverlay;->realScreenSize(Landroid/content/Context;)[I

    move-result-object v2

    .line 955
    aget v3, v2, v0

    .line 956
    const/4 v4, 0x1

    aget v2, v2, v4

    .line 957
    iget-object v5, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    const-string v6, "\u914d\u7f6e "

    if-eqz v5, :cond_7

    .line 958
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

    .line 989
    :cond_7
    new-instance p1, Lcom/termux/app/ux/UxClickStore$Script;

    invoke-direct {p1}, Lcom/termux/app/ux/UxClickStore$Script;-><init>()V

    .line 990
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    iput-wide v7, p1, Lcom/termux/app/ux/UxClickStore$Script;->id:J

    .line 991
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

    .line 992
    iput v3, p1, Lcom/termux/app/ux/UxClickStore$Script;->w:I

    .line 993
    iput v2, p1, Lcom/termux/app/ux/UxClickStore$Script;->h:I

    .line 994
    iget-object v2, p1, Lcom/termux/app/ux/UxClickStore$Script;->points:Ljava/util/List;

    iget-object v3, p0, Lcom/termux/app/ux/UxClickService;->recorded:Ljava/util/List;

    invoke-interface {v2, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 995
    invoke-static {p0, p1}, Lcom/termux/app/ux/UxClickStore;->add(Landroid/content/Context;Lcom/termux/app/ux/UxClickStore$Script;)V

    .line 996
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

    .line 997
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->afterScriptsChanged()V

    goto :goto_1

    .line 999
    :cond_8
    if-eqz p1, :cond_9

    .line 1000
    const-string p1, "\u6ca1\u6709\u5f55\u5236\u5230\u70b9\u51fb"

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxClickService;->toast(Ljava/lang/String;)V

    goto :goto_2

    .line 999
    :cond_9
    :goto_1
    nop

    .line 1002
    :goto_2
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService;->recorded:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 1003
    iput-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->paused:Z

    .line 1004
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->afterScriptsChanged()V

    .line 1005
    return-void
.end method

.method public stopRun()V
    .locals 4

    .line 542
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->smart:Lcom/termux/app/ux/UxSmartFlow;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->smart:Lcom/termux/app/ux/UxSmartFlow;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxSmartFlow;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 543
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->smart:Lcom/termux/app/ux/UxSmartFlow;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxSmartFlow;->stopPlay()V

    .line 545
    :cond_0
    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->playing:Z

    const/4 v1, 0x0

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->singleMode:Z

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v0, 0x1

    .line 546
    :goto_1
    iput-boolean v1, p0, Lcom/termux/app/ux/UxClickService;->singleMode:Z

    .line 547
    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->handler:Landroid/os/Handler;

    iget-object v3, p0, Lcom/termux/app/ux/UxClickService;->singleStep:Ljava/lang/Runnable;

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 548
    invoke-virtual {p0}, Lcom/termux/app/ux/UxClickService;->stopPlay()V

    .line 549
    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    if-eqz v2, :cond_3

    .line 550
    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-virtual {v2, v1}, Lcom/termux/app/ux/UxClickOverlay;->setRunning(Z)V

    .line 553
    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-virtual {v2, v1}, Lcom/termux/app/ux/UxClickOverlay;->setMenuTouchThrough(Z)V

    .line 555
    :cond_3
    if-eqz v0, :cond_4

    .line 556
    sget-object v0, Lcom/termux/app/ux/UxClickService;->ui:Lcom/termux/app/ux/UxClickService$Ui;

    .line 557
    if-eqz v0, :cond_4

    .line 558
    invoke-interface {v0, v1}, Lcom/termux/app/ux/UxClickService$Ui;->onPlayStateChanged(Z)V

    .line 561
    :cond_4
    return-void
.end method

.method public switchMode(I)V
    .locals 2

    .line 411
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ne p1, v1, :cond_0

    goto :goto_0

    .line 412
    :cond_0
    const/4 v1, 0x0

    .line 413
    :goto_0
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    if-nez p1, :cond_1

    .line 414
    invoke-static {p0}, Lcom/termux/app/ux/UxClickStore;->loadSettings(Landroid/content/Context;)Lcom/termux/app/ux/UxClickStore$Settings;

    move-result-object p1

    iput-object p1, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    .line 416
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

    .line 417
    return-void

    .line 419
    :cond_2
    invoke-virtual {p0}, Lcom/termux/app/ux/UxClickService;->stopRun()V

    .line 420
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iput v1, p1, Lcom/termux/app/ux/UxClickStore$Settings;->mode:I

    .line 421
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    invoke-static {p0, p1}, Lcom/termux/app/ux/UxClickStore;->saveSettings(Landroid/content/Context;Lcom/termux/app/ux/UxClickStore$Settings;)V

    .line 422
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    if-eqz p1, :cond_3

    .line 423
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-virtual {p1, v1}, Lcom/termux/app/ux/UxClickOverlay;->setMode(I)V

    .line 425
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->pushSettingsToOverlay()V

    .line 427
    :cond_3
    sget-object p1, Lcom/termux/app/ux/UxClickService;->ui:Lcom/termux/app/ux/UxClickService$Ui;

    .line 428
    if-eqz p1, :cond_4

    .line 429
    invoke-interface {p1, v0}, Lcom/termux/app/ux/UxClickService$Ui;->onPlayStateChanged(Z)V

    .line 431
    :cond_4
    return-void
.end method

.method public tapAt(II)Z
    .locals 0

    .line 1277
    invoke-direct {p0, p1, p2}, Lcom/termux/app/ux/UxClickService;->tap(II)Z

    move-result p1

    return p1
.end method
