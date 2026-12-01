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

    .line 492
    new-instance v0, Lcom/termux/app/ux/UxClickService$2;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/UxClickService$2;-><init>(Lcom/termux/app/ux/UxClickService;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->singleStep:Ljava/lang/Runnable;

    .line 1156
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

    .line 1331
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->wm:Landroid/view/WindowManager;

    if-nez v0, :cond_0

    .line 1332
    const-string v0, "window"

    invoke-virtual {p0, v0}, Lcom/termux/app/ux/UxClickService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->wm:Landroid/view/WindowManager;

    .line 1334
    :cond_0
    invoke-virtual {p1, p2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1335
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->wm:Landroid/view/WindowManager;

    invoke-interface {v0, p1, p2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1338
    goto :goto_0

    .line 1336
    :catchall_0
    move-exception p1

    .line 1337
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

    .line 1339
    :goto_0
    return-void
.end method

.method private afterScriptsChanged()V
    .locals 2

    .line 977
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    if-eqz v0, :cond_0

    .line 978
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {p0}, Lcom/termux/app/ux/UxClickStore;->load(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxClickOverlay;->setScripts(Ljava/util/List;)V

    .line 979
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->pushSettingsToOverlay()V

    .line 981
    :cond_0
    sget-object v0, Lcom/termux/app/ux/UxClickService;->ui:Lcom/termux/app/ux/UxClickService$Ui;

    .line 982
    if-eqz v0, :cond_1

    .line 983
    invoke-interface {v0}, Lcom/termux/app/ux/UxClickService$Ui;->onScriptsChanged()V

    .line 985
    :cond_1
    return-void
.end method

.method private alignCaptureToScreen()V
    .locals 5

    .line 692
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->capture:Lcom/termux/app/ux/UxClickService$CaptureView;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->wm:Landroid/view/WindowManager;

    if-eqz v0, :cond_4

    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->captureAligned:Z

    if-eqz v0, :cond_0

    goto :goto_3

    .line 696
    :cond_0
    const/4 v0, 0x2

    :try_start_0
    new-array v0, v0, [I

    .line 697
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->capture:Lcom/termux/app/ux/UxClickService$CaptureView;

    invoke-virtual {v1, v0}, Lcom/termux/app/ux/UxClickService$CaptureView;->getLocationOnScreen([I)V

    .line 698
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->capture:Lcom/termux/app/ux/UxClickService$CaptureView;

    .line 699
    invoke-virtual {v1}, Lcom/termux/app/ux/UxClickService$CaptureView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/view/WindowManager$LayoutParams;

    .line 700
    if-nez v1, :cond_1

    .line 701
    return-void

    .line 703
    :cond_1
    const/4 v2, 0x0

    aget v3, v0, v2

    const/4 v4, 0x1

    if-nez v3, :cond_3

    aget v3, v0, v4

    if-eqz v3, :cond_2

    goto :goto_0

    .line 710
    :cond_2
    iput-boolean v4, p0, Lcom/termux/app/ux/UxClickService;->captureAligned:Z

    goto :goto_1

    .line 706
    :cond_3
    :goto_0
    iget v3, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    aget v2, v0, v2

    sub-int/2addr v3, v2

    iput v3, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 707
    iget v2, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    aget v0, v0, v4

    sub-int/2addr v2, v0

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 708
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->wm:Landroid/view/WindowManager;

    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->capture:Lcom/termux/app/ux/UxClickService$CaptureView;

    invoke-interface {v0, v2, v1}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 713
    :goto_1
    goto :goto_2

    .line 712
    :catchall_0
    move-exception v0

    .line 714
    :goto_2
    return-void

    .line 693
    :cond_4
    :goto_3
    return-void
.end method

.method private armCapture()V
    .locals 4

    .line 722
    new-instance v0, Lcom/termux/app/ux/UxClickService$CaptureView;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/UxClickService$CaptureView;-><init>(Lcom/termux/app/ux/UxClickService;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->capture:Lcom/termux/app/ux/UxClickService$CaptureView;

    .line 723
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->captureAligned:Z

    .line 734
    invoke-static {p0}, Lcom/termux/app/ux/UxClickOverlay;->realScreenSize(Landroid/content/Context;)[I

    move-result-object v1

    .line 735
    aget v2, v1, v0

    const/4 v3, 0x1

    aget v1, v1, v3

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/UxClickService;->baseLp(II)Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    .line 736
    const v2, 0x800033

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 737
    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 738
    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 739
    iget v2, v1, Landroid/view/WindowManager$LayoutParams;->flags:I

    or-int/lit16 v2, v2, 0x200

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 742
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1e

    if-lt v2, v3, :cond_0

    .line 744
    :try_start_0
    invoke-virtual {v1, v0}, Landroid/view/WindowManager$LayoutParams;->setFitInsetsTypes(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 746
    goto :goto_0

    .line 745
    :catchall_0
    move-exception v0

    .line 748
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->capture:Lcom/termux/app/ux/UxClickService$CaptureView;

    const/high16 v2, 0x14000000

    invoke-virtual {v0, v2}, Lcom/termux/app/ux/UxClickService$CaptureView;->setBackgroundColor(I)V

    .line 749
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->capture:Lcom/termux/app/ux/UxClickService$CaptureView;

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxClickService;->addWindow(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;)V

    .line 752
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->capture:Lcom/termux/app/ux/UxClickService$CaptureView;

    new-instance v1, Lcom/termux/app/ux/UxClickService$4;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxClickService$4;-><init>(Lcom/termux/app/ux/UxClickService;)V

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxClickService$CaptureView;->post(Ljava/lang/Runnable;)Z

    .line 758
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/termux/app/ux/UxClickService$5;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxClickService$5;-><init>(Lcom/termux/app/ux/UxClickService;)V

    const-wide/16 v2, 0x12c

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 765
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->buildRecordBar()Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->recordBar:Landroid/widget/LinearLayout;

    .line 766
    const/4 v0, -0x2

    invoke-direct {p0, v0, v0}, Lcom/termux/app/ux/UxClickService;->baseLp(II)Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 768
    const/16 v1, 0x31

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 769
    const/high16 v1, 0x428c0000    # 70.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxClickService;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 770
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->recordBar:Landroid/widget/LinearLayout;

    invoke-direct {p0, v1, v0}, Lcom/termux/app/ux/UxClickService;->addWindow(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;)V

    .line 772
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/termux/app/ux/UxClickService;->lastTapAt:J

    .line 773
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->updateBarText()V

    .line 774
    return-void
.end method

.method private barButton(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;
    .locals 4

    .line 814
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->uiCtx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 815
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 816
    const/high16 p1, 0x41480000    # 12.5f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 817
    const-string p1, "sans-serif-medium"

    const/4 v1, 0x0

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 818
    const/4 p1, -0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 819
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 820
    const v1, 0x1fffffff

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 821
    const/high16 v1, 0x41800000    # 16.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxClickService;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 822
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 823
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

    .line 824
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {p1, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 825
    const/high16 v1, 0x41000000    # 8.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxClickService;->dp(F)I

    move-result v1

    iput v1, p1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 826
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 827
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 828
    return-object v0
.end method

.method private baseLp(II)Landroid/view/WindowManager$LayoutParams;
    .locals 6

    .line 1321
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    const/16 v4, 0x108

    const/4 v5, -0x3

    const/16 v3, 0x7f0

    move v1, p1

    move v2, p2

    invoke-direct/range {v0 .. v5}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 1326
    return-object v0
.end method

.method public static bindUi(Lcom/termux/app/ux/UxClickService$Ui;)V
    .locals 0

    .line 127
    sput-object p0, Lcom/termux/app/ux/UxClickService;->ui:Lcom/termux/app/ux/UxClickService$Ui;

    .line 128
    return-void
.end method

.method private buildRecordBar()Landroid/widget/LinearLayout;
    .locals 5

    .line 776
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->uiCtx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 777
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 778
    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 779
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 780
    const v2, -0xdefece8

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 781
    const/high16 v2, 0x41b00000    # 22.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxClickService;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 782
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 783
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

    .line 785
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->uiCtx:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 786
    const-string v2, "uxclick_count"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 787
    const/high16 v2, 0x41480000    # 12.5f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 788
    const v2, -0x1a1815

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 789
    const-string v2, "0 \u70b9"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 790
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 792
    new-instance v1, Lcom/termux/app/ux/UxClickService$6;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxClickService$6;-><init>(Lcom/termux/app/ux/UxClickService;)V

    const-string v2, "\u6682\u505c"

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/UxClickService;->barButton(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 798
    new-instance v1, Lcom/termux/app/ux/UxClickService$7;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxClickService$7;-><init>(Lcom/termux/app/ux/UxClickService;)V

    const-string v2, "\u5b8c\u6210"

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/UxClickService;->barButton(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 804
    new-instance v1, Lcom/termux/app/ux/UxClickService$8;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxClickService$8;-><init>(Lcom/termux/app/ux/UxClickService;)V

    const-string v2, "\u53d6\u6d88"

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/UxClickService;->barButton(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 810
    return-object v0
.end method

.method private countdown(I)V
    .locals 4

    .line 629
    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->recording:Z

    if-nez v0, :cond_0

    .line 630
    return-void

    .line 632
    :cond_0
    if-gtz p1, :cond_1

    .line 633
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->removeCountdown()V

    .line 634
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->armCapture()V

    .line 635
    return-void

    .line 637
    :cond_1
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxClickService;->showCountdown(I)V

    .line 638
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/termux/app/ux/UxClickService$3;

    invoke-direct {v1, p0, p1}, Lcom/termux/app/ux/UxClickService$3;-><init>(Lcom/termux/app/ux/UxClickService;I)V

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 644
    return-void
.end method

.method private dp(F)I
    .locals 1

    .line 1358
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

    .line 123
    sget-object v0, Lcom/termux/app/ux/UxClickService;->instance:Lcom/termux/app/ux/UxClickService;

    return-object v0
.end method

.method private inject(Landroid/graphics/Path;III)Z
    .locals 8

    .line 1271
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    if-eqz v0, :cond_0

    .line 1272
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxClickOverlay;->setMarkerTouchThrough(Z)V

    .line 1275
    :cond_0
    :try_start_0
    new-instance v2, Landroid/accessibilityservice/GestureDescription$StrokeDescription;

    const-wide/16 v4, 0x0

    int-to-long v6, p2

    move-object v3, p1

    invoke-direct/range {v2 .. v7}, Landroid/accessibilityservice/GestureDescription$StrokeDescription;-><init>(Landroid/graphics/Path;JJ)V

    .line 1277
    new-instance p1, Landroid/accessibilityservice/GestureDescription$Builder;

    invoke-direct {p1}, Landroid/accessibilityservice/GestureDescription$Builder;-><init>()V

    invoke-virtual {p1, v2}, Landroid/accessibilityservice/GestureDescription$Builder;->addStroke(Landroid/accessibilityservice/GestureDescription$StrokeDescription;)Landroid/accessibilityservice/GestureDescription$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/accessibilityservice/GestureDescription$Builder;->build()Landroid/accessibilityservice/GestureDescription;

    move-result-object p1

    .line 1280
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/termux/app/ux/UxClickService;->lastInjectUptime:J

    .line 1281
    sput p3, Lcom/termux/app/ux/UxClickService;->lastInjectX:I

    .line 1282
    sput p4, Lcom/termux/app/ux/UxClickService;->lastInjectY:I

    .line 1283
    const/4 p3, 0x0

    invoke-virtual {p0, p1, p3, p3}, Lcom/termux/app/ux/UxClickService;->dispatchGesture(Landroid/accessibilityservice/GestureDescription;Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;Landroid/os/Handler;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1287
    iget-object p3, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    if-eqz p3, :cond_1

    .line 1288
    iget-object p3, p0, Lcom/termux/app/ux/UxClickService;->handler:Landroid/os/Handler;

    new-instance p4, Lcom/termux/app/ux/UxClickService$11;

    invoke-direct {p4, p0}, Lcom/termux/app/ux/UxClickService$11;-><init>(Lcom/termux/app/ux/UxClickService;)V

    add-int/lit8 p2, p2, 0x3c

    int-to-long v0, p2

    invoke-virtual {p3, p4, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1283
    :cond_1
    return p1

    .line 1284
    :catchall_0
    move-exception v0

    .line 1285
    nop

    .line 1287
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    if-eqz p1, :cond_2

    .line 1288
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService;->handler:Landroid/os/Handler;

    new-instance p3, Lcom/termux/app/ux/UxClickService$11;

    invoke-direct {p3, p0}, Lcom/termux/app/ux/UxClickService$11;-><init>(Lcom/termux/app/ux/UxClickService;)V

    add-int/lit8 p2, p2, 0x3c

    int-to-long v0, p2

    invoke-virtual {p1, p3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1285
    :cond_2
    const/4 p1, 0x0

    return p1
.end method

.method public static isEnabled(Landroid/content/Context;)Z
    .locals 3

    .line 131
    sget-object v0, Lcom/termux/app/ux/UxClickService;->instance:Lcom/termux/app/ux/UxClickService;

    if-eqz v0, :cond_0

    .line 132
    const/4 p0, 0x1

    return p0

    .line 135
    :cond_0
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "enabled_accessibility_services"

    invoke-static {v1, v2}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 137
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 138
    return v0

    .line 140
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

    .line 141
    invoke-virtual {v1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 142
    :catchall_0
    move-exception p0

    .line 143
    return v0
.end method

.method public static isInjectedEvent(Landroid/view/MotionEvent;)Z
    .locals 7

    .line 1215
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 1216
    return v0

    .line 1220
    :cond_0
    sget-object v1, Lcom/termux/app/ux/UxClickService;->instance:Lcom/termux/app/ux/UxClickService;

    .line 1221
    if-eqz v1, :cond_8

    iget-boolean v2, v1, Lcom/termux/app/ux/UxClickService;->singleMode:Z

    if-nez v2, :cond_1

    iget-boolean v1, v1, Lcom/termux/app/ux/UxClickService;->playing:Z

    if-nez v1, :cond_1

    goto :goto_2

    .line 1224
    :cond_1
    sget-wide v1, Lcom/termux/app/ux/UxClickService;->lastInjectUptime:J

    .line 1225
    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-gtz v5, :cond_2

    .line 1226
    return v0

    .line 1228
    :cond_2
    invoke-virtual {p0}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v3

    sub-long/2addr v3, v1

    .line 1229
    invoke-virtual {p0}, Landroid/view/MotionEvent;->getFlags()I

    move-result v1

    and-int/lit16 v1, v1, 0x800

    const/4 v2, 0x1

    if-eqz v1, :cond_3

    const/4 v1, 0x1

    goto :goto_0

    :cond_3
    const/4 v1, 0x0

    .line 1230
    :goto_0
    if-eqz v1, :cond_5

    .line 1234
    const-wide/16 v5, -0x1f4

    cmp-long p0, v3, v5

    if-lez p0, :cond_4

    const-wide/16 v5, 0x1388

    cmp-long p0, v3, v5

    if-gez p0, :cond_4

    const/4 v0, 0x1

    :cond_4
    return v0

    .line 1238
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

    .line 1239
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

    .line 1240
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

    .line 1222
    :cond_8
    :goto_2
    return v0
.end method

.method private nextGap()I
    .locals 3

    .line 1192
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->current:Lcom/termux/app/ux/UxClickStore$Script;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->current:Lcom/termux/app/ux/UxClickStore$Script;

    iget-object v0, v0, Lcom/termux/app/ux/UxClickStore$Script;->points:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1195
    :cond_0
    iget v0, p0, Lcom/termux/app/ux/UxClickService;->pointIndex:I

    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->current:Lcom/termux/app/ux/UxClickStore$Script;

    iget-object v1, v1, Lcom/termux/app/ux/UxClickStore$Script;->points:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/16 v2, 0x28

    if-ge v0, v1, :cond_1

    .line 1196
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

    .line 1198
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

    .line 1193
    :cond_2
    :goto_0
    const/16 v0, 0x190

    return v0
.end method

.method private onCaptureSized()V
    .locals 0

    .line 718
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->alignCaptureToScreen()V

    .line 719
    return-void
.end method

.method private onCapturedSwipe(FFFFI)V
    .locals 12

    .line 882
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 883
    iget-wide v2, p0, Lcom/termux/app/ux/UxClickService;->lastTapAt:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x4e20

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    const-wide/16 v4, 0x28

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    long-to-int v7, v2

    .line 884
    iput-wide v0, p0, Lcom/termux/app/ux/UxClickService;->lastTapAt:J

    .line 885
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->recorded:Ljava/util/List;

    new-instance v4, Lcom/termux/app/ux/UxClickStore$Point;

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result v6

    .line 886
    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result v9

    invoke-static/range {p4 .. p4}, Ljava/lang/Math;->round(F)I

    move-result v10

    .line 887
    const/16 p1, 0xbb8

    move/from16 p2, p5

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/16 p2, 0x50

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result v11

    const/4 v8, 0x1

    invoke-direct/range {v4 .. v11}, Lcom/termux/app/ux/UxClickStore$Point;-><init>(IIIIIII)V

    .line 885
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 888
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->updateBarText()V

    .line 889
    return-void
.end method

.method private onCapturedTap(FF)V
    .locals 6

    .line 873
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 874
    iget-wide v2, p0, Lcom/termux/app/ux/UxClickService;->lastTapAt:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x4e20

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    const-wide/16 v4, 0x28

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    long-to-int v3, v2

    .line 875
    iput-wide v0, p0, Lcom/termux/app/ux/UxClickService;->lastTapAt:J

    .line 876
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->recorded:Ljava/util/List;

    new-instance v1, Lcom/termux/app/ux/UxClickStore$Point;

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-direct {v1, p1, p2, v3}, Lcom/termux/app/ux/UxClickStore$Point;-><init>(III)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 877
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->updateBarText()V

    .line 878
    return-void
.end method

.method public static openSettings(Landroid/content/Context;)V
    .locals 3

    .line 149
    const/high16 v0, 0x10000000

    :try_start_0
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.ACCESSIBILITY_SETTINGS"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 150
    invoke-virtual {v1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 151
    invoke-virtual {p0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 159
    goto :goto_0

    .line 152
    :catchall_0
    move-exception v1

    .line 154
    :try_start_1
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.SETTINGS"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 155
    invoke-virtual {v1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 156
    invoke-virtual {p0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 158
    goto :goto_0

    .line 157
    :catchall_1
    move-exception p0

    .line 160
    :goto_0
    return-void
.end method

.method private pushSettingsToOverlay()V
    .locals 10

    .line 379
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    if-nez v0, :cond_0

    goto :goto_1

    .line 384
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget v0, v0, Lcom/termux/app/ux/UxClickStore$Settings;->mode:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 385
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget-boolean v0, v0, Lcom/termux/app/ux/UxClickStore$Settings;->loopForever:Z

    .line 386
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget v1, v1, Lcom/termux/app/ux/UxClickStore$Settings;->loopCount:I

    move v6, v0

    move v7, v1

    goto :goto_0

    .line 388
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget-boolean v0, v0, Lcom/termux/app/ux/UxClickStore$Settings;->singleLoopForever:Z

    .line 389
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget v1, v1, Lcom/termux/app/ux/UxClickStore$Settings;->singleLoopCount:I

    move v6, v0

    move v7, v1

    .line 391
    :goto_0
    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget-wide v3, v0, Lcom/termux/app/ux/UxClickStore$Settings;->intervalMs:J

    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget-boolean v5, v0, Lcom/termux/app/ux/UxClickStore$Settings;->unitIsMs:Z

    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget-wide v8, v0, Lcom/termux/app/ux/UxClickStore$Settings;->selectedConfigId:J

    invoke-virtual/range {v2 .. v9}, Lcom/termux/app/ux/UxClickOverlay;->applySettings(JZZIJ)V

    .line 393
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget-boolean v1, v1, Lcom/termux/app/ux/UxClickStore$Settings;->showMarker:Z

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxClickOverlay;->setMarkerVisible(Z)V

    .line 394
    return-void

    .line 380
    :cond_2
    :goto_1
    return-void
.end method

.method private removeCountdown()V
    .locals 1

    .line 671
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->countdownPill:Landroid/view/View;

    if-eqz v0, :cond_0

    .line 672
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->countdownPill:Landroid/view/View;

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxClickService;->removeWindow(Landroid/view/View;)V

    .line 673
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->countdownPill:Landroid/view/View;

    .line 675
    :cond_0
    return-void
.end method

.method private removeWindow(Landroid/view/View;)V
    .locals 1

    .line 1343
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->wm:Landroid/view/WindowManager;

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1344
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->wm:Landroid/view/WindowManager;

    invoke-interface {v0, p1}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1347
    :cond_0
    goto :goto_0

    .line 1346
    :catchall_0
    move-exception p1

    .line 1348
    :goto_0
    return-void
.end method

.method private showCountdown(I)V
    .locals 4

    .line 647
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->removeCountdown()V

    .line 648
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->uiCtx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 649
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

    .line 650
    const/high16 p1, 0x41500000    # 13.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 651
    const/4 p1, -0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 652
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 653
    const/high16 p1, 0x40000000    # 2.0f

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxClickService;->dp(F)I

    move-result p1

    int-to-float p1, p1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 654
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 655
    const v1, -0x19efece8

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 656
    const/high16 v1, 0x41800000    # 16.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxClickService;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 657
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 658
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

    .line 660
    const/4 p1, -0x2

    invoke-direct {p0, p1, p1}, Lcom/termux/app/ux/UxClickService;->baseLp(II)Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    .line 662
    const/16 v1, 0x31

    iput v1, p1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 663
    const/high16 v1, 0x42dc0000    # 110.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxClickService;->dp(F)I

    move-result v1

    iput v1, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 665
    iget v1, p1, Landroid/view/WindowManager$LayoutParams;->flags:I

    or-int/lit8 v1, v1, 0x10

    iput v1, p1, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 666
    invoke-direct {p0, v0, p1}, Lcom/termux/app/ux/UxClickService;->addWindow(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;)V

    .line 667
    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->countdownPill:Landroid/view/View;

    .line 668
    return-void
.end method

.method private startSingle()V
    .locals 6

    .line 457
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    if-nez v0, :cond_0

    .line 458
    invoke-static {p0}, Lcom/termux/app/ux/UxClickStore;->loadSettings(Landroid/content/Context;)Lcom/termux/app/ux/UxClickStore$Settings;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    .line 460
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget v0, v0, Lcom/termux/app/ux/UxClickStore$Settings;->markerX:I

    .line 461
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget v1, v1, Lcom/termux/app/ux/UxClickStore$Settings;->markerY:I

    .line 462
    if-ltz v0, :cond_1

    if-gez v1, :cond_2

    .line 463
    :cond_1
    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    if-eqz v2, :cond_2

    .line 464
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxClickOverlay;->getMarkerX()I

    move-result v0

    .line 465
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-virtual {v1}, Lcom/termux/app/ux/UxClickOverlay;->getMarkerY()I

    move-result v1

    .line 468
    :cond_2
    if-ltz v0, :cond_8

    if-gez v1, :cond_3

    goto :goto_0

    .line 475
    :cond_3
    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget v2, v2, Lcom/termux/app/ux/UxClickStore$Settings;->markerX:I

    if-ne v2, v0, :cond_4

    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget v2, v2, Lcom/termux/app/ux/UxClickStore$Settings;->markerY:I

    if-eq v2, v1, :cond_5

    .line 476
    :cond_4
    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iput v0, v2, Lcom/termux/app/ux/UxClickStore$Settings;->markerX:I

    .line 477
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iput v1, v0, Lcom/termux/app/ux/UxClickStore$Settings;->markerY:I

    .line 478
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    invoke-static {p0, v0}, Lcom/termux/app/ux/UxClickStore;->saveSettings(Landroid/content/Context;Lcom/termux/app/ux/UxClickStore$Settings;)V

    .line 480
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->singleMode:Z

    .line 481
    const/4 v1, 0x0

    iput v1, p0, Lcom/termux/app/ux/UxClickService;->singleRuns:I

    .line 482
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    if-eqz v1, :cond_6

    .line 483
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-virtual {v1, v0}, Lcom/termux/app/ux/UxClickOverlay;->setRunning(Z)V

    .line 485
    :cond_6
    sget-object v1, Lcom/termux/app/ux/UxClickService;->ui:Lcom/termux/app/ux/UxClickService$Ui;

    .line 486
    if-eqz v1, :cond_7

    .line 487
    invoke-interface {v1, v0}, Lcom/termux/app/ux/UxClickService$Ui;->onPlayStateChanged(Z)V

    .line 489
    :cond_7
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->singleStep:Ljava/lang/Runnable;

    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget-wide v2, v2, Lcom/termux/app/ux/UxClickStore$Settings;->intervalMs:J

    const-wide/16 v4, 0x32

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 490
    return-void

    .line 469
    :cond_8
    :goto_0
    const-string v0, "\u8fd8\u6ca1\u6709\u8bbe\u7f6e\u70b9\u51fb\u4f4d\u7f6e"

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxClickService;->toast(Ljava/lang/String;)V

    .line 470
    return-void
.end method

.method private swipe(IIIII)Z
    .locals 1

    .line 1256
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    .line 1257
    int-to-float p1, p1

    int-to-float p2, p2

    invoke-virtual {v0, p1, p2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1258
    int-to-float p1, p3

    int-to-float p2, p4

    invoke-virtual {v0, p1, p2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1259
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

    .line 1249
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    .line 1250
    int-to-float v1, p1

    int-to-float v2, p2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1251
    const/16 v1, 0x3c

    invoke-direct {p0, v0, v1, p1, p2}, Lcom/termux/app/ux/UxClickService;->inject(Landroid/graphics/Path;III)Z

    move-result p1

    return p1
.end method

.method private toast(Ljava/lang/String;)V
    .locals 2

    .line 1352
    :try_start_0
    invoke-virtual {p0}, Lcom/termux/app/ux/UxClickService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1354
    goto :goto_0

    .line 1353
    :catchall_0
    move-exception p1

    .line 1355
    :goto_0
    return-void
.end method

.method private togglePause()V
    .locals 4

    .line 832
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->capture:Lcom/termux/app/ux/UxClickService$CaptureView;

    if-nez v0, :cond_0

    .line 833
    return-void

    .line 835
    :cond_0
    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->paused:Z

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    iput-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->paused:Z

    .line 836
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->capture:Lcom/termux/app/ux/UxClickService$CaptureView;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxClickService$CaptureView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager$LayoutParams;

    .line 837
    iget-boolean v2, p0, Lcom/termux/app/ux/UxClickService;->paused:Z

    if-eqz v2, :cond_1

    .line 838
    iget v2, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    or-int/lit8 v2, v2, 0x10

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    goto :goto_0

    .line 840
    :cond_1
    iget v2, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    and-int/lit8 v2, v2, -0x11

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 841
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/termux/app/ux/UxClickService;->lastTapAt:J

    .line 844
    :goto_0
    :try_start_0
    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->wm:Landroid/view/WindowManager;

    iget-object v3, p0, Lcom/termux/app/ux/UxClickService;->capture:Lcom/termux/app/ux/UxClickService$CaptureView;

    invoke-interface {v2, v3, v0}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 846
    goto :goto_1

    .line 845
    :catchall_0
    move-exception v0

    .line 847
    :goto_1
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->recordBar:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->recordBar:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    if-le v0, v1, :cond_3

    .line 848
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

    .line 850
    :cond_3
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->updateBarText()V

    .line 851
    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->paused:Z

    if-eqz v0, :cond_4

    const-string v0, "\u5df2\u6682\u505c\uff0c\u53ef\u81ea\u7531\u5207\u6362\u9875\u9762"

    goto :goto_3

    :cond_4
    const-string v0, "\u7ee7\u7eed\u5f55\u5236"

    :goto_3
    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxClickService;->toast(Ljava/lang/String;)V

    .line 852
    return-void
.end method

.method private toggleRun()V
    .locals 2

    .line 440
    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->playing:Z

    if-nez v0, :cond_5

    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->singleMode:Z

    if-eqz v0, :cond_0

    goto :goto_2

    .line 444
    :cond_0
    invoke-virtual {p0}, Lcom/termux/app/ux/UxClickService;->getMode()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_4

    .line 445
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->activeScript:Lcom/termux/app/ux/UxClickStore$Script;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->activeScript:Lcom/termux/app/ux/UxClickStore$Script;

    iget-object v0, v0, Lcom/termux/app/ux/UxClickStore$Script;->points:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    .line 449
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

    .line 450
    return-void

    .line 446
    :cond_3
    :goto_1
    const-string v0, "\u8bf7\u5148\u9009\u4e00\u4e2a\u914d\u7f6e\uff0c\u6216\u5f55\u5236\u4e00\u4e2a\u65b0\u7684"

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxClickService;->toast(Ljava/lang/String;)V

    .line 447
    return-void

    .line 452
    :cond_4
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->startSingle()V

    .line 453
    return-void

    .line 441
    :cond_5
    :goto_2
    invoke-virtual {p0}, Lcom/termux/app/ux/UxClickService;->stopRun()V

    .line 442
    return-void
.end method

.method private updateBarText()V
    .locals 6

    .line 855
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->recordBar:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    .line 856
    return-void

    .line 858
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->recordBar:Landroid/widget/LinearLayout;

    const-string v1, "uxclick_count"

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 859
    if-eqz v0, :cond_5

    .line 860
    nop

    .line 861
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

    .line 862
    invoke-virtual {v3}, Lcom/termux/app/ux/UxClickStore$Point;->isSwipe()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 863
    add-int/lit8 v2, v2, 0x1

    .line 865
    :cond_1
    goto :goto_0

    .line 866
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

    .line 867
    iget-boolean v2, p0, Lcom/termux/app/ux/UxClickService;->paused:Z

    if-eqz v2, :cond_4

    const-string v3, " \u00b7 \u5df2\u6682\u505c"

    :cond_4
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 868
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 870
    :cond_5
    return-void
.end method


# virtual methods
.method public applyInterval(JZ)V
    .locals 1

    .line 340
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    if-nez v0, :cond_0

    .line 341
    invoke-static {p0}, Lcom/termux/app/ux/UxClickStore;->loadSettings(Landroid/content/Context;)Lcom/termux/app/ux/UxClickStore$Settings;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    .line 343
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iput-wide p1, v0, Lcom/termux/app/ux/UxClickStore$Settings;->intervalMs:J

    .line 344
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iput-boolean p3, p1, Lcom/termux/app/ux/UxClickStore$Settings;->unitIsMs:Z

    .line 345
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    invoke-static {p0, p1}, Lcom/termux/app/ux/UxClickStore;->saveSettings(Landroid/content/Context;Lcom/termux/app/ux/UxClickStore$Settings;)V

    .line 346
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->pushSettingsToOverlay()V

    .line 347
    return-void
.end method

.method public applyLoop(ZI)V
    .locals 1

    .line 351
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    if-nez v0, :cond_0

    .line 352
    invoke-static {p0}, Lcom/termux/app/ux/UxClickStore;->loadSettings(Landroid/content/Context;)Lcom/termux/app/ux/UxClickStore$Settings;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    .line 354
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iput-boolean p1, v0, Lcom/termux/app/ux/UxClickStore$Settings;->loopForever:Z

    .line 355
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iput p2, p1, Lcom/termux/app/ux/UxClickStore$Settings;->loopCount:I

    .line 356
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    invoke-static {p0, p1}, Lcom/termux/app/ux/UxClickStore;->saveSettings(Landroid/content/Context;Lcom/termux/app/ux/UxClickStore$Settings;)V

    .line 357
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->pushSettingsToOverlay()V

    .line 358
    return-void
.end method

.method public applySingleLoop(ZI)V
    .locals 1

    .line 362
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    if-nez v0, :cond_0

    .line 363
    invoke-static {p0}, Lcom/termux/app/ux/UxClickStore;->loadSettings(Landroid/content/Context;)Lcom/termux/app/ux/UxClickStore$Settings;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    .line 365
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iput-boolean p1, v0, Lcom/termux/app/ux/UxClickStore$Settings;->singleLoopForever:Z

    .line 366
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iput p2, p1, Lcom/termux/app/ux/UxClickStore$Settings;->singleLoopCount:I

    .line 367
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    invoke-static {p0, p1}, Lcom/termux/app/ux/UxClickStore;->saveSettings(Landroid/content/Context;Lcom/termux/app/ux/UxClickStore$Settings;)V

    .line 368
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->pushSettingsToOverlay()V

    .line 369
    return-void
.end method

.method public getMode()I
    .locals 1

    .line 427
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    if-nez v0, :cond_0

    .line 428
    invoke-static {p0}, Lcom/termux/app/ux/UxClickStore;->loadSettings(Landroid/content/Context;)Lcom/termux/app/ux/UxClickStore$Settings;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    .line 430
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget v0, v0, Lcom/termux/app/ux/UxClickStore$Settings;->mode:I

    return v0
.end method

.method public getOverlayError()Ljava/lang/String;
    .locals 1

    .line 317
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->lastOverlayError:Ljava/lang/String;

    return-object v0
.end method

.method public hideOverlay()V
    .locals 1

    .line 328
    invoke-virtual {p0}, Lcom/termux/app/ux/UxClickService;->stopRun()V

    .line 329
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    if-eqz v0, :cond_0

    .line 330
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxClickOverlay;->hide()V

    .line 332
    :cond_0
    return-void
.end method

.method public isOverlayVisible()Z
    .locals 1

    .line 335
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

    .line 596
    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->playing:Z

    return v0
.end method

.method public isRecording()Z
    .locals 1

    .line 592
    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->recording:Z

    return v0
.end method

.method public isRunning()Z
    .locals 1

    .line 607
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

    .line 554
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->adSkip:Lcom/termux/app/ux/UxAdSkipEngine;

    if-eqz v0, :cond_0

    .line 555
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->adSkip:Lcom/termux/app/ux/UxAdSkipEngine;

    invoke-virtual {v0, p1}, Lcom/termux/app/ux/UxAdSkipEngine;->onEvent(Landroid/view/accessibility/AccessibilityEvent;)V

    .line 557
    :cond_0
    return-void
.end method

.method public onInterrupt()V
    .locals 1

    .line 568
    invoke-virtual {p0}, Lcom/termux/app/ux/UxClickService;->stopRun()V

    .line 569
    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->recording:Z

    if-eqz v0, :cond_0

    .line 570
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/termux/app/ux/UxClickService;->stopRecording(Z)V

    .line 572
    :cond_0
    return-void
.end method

.method protected onServiceConnected()V
    .locals 2

    .line 166
    invoke-super {p0}, Landroid/accessibilityservice/AccessibilityService;->onServiceConnected()V

    .line 167
    sput-object p0, Lcom/termux/app/ux/UxClickService;->instance:Lcom/termux/app/ux/UxClickService;

    .line 168
    const-string v0, "window"

    invoke-virtual {p0, v0}, Lcom/termux/app/ux/UxClickService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->wm:Landroid/view/WindowManager;

    .line 169
    iput-object p0, p0, Lcom/termux/app/ux/UxClickService;->uiCtx:Landroid/content/Context;

    .line 170
    invoke-static {p0}, Lcom/termux/app/ux/UxClickStore;->loadSettings(Landroid/content/Context;)Lcom/termux/app/ux/UxClickStore$Settings;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    .line 173
    invoke-static {p0}, Lcom/termux/app/ux/UxAdSkipEngine;->applyServiceInfo(Landroid/accessibilityservice/AccessibilityService;)V

    .line 174
    new-instance v0, Lcom/termux/app/ux/UxAdSkipEngine;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/UxAdSkipEngine;-><init>(Landroid/accessibilityservice/AccessibilityService;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->adSkip:Lcom/termux/app/ux/UxAdSkipEngine;

    .line 175
    new-instance v0, Lcom/termux/app/ux/UxClickOverlay;

    new-instance v1, Lcom/termux/app/ux/UxClickService$1;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxClickService$1;-><init>(Lcom/termux/app/ux/UxClickService;)V

    invoke-direct {v0, p0, v1}, Lcom/termux/app/ux/UxClickOverlay;-><init>(Landroid/content/Context;Lcom/termux/app/ux/UxClickOverlay$Host;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    .line 248
    return-void
.end method

.method public onUnbind(Landroid/content/Intent;)Z
    .locals 2

    .line 576
    const/4 v0, 0x0

    sput-object v0, Lcom/termux/app/ux/UxClickService;->instance:Lcom/termux/app/ux/UxClickService;

    .line 577
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->adSkip:Lcom/termux/app/ux/UxAdSkipEngine;

    if-eqz v1, :cond_0

    .line 578
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->adSkip:Lcom/termux/app/ux/UxAdSkipEngine;

    invoke-virtual {v1}, Lcom/termux/app/ux/UxAdSkipEngine;->shutdown()V

    .line 579
    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->adSkip:Lcom/termux/app/ux/UxAdSkipEngine;

    .line 581
    :cond_0
    invoke-virtual {p0}, Lcom/termux/app/ux/UxClickService;->stopRun()V

    .line 582
    invoke-virtual {p0}, Lcom/termux/app/ux/UxClickService;->hideOverlay()V

    .line 583
    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->recording:Z

    if-eqz v0, :cond_1

    .line 584
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/termux/app/ux/UxClickService;->stopRecording(Z)V

    .line 586
    :cond_1
    invoke-super {p0, p1}, Landroid/accessibilityservice/AccessibilityService;->onUnbind(Landroid/content/Intent;)Z

    move-result p1

    return p1
.end method

.method public play(Lcom/termux/app/ux/UxClickStore$Script;I)V
    .locals 3

    .line 1120
    if-eqz p1, :cond_6

    iget-object v0, p1, Lcom/termux/app/ux/UxClickStore$Script;->points:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 1124
    :cond_0
    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->recording:Z

    if-eqz v0, :cond_1

    .line 1125
    const-string p1, "\u8bf7\u5148\u7ed3\u675f\u5f55\u5236"

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxClickService;->toast(Ljava/lang/String;)V

    .line 1126
    return-void

    .line 1130
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxClickOverlay;->isVisible()Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    .line 1136
    :cond_2
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->singleMode:Z

    .line 1137
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->handler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->singleStep:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1138
    invoke-virtual {p0}, Lcom/termux/app/ux/UxClickService;->stopPlay()V

    .line 1139
    invoke-static {p1}, Lcom/termux/app/ux/UxClickStore;->copyOf(Lcom/termux/app/ux/UxClickStore$Script;)Lcom/termux/app/ux/UxClickStore$Script;

    move-result-object p1

    iput-object p1, p0, Lcom/termux/app/ux/UxClickService;->current:Lcom/termux/app/ux/UxClickStore$Script;

    .line 1140
    iput p2, p0, Lcom/termux/app/ux/UxClickService;->loopsLeft:I

    .line 1141
    iput v0, p0, Lcom/termux/app/ux/UxClickService;->loopDone:I

    .line 1142
    iput v0, p0, Lcom/termux/app/ux/UxClickService;->pointIndex:I

    .line 1143
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/termux/app/ux/UxClickService;->playing:Z

    .line 1144
    iget-object p2, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    if-eqz p2, :cond_3

    .line 1147
    iget-object p2, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-virtual {p2, p1}, Lcom/termux/app/ux/UxClickOverlay;->setRunning(Z)V

    .line 1149
    :cond_3
    sget-object p2, Lcom/termux/app/ux/UxClickService;->ui:Lcom/termux/app/ux/UxClickService$Ui;

    .line 1150
    if-eqz p2, :cond_4

    .line 1151
    invoke-interface {p2, p1}, Lcom/termux/app/ux/UxClickService$Ui;->onPlayStateChanged(Z)V

    .line 1153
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

    .line 1154
    return-void

    .line 1131
    :cond_5
    :goto_0
    const-string p1, "\u8bf7\u5148\u542f\u52a8\u60ac\u6d6e\u63a7\u5236\u5668"

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxClickService;->toast(Ljava/lang/String;)V

    .line 1132
    return-void

    .line 1121
    :cond_6
    :goto_1
    const-string p1, "\u811a\u672c\u662f\u7a7a\u7684"

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxClickService;->toast(Ljava/lang/String;)V

    .line 1122
    return-void
.end method

.method public reloadAdSkip()V
    .locals 1

    .line 561
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->adSkip:Lcom/termux/app/ux/UxAdSkipEngine;

    if-eqz v0, :cond_0

    .line 562
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->adSkip:Lcom/termux/app/ux/UxAdSkipEngine;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxAdSkipEngine;->reload()V

    .line 564
    :cond_0
    return-void
.end method

.method public showOverlay()Z
    .locals 4

    .line 255
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 256
    const-string v0, "\u65e0\u969c\u788d\u670d\u52a1\u8fd8\u6ca1\u8fde\u4e0a"

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->lastOverlayError:Ljava/lang/String;

    .line 257
    return v1

    .line 259
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    if-nez v0, :cond_1

    .line 260
    invoke-static {p0}, Lcom/termux/app/ux/UxClickStore;->loadSettings(Landroid/content/Context;)Lcom/termux/app/ux/UxClickStore$Settings;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    .line 262
    :cond_1
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->lastOverlayError:Ljava/lang/String;

    .line 264
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget v2, v2, Lcom/termux/app/ux/UxClickStore$Settings;->markerX:I

    iget-object v3, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget v3, v3, Lcom/termux/app/ux/UxClickStore$Settings;->markerY:I

    invoke-virtual {v0, v2, v3}, Lcom/termux/app/ux/UxClickOverlay;->show(II)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 268
    nop

    .line 269
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxClickOverlay;->isVisible()Z

    move-result v0

    if-nez v0, :cond_3

    .line 270
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxClickOverlay;->getLastError()Ljava/lang/String;

    move-result-object v0

    .line 271
    if-nez v0, :cond_2

    const-string v0, "\u7a97\u53e3\u6ca1\u6709\u771f\u6b63\u6dfb\u52a0\u5230\u5c4f\u5e55\u4e0a"

    :cond_2
    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->lastOverlayError:Ljava/lang/String;

    .line 272
    return v1

    .line 274
    :cond_3
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->pushSettingsToOverlay()V

    .line 275
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget v2, v2, Lcom/termux/app/ux/UxClickStore$Settings;->mode:I

    invoke-virtual {v0, v2}, Lcom/termux/app/ux/UxClickOverlay;->setMode(I)V

    .line 276
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {p0}, Lcom/termux/app/ux/UxClickStore;->load(Landroid/content/Context;)Ljava/util/List;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/termux/app/ux/UxClickOverlay;->setScripts(Ljava/util/List;)V

    .line 277
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxClickOverlay;->setRunning(Z)V

    .line 278
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget-wide v0, v0, Lcom/termux/app/ux/UxClickStore$Settings;->selectedConfigId:J

    invoke-static {p0, v0, v1}, Lcom/termux/app/ux/UxClickStore;->find(Landroid/content/Context;J)Lcom/termux/app/ux/UxClickStore$Script;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService;->activeScript:Lcom/termux/app/ux/UxClickStore$Script;

    .line 279
    const/4 v0, 0x1

    return v0

    .line 265
    :catchall_0
    move-exception v0

    .line 266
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

    .line 267
    return v1
.end method

.method public startMultiMode()Z
    .locals 4

    .line 300
    nop

    .line 301
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxClickOverlay;->isVisible()Z

    move-result v0

    if-nez v0, :cond_1

    .line 302
    :cond_0
    invoke-virtual {p0}, Lcom/termux/app/ux/UxClickService;->showOverlay()Z

    move-result v0

    if-nez v0, :cond_1

    .line 303
    return v1

    .line 306
    :cond_1
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/termux/app/ux/UxClickService;->switchMode(I)V

    .line 307
    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->activeScript:Lcom/termux/app/ux/UxClickStore$Script;

    if-eqz v2, :cond_4

    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->activeScript:Lcom/termux/app/ux/UxClickStore$Script;

    iget-object v2, v2, Lcom/termux/app/ux/UxClickStore$Script;->points:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_1

    .line 311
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

    .line 312
    return v0

    .line 308
    :cond_4
    :goto_1
    const-string v0, "\u8bf7\u5148\u9009\u4e00\u4e2a\u914d\u7f6e\uff0c\u6216\u5f55\u5236\u4e00\u4e2a\u65b0\u7684"

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxClickService;->toast(Ljava/lang/String;)V

    .line 309
    return v1
.end method

.method public startRecording()V
    .locals 3

    .line 612
    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->recording:Z

    if-nez v0, :cond_3

    invoke-virtual {p0}, Lcom/termux/app/ux/UxClickService;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 616
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->recording:Z

    .line 617
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/termux/app/ux/UxClickService;->paused:Z

    .line 618
    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->recorded:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 621
    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-virtual {v2}, Lcom/termux/app/ux/UxClickOverlay;->isVisible()Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->menuVisibleBeforeRecording:Z

    .line 622
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    if-eqz v0, :cond_2

    .line 623
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxClickOverlay;->hide()V

    .line 625
    :cond_2
    const/4 v0, 0x3

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxClickService;->countdown(I)V

    .line 626
    return-void

    .line 613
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

    .line 614
    return-void
.end method

.method public startSingleMode()Z
    .locals 2

    .line 287
    nop

    .line 288
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxClickOverlay;->isVisible()Z

    move-result v0

    if-nez v0, :cond_1

    .line 289
    :cond_0
    invoke-virtual {p0}, Lcom/termux/app/ux/UxClickService;->showOverlay()Z

    move-result v0

    if-nez v0, :cond_1

    .line 290
    return v1

    .line 293
    :cond_1
    invoke-virtual {p0, v1}, Lcom/termux/app/ux/UxClickService;->switchMode(I)V

    .line 294
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->startSingle()V

    .line 295
    const/4 v0, 0x1

    return v0
.end method

.method public stopPlay()V
    .locals 4

    .line 1305
    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->playing:Z

    .line 1306
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/termux/app/ux/UxClickService;->playing:Z

    .line 1307
    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->handler:Landroid/os/Handler;

    iget-object v3, p0, Lcom/termux/app/ux/UxClickService;->step:Ljava/lang/Runnable;

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1308
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/termux/app/ux/UxClickService;->current:Lcom/termux/app/ux/UxClickStore$Script;

    .line 1309
    iput v1, p0, Lcom/termux/app/ux/UxClickService;->pointIndex:I

    .line 1310
    if-eqz v0, :cond_0

    .line 1311
    sget-object v0, Lcom/termux/app/ux/UxClickService;->ui:Lcom/termux/app/ux/UxClickService$Ui;

    .line 1312
    if-eqz v0, :cond_0

    .line 1313
    invoke-interface {v0, v1}, Lcom/termux/app/ux/UxClickService$Ui;->onPlayStateChanged(Z)V

    .line 1316
    :cond_0
    return-void
.end method

.method public stopRecording(Z)V
    .locals 9

    .line 892
    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->recording:Z

    if-nez v0, :cond_0

    .line 893
    return-void

    .line 895
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->recording:Z

    .line 896
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->removeCountdown()V

    .line 897
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->capture:Lcom/termux/app/ux/UxClickService$CaptureView;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 898
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->capture:Lcom/termux/app/ux/UxClickService$CaptureView;

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxClickService;->removeWindow(Landroid/view/View;)V

    .line 899
    iput-object v2, p0, Lcom/termux/app/ux/UxClickService;->capture:Lcom/termux/app/ux/UxClickService$CaptureView;

    .line 901
    :cond_1
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->recordBar:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_2

    .line 902
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->recordBar:Landroid/widget/LinearLayout;

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxClickService;->removeWindow(Landroid/view/View;)V

    .line 903
    iput-object v2, p0, Lcom/termux/app/ux/UxClickService;->recordBar:Landroid/widget/LinearLayout;

    .line 906
    :cond_2
    iget-boolean v1, p0, Lcom/termux/app/ux/UxClickService;->menuVisibleBeforeRecording:Z

    if-eqz v1, :cond_6

    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    if-eqz v1, :cond_6

    .line 907
    iput-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->menuVisibleBeforeRecording:Z

    .line 908
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    const/4 v3, -0x1

    if-eqz v2, :cond_3

    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget v2, v2, Lcom/termux/app/ux/UxClickStore$Settings;->markerX:I

    goto :goto_0

    :cond_3
    const/4 v2, -0x1

    .line 909
    :goto_0
    iget-object v4, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    if-eqz v4, :cond_4

    iget-object v3, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iget v3, v3, Lcom/termux/app/ux/UxClickStore$Settings;->markerY:I

    .line 908
    :cond_4
    invoke-virtual {v1, v2, v3}, Lcom/termux/app/ux/UxClickOverlay;->show(II)Z

    .line 910
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-virtual {v1}, Lcom/termux/app/ux/UxClickOverlay;->isVisible()Z

    move-result v1

    if-nez v1, :cond_5

    .line 911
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

    .line 914
    :cond_5
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-virtual {v1, v0}, Lcom/termux/app/ux/UxClickOverlay;->setTouchThrough(Z)V

    .line 915
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->pushSettingsToOverlay()V

    .line 916
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {p0}, Lcom/termux/app/ux/UxClickStore;->load(Landroid/content/Context;)Ljava/util/List;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/termux/app/ux/UxClickOverlay;->setScripts(Ljava/util/List;)V

    .line 918
    :cond_6
    iget-object v1, p0, Lcom/termux/app/ux/UxClickService;->recorded:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    .line 919
    if-eqz p1, :cond_8

    if-lez v1, :cond_8

    .line 921
    new-instance p1, Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->recorded:Ljava/util/List;

    invoke-direct {p1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 922
    invoke-static {p0}, Lcom/termux/app/ux/UxClickOverlay;->realScreenSize(Landroid/content/Context;)[I

    move-result-object v2

    .line 923
    aget v3, v2, v0

    .line 924
    const/4 v4, 0x1

    aget v2, v2, v4

    .line 925
    iget-object v5, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    const-string v6, "\u914d\u7f6e "

    if-eqz v5, :cond_7

    .line 926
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

    .line 957
    :cond_7
    new-instance p1, Lcom/termux/app/ux/UxClickStore$Script;

    invoke-direct {p1}, Lcom/termux/app/ux/UxClickStore$Script;-><init>()V

    .line 958
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    iput-wide v7, p1, Lcom/termux/app/ux/UxClickStore$Script;->id:J

    .line 959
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

    .line 960
    iput v3, p1, Lcom/termux/app/ux/UxClickStore$Script;->w:I

    .line 961
    iput v2, p1, Lcom/termux/app/ux/UxClickStore$Script;->h:I

    .line 962
    iget-object v2, p1, Lcom/termux/app/ux/UxClickStore$Script;->points:Ljava/util/List;

    iget-object v3, p0, Lcom/termux/app/ux/UxClickService;->recorded:Ljava/util/List;

    invoke-interface {v2, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 963
    invoke-static {p0, p1}, Lcom/termux/app/ux/UxClickStore;->add(Landroid/content/Context;Lcom/termux/app/ux/UxClickStore$Script;)V

    .line 964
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

    .line 965
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->afterScriptsChanged()V

    goto :goto_1

    .line 967
    :cond_8
    if-eqz p1, :cond_9

    .line 968
    const-string p1, "\u6ca1\u6709\u5f55\u5236\u5230\u70b9\u51fb"

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxClickService;->toast(Ljava/lang/String;)V

    goto :goto_2

    .line 967
    :cond_9
    :goto_1
    nop

    .line 970
    :goto_2
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService;->recorded:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 971
    iput-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->paused:Z

    .line 972
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->afterScriptsChanged()V

    .line 973
    return-void
.end method

.method public stopRun()V
    .locals 4

    .line 534
    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickService;->playing:Z

    const/4 v1, 0x0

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

    .line 535
    :goto_1
    iput-boolean v1, p0, Lcom/termux/app/ux/UxClickService;->singleMode:Z

    .line 536
    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->handler:Landroid/os/Handler;

    iget-object v3, p0, Lcom/termux/app/ux/UxClickService;->singleStep:Ljava/lang/Runnable;

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 537
    invoke-virtual {p0}, Lcom/termux/app/ux/UxClickService;->stopPlay()V

    .line 538
    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    if-eqz v2, :cond_2

    .line 539
    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-virtual {v2, v1}, Lcom/termux/app/ux/UxClickOverlay;->setRunning(Z)V

    .line 542
    iget-object v2, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-virtual {v2, v1}, Lcom/termux/app/ux/UxClickOverlay;->setMenuTouchThrough(Z)V

    .line 544
    :cond_2
    if-eqz v0, :cond_3

    .line 545
    sget-object v0, Lcom/termux/app/ux/UxClickService;->ui:Lcom/termux/app/ux/UxClickService$Ui;

    .line 546
    if-eqz v0, :cond_3

    .line 547
    invoke-interface {v0, v1}, Lcom/termux/app/ux/UxClickService$Ui;->onPlayStateChanged(Z)V

    .line 550
    :cond_3
    return-void
.end method

.method public switchMode(I)V
    .locals 2

    .line 403
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ne p1, v1, :cond_0

    goto :goto_0

    .line 404
    :cond_0
    const/4 v1, 0x0

    .line 405
    :goto_0
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    if-nez p1, :cond_1

    .line 406
    invoke-static {p0}, Lcom/termux/app/ux/UxClickStore;->loadSettings(Landroid/content/Context;)Lcom/termux/app/ux/UxClickStore$Settings;

    move-result-object p1

    iput-object p1, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    .line 408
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

    .line 409
    return-void

    .line 411
    :cond_2
    invoke-virtual {p0}, Lcom/termux/app/ux/UxClickService;->stopRun()V

    .line 412
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    iput v1, p1, Lcom/termux/app/ux/UxClickStore$Settings;->mode:I

    .line 413
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService;->settings:Lcom/termux/app/ux/UxClickStore$Settings;

    invoke-static {p0, p1}, Lcom/termux/app/ux/UxClickStore;->saveSettings(Landroid/content/Context;Lcom/termux/app/ux/UxClickStore$Settings;)V

    .line 414
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    if-eqz p1, :cond_3

    .line 415
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService;->overlay:Lcom/termux/app/ux/UxClickOverlay;

    invoke-virtual {p1, v1}, Lcom/termux/app/ux/UxClickOverlay;->setMode(I)V

    .line 417
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickService;->pushSettingsToOverlay()V

    .line 419
    :cond_3
    sget-object p1, Lcom/termux/app/ux/UxClickService;->ui:Lcom/termux/app/ux/UxClickService$Ui;

    .line 420
    if-eqz p1, :cond_4

    .line 421
    invoke-interface {p1, v0}, Lcom/termux/app/ux/UxClickService$Ui;->onPlayStateChanged(Z)V

    .line 423
    :cond_4
    return-void
.end method

.method public tapAt(II)Z
    .locals 0

    .line 1245
    invoke-direct {p0, p1, p2}, Lcom/termux/app/ux/UxClickService;->tap(II)Z

    move-result p1

    return p1
.end method
