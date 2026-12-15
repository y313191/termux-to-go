.class public Lcom/termux/app/ux/UxClickOverlay;
.super Ljava/lang/Object;
.source "UxClickOverlay.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/termux/app/ux/UxClickOverlay$Host;,
        Lcom/termux/app/ux/UxClickOverlay$MenuRoot;,
        Lcom/termux/app/ux/UxClickOverlay$GridIconView;,
        Lcom/termux/app/ux/UxClickOverlay$CappedScrollView;,
        Lcom/termux/app/ux/UxClickOverlay$NameListener;
    }
.end annotation


# static fields
.field public static final MODE_MULTI:I = 0x1

.field public static final MODE_SINGLE:I


# instance fields
.field private collapsedX:I

.field private collapsedY:I

.field private configRow:Landroid/widget/LinearLayout;

.field private countInput:Landroid/widget/EditText;

.field private final ctx:Landroid/content/Context;

.field private final displayListener:Landroid/hardware/display/DisplayManager$DisplayListener;

.field private displayManager:Landroid/hardware/display/DisplayManager;

.field private editing:Z

.field private focusedField:Landroid/view/View;

.field private final handler:Landroid/os/Handler;

.field private final host:Lcom/termux/app/ux/UxClickOverlay$Host;

.field private intervalInput:Landroid/widget/EditText;

.field private intervalMs:J

.field private lastError:Ljava/lang/String;

.field private loopCount:I

.field private loopForever:Z

.field private loopLabel:Landroid/widget/TextView;

.field private marker:Landroid/view/View;

.field private markerLp:Landroid/view/WindowManager$LayoutParams;

.field private markerShown:Z

.field private markerStateLabel:Landroid/widget/TextView;

.field private markerTouchThrough:Z

.field private markerX:I

.field private markerY:I

.field private menu:Landroid/view/View;

.field private menuExpanded:Z

.field private menuLp:Landroid/view/WindowManager$LayoutParams;

.field private menuPosX:I

.field private menuTopY:I

.field private menuTouchThrough:Z

.field private mode:I

.field private multiBox:Landroid/widget/LinearLayout;

.field private nameInput:Landroid/widget/EditText;

.field private nameWin:Landroid/view/View;

.field private panel:Landroid/widget/LinearLayout;

.field private panelTitle:Landroid/widget/TextView;

.field private runBtn:Landroid/widget/TextView;

.field private running:Z

.field private segMulti:Landroid/widget/TextView;

.field private segSingle:Landroid/widget/TextView;

.field private selectedId:J

.field private singleBox:Landroid/widget/LinearLayout;

.field private statusLine:Landroid/widget/TextView;

.field private swappingFocus:Z

.field private unitIsMs:Z

.field private unitToggle:Landroid/widget/TextView;

.field private final wm:Landroid/view/WindowManager;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/termux/app/ux/UxClickOverlay$Host;)V
    .locals 4

    .line 248
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 105
    const/4 v0, 0x0

    iput v0, p0, Lcom/termux/app/ux/UxClickOverlay;->menuPosX:I

    .line 106
    const/4 v1, -0x1

    iput v1, p0, Lcom/termux/app/ux/UxClickOverlay;->menuTopY:I

    .line 158
    const-wide/16 v2, 0x3e8

    iput-wide v2, p0, Lcom/termux/app/ux/UxClickOverlay;->intervalMs:J

    .line 160
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/termux/app/ux/UxClickOverlay;->loopForever:Z

    .line 161
    const/16 v3, 0xa

    iput v3, p0, Lcom/termux/app/ux/UxClickOverlay;->loopCount:I

    .line 165
    iput v0, p0, Lcom/termux/app/ux/UxClickOverlay;->mode:I

    .line 170
    iput v1, p0, Lcom/termux/app/ux/UxClickOverlay;->markerX:I

    .line 171
    iput v1, p0, Lcom/termux/app/ux/UxClickOverlay;->markerY:I

    .line 174
    iput-boolean v2, p0, Lcom/termux/app/ux/UxClickOverlay;->markerShown:Z

    .line 197
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->handler:Landroid/os/Handler;

    .line 204
    new-instance v0, Lcom/termux/app/ux/UxClickOverlay$1;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/UxClickOverlay$1;-><init>(Lcom/termux/app/ux/UxClickOverlay;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->displayListener:Landroid/hardware/display/DisplayManager$DisplayListener;

    .line 249
    iput-object p1, p0, Lcom/termux/app/ux/UxClickOverlay;->ctx:Landroid/content/Context;

    .line 250
    iput-object p2, p0, Lcom/termux/app/ux/UxClickOverlay;->host:Lcom/termux/app/ux/UxClickOverlay$Host;

    .line 251
    const-string p2, "window"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/WindowManager;

    iput-object p2, p0, Lcom/termux/app/ux/UxClickOverlay;->wm:Landroid/view/WindowManager;

    .line 253
    :try_start_0
    invoke-static {p1}, Lcom/termux/app/ux/UxClickStore;->loadSettings(Landroid/content/Context;)Lcom/termux/app/ux/UxClickStore$Settings;

    move-result-object p1

    .line 254
    iget p2, p1, Lcom/termux/app/ux/UxClickStore$Settings;->menuX:I

    iput p2, p0, Lcom/termux/app/ux/UxClickOverlay;->menuPosX:I

    .line 255
    iget p1, p1, Lcom/termux/app/ux/UxClickStore$Settings;->menuY:I

    iput p1, p0, Lcom/termux/app/ux/UxClickOverlay;->menuTopY:I

    .line 259
    iget p1, p0, Lcom/termux/app/ux/UxClickOverlay;->menuTopY:I

    if-gez p1, :cond_0

    iget p1, p0, Lcom/termux/app/ux/UxClickOverlay;->menuPosX:I

    if-gtz p1, :cond_0

    .line 260
    const/high16 p1, 0x42400000    # 48.0f

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result p1

    iput p1, p0, Lcom/termux/app/ux/UxClickOverlay;->menuPosX:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 264
    :cond_0
    goto :goto_0

    .line 262
    :catchall_0
    move-exception p1

    .line 265
    :goto_0
    return-void
.end method

.method static synthetic access$000(Lcom/termux/app/ux/UxClickOverlay;)V
    .locals 0

    .line 52
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickOverlay;->adaptMarkerToScreen()V

    return-void
.end method

.method static synthetic access$100(Lcom/termux/app/ux/UxClickOverlay;)Landroid/view/WindowManager$LayoutParams;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/termux/app/ux/UxClickOverlay;->markerLp:Landroid/view/WindowManager$LayoutParams;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/termux/app/ux/UxClickOverlay;)I
    .locals 0

    .line 52
    iget p0, p0, Lcom/termux/app/ux/UxClickOverlay;->menuPosX:I

    return p0
.end method

.method static synthetic access$1002(Lcom/termux/app/ux/UxClickOverlay;I)I
    .locals 0

    .line 52
    iput p1, p0, Lcom/termux/app/ux/UxClickOverlay;->menuPosX:I

    return p1
.end method

.method static synthetic access$1100(Lcom/termux/app/ux/UxClickOverlay;)I
    .locals 0

    .line 52
    iget p0, p0, Lcom/termux/app/ux/UxClickOverlay;->menuTopY:I

    return p0
.end method

.method static synthetic access$1102(Lcom/termux/app/ux/UxClickOverlay;I)I
    .locals 0

    .line 52
    iput p1, p0, Lcom/termux/app/ux/UxClickOverlay;->menuTopY:I

    return p1
.end method

.method static synthetic access$1200(Lcom/termux/app/ux/UxClickOverlay;)V
    .locals 0

    .line 52
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickOverlay;->clampMenu()V

    return-void
.end method

.method static synthetic access$1300(Lcom/termux/app/ux/UxClickOverlay;)Landroid/view/View;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/termux/app/ux/UxClickOverlay;->menu:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$1400(Lcom/termux/app/ux/UxClickOverlay;)V
    .locals 0

    .line 52
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickOverlay;->toggleMenu()V

    return-void
.end method

.method static synthetic access$1500(Lcom/termux/app/ux/UxClickOverlay;)V
    .locals 0

    .line 52
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickOverlay;->saveMenuPosition()V

    return-void
.end method

.method static synthetic access$1602(Lcom/termux/app/ux/UxClickOverlay;I)I
    .locals 0

    .line 52
    iput p1, p0, Lcom/termux/app/ux/UxClickOverlay;->collapsedX:I

    return p1
.end method

.method static synthetic access$1702(Lcom/termux/app/ux/UxClickOverlay;I)I
    .locals 0

    .line 52
    iput p1, p0, Lcom/termux/app/ux/UxClickOverlay;->collapsedY:I

    return p1
.end method

.method static synthetic access$1800(Lcom/termux/app/ux/UxClickOverlay;)V
    .locals 0

    .line 52
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickOverlay;->collapseMenu()V

    return-void
.end method

.method static synthetic access$1900(Lcom/termux/app/ux/UxClickOverlay;)I
    .locals 0

    .line 52
    iget p0, p0, Lcom/termux/app/ux/UxClickOverlay;->mode:I

    return p0
.end method

.method static synthetic access$200(Lcom/termux/app/ux/UxClickOverlay;F)I
    .locals 0

    .line 52
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result p0

    return p0
.end method

.method static synthetic access$2000(Lcom/termux/app/ux/UxClickOverlay;)Z
    .locals 0

    .line 52
    iget-boolean p0, p0, Lcom/termux/app/ux/UxClickOverlay;->unitIsMs:Z

    return p0
.end method

.method static synthetic access$2002(Lcom/termux/app/ux/UxClickOverlay;Z)Z
    .locals 0

    .line 52
    iput-boolean p1, p0, Lcom/termux/app/ux/UxClickOverlay;->unitIsMs:Z

    return p1
.end method

.method static synthetic access$2100(Lcom/termux/app/ux/UxClickOverlay;)V
    .locals 0

    .line 52
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickOverlay;->refreshUnitLabel()V

    return-void
.end method

.method static synthetic access$2200(Lcom/termux/app/ux/UxClickOverlay;)Landroid/widget/EditText;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/termux/app/ux/UxClickOverlay;->intervalInput:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$2300(Lcom/termux/app/ux/UxClickOverlay;)Ljava/lang/String;
    .locals 0

    .line 52
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickOverlay;->formatInterval()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2400(Lcom/termux/app/ux/UxClickOverlay;)V
    .locals 0

    .line 52
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickOverlay;->commitInterval()V

    return-void
.end method

.method static synthetic access$2500(Lcom/termux/app/ux/UxClickOverlay;)Z
    .locals 0

    .line 52
    iget-boolean p0, p0, Lcom/termux/app/ux/UxClickOverlay;->swappingFocus:Z

    return p0
.end method

.method static synthetic access$2502(Lcom/termux/app/ux/UxClickOverlay;Z)Z
    .locals 0

    .line 52
    iput-boolean p1, p0, Lcom/termux/app/ux/UxClickOverlay;->swappingFocus:Z

    return p1
.end method

.method static synthetic access$2600(Lcom/termux/app/ux/UxClickOverlay;)Landroid/view/View;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/termux/app/ux/UxClickOverlay;->focusedField:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$2700(Lcom/termux/app/ux/UxClickOverlay;)Landroid/widget/EditText;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/termux/app/ux/UxClickOverlay;->countInput:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$2800(Lcom/termux/app/ux/UxClickOverlay;)V
    .locals 0

    .line 52
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickOverlay;->releaseKeyboard()V

    return-void
.end method

.method static synthetic access$2900(Lcom/termux/app/ux/UxClickOverlay;Landroid/view/View;)V
    .locals 0

    .line 52
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxClickOverlay;->requestKeyboard(Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$300(Lcom/termux/app/ux/UxClickOverlay;)V
    .locals 0

    .line 52
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickOverlay;->clampMarker()V

    return-void
.end method

.method static synthetic access$3000(Lcom/termux/app/ux/UxClickOverlay;)Z
    .locals 0

    .line 52
    iget-boolean p0, p0, Lcom/termux/app/ux/UxClickOverlay;->markerShown:Z

    return p0
.end method

.method static synthetic access$3002(Lcom/termux/app/ux/UxClickOverlay;Z)Z
    .locals 0

    .line 52
    iput-boolean p1, p0, Lcom/termux/app/ux/UxClickOverlay;->markerShown:Z

    return p1
.end method

.method static synthetic access$3100(Lcom/termux/app/ux/UxClickOverlay;Landroid/widget/TextView;)V
    .locals 0

    .line 52
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxClickOverlay;->refreshMarkerToggle(Landroid/widget/TextView;)V

    return-void
.end method

.method static synthetic access$3200(Lcom/termux/app/ux/UxClickOverlay;)V
    .locals 0

    .line 52
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickOverlay;->applyMode()V

    return-void
.end method

.method static synthetic access$3300(Lcom/termux/app/ux/UxClickOverlay;)Z
    .locals 0

    .line 52
    iget-boolean p0, p0, Lcom/termux/app/ux/UxClickOverlay;->loopForever:Z

    return p0
.end method

.method static synthetic access$3302(Lcom/termux/app/ux/UxClickOverlay;Z)Z
    .locals 0

    .line 52
    iput-boolean p1, p0, Lcom/termux/app/ux/UxClickOverlay;->loopForever:Z

    return p1
.end method

.method static synthetic access$3400(Lcom/termux/app/ux/UxClickOverlay;)V
    .locals 0

    .line 52
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickOverlay;->refreshLoopLabel()V

    return-void
.end method

.method static synthetic access$3500(Lcom/termux/app/ux/UxClickOverlay;)I
    .locals 0

    .line 52
    iget p0, p0, Lcom/termux/app/ux/UxClickOverlay;->loopCount:I

    return p0
.end method

.method static synthetic access$3600(Lcom/termux/app/ux/UxClickOverlay;)V
    .locals 0

    .line 52
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickOverlay;->commitCount()V

    return-void
.end method

.method static synthetic access$3702(Lcom/termux/app/ux/UxClickOverlay;J)J
    .locals 0

    .line 52
    iput-wide p1, p0, Lcom/termux/app/ux/UxClickOverlay;->selectedId:J

    return-wide p1
.end method

.method static synthetic access$3800(Lcom/termux/app/ux/UxClickOverlay;)V
    .locals 0

    .line 52
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickOverlay;->closeNamePrompt()V

    return-void
.end method

.method static synthetic access$3900(Lcom/termux/app/ux/UxClickOverlay;)Landroid/widget/EditText;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/termux/app/ux/UxClickOverlay;->nameInput:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$400(Lcom/termux/app/ux/UxClickOverlay;)Landroid/view/View;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/termux/app/ux/UxClickOverlay;->marker:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$4000(Lcom/termux/app/ux/UxClickOverlay;Landroid/view/View;)V
    .locals 0

    .line 52
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxClickOverlay;->raiseKeyboard(Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$4100(Lcom/termux/app/ux/UxClickOverlay;)Landroid/os/Handler;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/termux/app/ux/UxClickOverlay;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$4200(Lcom/termux/app/ux/UxClickOverlay;)V
    .locals 0

    .line 52
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickOverlay;->onMenuWindowFocused()V

    return-void
.end method

.method static synthetic access$500(Lcom/termux/app/ux/UxClickOverlay;Landroid/view/View;Landroid/view/WindowManager$LayoutParams;)V
    .locals 0

    .line 52
    invoke-direct {p0, p1, p2}, Lcom/termux/app/ux/UxClickOverlay;->safeUpdate(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;)V

    return-void
.end method

.method static synthetic access$600(Lcom/termux/app/ux/UxClickOverlay;)I
    .locals 0

    .line 52
    iget p0, p0, Lcom/termux/app/ux/UxClickOverlay;->markerX:I

    return p0
.end method

.method static synthetic access$602(Lcom/termux/app/ux/UxClickOverlay;I)I
    .locals 0

    .line 52
    iput p1, p0, Lcom/termux/app/ux/UxClickOverlay;->markerX:I

    return p1
.end method

.method static synthetic access$700(Lcom/termux/app/ux/UxClickOverlay;)I
    .locals 0

    .line 52
    iget p0, p0, Lcom/termux/app/ux/UxClickOverlay;->markerY:I

    return p0
.end method

.method static synthetic access$702(Lcom/termux/app/ux/UxClickOverlay;I)I
    .locals 0

    .line 52
    iput p1, p0, Lcom/termux/app/ux/UxClickOverlay;->markerY:I

    return p1
.end method

.method static synthetic access$800(Lcom/termux/app/ux/UxClickOverlay;)Lcom/termux/app/ux/UxClickOverlay$Host;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/termux/app/ux/UxClickOverlay;->host:Lcom/termux/app/ux/UxClickOverlay$Host;

    return-object p0
.end method

.method static synthetic access$900(Lcom/termux/app/ux/UxClickOverlay;)Landroid/view/WindowManager$LayoutParams;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/termux/app/ux/UxClickOverlay;->menuLp:Landroid/view/WindowManager$LayoutParams;

    return-object p0
.end method

.method private adaptMarkerToScreen()V
    .locals 4

    .line 367
    iget v0, p0, Lcom/termux/app/ux/UxClickOverlay;->markerX:I

    if-ltz v0, :cond_5

    iget v0, p0, Lcom/termux/app/ux/UxClickOverlay;->markerY:I

    if-gez v0, :cond_0

    goto :goto_1

    .line 370
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->ctx:Landroid/content/Context;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickOverlay;->realScreenSize(Landroid/content/Context;)[I

    move-result-object v0

    .line 371
    const/4 v1, 0x0

    aget v1, v0, v1

    .line 372
    const/4 v2, 0x1

    aget v0, v0, v2

    .line 373
    if-lez v1, :cond_4

    if-gtz v0, :cond_1

    goto :goto_0

    .line 376
    :cond_1
    iget v2, p0, Lcom/termux/app/ux/UxClickOverlay;->markerX:I

    if-gt v2, v1, :cond_2

    iget v2, p0, Lcom/termux/app/ux/UxClickOverlay;->markerY:I

    if-le v2, v0, :cond_3

    .line 378
    :cond_2
    iget v2, p0, Lcom/termux/app/ux/UxClickOverlay;->markerX:I

    int-to-float v2, v2

    int-to-float v1, v1

    mul-float/2addr v2, v1

    int-to-float v0, v0

    div-float/2addr v2, v0

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 379
    iget v3, p0, Lcom/termux/app/ux/UxClickOverlay;->markerY:I

    int-to-float v3, v3

    mul-float/2addr v3, v0

    div-float/2addr v3, v1

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 380
    iput v2, p0, Lcom/termux/app/ux/UxClickOverlay;->markerX:I

    .line 381
    iput v0, p0, Lcom/termux/app/ux/UxClickOverlay;->markerY:I

    .line 382
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickOverlay;->updateMarkerPosition()V

    .line 383
    iget-object v1, p0, Lcom/termux/app/ux/UxClickOverlay;->host:Lcom/termux/app/ux/UxClickOverlay$Host;

    invoke-interface {v1, v2, v0}, Lcom/termux/app/ux/UxClickOverlay$Host;->onMarkerMoved(II)V

    .line 385
    :cond_3
    return-void

    .line 374
    :cond_4
    :goto_0
    return-void

    .line 368
    :cond_5
    :goto_1
    return-void
.end method

.method private addWindow(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;)V
    .locals 1

    .line 1912
    :try_start_0
    invoke-virtual {p1, p2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1913
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->wm:Landroid/view/WindowManager;

    invoke-interface {v0, p1, p2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1916
    goto :goto_0

    .line 1914
    :catchall_0
    move-exception p1

    .line 1917
    :goto_0
    return-void
.end method

.method private addWindowChecked(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;)Z
    .locals 2

    .line 1925
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p1, p2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1926
    iget-object v1, p0, Lcom/termux/app/ux/UxClickOverlay;->wm:Landroid/view/WindowManager;

    invoke-interface {v1, p1, p2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1927
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0

    .line 1928
    :catchall_0
    move-exception p1

    .line 1929
    return v0
.end method

.method private applyMarkerFlags()V
    .locals 2

    .line 597
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->markerLp:Landroid/view/WindowManager$LayoutParams;

    if-nez v0, :cond_0

    .line 598
    return-void

    .line 600
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->markerLp:Landroid/view/WindowManager$LayoutParams;

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 601
    iget-boolean v1, p0, Lcom/termux/app/ux/UxClickOverlay;->markerTouchThrough:Z

    if-eqz v1, :cond_1

    .line 602
    or-int/lit8 v0, v0, 0x10

    goto :goto_0

    .line 604
    :cond_1
    and-int/lit8 v0, v0, -0x11

    .line 606
    :goto_0
    iget-object v1, p0, Lcom/termux/app/ux/UxClickOverlay;->markerLp:Landroid/view/WindowManager$LayoutParams;

    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 607
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->marker:Landroid/view/View;

    iget-object v1, p0, Lcom/termux/app/ux/UxClickOverlay;->markerLp:Landroid/view/WindowManager$LayoutParams;

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxClickOverlay;->safeUpdate(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;)V

    .line 608
    return-void
.end method

.method private applyMenuFlags()V
    .locals 2

    .line 611
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->menuLp:Landroid/view/WindowManager$LayoutParams;

    if-nez v0, :cond_0

    .line 612
    return-void

    .line 614
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->menuLp:Landroid/view/WindowManager$LayoutParams;

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 615
    iget-boolean v1, p0, Lcom/termux/app/ux/UxClickOverlay;->menuTouchThrough:Z

    if-eqz v1, :cond_1

    .line 616
    or-int/lit8 v0, v0, 0x10

    goto :goto_0

    .line 618
    :cond_1
    and-int/lit8 v0, v0, -0x11

    .line 620
    :goto_0
    iget-object v1, p0, Lcom/termux/app/ux/UxClickOverlay;->menuLp:Landroid/view/WindowManager$LayoutParams;

    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 621
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->menu:Landroid/view/View;

    iget-object v1, p0, Lcom/termux/app/ux/UxClickOverlay;->menuLp:Landroid/view/WindowManager$LayoutParams;

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxClickOverlay;->safeUpdate(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;)V

    .line 622
    return-void
.end method

.method private applyMode()V
    .locals 5

    .line 1431
    iget v0, p0, Lcom/termux/app/ux/UxClickOverlay;->mode:I

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v1

    .line 1432
    :goto_0
    iget-object v2, p0, Lcom/termux/app/ux/UxClickOverlay;->singleBox:Landroid/widget/LinearLayout;

    const/16 v3, 0x8

    if-eqz v2, :cond_2

    .line 1433
    iget-object v2, p0, Lcom/termux/app/ux/UxClickOverlay;->singleBox:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_1

    move v4, v1

    goto :goto_1

    :cond_1
    move v4, v3

    :goto_1
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1435
    :cond_2
    iget-object v2, p0, Lcom/termux/app/ux/UxClickOverlay;->multiBox:Landroid/widget/LinearLayout;

    if-eqz v2, :cond_4

    .line 1436
    iget-object v2, p0, Lcom/termux/app/ux/UxClickOverlay;->multiBox:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_3

    goto :goto_2

    :cond_3
    move v3, v1

    :goto_2
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1439
    :cond_4
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickOverlay;->refreshSegments()V

    .line 1440
    iget-object v2, p0, Lcom/termux/app/ux/UxClickOverlay;->markerStateLabel:Landroid/widget/TextView;

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxClickOverlay;->refreshMarkerToggle(Landroid/widget/TextView;)V

    .line 1443
    if-eqz v0, :cond_7

    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickOverlay;->markerShown:Z

    if-nez v0, :cond_5

    goto :goto_3

    .line 1450
    :cond_5
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->marker:Landroid/view/View;

    if-nez v0, :cond_8

    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->menu:Landroid/view/View;

    if-eqz v0, :cond_8

    iget v0, p0, Lcom/termux/app/ux/UxClickOverlay;->markerX:I

    if-gez v0, :cond_6

    iget v0, p0, Lcom/termux/app/ux/UxClickOverlay;->markerY:I

    if-ltz v0, :cond_8

    .line 1451
    :cond_6
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickOverlay;->buildMarker()V

    .line 1452
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickOverlay;->updateMarkerPosition()V

    goto :goto_4

    .line 1444
    :cond_7
    :goto_3
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->marker:Landroid/view/View;

    if-eqz v0, :cond_8

    .line 1445
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->marker:Landroid/view/View;

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxClickOverlay;->removeWindow(Landroid/view/View;)V

    .line 1446
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->marker:Landroid/view/View;

    .line 1447
    iput-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->markerLp:Landroid/view/WindowManager$LayoutParams;

    .line 1448
    iput-boolean v1, p0, Lcom/termux/app/ux/UxClickOverlay;->markerTouchThrough:Z

    .line 1454
    :cond_8
    :goto_4
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickOverlay;->refreshRunLabel()V

    .line 1455
    return-void
.end method

.method private buildMarker()V
    .locals 11

    .line 634
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxClickOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 635
    const-string v1, "\u25ce"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 636
    const/high16 v1, 0x41b00000    # 22.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 637
    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 638
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 639
    const-string v1, "sans-serif-light"

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 640
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 641
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 642
    sget v3, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-virtual {v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 643
    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v3

    const v4, 0x66ffffff

    invoke-virtual {v1, v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 644
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 645
    const-string v1, "\u70b9\u51fb\u4f4d\u7f6e\u6807\u8bb0"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 646
    const/high16 v1, 0x42380000    # 46.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v4

    .line 647
    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v1, v4, v4}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 649
    new-instance v3, Landroid/view/WindowManager$LayoutParams;

    .line 650
    invoke-static {}, Lcom/termux/app/ux/UxClickOverlay;->overlayType()I

    move-result v6

    const/16 v7, 0x308

    const/4 v8, -0x3

    move v5, v4

    invoke-direct/range {v3 .. v8}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    iput-object v3, p0, Lcom/termux/app/ux/UxClickOverlay;->markerLp:Landroid/view/WindowManager$LayoutParams;

    .line 655
    iget-object v1, p0, Lcom/termux/app/ux/UxClickOverlay;->markerLp:Landroid/view/WindowManager$LayoutParams;

    const v3, 0x800033

    iput v3, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 656
    iget-object v1, p0, Lcom/termux/app/ux/UxClickOverlay;->markerLp:Landroid/view/WindowManager$LayoutParams;

    const/high16 v3, 0x41200000    # 10.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v3

    iput v3, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 657
    iget-object v1, p0, Lcom/termux/app/ux/UxClickOverlay;->markerLp:Landroid/view/WindowManager$LayoutParams;

    const/high16 v3, 0x43480000    # 200.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v3

    iput v3, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 659
    new-array v6, v2, [I

    .line 660
    new-array v7, v2, [I

    .line 661
    new-array v8, v2, [F

    .line 662
    new-array v9, v2, [F

    .line 663
    new-array v10, v2, [Z

    .line 664
    new-instance v4, Lcom/termux/app/ux/UxClickOverlay$2;

    move-object v5, p0

    invoke-direct/range {v4 .. v10}, Lcom/termux/app/ux/UxClickOverlay$2;-><init>(Lcom/termux/app/ux/UxClickOverlay;[I[I[F[F[Z)V

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 704
    iput-object v0, v5, Lcom/termux/app/ux/UxClickOverlay;->marker:Landroid/view/View;

    .line 705
    iget-object v1, v5, Lcom/termux/app/ux/UxClickOverlay;->markerLp:Landroid/view/WindowManager$LayoutParams;

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxClickOverlay;->addWindowChecked(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 706
    const/4 v0, 0x0

    iput-object v0, v5, Lcom/termux/app/ux/UxClickOverlay;->marker:Landroid/view/View;

    .line 707
    iput-object v0, v5, Lcom/termux/app/ux/UxClickOverlay;->markerLp:Landroid/view/WindowManager$LayoutParams;

    .line 709
    :cond_0
    return-void
.end method

.method private buildMenu()V
    .locals 12

    .line 751
    new-instance v0, Lcom/termux/app/ux/UxClickOverlay$MenuRoot;

    iget-object v1, p0, Lcom/termux/app/ux/UxClickOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v0, p0, v1}, Lcom/termux/app/ux/UxClickOverlay$MenuRoot;-><init>(Lcom/termux/app/ux/UxClickOverlay;Landroid/content/Context;)V

    .line 752
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxClickOverlay$MenuRoot;->setOrientation(I)V

    .line 754
    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxClickOverlay$MenuRoot;->setGravity(I)V

    .line 755
    const-string v2, "ux_click_menu"

    invoke-virtual {v0, v2}, Lcom/termux/app/ux/UxClickOverlay$MenuRoot;->setTag(Ljava/lang/Object;)V

    .line 758
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickOverlay;->buildPanel()Landroid/widget/LinearLayout;

    move-result-object v2

    .line 759
    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 760
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Lcom/termux/app/ux/UxClickOverlay$MenuRoot;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 765
    new-instance v2, Lcom/termux/app/ux/UxClickOverlay$GridIconView;

    iget-object v3, p0, Lcom/termux/app/ux/UxClickOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v2, p0, v3}, Lcom/termux/app/ux/UxClickOverlay$GridIconView;-><init>(Lcom/termux/app/ux/UxClickOverlay;Landroid/content/Context;)V

    .line 766
    const-string v3, "ux_click_strip"

    invoke-virtual {v2, v3}, Lcom/termux/app/ux/UxClickOverlay$GridIconView;->setTag(Ljava/lang/Object;)V

    .line 767
    const-string v3, "\u6253\u5f00\u70b9\u51fb\u5668\u83dc\u5355"

    invoke-virtual {v2, v3}, Lcom/termux/app/ux/UxClickOverlay$GridIconView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 768
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42400000    # 48.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v5

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v6

    invoke-direct {v3, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 769
    const/16 v5, 0x11

    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 770
    invoke-virtual {v0, v2, v3}, Lcom/termux/app/ux/UxClickOverlay$MenuRoot;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 772
    iget v3, p0, Lcom/termux/app/ux/UxClickOverlay;->menuTopY:I

    if-gez v3, :cond_0

    .line 773
    iget-object v3, p0, Lcom/termux/app/ux/UxClickOverlay;->ctx:Landroid/content/Context;

    invoke-static {v3}, Lcom/termux/app/ux/UxClickOverlay;->realScreenSize(Landroid/content/Context;)[I

    move-result-object v3

    aget v3, v3, v1

    div-int/lit8 v3, v3, 0x2

    iput v3, p0, Lcom/termux/app/ux/UxClickOverlay;->menuTopY:I

    .line 776
    :cond_0
    new-instance v5, Landroid/view/WindowManager$LayoutParams;

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v6

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v7

    .line 777
    invoke-static {}, Lcom/termux/app/ux/UxClickOverlay;->overlayType()I

    move-result v8

    const/16 v9, 0x128

    const/4 v10, -0x3

    invoke-direct/range {v5 .. v10}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    iput-object v5, p0, Lcom/termux/app/ux/UxClickOverlay;->menuLp:Landroid/view/WindowManager$LayoutParams;

    .line 788
    iget-object v3, p0, Lcom/termux/app/ux/UxClickOverlay;->menuLp:Landroid/view/WindowManager$LayoutParams;

    const v4, 0x800035

    iput v4, v3, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 789
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickOverlay;->clampMenu()V

    .line 790
    iget-object v3, p0, Lcom/termux/app/ux/UxClickOverlay;->menuLp:Landroid/view/WindowManager$LayoutParams;

    iget v4, p0, Lcom/termux/app/ux/UxClickOverlay;->menuPosX:I

    iput v4, v3, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 791
    iget-object v3, p0, Lcom/termux/app/ux/UxClickOverlay;->menuLp:Landroid/view/WindowManager$LayoutParams;

    iget v4, p0, Lcom/termux/app/ux/UxClickOverlay;->menuTopY:I

    iput v4, v3, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 793
    iget-object v3, p0, Lcom/termux/app/ux/UxClickOverlay;->menuLp:Landroid/view/WindowManager$LayoutParams;

    const/16 v4, 0x10

    iput v4, v3, Landroid/view/WindowManager$LayoutParams;->softInputMode:I

    .line 796
    new-array v7, v1, [I

    .line 797
    new-array v8, v1, [I

    .line 798
    new-array v9, v1, [F

    .line 799
    new-array v10, v1, [F

    .line 800
    new-array v11, v1, [Z

    .line 801
    new-instance v5, Lcom/termux/app/ux/UxClickOverlay$3;

    move-object v6, p0

    invoke-direct/range {v5 .. v11}, Lcom/termux/app/ux/UxClickOverlay$3;-><init>(Lcom/termux/app/ux/UxClickOverlay;[I[I[F[F[Z)V

    invoke-virtual {v2, v5}, Lcom/termux/app/ux/UxClickOverlay$GridIconView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 840
    invoke-static {v0}, Lcom/termux/app/ux/UxPageAnim;->installClickFeedback(Landroid/view/View;)V

    .line 841
    iput-object v0, v6, Lcom/termux/app/ux/UxClickOverlay;->menu:Landroid/view/View;

    .line 842
    iget-object v1, v6, Lcom/termux/app/ux/UxClickOverlay;->menuLp:Landroid/view/WindowManager$LayoutParams;

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxClickOverlay;->addWindowChecked(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 843
    const/4 v0, 0x0

    iput-object v0, v6, Lcom/termux/app/ux/UxClickOverlay;->menu:Landroid/view/View;

    .line 844
    iput-object v0, v6, Lcom/termux/app/ux/UxClickOverlay;->menuLp:Landroid/view/WindowManager$LayoutParams;

    .line 846
    :cond_1
    return-void
.end method

.method private buildPanel()Landroid/widget/LinearLayout;
    .locals 16

    .line 1066
    move-object/from16 v0, p0

    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, v0, Lcom/termux/app/ux/UxClickOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1067
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1068
    const-string v3, "ux_click_panel"

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 1069
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1072
    sget v4, Lcom/termux/app/ux/UxTokens;->SURFACE:I

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1073
    const/high16 v4, 0x41800000    # 16.0f

    invoke-direct {v0, v4}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1074
    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v0, v4}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v5

    invoke-static {v2, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    sget v6, Lcom/termux/app/ux/UxTokens;->BORDER:I

    invoke-virtual {v3, v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1075
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1076
    const/high16 v3, 0x40c00000    # 6.0f

    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 1079
    const/high16 v5, 0x41400000    # 12.0f

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v6

    const/high16 v7, 0x41000000    # 8.0f

    invoke-direct {v0, v7}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v8

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v9

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v10

    invoke-virtual {v1, v6, v8, v9, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1080
    iput-object v1, v0, Lcom/termux/app/ux/UxClickOverlay;->panel:Landroid/widget/LinearLayout;

    .line 1084
    new-instance v6, Landroid/widget/LinearLayout;

    iget-object v8, v0, Lcom/termux/app/ux/UxClickOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v6, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1085
    const/4 v8, 0x0

    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1086
    const/16 v9, 0x10

    invoke-virtual {v6, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1087
    const/high16 v10, 0x40000000    # 2.0f

    invoke-direct {v0, v10}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v11

    invoke-direct {v0, v10}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v10

    invoke-virtual {v6, v8, v11, v8, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1089
    invoke-direct {v0}, Lcom/termux/app/ux/UxClickOverlay;->menuDragListener()Landroid/view/View$OnTouchListener;

    move-result-object v10

    invoke-virtual {v6, v10}, Landroid/widget/LinearLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 1092
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x42080000    # 34.0f

    invoke-direct {v0, v11}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v12

    const/4 v13, -0x1

    invoke-direct {v10, v13, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v6, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1094
    new-instance v10, Landroid/widget/TextView;

    iget-object v12, v0, Lcom/termux/app/ux/UxClickOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v10, v12}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v10, v0, Lcom/termux/app/ux/UxClickOverlay;->panelTitle:Landroid/widget/TextView;

    .line 1095
    iget-object v10, v0, Lcom/termux/app/ux/UxClickOverlay;->panelTitle:Landroid/widget/TextView;

    const-string v12, "\u70b9\u51fb\u5668"

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1096
    iget-object v10, v0, Lcom/termux/app/ux/UxClickOverlay;->panelTitle:Landroid/widget/TextView;

    const/high16 v12, 0x41580000    # 13.5f

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1097
    iget-object v10, v0, Lcom/termux/app/ux/UxClickOverlay;->panelTitle:Landroid/widget/TextView;

    const-string v14, "sans-serif-medium"

    invoke-static {v14, v8}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v15

    invoke-virtual {v10, v15}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1098
    iget-object v10, v0, Lcom/termux/app/ux/UxClickOverlay;->panelTitle:Landroid/widget/TextView;

    const v15, -0xf5f5f6

    invoke-virtual {v10, v15}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1099
    iget-object v10, v0, Lcom/termux/app/ux/UxClickOverlay;->panelTitle:Landroid/widget/TextView;

    invoke-virtual {v10, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1100
    iget-object v10, v0, Lcom/termux/app/ux/UxClickOverlay;->panelTitle:Landroid/widget/TextView;

    sget-object v12, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1101
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    invoke-direct {v10, v8, v12, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1103
    iput v8, v10, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1104
    iget-object v5, v0, Lcom/termux/app/ux/UxClickOverlay;->panelTitle:Landroid/widget/TextView;

    invoke-virtual {v6, v5, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1106
    new-instance v5, Landroid/widget/TextView;

    iget-object v10, v0, Lcom/termux/app/ux/UxClickOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v5, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Lcom/termux/app/ux/UxClickOverlay;->statusLine:Landroid/widget/TextView;

    .line 1108
    iget-object v5, v0, Lcom/termux/app/ux/UxClickOverlay;->statusLine:Landroid/widget/TextView;

    const-string v10, ""

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1109
    iget-object v5, v0, Lcom/termux/app/ux/UxClickOverlay;->statusLine:Landroid/widget/TextView;

    const/high16 v10, 0x41280000    # 10.5f

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1110
    iget-object v5, v0, Lcom/termux/app/ux/UxClickOverlay;->statusLine:Landroid/widget/TextView;

    const v10, -0x94cb

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1111
    iget-object v5, v0, Lcom/termux/app/ux/UxClickOverlay;->statusLine:Landroid/widget/TextView;

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1112
    iget-object v5, v0, Lcom/termux/app/ux/UxClickOverlay;->statusLine:Landroid/widget/TextView;

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 1113
    iget-object v5, v0, Lcom/termux/app/ux/UxClickOverlay;->statusLine:Landroid/widget/TextView;

    sget-object v10, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1114
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v12, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1115
    invoke-direct {v0, v7}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v10

    iput v10, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1116
    invoke-direct {v0, v7}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v10

    iput v10, v5, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1117
    iget-object v10, v0, Lcom/termux/app/ux/UxClickOverlay;->statusLine:Landroid/widget/TextView;

    invoke-virtual {v6, v10, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1119
    new-instance v5, Landroid/widget/TextView;

    iget-object v10, v0, Lcom/termux/app/ux/UxClickOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v5, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1120
    const-string v10, "\u2039"

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1121
    const/high16 v10, 0x41700000    # 15.0f

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1122
    const v10, -0x19000001

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1123
    const/16 v10, 0x11

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setGravity(I)V

    .line 1124
    const/16 v12, 0xd

    const v7, -0x111112

    invoke-direct {v0, v7, v12, v8}, Lcom/termux/app/ux/UxClickOverlay;->round(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v12

    invoke-virtual {v5, v12}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1125
    const-string v12, "\u6536\u8d77\u83dc\u5355"

    invoke-virtual {v5, v12}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 1126
    new-instance v12, Lcom/termux/app/ux/UxClickOverlay$5;

    invoke-direct {v12, v0}, Lcom/termux/app/ux/UxClickOverlay$5;-><init>(Lcom/termux/app/ux/UxClickOverlay;)V

    invoke-virtual {v5, v12}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1132
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x41d00000    # 26.0f

    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v10

    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v3

    invoke-direct {v12, v10, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v5, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1137
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v5, v0, Lcom/termux/app/ux/UxClickOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v3, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1138
    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1139
    const v5, 0x14ffffff

    const/16 v6, 0xa

    invoke-direct {v0, v5, v6, v8}, Lcom/termux/app/ux/UxClickOverlay;->round(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1140
    const/high16 v5, 0x40400000    # 3.0f

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v10

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v12

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v11

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v6

    invoke-virtual {v3, v10, v12, v11, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1141
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x42000000    # 32.0f

    invoke-direct {v0, v10}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v10

    invoke-direct {v6, v13, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1142
    const/high16 v10, 0x41200000    # 10.0f

    invoke-direct {v0, v10}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v11

    iput v11, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1143
    invoke-virtual {v1, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1145
    const-string v6, "\u5355\u70b9"

    invoke-direct {v0, v6}, Lcom/termux/app/ux/UxClickOverlay;->segment(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v6

    iput-object v6, v0, Lcom/termux/app/ux/UxClickOverlay;->segSingle:Landroid/widget/TextView;

    .line 1146
    const-string v6, "\u591a\u70b9"

    invoke-direct {v0, v6}, Lcom/termux/app/ux/UxClickOverlay;->segment(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v6

    iput-object v6, v0, Lcom/termux/app/ux/UxClickOverlay;->segMulti:Landroid/widget/TextView;

    .line 1147
    iget-object v6, v0, Lcom/termux/app/ux/UxClickOverlay;->segSingle:Landroid/widget/TextView;

    new-instance v11, Lcom/termux/app/ux/UxClickOverlay$6;

    invoke-direct {v11, v0}, Lcom/termux/app/ux/UxClickOverlay$6;-><init>(Lcom/termux/app/ux/UxClickOverlay;)V

    invoke-virtual {v6, v11}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1155
    iget-object v6, v0, Lcom/termux/app/ux/UxClickOverlay;->segMulti:Landroid/widget/TextView;

    new-instance v11, Lcom/termux/app/ux/UxClickOverlay$7;

    invoke-direct {v11, v0}, Lcom/termux/app/ux/UxClickOverlay$7;-><init>(Lcom/termux/app/ux/UxClickOverlay;)V

    invoke-virtual {v6, v11}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1163
    iget-object v6, v0, Lcom/termux/app/ux/UxClickOverlay;->segSingle:Landroid/widget/TextView;

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v8, v13, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v6, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1164
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v8, v13, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1165
    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v5

    iput v5, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1166
    iget-object v5, v0, Lcom/termux/app/ux/UxClickOverlay;->segMulti:Landroid/widget/TextView;

    invoke-virtual {v3, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1169
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v5, v0, Lcom/termux/app/ux/UxClickOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v3, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lcom/termux/app/ux/UxClickOverlay;->singleBox:Landroid/widget/LinearLayout;

    .line 1170
    iget-object v3, v0, Lcom/termux/app/ux/UxClickOverlay;->singleBox:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1171
    iget-object v3, v0, Lcom/termux/app/ux/UxClickOverlay;->singleBox:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1173
    iget-object v3, v0, Lcom/termux/app/ux/UxClickOverlay;->singleBox:Landroid/widget/LinearLayout;

    const-string v5, "\u95f4\u9694"

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxClickOverlay;->section(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1174
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v5, v0, Lcom/termux/app/ux/UxClickOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v3, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1175
    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1176
    iget-object v5, v0, Lcom/termux/app/ux/UxClickOverlay;->singleBox:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1178
    new-instance v5, Landroid/widget/EditText;

    iget-object v6, v0, Lcom/termux/app/ux/UxClickOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v5, v6}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Lcom/termux/app/ux/UxClickOverlay;->intervalInput:Landroid/widget/EditText;

    .line 1180
    iget-object v5, v0, Lcom/termux/app/ux/UxClickOverlay;->intervalInput:Landroid/widget/EditText;

    const/16 v6, 0x2002

    invoke-virtual {v5, v6}, Landroid/widget/EditText;->setInputType(I)V

    .line 1181
    iget-object v5, v0, Lcom/termux/app/ux/UxClickOverlay;->intervalInput:Landroid/widget/EditText;

    const/4 v6, 0x6

    invoke-virtual {v5, v6}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 1182
    iget-object v5, v0, Lcom/termux/app/ux/UxClickOverlay;->intervalInput:Landroid/widget/EditText;

    const/high16 v6, 0x41600000    # 14.0f

    invoke-virtual {v5, v6}, Landroid/widget/EditText;->setTextSize(F)V

    .line 1183
    iget-object v5, v0, Lcom/termux/app/ux/UxClickOverlay;->intervalInput:Landroid/widget/EditText;

    invoke-virtual {v5, v15}, Landroid/widget/EditText;->setTextColor(I)V

    .line 1184
    iget-object v5, v0, Lcom/termux/app/ux/UxClickOverlay;->intervalInput:Landroid/widget/EditText;

    const v6, 0x66ffffff

    invoke-virtual {v5, v6}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 1185
    iget-object v5, v0, Lcom/termux/app/ux/UxClickOverlay;->intervalInput:Landroid/widget/EditText;

    invoke-virtual {v5, v2}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 1186
    iget-object v5, v0, Lcom/termux/app/ux/UxClickOverlay;->intervalInput:Landroid/widget/EditText;

    invoke-virtual {v5, v9}, Landroid/widget/EditText;->setGravity(I)V

    .line 1187
    iget-object v5, v0, Lcom/termux/app/ux/UxClickOverlay;->intervalInput:Landroid/widget/EditText;

    const/16 v6, 0xa

    invoke-direct {v0, v7, v6, v8}, Lcom/termux/app/ux/UxClickOverlay;->round(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v11

    invoke-virtual {v5, v11}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1188
    iget-object v5, v0, Lcom/termux/app/ux/UxClickOverlay;->intervalInput:Landroid/widget/EditText;

    invoke-direct {v0, v10}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v6

    invoke-direct {v0, v10}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v10

    invoke-virtual {v5, v6, v8, v10, v8}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 1189
    iget-object v5, v0, Lcom/termux/app/ux/UxClickOverlay;->intervalInput:Landroid/widget/EditText;

    invoke-direct {v0}, Lcom/termux/app/ux/UxClickOverlay;->formatInterval()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1190
    iget-object v5, v0, Lcom/termux/app/ux/UxClickOverlay;->intervalInput:Landroid/widget/EditText;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x42080000    # 34.0f

    invoke-direct {v0, v10}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v11

    invoke-direct {v6, v8, v11, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1192
    new-instance v5, Landroid/widget/TextView;

    iget-object v6, v0, Lcom/termux/app/ux/UxClickOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v5, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Lcom/termux/app/ux/UxClickOverlay;->unitToggle:Landroid/widget/TextView;

    .line 1193
    iget-object v5, v0, Lcom/termux/app/ux/UxClickOverlay;->unitToggle:Landroid/widget/TextView;

    const/high16 v6, 0x41480000    # 12.5f

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1194
    iget-object v5, v0, Lcom/termux/app/ux/UxClickOverlay;->unitToggle:Landroid/widget/TextView;

    const v10, -0x757576

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1195
    iget-object v5, v0, Lcom/termux/app/ux/UxClickOverlay;->unitToggle:Landroid/widget/TextView;

    const/16 v11, 0x11

    invoke-virtual {v5, v11}, Landroid/widget/TextView;->setGravity(I)V

    .line 1196
    iget-object v5, v0, Lcom/termux/app/ux/UxClickOverlay;->unitToggle:Landroid/widget/TextView;

    const/16 v11, 0xa

    invoke-direct {v0, v7, v11, v8}, Lcom/termux/app/ux/UxClickOverlay;->round(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v12

    invoke-virtual {v5, v12}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1197
    iget-object v5, v0, Lcom/termux/app/ux/UxClickOverlay;->unitToggle:Landroid/widget/TextView;

    new-instance v11, Lcom/termux/app/ux/UxClickOverlay$8;

    invoke-direct {v11, v0}, Lcom/termux/app/ux/UxClickOverlay$8;-><init>(Lcom/termux/app/ux/UxClickOverlay;)V

    invoke-virtual {v5, v11}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1211
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x42380000    # 46.0f

    invoke-direct {v0, v11}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v11

    const/high16 v12, 0x42080000    # 34.0f

    invoke-direct {v0, v12}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v15

    invoke-direct {v5, v11, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1212
    const/high16 v11, 0x40c00000    # 6.0f

    invoke-direct {v0, v11}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v12

    iput v12, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1213
    iget-object v11, v0, Lcom/termux/app/ux/UxClickOverlay;->unitToggle:Landroid/widget/TextView;

    invoke-virtual {v3, v11, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1215
    iget-object v3, v0, Lcom/termux/app/ux/UxClickOverlay;->intervalInput:Landroid/widget/EditText;

    new-instance v5, Lcom/termux/app/ux/UxClickOverlay$9;

    invoke-direct {v5, v0}, Lcom/termux/app/ux/UxClickOverlay$9;-><init>(Lcom/termux/app/ux/UxClickOverlay;)V

    invoke-virtual {v3, v5}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 1232
    iget-object v3, v0, Lcom/termux/app/ux/UxClickOverlay;->intervalInput:Landroid/widget/EditText;

    new-instance v5, Lcom/termux/app/ux/UxClickOverlay$10;

    invoke-direct {v5, v0}, Lcom/termux/app/ux/UxClickOverlay$10;-><init>(Lcom/termux/app/ux/UxClickOverlay;)V

    invoke-virtual {v3, v5}, Landroid/widget/EditText;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1241
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v5, v0, Lcom/termux/app/ux/UxClickOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v3, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1242
    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1243
    invoke-virtual {v3, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1244
    const/16 v11, 0xa

    invoke-direct {v0, v7, v11, v8}, Lcom/termux/app/ux/UxClickOverlay;->round(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1245
    const/high16 v5, 0x41000000    # 8.0f

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v11

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v12

    invoke-virtual {v3, v11, v8, v12, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1246
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x42080000    # 34.0f

    invoke-direct {v0, v12}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v11

    invoke-direct {v5, v13, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1247
    const/high16 v11, 0x41400000    # 12.0f

    invoke-direct {v0, v11}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v12

    iput v12, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1248
    iget-object v11, v0, Lcom/termux/app/ux/UxClickOverlay;->singleBox:Landroid/widget/LinearLayout;

    invoke-virtual {v11, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1250
    new-instance v5, Landroid/widget/TextView;

    iget-object v11, v0, Lcom/termux/app/ux/UxClickOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v5, v11}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1251
    const-string v11, "\u70b9\u51fb\u6807\u8bb0"

    invoke-virtual {v5, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1252
    const/high16 v11, 0x41400000    # 12.0f

    invoke-virtual {v5, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1253
    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1255
    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1256
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    invoke-direct {v11, v8, v12, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v5, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1258
    new-instance v5, Landroid/widget/TextView;

    iget-object v11, v0, Lcom/termux/app/ux/UxClickOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v5, v11}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1261
    iput-object v5, v0, Lcom/termux/app/ux/UxClickOverlay;->markerStateLabel:Landroid/widget/TextView;

    .line 1262
    const/high16 v11, 0x41380000    # 11.5f

    invoke-virtual {v5, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1263
    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1264
    const v11, 0x800015

    invoke-virtual {v5, v11}, Landroid/widget/TextView;->setGravity(I)V

    .line 1265
    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxClickOverlay;->refreshMarkerToggle(Landroid/widget/TextView;)V

    .line 1266
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    invoke-direct {v11, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1268
    const/high16 v12, 0x40c00000    # 6.0f

    invoke-direct {v0, v12}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v15

    iput v15, v11, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1269
    invoke-virtual {v3, v5, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1271
    new-instance v11, Lcom/termux/app/ux/UxClickOverlay$11;

    invoke-direct {v11, v0, v5}, Lcom/termux/app/ux/UxClickOverlay$11;-><init>(Lcom/termux/app/ux/UxClickOverlay;Landroid/widget/TextView;)V

    invoke-virtual {v3, v11}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1282
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v5, v0, Lcom/termux/app/ux/UxClickOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v3, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lcom/termux/app/ux/UxClickOverlay;->multiBox:Landroid/widget/LinearLayout;

    .line 1283
    iget-object v3, v0, Lcom/termux/app/ux/UxClickOverlay;->multiBox:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1284
    iget-object v3, v0, Lcom/termux/app/ux/UxClickOverlay;->multiBox:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1286
    iget-object v3, v0, Lcom/termux/app/ux/UxClickOverlay;->multiBox:Landroid/widget/LinearLayout;

    const-string v5, "\u5f55\u5236"

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxClickOverlay;->section(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1287
    new-instance v3, Landroid/widget/TextView;

    iget-object v5, v0, Lcom/termux/app/ux/UxClickOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v3, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1288
    const-string v5, "\u25cf  \u5f55\u5236\u65b0\u914d\u7f6e"

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1289
    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1290
    invoke-virtual {v3, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1291
    const/16 v11, 0x11

    invoke-virtual {v3, v11}, Landroid/widget/TextView;->setGravity(I)V

    .line 1292
    const/16 v11, 0xa

    invoke-direct {v0, v7, v11, v8}, Lcom/termux/app/ux/UxClickOverlay;->round(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1293
    new-instance v5, Lcom/termux/app/ux/UxClickOverlay$12;

    invoke-direct {v5, v0}, Lcom/termux/app/ux/UxClickOverlay$12;-><init>(Lcom/termux/app/ux/UxClickOverlay;)V

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1299
    iget-object v5, v0, Lcom/termux/app/ux/UxClickOverlay;->multiBox:Landroid/widget/LinearLayout;

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x42100000    # 36.0f

    invoke-direct {v0, v12}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v12

    invoke-direct {v11, v13, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v3, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1301
    iget-object v3, v0, Lcom/termux/app/ux/UxClickOverlay;->multiBox:Landroid/widget/LinearLayout;

    const-string v5, "\u914d\u7f6e"

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxClickOverlay;->section(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1304
    new-instance v3, Lcom/termux/app/ux/UxClickOverlay$CappedScrollView;

    iget-object v5, v0, Lcom/termux/app/ux/UxClickOverlay;->ctx:Landroid/content/Context;

    const/high16 v11, 0x42a80000    # 84.0f

    invoke-direct {v0, v11}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v11

    invoke-direct {v3, v0, v5, v11}, Lcom/termux/app/ux/UxClickOverlay$CappedScrollView;-><init>(Lcom/termux/app/ux/UxClickOverlay;Landroid/content/Context;I)V

    .line 1305
    invoke-virtual {v3, v8}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 1306
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v11, v0, Lcom/termux/app/ux/UxClickOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v5, v11}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Lcom/termux/app/ux/UxClickOverlay;->configRow:Landroid/widget/LinearLayout;

    .line 1307
    iget-object v5, v0, Lcom/termux/app/ux/UxClickOverlay;->configRow:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1308
    iget-object v5, v0, Lcom/termux/app/ux/UxClickOverlay;->configRow:Landroid/widget/LinearLayout;

    const-string v11, "ux_click_configs"

    invoke-virtual {v5, v11}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 1309
    iget-object v5, v0, Lcom/termux/app/ux/UxClickOverlay;->configRow:Landroid/widget/LinearLayout;

    new-instance v11, Landroid/view/ViewGroup$LayoutParams;

    const/4 v12, -0x2

    invoke-direct {v11, v13, v12}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v5, v11}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1310
    iget-object v5, v0, Lcom/termux/app/ux/UxClickOverlay;->multiBox:Landroid/widget/LinearLayout;

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v13, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v3, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1313
    invoke-direct {v0}, Lcom/termux/app/ux/UxClickOverlay;->divider()Landroid/view/View;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1314
    const-string v3, "\u5faa\u73af"

    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxClickOverlay;->section(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1315
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v5, v0, Lcom/termux/app/ux/UxClickOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v3, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1316
    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1317
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1319
    new-instance v5, Landroid/widget/TextView;

    iget-object v11, v0, Lcom/termux/app/ux/UxClickOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v5, v11}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Lcom/termux/app/ux/UxClickOverlay;->loopLabel:Landroid/widget/TextView;

    .line 1320
    iget-object v5, v0, Lcom/termux/app/ux/UxClickOverlay;->loopLabel:Landroid/widget/TextView;

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1321
    iget-object v5, v0, Lcom/termux/app/ux/UxClickOverlay;->loopLabel:Landroid/widget/TextView;

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1322
    iget-object v5, v0, Lcom/termux/app/ux/UxClickOverlay;->loopLabel:Landroid/widget/TextView;

    const/16 v11, 0x11

    invoke-virtual {v5, v11}, Landroid/widget/TextView;->setGravity(I)V

    .line 1323
    iget-object v5, v0, Lcom/termux/app/ux/UxClickOverlay;->loopLabel:Landroid/widget/TextView;

    const/16 v11, 0xa

    invoke-direct {v0, v7, v11, v8}, Lcom/termux/app/ux/UxClickOverlay;->round(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1324
    iget-object v5, v0, Lcom/termux/app/ux/UxClickOverlay;->loopLabel:Landroid/widget/TextView;

    new-instance v6, Lcom/termux/app/ux/UxClickOverlay$13;

    invoke-direct {v6, v0}, Lcom/termux/app/ux/UxClickOverlay$13;-><init>(Lcom/termux/app/ux/UxClickOverlay;)V

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1332
    iget-object v5, v0, Lcom/termux/app/ux/UxClickOverlay;->loopLabel:Landroid/widget/TextView;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x42080000    # 34.0f

    invoke-direct {v0, v12}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v10

    invoke-direct {v6, v8, v10, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1334
    new-instance v4, Landroid/widget/EditText;

    iget-object v5, v0, Lcom/termux/app/ux/UxClickOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v4, v0, Lcom/termux/app/ux/UxClickOverlay;->countInput:Landroid/widget/EditText;

    .line 1335
    iget-object v4, v0, Lcom/termux/app/ux/UxClickOverlay;->countInput:Landroid/widget/EditText;

    const/4 v5, 0x2

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setInputType(I)V

    .line 1336
    iget-object v4, v0, Lcom/termux/app/ux/UxClickOverlay;->countInput:Landroid/widget/EditText;

    const/4 v5, 0x6

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 1337
    iget-object v4, v0, Lcom/termux/app/ux/UxClickOverlay;->countInput:Landroid/widget/EditText;

    const/high16 v5, 0x41500000    # 13.0f

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setTextSize(F)V

    .line 1338
    iget-object v4, v0, Lcom/termux/app/ux/UxClickOverlay;->countInput:Landroid/widget/EditText;

    const v5, -0xf5f5f6

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setTextColor(I)V

    .line 1339
    iget-object v4, v0, Lcom/termux/app/ux/UxClickOverlay;->countInput:Landroid/widget/EditText;

    invoke-virtual {v4, v2}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 1340
    iget-object v2, v0, Lcom/termux/app/ux/UxClickOverlay;->countInput:Landroid/widget/EditText;

    invoke-virtual {v2, v9}, Landroid/widget/EditText;->setGravity(I)V

    .line 1341
    iget-object v2, v0, Lcom/termux/app/ux/UxClickOverlay;->countInput:Landroid/widget/EditText;

    const/16 v11, 0xa

    invoke-direct {v0, v7, v11, v8}, Lcom/termux/app/ux/UxClickOverlay;->round(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1342
    iget-object v2, v0, Lcom/termux/app/ux/UxClickOverlay;->countInput:Landroid/widget/EditText;

    const/high16 v5, 0x41000000    # 8.0f

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v4

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v5

    invoke-virtual {v2, v4, v8, v5, v8}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 1343
    iget-object v2, v0, Lcom/termux/app/ux/UxClickOverlay;->countInput:Landroid/widget/EditText;

    iget v4, v0, Lcom/termux/app/ux/UxClickOverlay;->loopCount:I

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1344
    iget-object v2, v0, Lcom/termux/app/ux/UxClickOverlay;->countInput:Landroid/widget/EditText;

    new-instance v4, Lcom/termux/app/ux/UxClickOverlay$14;

    invoke-direct {v4, v0}, Lcom/termux/app/ux/UxClickOverlay$14;-><init>(Lcom/termux/app/ux/UxClickOverlay;)V

    invoke-virtual {v2, v4}, Landroid/widget/EditText;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1350
    iget-object v2, v0, Lcom/termux/app/ux/UxClickOverlay;->countInput:Landroid/widget/EditText;

    new-instance v4, Lcom/termux/app/ux/UxClickOverlay$15;

    invoke-direct {v4, v0}, Lcom/termux/app/ux/UxClickOverlay$15;-><init>(Lcom/termux/app/ux/UxClickOverlay;)V

    invoke-virtual {v2, v4}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 1361
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42500000    # 52.0f

    invoke-direct {v0, v4}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v4

    const/high16 v12, 0x42080000    # 34.0f

    invoke-direct {v0, v12}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v5

    invoke-direct {v2, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1362
    const/high16 v11, 0x40c00000    # 6.0f

    invoke-direct {v0, v11}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v4

    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1363
    iget-object v4, v0, Lcom/termux/app/ux/UxClickOverlay;->countInput:Landroid/widget/EditText;

    invoke-virtual {v3, v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1366
    invoke-direct {v0}, Lcom/termux/app/ux/UxClickOverlay;->divider()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1367
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, v0, Lcom/termux/app/ux/UxClickOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/termux/app/ux/UxClickOverlay;->runBtn:Landroid/widget/TextView;

    .line 1368
    iget-object v2, v0, Lcom/termux/app/ux/UxClickOverlay;->runBtn:Landroid/widget/TextView;

    const-string v3, "\u25b6  \u5f00\u59cb"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1369
    iget-object v2, v0, Lcom/termux/app/ux/UxClickOverlay;->runBtn:Landroid/widget/TextView;

    const/high16 v3, 0x41580000    # 13.5f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1370
    iget-object v2, v0, Lcom/termux/app/ux/UxClickOverlay;->runBtn:Landroid/widget/TextView;

    invoke-static {v14, v8}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1371
    iget-object v2, v0, Lcom/termux/app/ux/UxClickOverlay;->runBtn:Landroid/widget/TextView;

    invoke-virtual {v2, v13}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1372
    iget-object v2, v0, Lcom/termux/app/ux/UxClickOverlay;->runBtn:Landroid/widget/TextView;

    const/16 v11, 0x11

    invoke-virtual {v2, v11}, Landroid/widget/TextView;->setGravity(I)V

    .line 1373
    iget-object v2, v0, Lcom/termux/app/ux/UxClickOverlay;->runBtn:Landroid/widget/TextView;

    sget v3, Lcom/termux/app/ux/UxTokens;->INK:I

    const/16 v11, 0xa

    invoke-direct {v0, v3, v11, v8}, Lcom/termux/app/ux/UxClickOverlay;->round(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1374
    iget-object v2, v0, Lcom/termux/app/ux/UxClickOverlay;->runBtn:Landroid/widget/TextView;

    new-instance v3, Lcom/termux/app/ux/UxClickOverlay$16;

    invoke-direct {v3, v0}, Lcom/termux/app/ux/UxClickOverlay$16;-><init>(Lcom/termux/app/ux/UxClickOverlay;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1382
    iget-object v2, v0, Lcom/termux/app/ux/UxClickOverlay;->runBtn:Landroid/widget/TextView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42200000    # 40.0f

    invoke-direct {v0, v4}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v4

    invoke-direct {v3, v13, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1384
    invoke-direct {v0}, Lcom/termux/app/ux/UxClickOverlay;->refreshUnitLabel()V

    .line 1385
    invoke-direct {v0}, Lcom/termux/app/ux/UxClickOverlay;->refreshLoopLabel()V

    .line 1386
    invoke-direct {v0}, Lcom/termux/app/ux/UxClickOverlay;->applyMode()V

    .line 1387
    return-object v1
.end method

.method public static canDrawOverlays(Landroid/content/Context;)Z
    .locals 0

    .line 281
    nop

    .line 282
    :try_start_0
    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 285
    :catchall_0
    move-exception p0

    .line 286
    const/4 p0, 0x0

    return p0
.end method

.method private clampMarker()V
    .locals 5

    .line 712
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->ctx:Landroid/content/Context;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickOverlay;->realScreenSize(Landroid/content/Context;)[I

    move-result-object v0

    .line 713
    const/4 v1, 0x0

    aget v2, v0, v1

    const/high16 v3, 0x42380000    # 46.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v4

    sub-int/2addr v2, v4

    .line 714
    const/4 v4, 0x1

    aget v0, v0, v4

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v3

    sub-int/2addr v0, v3

    .line 715
    iget-object v3, p0, Lcom/termux/app/ux/UxClickOverlay;->markerLp:Landroid/view/WindowManager$LayoutParams;

    iget v3, v3, Landroid/view/WindowManager$LayoutParams;->x:I

    if-gez v3, :cond_0

    .line 716
    iget-object v3, p0, Lcom/termux/app/ux/UxClickOverlay;->markerLp:Landroid/view/WindowManager$LayoutParams;

    iput v1, v3, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 718
    :cond_0
    iget-object v3, p0, Lcom/termux/app/ux/UxClickOverlay;->markerLp:Landroid/view/WindowManager$LayoutParams;

    iget v3, v3, Landroid/view/WindowManager$LayoutParams;->y:I

    if-gez v3, :cond_1

    .line 719
    iget-object v3, p0, Lcom/termux/app/ux/UxClickOverlay;->markerLp:Landroid/view/WindowManager$LayoutParams;

    iput v1, v3, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 721
    :cond_1
    iget-object v1, p0, Lcom/termux/app/ux/UxClickOverlay;->markerLp:Landroid/view/WindowManager$LayoutParams;

    iget v1, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    if-le v1, v2, :cond_2

    .line 722
    iget-object v1, p0, Lcom/termux/app/ux/UxClickOverlay;->markerLp:Landroid/view/WindowManager$LayoutParams;

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 724
    :cond_2
    iget-object v1, p0, Lcom/termux/app/ux/UxClickOverlay;->markerLp:Landroid/view/WindowManager$LayoutParams;

    iget v1, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    if-le v1, v0, :cond_3

    .line 725
    iget-object v1, p0, Lcom/termux/app/ux/UxClickOverlay;->markerLp:Landroid/view/WindowManager$LayoutParams;

    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 727
    :cond_3
    return-void
.end method

.method private clampMenu()V
    .locals 5

    .line 905
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->ctx:Landroid/content/Context;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickOverlay;->realScreenSize(Landroid/content/Context;)[I

    move-result-object v0

    .line 906
    iget-object v1, p0, Lcom/termux/app/ux/UxClickOverlay;->menu:Landroid/view/View;

    const/high16 v2, 0x42400000    # 48.0f

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/termux/app/ux/UxClickOverlay;->menu:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v1

    if-lez v1, :cond_0

    iget-object v1, p0, Lcom/termux/app/ux/UxClickOverlay;->menu:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v1

    goto :goto_0

    .line 907
    :cond_0
    iget-object v1, p0, Lcom/termux/app/ux/UxClickOverlay;->menuLp:Landroid/view/WindowManager$LayoutParams;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/termux/app/ux/UxClickOverlay;->menuLp:Landroid/view/WindowManager$LayoutParams;

    iget v1, v1, Landroid/view/WindowManager$LayoutParams;->width:I

    if-lez v1, :cond_1

    iget-object v1, p0, Lcom/termux/app/ux/UxClickOverlay;->menuLp:Landroid/view/WindowManager$LayoutParams;

    iget v1, v1, Landroid/view/WindowManager$LayoutParams;->width:I

    goto :goto_0

    :cond_1
    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v1

    .line 908
    :goto_0
    iget-object v3, p0, Lcom/termux/app/ux/UxClickOverlay;->menu:Landroid/view/View;

    if-eqz v3, :cond_2

    iget-object v3, p0, Lcom/termux/app/ux/UxClickOverlay;->menu:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getHeight()I

    move-result v3

    if-lez v3, :cond_2

    iget-object v2, p0, Lcom/termux/app/ux/UxClickOverlay;->menu:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v2

    goto :goto_1

    .line 909
    :cond_2
    iget-object v3, p0, Lcom/termux/app/ux/UxClickOverlay;->menuLp:Landroid/view/WindowManager$LayoutParams;

    if-eqz v3, :cond_3

    iget-object v3, p0, Lcom/termux/app/ux/UxClickOverlay;->menuLp:Landroid/view/WindowManager$LayoutParams;

    iget v3, v3, Landroid/view/WindowManager$LayoutParams;->height:I

    if-lez v3, :cond_3

    iget-object v2, p0, Lcom/termux/app/ux/UxClickOverlay;->menuLp:Landroid/view/WindowManager$LayoutParams;

    iget v2, v2, Landroid/view/WindowManager$LayoutParams;->height:I

    goto :goto_1

    :cond_3
    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v2

    .line 918
    :goto_1
    nop

    .line 919
    iget v3, p0, Lcom/termux/app/ux/UxClickOverlay;->menuPosX:I

    const/4 v4, 0x0

    if-gez v3, :cond_4

    .line 920
    iput v4, p0, Lcom/termux/app/ux/UxClickOverlay;->menuPosX:I

    .line 922
    :cond_4
    aget v3, v0, v4

    sub-int/2addr v3, v1

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 923
    iget v3, p0, Lcom/termux/app/ux/UxClickOverlay;->menuPosX:I

    if-le v3, v1, :cond_5

    .line 924
    iput v1, p0, Lcom/termux/app/ux/UxClickOverlay;->menuPosX:I

    .line 926
    :cond_5
    iget v1, p0, Lcom/termux/app/ux/UxClickOverlay;->menuTopY:I

    if-gez v1, :cond_6

    .line 927
    iput v4, p0, Lcom/termux/app/ux/UxClickOverlay;->menuTopY:I

    .line 929
    :cond_6
    const/4 v1, 0x1

    aget v0, v0, v1

    sub-int/2addr v0, v2

    invoke-static {v4, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 930
    iget v1, p0, Lcom/termux/app/ux/UxClickOverlay;->menuTopY:I

    if-le v1, v0, :cond_7

    .line 931
    iput v0, p0, Lcom/termux/app/ux/UxClickOverlay;->menuTopY:I

    .line 933
    :cond_7
    return-void
.end method

.method private closeNamePrompt()V
    .locals 1

    .line 1633
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->nameWin:Landroid/view/View;

    if-eqz v0, :cond_0

    .line 1634
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickOverlay;->hideKeyboard()V

    .line 1635
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->nameWin:Landroid/view/View;

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxClickOverlay;->removeWindow(Landroid/view/View;)V

    .line 1636
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->nameWin:Landroid/view/View;

    .line 1637
    iput-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->nameInput:Landroid/widget/EditText;

    .line 1639
    :cond_0
    return-void
.end method

.method private collapseMenu()V
    .locals 4

    .line 1002
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->menu:Landroid/view/View;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->menuLp:Landroid/view/WindowManager$LayoutParams;

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickOverlay;->menuExpanded:Z

    if-nez v0, :cond_0

    goto :goto_0

    .line 1005
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->menu:Landroid/view/View;

    check-cast v0, Landroid/view/ViewGroup;

    .line 1006
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 1007
    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 1008
    iput-boolean v1, p0, Lcom/termux/app/ux/UxClickOverlay;->menuExpanded:Z

    .line 1009
    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 1010
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1011
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->menuLp:Landroid/view/WindowManager$LayoutParams;

    const/high16 v1, 0x42400000    # 48.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v2

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 1012
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->menuLp:Landroid/view/WindowManager$LayoutParams;

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 1014
    iget v0, p0, Lcom/termux/app/ux/UxClickOverlay;->collapsedX:I

    iput v0, p0, Lcom/termux/app/ux/UxClickOverlay;->menuPosX:I

    .line 1015
    iget v0, p0, Lcom/termux/app/ux/UxClickOverlay;->collapsedY:I

    iput v0, p0, Lcom/termux/app/ux/UxClickOverlay;->menuTopY:I

    .line 1016
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->menuLp:Landroid/view/WindowManager$LayoutParams;

    iget v1, p0, Lcom/termux/app/ux/UxClickOverlay;->menuPosX:I

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 1017
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->menuLp:Landroid/view/WindowManager$LayoutParams;

    iget v1, p0, Lcom/termux/app/ux/UxClickOverlay;->menuTopY:I

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 1018
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->menu:Landroid/view/View;

    iget-object v1, p0, Lcom/termux/app/ux/UxClickOverlay;->menuLp:Landroid/view/WindowManager$LayoutParams;

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxClickOverlay;->safeUpdate(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;)V

    .line 1019
    return-void

    .line 1003
    :cond_1
    :goto_0
    return-void
.end method

.method private commitCount()V
    .locals 3

    .line 1857
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->countInput:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 1858
    nop

    .line 1860
    :try_start_0
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1862
    goto :goto_0

    .line 1861
    :catchall_0
    move-exception v0

    const/4 v0, 0x0

    .line 1863
    :goto_0
    if-gtz v0, :cond_0

    .line 1864
    const/4 v0, 0x1

    .line 1866
    :cond_0
    const v1, 0x1869f

    if-le v0, v1, :cond_1

    .line 1867
    move v0, v1

    .line 1869
    :cond_1
    iput v0, p0, Lcom/termux/app/ux/UxClickOverlay;->loopCount:I

    .line 1870
    iget-object v1, p0, Lcom/termux/app/ux/UxClickOverlay;->countInput:Landroid/widget/EditText;

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1871
    iget-object v1, p0, Lcom/termux/app/ux/UxClickOverlay;->host:Lcom/termux/app/ux/UxClickOverlay$Host;

    iget-boolean v2, p0, Lcom/termux/app/ux/UxClickOverlay;->loopForever:Z

    invoke-interface {v1, v2, v0}, Lcom/termux/app/ux/UxClickOverlay$Host;->onLoopChanged(ZI)V

    .line 1872
    return-void
.end method

.method private commitInterval()V
    .locals 5

    .line 1832
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->intervalInput:Landroid/widget/EditText;

    if-nez v0, :cond_0

    .line 1833
    return-void

    .line 1835
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->intervalInput:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 1836
    nop

    .line 1838
    const-wide/16 v1, 0x0

    :try_start_0
    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1840
    goto :goto_0

    .line 1839
    :catchall_0
    move-exception v0

    move-wide v3, v1

    .line 1841
    :goto_0
    cmpg-double v0, v3, v1

    if-gtz v0, :cond_1

    .line 1842
    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    .line 1844
    :cond_1
    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickOverlay;->unitIsMs:Z

    if-eqz v0, :cond_2

    goto :goto_1

    :cond_2
    const-wide v0, 0x408f400000000000L    # 1000.0

    mul-double/2addr v3, v0

    :goto_1
    invoke-static {v3, v4}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    .line 1845
    const-wide/16 v2, 0xa

    cmp-long v4, v0, v2

    if-gez v4, :cond_3

    .line 1846
    move-wide v0, v2

    .line 1848
    :cond_3
    const-wide/32 v2, 0x36ee80

    cmp-long v4, v0, v2

    if-lez v4, :cond_4

    .line 1849
    move-wide v0, v2

    .line 1851
    :cond_4
    iput-wide v0, p0, Lcom/termux/app/ux/UxClickOverlay;->intervalMs:J

    .line 1852
    iget-object v2, p0, Lcom/termux/app/ux/UxClickOverlay;->intervalInput:Landroid/widget/EditText;

    invoke-direct {p0}, Lcom/termux/app/ux/UxClickOverlay;->formatInterval()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1853
    iget-object v2, p0, Lcom/termux/app/ux/UxClickOverlay;->host:Lcom/termux/app/ux/UxClickOverlay$Host;

    invoke-interface {v2, v0, v1}, Lcom/termux/app/ux/UxClickOverlay$Host;->onIntervalChanged(J)V

    .line 1854
    return-void
.end method

.method private configChip(Lcom/termux/app/ux/UxClickStore$Script;)Landroid/widget/TextView;
    .locals 6

    .line 1498
    iget-wide v0, p1, Lcom/termux/app/ux/UxClickStore$Script;->id:J

    iget-wide v2, p0, Lcom/termux/app/ux/UxClickOverlay;->selectedId:J

    cmp-long v0, v0, v2

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    .line 1499
    :goto_0
    new-instance v3, Landroid/widget/TextView;

    iget-object v4, p0, Lcom/termux/app/ux/UxClickOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1500
    iget-object v4, p1, Lcom/termux/app/ux/UxClickStore$Script;->name:Ljava/lang/String;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1501
    const/high16 v4, 0x41480000    # 12.5f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1502
    const/4 v4, -0x1

    if-eqz v0, :cond_1

    move v5, v4

    goto :goto_1

    :cond_1
    const v5, -0x757576

    :goto_1
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1503
    const/16 v5, 0x11

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 1504
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1505
    if-eqz v0, :cond_2

    const v0, -0xf5f5f6

    goto :goto_2

    :cond_2
    const v0, -0x111112

    :goto_2
    const/16 v1, 0x9

    invoke-direct {p0, v0, v1, v2}, Lcom/termux/app/ux/UxClickOverlay;->round(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1506
    const/high16 v0, 0x41200000    # 10.0f

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v1

    const/high16 v2, 0x41000000    # 8.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v5

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v0

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v2

    invoke-virtual {v3, v1, v5, v0, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1507
    iget-wide v0, p1, Lcom/termux/app/ux/UxClickStore$Script;->id:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 1508
    new-instance v0, Lcom/termux/app/ux/UxClickOverlay$17;

    invoke-direct {v0, p0, p1}, Lcom/termux/app/ux/UxClickOverlay$17;-><init>(Lcom/termux/app/ux/UxClickOverlay;Lcom/termux/app/ux/UxClickStore$Script;)V

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1515
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v0, -0x2

    invoke-direct {p1, v4, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1516
    const/high16 v0, 0x40800000    # 4.0f

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v0

    iput v0, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1517
    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1518
    return-object v3
.end method

.method private describe(Ljava/lang/Throwable;)Ljava/lang/String;
    .locals 2

    .line 427
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    .line 428
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1

    .line 429
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    .line 431
    :cond_1
    return-object v0
.end method

.method private divider()Landroid/view/View;
    .locals 4

    .line 1886
    new-instance v0, Landroid/view/View;

    iget-object v1, p0, Lcom/termux/app/ux/UxClickOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1887
    const v1, -0x111112

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 1888
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v2

    const/4 v3, -0x1

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1889
    const/high16 v2, 0x40c00000    # 6.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1890
    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1891
    return-object v0
.end method

.method private dp(F)I
    .locals 1

    .line 1905
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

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

.method private formatInterval()Ljava/lang/String;
    .locals 5

    .line 1801
    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickOverlay;->unitIsMs:Z

    if-eqz v0, :cond_0

    .line 1802
    const-wide/16 v0, 0x1

    iget-wide v2, p0, Lcom/termux/app/ux/UxClickOverlay;->intervalMs:J

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1804
    :cond_0
    iget-wide v0, p0, Lcom/termux/app/ux/UxClickOverlay;->intervalMs:J

    long-to-double v0, v0

    const-wide v2, 0x408f400000000000L    # 1000.0

    div-double/2addr v0, v2

    .line 1805
    const-wide v2, 0x3f847ae147ae147bL    # 0.01

    cmpg-double v4, v0, v2

    if-gez v4, :cond_1

    .line 1806
    move-wide v0, v2

    .line 1808
    :cond_1
    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v2

    cmpl-double v2, v0, v2

    if-nez v2, :cond_2

    .line 1809
    double-to-long v0, v0

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1812
    :cond_2
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "%.1f"

    invoke-static {v2, v1, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private hideKeyboard()V
    .locals 3

    .line 1772
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->ctx:Landroid/content/Context;

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 1774
    if-nez v0, :cond_0

    .line 1775
    return-void

    .line 1777
    :cond_0
    nop

    .line 1778
    iget-object v1, p0, Lcom/termux/app/ux/UxClickOverlay;->nameInput:Landroid/widget/EditText;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/termux/app/ux/UxClickOverlay;->nameInput:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->hasFocus()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1779
    iget-object v1, p0, Lcom/termux/app/ux/UxClickOverlay;->nameInput:Landroid/widget/EditText;

    goto :goto_0

    .line 1780
    :cond_1
    iget-object v1, p0, Lcom/termux/app/ux/UxClickOverlay;->intervalInput:Landroid/widget/EditText;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/termux/app/ux/UxClickOverlay;->intervalInput:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->hasFocus()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1781
    iget-object v1, p0, Lcom/termux/app/ux/UxClickOverlay;->intervalInput:Landroid/widget/EditText;

    goto :goto_0

    .line 1782
    :cond_2
    iget-object v1, p0, Lcom/termux/app/ux/UxClickOverlay;->countInput:Landroid/widget/EditText;

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/termux/app/ux/UxClickOverlay;->countInput:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->hasFocus()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 1783
    iget-object v1, p0, Lcom/termux/app/ux/UxClickOverlay;->countInput:Landroid/widget/EditText;

    goto :goto_0

    .line 1785
    :cond_3
    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x0

    if-eqz v1, :cond_4

    .line 1786
    invoke-virtual {v1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 1790
    :cond_4
    iget-object v1, p0, Lcom/termux/app/ux/UxClickOverlay;->menu:Landroid/view/View;

    if-eqz v1, :cond_5

    iget-object v1, p0, Lcom/termux/app/ux/UxClickOverlay;->menu:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    if-eqz v1, :cond_5

    .line 1791
    iget-object v1, p0, Lcom/termux/app/ux/UxClickOverlay;->menu:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1794
    :cond_5
    goto :goto_1

    .line 1793
    :catchall_0
    move-exception v0

    .line 1795
    :goto_1
    return-void
.end method

.method private label(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 3

    .line 1877
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxClickOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1878
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1879
    const/high16 p1, 0x41380000    # 11.5f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1880
    const p1, -0x73000001

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1881
    const/high16 p1, 0x41000000    # 8.0f

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result p1

    const/high16 v1, 0x40a00000    # 5.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, p1, v2, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1882
    return-object v0
.end method

.method private menuDragListener()Landroid/view/View$OnTouchListener;
    .locals 1

    .line 951
    new-instance v0, Lcom/termux/app/ux/UxClickOverlay$4;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/UxClickOverlay$4;-><init>(Lcom/termux/app/ux/UxClickOverlay;)V

    return-object v0
.end method

.method private onMenuWindowFocused()V
    .locals 5

    .line 1996
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->focusedField:Landroid/view/View;

    .line 1997
    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/termux/app/ux/UxClickOverlay;->menu:Landroid/view/View;

    if-nez v1, :cond_0

    goto :goto_0

    .line 2000
    :cond_0
    iget-object v1, p0, Lcom/termux/app/ux/UxClickOverlay;->handler:Landroid/os/Handler;

    new-instance v2, Lcom/termux/app/ux/UxClickOverlay$23;

    invoke-direct {v2, p0, v0}, Lcom/termux/app/ux/UxClickOverlay$23;-><init>(Lcom/termux/app/ux/UxClickOverlay;Landroid/view/View;)V

    const-wide/16 v3, 0xc8

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 2008
    return-void

    .line 1998
    :cond_1
    :goto_0
    return-void
.end method

.method public static openOverlaySettings(Landroid/content/Context;)V
    .locals 4

    .line 339
    const/high16 v0, 0x10000000

    :try_start_0
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.action.MANAGE_OVERLAY_PERMISSION"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 340
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "package:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 341
    invoke-virtual {v1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 342
    invoke-virtual {p0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 350
    goto :goto_0

    .line 343
    :catchall_0
    move-exception v1

    .line 345
    :try_start_1
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.SETTINGS"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 346
    invoke-virtual {v1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 347
    invoke-virtual {p0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 349
    goto :goto_0

    .line 348
    :catchall_1
    move-exception p0

    .line 351
    :goto_0
    return-void
.end method

.method private static overlayType()I
    .locals 1

    .line 272
    nop

    .line 273
    const/16 v0, 0x7f6

    return v0
.end method

.method private raiseKeyboard(Landroid/view/View;)V
    .locals 2

    .line 1751
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->ctx:Landroid/content/Context;

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 1753
    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    .line 1757
    invoke-virtual {v0, p1}, Landroid/view/inputmethod/InputMethodManager;->restartInput(Landroid/view/View;)V

    .line 1758
    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1761
    :cond_0
    goto :goto_0

    .line 1760
    :catchall_0
    move-exception p1

    .line 1762
    :goto_0
    return-void
.end method

.method public static realScreenSize(Landroid/content/Context;)[I
    .locals 4

    .line 310
    nop

    .line 312
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "window"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/WindowManager;

    .line 313
    if-eqz v1, :cond_0

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1e

    if-lt v2, v3, :cond_0

    .line 314
    invoke-interface {v1}, Landroid/view/WindowManager;->getMaximumWindowMetrics()Landroid/view/WindowMetrics;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/WindowMetrics;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    .line 315
    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v3

    if-lez v3, :cond_0

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v3

    if-lez v3, :cond_0

    .line 316
    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v3

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    filled-new-array {v3, v2}, [I

    move-result-object v0

    .line 319
    :cond_0
    if-nez v0, :cond_1

    if-eqz v1, :cond_1

    .line 321
    new-instance v2, Landroid/util/DisplayMetrics;

    invoke-direct {v2}, Landroid/util/DisplayMetrics;-><init>()V

    .line 322
    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 323
    iget v1, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    if-lez v1, :cond_1

    iget v1, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    if-lez v1, :cond_1

    .line 324
    iget v1, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v2, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    filled-new-array {v1, v2}, [I

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 328
    :cond_1
    goto :goto_0

    .line 327
    :catchall_0
    move-exception v1

    .line 329
    :goto_0
    if-nez v0, :cond_2

    .line 330
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    .line 331
    const/4 v0, 0x2

    new-array v0, v0, [I

    const/4 v1, 0x0

    iget v2, p0, Landroid/util/DisplayMetrics;->widthPixels:I

    aput v2, v0, v1

    const/4 v1, 0x1

    iget p0, p0, Landroid/util/DisplayMetrics;->heightPixels:I

    aput p0, v0, v1

    .line 333
    :cond_2
    return-object v0
.end method

.method private refreshConfigChips()V
    .locals 7

    .line 497
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->configRow:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    .line 498
    return-void

    .line 500
    :cond_0
    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/termux/app/ux/UxClickOverlay;->configRow:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_3

    .line 501
    iget-object v1, p0, Lcom/termux/app/ux/UxClickOverlay;->configRow:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 502
    instance-of v2, v1, Landroid/widget/TextView;

    if-eqz v2, :cond_2

    .line 503
    invoke-virtual {v1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    .line 504
    instance-of v3, v2, Ljava/lang/Long;

    const/16 v4, 0x3e7

    if-eqz v3, :cond_1

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    iget-wide v5, p0, Lcom/termux/app/ux/UxClickOverlay;->selectedId:J

    cmp-long v2, v2, v5

    if-nez v2, :cond_1

    .line 505
    check-cast v1, Landroid/widget/TextView;

    .line 506
    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 507
    iget-object v2, p0, Lcom/termux/app/ux/UxClickOverlay;->ctx:Landroid/content/Context;

    sget v3, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-static {v2, v3, v4}, Lcom/termux/app/ux/UxTokens;->solid(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 508
    goto :goto_1

    .line 509
    :cond_1
    check-cast v1, Landroid/widget/TextView;

    .line 510
    const v2, -0x757576

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 511
    iget-object v2, p0, Lcom/termux/app/ux/UxClickOverlay;->ctx:Landroid/content/Context;

    sget v3, Lcom/termux/app/ux/UxTokens;->SURFACE_2:I

    invoke-static {v2, v3, v4}, Lcom/termux/app/ux/UxTokens;->solid(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 500
    :cond_2
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 515
    :cond_3
    return-void
.end method

.method private refreshLoopLabel()V
    .locals 3

    .line 1822
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->loopLabel:Landroid/widget/TextView;

    if-eqz v0, :cond_2

    .line 1825
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->loopLabel:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/termux/app/ux/UxClickOverlay;->loopForever:Z

    if-eqz v1, :cond_0

    const-string v1, "\u65e0\u9650\u5faa\u73af"

    goto :goto_0

    .line 1826
    :cond_0
    iget v1, p0, Lcom/termux/app/ux/UxClickOverlay;->mode:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    const-string v1, "\u64ad\u653e\u6b21\u6570"

    goto :goto_0

    :cond_1
    const-string v1, "\u91cd\u590d\u6b21\u6570"

    .line 1825
    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1828
    :cond_2
    return-void
.end method

.method private refreshMarkerToggle(Landroid/widget/TextView;)V
    .locals 1

    .line 1465
    if-nez p1, :cond_0

    .line 1466
    return-void

    .line 1468
    :cond_0
    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickOverlay;->markerShown:Z

    if-eqz v0, :cond_1

    const-string v0, "\u25cf \u663e\u793a\u4e2d"

    goto :goto_0

    :cond_1
    const-string v0, "\u25cb \u5df2\u9690\u85cf"

    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1469
    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickOverlay;->markerShown:Z

    if-eqz v0, :cond_2

    const v0, -0xf5f5f6

    goto :goto_1

    :cond_2
    const v0, -0x757576

    :goto_1
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1470
    return-void
.end method

.method private refreshRunLabel()V
    .locals 5

    .line 1474
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->runBtn:Landroid/widget/TextView;

    if-nez v0, :cond_0

    .line 1475
    return-void

    .line 1477
    :cond_0
    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickOverlay;->running:Z

    const/4 v1, 0x0

    const/16 v2, 0xa

    if-eqz v0, :cond_1

    .line 1478
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->runBtn:Landroid/widget/TextView;

    const-string v3, "\u25a0  \u505c\u6b62"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1479
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->runBtn:Landroid/widget/TextView;

    sget v3, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-direct {p0, v3, v2, v1}, Lcom/termux/app/ux/UxClickOverlay;->round(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1480
    return-void

    .line 1482
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->runBtn:Landroid/widget/TextView;

    iget v3, p0, Lcom/termux/app/ux/UxClickOverlay;->mode:I

    const/4 v4, 0x1

    if-ne v3, v4, :cond_2

    const-string v3, "\u25b6  \u64ad\u653e"

    goto :goto_0

    :cond_2
    const-string v3, "\u25b6  \u5f00\u59cb"

    :goto_0
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1483
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->runBtn:Landroid/widget/TextView;

    sget v3, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-direct {p0, v3, v2, v1}, Lcom/termux/app/ux/UxClickOverlay;->round(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1484
    return-void
.end method

.method private refreshSegments()V
    .locals 3

    .line 1415
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->segSingle:Landroid/widget/TextView;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->segMulti:Landroid/widget/TextView;

    if-nez v0, :cond_0

    goto :goto_1

    .line 1418
    :cond_0
    iget v0, p0, Lcom/termux/app/ux/UxClickOverlay;->mode:I

    const/4 v1, 0x1

    if-nez v0, :cond_1

    move v0, v1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 1419
    :goto_0
    iget-object v2, p0, Lcom/termux/app/ux/UxClickOverlay;->segSingle:Landroid/widget/TextView;

    invoke-direct {p0, v2, v0}, Lcom/termux/app/ux/UxClickOverlay;->styleSegment(Landroid/widget/TextView;Z)V

    .line 1420
    iget-object v2, p0, Lcom/termux/app/ux/UxClickOverlay;->segMulti:Landroid/widget/TextView;

    xor-int/2addr v0, v1

    invoke-direct {p0, v2, v0}, Lcom/termux/app/ux/UxClickOverlay;->styleSegment(Landroid/widget/TextView;Z)V

    .line 1421
    return-void

    .line 1416
    :cond_2
    :goto_1
    return-void
.end method

.method private refreshUnitLabel()V
    .locals 2

    .line 1816
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->unitToggle:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    .line 1817
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->unitToggle:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/termux/app/ux/UxClickOverlay;->unitIsMs:Z

    if-eqz v1, :cond_0

    const-string v1, "\u6beb\u79d2"

    goto :goto_0

    :cond_0
    const-string v1, "\u79d2"

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1819
    :cond_1
    return-void
.end method

.method private registerDisplayWatcher()V
    .locals 3

    .line 223
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->displayManager:Landroid/hardware/display/DisplayManager;

    if-eqz v0, :cond_0

    .line 224
    return-void

    .line 227
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->ctx:Landroid/content/Context;

    const-string v1, "display"

    .line 228
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/display/DisplayManager;

    iput-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->displayManager:Landroid/hardware/display/DisplayManager;

    .line 229
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->displayManager:Landroid/hardware/display/DisplayManager;

    if-eqz v0, :cond_1

    .line 230
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->displayManager:Landroid/hardware/display/DisplayManager;

    iget-object v1, p0, Lcom/termux/app/ux/UxClickOverlay;->displayListener:Landroid/hardware/display/DisplayManager$DisplayListener;

    iget-object v2, p0, Lcom/termux/app/ux/UxClickOverlay;->handler:Landroid/os/Handler;

    invoke-virtual {v0, v1, v2}, Landroid/hardware/display/DisplayManager;->registerDisplayListener(Landroid/hardware/display/DisplayManager$DisplayListener;Landroid/os/Handler;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 234
    :cond_1
    goto :goto_0

    .line 232
    :catchall_0
    move-exception v0

    .line 233
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->displayManager:Landroid/hardware/display/DisplayManager;

    .line 235
    :goto_0
    return-void
.end method

.method private releaseKeyboard()V
    .locals 5

    .line 1716
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->menu:Landroid/view/View;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->menuLp:Landroid/view/WindowManager$LayoutParams;

    if-nez v0, :cond_0

    goto :goto_3

    .line 1722
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->menuLp:Landroid/view/WindowManager$LayoutParams;

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    and-int/lit8 v0, v0, 0x8

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_1

    move v0, v1

    goto :goto_0

    :cond_1
    move v0, v2

    .line 1723
    :goto_0
    iput-boolean v2, p0, Lcom/termux/app/ux/UxClickOverlay;->editing:Z

    .line 1724
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/termux/app/ux/UxClickOverlay;->focusedField:Landroid/view/View;

    .line 1725
    iput-boolean v1, p0, Lcom/termux/app/ux/UxClickOverlay;->swappingFocus:Z

    .line 1727
    const-wide/16 v1, 0x12c

    if-eqz v0, :cond_2

    .line 1728
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->menu:Landroid/view/View;

    .line 1729
    iget-object v3, p0, Lcom/termux/app/ux/UxClickOverlay;->menuLp:Landroid/view/WindowManager$LayoutParams;

    iget v4, v3, Landroid/view/WindowManager$LayoutParams;->flags:I

    or-int/lit8 v4, v4, 0x8

    iput v4, v3, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 1730
    iget-object v3, p0, Lcom/termux/app/ux/UxClickOverlay;->menuLp:Landroid/view/WindowManager$LayoutParams;

    const/4 v4, 0x2

    iput v4, v3, Landroid/view/WindowManager$LayoutParams;->softInputMode:I

    .line 1731
    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxClickOverlay;->removeWindow(Landroid/view/View;)V

    .line 1732
    iget-object v3, p0, Lcom/termux/app/ux/UxClickOverlay;->menuLp:Landroid/view/WindowManager$LayoutParams;

    invoke-direct {p0, v0, v3}, Lcom/termux/app/ux/UxClickOverlay;->addWindowChecked(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;)Z

    .line 1737
    :cond_2
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickOverlay;->hideKeyboard()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1740
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->handler:Landroid/os/Handler;

    new-instance v3, Lcom/termux/app/ux/UxClickOverlay$22;

    invoke-direct {v3, p0}, Lcom/termux/app/ux/UxClickOverlay$22;-><init>(Lcom/termux/app/ux/UxClickOverlay;)V

    :goto_1
    invoke-virtual {v0, v3, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1746
    goto :goto_2

    .line 1738
    :catchall_0
    move-exception v0

    .line 1740
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->handler:Landroid/os/Handler;

    new-instance v3, Lcom/termux/app/ux/UxClickOverlay$22;

    invoke-direct {v3, p0}, Lcom/termux/app/ux/UxClickOverlay$22;-><init>(Lcom/termux/app/ux/UxClickOverlay;)V

    goto :goto_1

    .line 1747
    :goto_2
    return-void

    .line 1717
    :cond_3
    :goto_3
    return-void
.end method

.method private removeWindow(Landroid/view/View;)V
    .locals 1

    .line 1935
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->wm:Landroid/view/WindowManager;

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1936
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->wm:Landroid/view/WindowManager;

    invoke-interface {v0, p1}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1939
    :cond_0
    goto :goto_0

    .line 1938
    :catchall_0
    move-exception p1

    .line 1940
    :goto_0
    return-void
.end method

.method private requestKeyboard(Landroid/view/View;)V
    .locals 5

    .line 1660
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->menu:Landroid/view/View;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->menuLp:Landroid/view/WindowManager$LayoutParams;

    if-nez v0, :cond_0

    goto :goto_1

    .line 1663
    :cond_0
    iput-object p1, p0, Lcom/termux/app/ux/UxClickOverlay;->focusedField:Landroid/view/View;

    .line 1664
    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickOverlay;->editing:Z

    if-nez v0, :cond_2

    .line 1665
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/UxClickOverlay;->editing:Z

    .line 1666
    iput-boolean v0, p0, Lcom/termux/app/ux/UxClickOverlay;->swappingFocus:Z

    .line 1668
    const-wide/16 v0, 0x384

    :try_start_0
    iget-object v2, p0, Lcom/termux/app/ux/UxClickOverlay;->menu:Landroid/view/View;

    .line 1669
    iget-object v3, p0, Lcom/termux/app/ux/UxClickOverlay;->menuLp:Landroid/view/WindowManager$LayoutParams;

    iget v3, v3, Landroid/view/WindowManager$LayoutParams;->flags:I

    and-int/lit8 v3, v3, -0x9

    .line 1670
    const v4, -0x20001

    and-int/2addr v3, v4

    .line 1671
    iget-object v4, p0, Lcom/termux/app/ux/UxClickOverlay;->menuLp:Landroid/view/WindowManager$LayoutParams;

    iput v3, v4, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 1672
    iget-object v3, p0, Lcom/termux/app/ux/UxClickOverlay;->menuLp:Landroid/view/WindowManager$LayoutParams;

    const/16 v4, 0x15

    iput v4, v3, Landroid/view/WindowManager$LayoutParams;->softInputMode:I

    .line 1674
    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxClickOverlay;->removeWindow(Landroid/view/View;)V

    .line 1675
    iget-object v3, p0, Lcom/termux/app/ux/UxClickOverlay;->menuLp:Landroid/view/WindowManager$LayoutParams;

    invoke-direct {p0, v2, v3}, Lcom/termux/app/ux/UxClickOverlay;->addWindowChecked(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 1676
    const-string p1, "\u83dc\u5355\u7a97\u53e3\u65e0\u6cd5\u91cd\u65b0\u6dfb\u52a0"

    iput-object p1, p0, Lcom/termux/app/ux/UxClickOverlay;->lastError:Ljava/lang/String;

    .line 1677
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/termux/app/ux/UxClickOverlay;->editing:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1683
    iget-object p1, p0, Lcom/termux/app/ux/UxClickOverlay;->handler:Landroid/os/Handler;

    new-instance v2, Lcom/termux/app/ux/UxClickOverlay$20;

    invoke-direct {v2, p0}, Lcom/termux/app/ux/UxClickOverlay$20;-><init>(Lcom/termux/app/ux/UxClickOverlay;)V

    invoke-virtual {p1, v2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1678
    return-void

    .line 1683
    :cond_1
    iget-object v2, p0, Lcom/termux/app/ux/UxClickOverlay;->handler:Landroid/os/Handler;

    new-instance v3, Lcom/termux/app/ux/UxClickOverlay$20;

    invoke-direct {v3, p0}, Lcom/termux/app/ux/UxClickOverlay$20;-><init>(Lcom/termux/app/ux/UxClickOverlay;)V

    invoke-virtual {v2, v3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1689
    goto :goto_0

    .line 1683
    :catchall_0
    move-exception p1

    iget-object v2, p0, Lcom/termux/app/ux/UxClickOverlay;->handler:Landroid/os/Handler;

    new-instance v3, Lcom/termux/app/ux/UxClickOverlay$20;

    invoke-direct {v3, p0}, Lcom/termux/app/ux/UxClickOverlay$20;-><init>(Lcom/termux/app/ux/UxClickOverlay;)V

    invoke-virtual {v2, v3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1689
    throw p1

    .line 1693
    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/termux/app/ux/UxClickOverlay$21;

    invoke-direct {v1, p0, p1}, Lcom/termux/app/ux/UxClickOverlay$21;-><init>(Lcom/termux/app/ux/UxClickOverlay;Landroid/view/View;)V

    const-wide/16 v2, 0xb4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1708
    return-void

    .line 1661
    :cond_3
    :goto_1
    return-void
.end method

.method private round(III)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 1895
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1896
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1897
    int-to-float p1, p2

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1898
    if-eqz p3, :cond_0

    .line 1899
    const/high16 p1, 0x3f800000    # 1.0f

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result p1

    const/4 p2, 0x1

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-virtual {v0, p1, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1901
    :cond_0
    return-object v0
.end method

.method private safeUpdate(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;)V
    .locals 1

    .line 1944
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->wm:Landroid/view/WindowManager;

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1945
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->wm:Landroid/view/WindowManager;

    invoke-interface {v0, p1, p2}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1949
    :cond_0
    goto :goto_0

    .line 1947
    :catchall_0
    move-exception p1

    .line 1948
    const-string p2, "UxMenuDrag"

    const-string v0, "updateViewLayout failed"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1950
    :goto_0
    return-void
.end method

.method private saveMenuPosition()V
    .locals 3

    .line 941
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->host:Lcom/termux/app/ux/UxClickOverlay$Host;

    if-eqz v0, :cond_0

    .line 942
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->host:Lcom/termux/app/ux/UxClickOverlay$Host;

    iget v1, p0, Lcom/termux/app/ux/UxClickOverlay;->menuPosX:I

    iget v2, p0, Lcom/termux/app/ux/UxClickOverlay;->menuTopY:I

    invoke-interface {v0, v1, v2}, Lcom/termux/app/ux/UxClickOverlay$Host;->onMenuMoved(II)V

    .line 944
    :cond_0
    return-void
.end method

.method private section(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 2

    .line 1392
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxClickOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1393
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1394
    const/high16 p1, 0x41280000    # 10.5f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1395
    const p1, -0x66000001

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1396
    const p1, 0x3d75c28f    # 0.06f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1397
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {p1, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1398
    const/high16 v1, 0x41400000    # 12.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v1

    iput v1, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1399
    const/high16 v1, 0x40c00000    # 6.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v1

    iput v1, p1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1400
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1401
    return-object v0
.end method

.method private segment(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 2

    .line 1406
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxClickOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1407
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1408
    const/high16 p1, 0x41480000    # 12.5f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1409
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 1410
    return-object v0
.end method

.method private styleSegment(Landroid/widget/TextView;Z)V
    .locals 2

    .line 1424
    if-eqz p2, :cond_0

    const/4 v0, -0x1

    goto :goto_0

    :cond_0
    const v0, -0x757576

    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1425
    const-string v0, "sans-serif-medium"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1426
    if-eqz p2, :cond_1

    const p2, -0xf5f5f6

    goto :goto_1

    :cond_1
    move p2, v1

    :goto_1
    const/16 v0, 0x8

    invoke-direct {p0, p2, v0, v1}, Lcom/termux/app/ux/UxClickOverlay;->round(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1427
    return-void
.end method

.method private toggleMenu()V
    .locals 5

    .line 1022
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->menu:Landroid/view/View;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->menuLp:Landroid/view/WindowManager$LayoutParams;

    if-nez v0, :cond_0

    goto :goto_0

    .line 1025
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->menu:Landroid/view/View;

    check-cast v0, Landroid/view/ViewGroup;

    .line 1026
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 1027
    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 1028
    iget-boolean v4, p0, Lcom/termux/app/ux/UxClickOverlay;->menuExpanded:Z

    if-eqz v4, :cond_1

    .line 1029
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickOverlay;->collapseMenu()V

    .line 1030
    return-void

    .line 1032
    :cond_1
    iput-boolean v3, p0, Lcom/termux/app/ux/UxClickOverlay;->menuExpanded:Z

    .line 1033
    invoke-virtual {v2, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1034
    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1037
    iget v0, p0, Lcom/termux/app/ux/UxClickOverlay;->menuPosX:I

    iput v0, p0, Lcom/termux/app/ux/UxClickOverlay;->collapsedX:I

    .line 1038
    iget v0, p0, Lcom/termux/app/ux/UxClickOverlay;->menuTopY:I

    iput v0, p0, Lcom/termux/app/ux/UxClickOverlay;->collapsedY:I

    .line 1041
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->menuLp:Landroid/view/WindowManager$LayoutParams;

    const/high16 v1, 0x43100000    # 144.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 1042
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->menuLp:Landroid/view/WindowManager$LayoutParams;

    const/4 v1, -0x2

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 1043
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->menuLp:Landroid/view/WindowManager$LayoutParams;

    const v1, 0x800035

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 1046
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickOverlay;->clampMenu()V

    .line 1047
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->menuLp:Landroid/view/WindowManager$LayoutParams;

    iget v1, p0, Lcom/termux/app/ux/UxClickOverlay;->menuPosX:I

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 1048
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->menuLp:Landroid/view/WindowManager$LayoutParams;

    iget v1, p0, Lcom/termux/app/ux/UxClickOverlay;->menuTopY:I

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 1049
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->menu:Landroid/view/View;

    iget-object v1, p0, Lcom/termux/app/ux/UxClickOverlay;->menuLp:Landroid/view/WindowManager$LayoutParams;

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxClickOverlay;->safeUpdate(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;)V

    .line 1050
    return-void

    .line 1023
    :cond_2
    :goto_0
    return-void
.end method

.method private unregisterDisplayWatcher()V
    .locals 2

    .line 238
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->displayManager:Landroid/hardware/display/DisplayManager;

    if-nez v0, :cond_0

    .line 239
    return-void

    .line 242
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->displayManager:Landroid/hardware/display/DisplayManager;

    iget-object v1, p0, Lcom/termux/app/ux/UxClickOverlay;->displayListener:Landroid/hardware/display/DisplayManager$DisplayListener;

    invoke-virtual {v0, v1}, Landroid/hardware/display/DisplayManager;->unregisterDisplayListener(Landroid/hardware/display/DisplayManager$DisplayListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 244
    goto :goto_0

    .line 243
    :catchall_0
    move-exception v0

    .line 245
    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->displayManager:Landroid/hardware/display/DisplayManager;

    .line 246
    return-void
.end method

.method private updateMarkerPosition()V
    .locals 4

    .line 730
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->markerLp:Landroid/view/WindowManager$LayoutParams;

    if-nez v0, :cond_0

    .line 731
    return-void

    .line 733
    :cond_0
    iget v0, p0, Lcom/termux/app/ux/UxClickOverlay;->markerX:I

    if-ltz v0, :cond_1

    iget v0, p0, Lcom/termux/app/ux/UxClickOverlay;->markerY:I

    if-gez v0, :cond_2

    .line 734
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->ctx:Landroid/content/Context;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickOverlay;->realScreenSize(Landroid/content/Context;)[I

    move-result-object v0

    .line 735
    const/4 v1, 0x0

    aget v1, v0, v1

    const/high16 v2, 0x42a00000    # 80.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v2

    sub-int/2addr v1, v2

    iput v1, p0, Lcom/termux/app/ux/UxClickOverlay;->markerX:I

    .line 736
    const/4 v1, 0x1

    aget v0, v0, v1

    div-int/lit8 v0, v0, 0x3

    iput v0, p0, Lcom/termux/app/ux/UxClickOverlay;->markerY:I

    .line 740
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->host:Lcom/termux/app/ux/UxClickOverlay$Host;

    iget v1, p0, Lcom/termux/app/ux/UxClickOverlay;->markerX:I

    iget v2, p0, Lcom/termux/app/ux/UxClickOverlay;->markerY:I

    invoke-interface {v0, v1, v2}, Lcom/termux/app/ux/UxClickOverlay$Host;->onMarkerMoved(II)V

    .line 742
    :cond_2
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->markerLp:Landroid/view/WindowManager$LayoutParams;

    iget v1, p0, Lcom/termux/app/ux/UxClickOverlay;->markerX:I

    const/high16 v2, 0x41b80000    # 23.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v3

    sub-int/2addr v1, v3

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 743
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->markerLp:Landroid/view/WindowManager$LayoutParams;

    iget v1, p0, Lcom/termux/app/ux/UxClickOverlay;->markerY:I

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v2

    sub-int/2addr v1, v2

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 744
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickOverlay;->clampMarker()V

    .line 745
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->marker:Landroid/view/View;

    iget-object v1, p0, Lcom/termux/app/ux/UxClickOverlay;->markerLp:Landroid/view/WindowManager$LayoutParams;

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxClickOverlay;->safeUpdate(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;)V

    .line 746
    return-void
.end method


# virtual methods
.method public applySettings(JZZIJ)V
    .locals 0

    .line 479
    iput-wide p1, p0, Lcom/termux/app/ux/UxClickOverlay;->intervalMs:J

    .line 480
    iput-boolean p3, p0, Lcom/termux/app/ux/UxClickOverlay;->unitIsMs:Z

    .line 481
    iput-boolean p4, p0, Lcom/termux/app/ux/UxClickOverlay;->loopForever:Z

    .line 482
    iput p5, p0, Lcom/termux/app/ux/UxClickOverlay;->loopCount:I

    .line 483
    iput-wide p6, p0, Lcom/termux/app/ux/UxClickOverlay;->selectedId:J

    .line 484
    iget-object p1, p0, Lcom/termux/app/ux/UxClickOverlay;->intervalInput:Landroid/widget/EditText;

    if-eqz p1, :cond_0

    .line 485
    iget-object p1, p0, Lcom/termux/app/ux/UxClickOverlay;->intervalInput:Landroid/widget/EditText;

    invoke-direct {p0}, Lcom/termux/app/ux/UxClickOverlay;->formatInterval()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 487
    :cond_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickOverlay;->refreshUnitLabel()V

    .line 488
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickOverlay;->refreshLoopLabel()V

    .line 489
    iget-object p1, p0, Lcom/termux/app/ux/UxClickOverlay;->countInput:Landroid/widget/EditText;

    if-eqz p1, :cond_1

    .line 490
    iget-object p1, p0, Lcom/termux/app/ux/UxClickOverlay;->countInput:Landroid/widget/EditText;

    invoke-static {p5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 492
    :cond_1
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickOverlay;->refreshConfigChips()V

    .line 493
    return-void
.end method

.method public getLastError()Ljava/lang/String;
    .locals 1

    .line 423
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->lastError:Ljava/lang/String;

    return-object v0
.end method

.method public getMarkerX()I
    .locals 1

    .line 467
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickOverlay;->adaptMarkerToScreen()V

    .line 468
    iget v0, p0, Lcom/termux/app/ux/UxClickOverlay;->markerX:I

    return v0
.end method

.method public getMarkerY()I
    .locals 1

    .line 472
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickOverlay;->adaptMarkerToScreen()V

    .line 473
    iget v0, p0, Lcom/termux/app/ux/UxClickOverlay;->markerY:I

    return v0
.end method

.method public getMode()I
    .locals 1

    .line 1494
    iget v0, p0, Lcom/termux/app/ux/UxClickOverlay;->mode:I

    return v0
.end method

.method public hide()V
    .locals 2

    .line 435
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickOverlay;->unregisterDisplayWatcher()V

    .line 439
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickOverlay;->hideKeyboard()V

    .line 440
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickOverlay;->releaseKeyboard()V

    .line 441
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->marker:Landroid/view/View;

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxClickOverlay;->removeWindow(Landroid/view/View;)V

    .line 442
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->marker:Landroid/view/View;

    .line 443
    iput-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->markerLp:Landroid/view/WindowManager$LayoutParams;

    .line 444
    iget-object v1, p0, Lcom/termux/app/ux/UxClickOverlay;->menu:Landroid/view/View;

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxClickOverlay;->removeWindow(Landroid/view/View;)V

    .line 445
    iput-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->menu:Landroid/view/View;

    .line 446
    iput-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->menuLp:Landroid/view/WindowManager$LayoutParams;

    .line 447
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxClickOverlay;->menuExpanded:Z

    .line 448
    iput-boolean v0, p0, Lcom/termux/app/ux/UxClickOverlay;->editing:Z

    .line 449
    iput-boolean v0, p0, Lcom/termux/app/ux/UxClickOverlay;->markerTouchThrough:Z

    .line 450
    iput-boolean v0, p0, Lcom/termux/app/ux/UxClickOverlay;->menuTouchThrough:Z

    .line 451
    return-void
.end method

.method public isMenuTouchThrough()Z
    .locals 1

    .line 593
    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickOverlay;->menuTouchThrough:Z

    return v0
.end method

.method public isTouchThrough()Z
    .locals 1

    .line 588
    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickOverlay;->markerTouchThrough:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickOverlay;->menuTouchThrough:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isVisible()Z
    .locals 1

    .line 455
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->marker:Landroid/view/View;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->marker:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-nez v0, :cond_1

    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->menu:Landroid/view/View;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->menu:Landroid/view/View;

    .line 456
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_2

    :cond_1
    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    .line 455
    :goto_0
    return v0
.end method

.method public setMarkerPosition(II)V
    .locals 0

    .line 461
    iput p1, p0, Lcom/termux/app/ux/UxClickOverlay;->markerX:I

    .line 462
    iput p2, p0, Lcom/termux/app/ux/UxClickOverlay;->markerY:I

    .line 463
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickOverlay;->updateMarkerPosition()V

    .line 464
    return-void
.end method

.method public setMarkerTouchThrough(Z)V
    .locals 0

    .line 560
    iput-boolean p1, p0, Lcom/termux/app/ux/UxClickOverlay;->markerTouchThrough:Z

    .line 561
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickOverlay;->applyMarkerFlags()V

    .line 562
    return-void
.end method

.method public setMarkerVisible(Z)V
    .locals 0

    .line 1459
    iput-boolean p1, p0, Lcom/termux/app/ux/UxClickOverlay;->markerShown:Z

    .line 1460
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickOverlay;->applyMode()V

    .line 1461
    return-void
.end method

.method public setMenuTouchThrough(Z)V
    .locals 0

    .line 571
    iput-boolean p1, p0, Lcom/termux/app/ux/UxClickOverlay;->menuTouchThrough:Z

    .line 572
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickOverlay;->applyMenuFlags()V

    .line 573
    return-void
.end method

.method public setMode(I)V
    .locals 1

    .line 1488
    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput v0, p0, Lcom/termux/app/ux/UxClickOverlay;->mode:I

    .line 1489
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickOverlay;->applyMode()V

    .line 1490
    return-void
.end method

.method public setRunning(Z)V
    .locals 2

    .line 540
    iput-boolean p1, p0, Lcom/termux/app/ux/UxClickOverlay;->running:Z

    .line 541
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickOverlay;->refreshRunLabel()V

    .line 542
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->statusLine:Landroid/widget/TextView;

    if-eqz v0, :cond_2

    .line 543
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->statusLine:Landroid/widget/TextView;

    if-eqz p1, :cond_0

    const-string v1, "\u8fd0\u884c\u4e2d"

    goto :goto_0

    :cond_0
    const-string v1, ""

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 544
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->statusLine:Landroid/widget/TextView;

    if-eqz p1, :cond_1

    const v1, -0x94cb

    goto :goto_1

    :cond_1
    const v1, -0x757576

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 549
    :cond_2
    invoke-virtual {p0, p1}, Lcom/termux/app/ux/UxClickOverlay;->setMarkerTouchThrough(Z)V

    .line 552
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/termux/app/ux/UxClickOverlay;->setMenuTouchThrough(Z)V

    .line 553
    if-eqz p1, :cond_3

    .line 554
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickOverlay;->collapseMenu()V

    .line 556
    :cond_3
    return-void
.end method

.method public setScripts(Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/termux/app/ux/UxClickStore$Script;",
            ">;)V"
        }
    .end annotation

    .line 519
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->configRow:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    .line 520
    return-void

    .line 522
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->configRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 523
    if-eqz p1, :cond_3

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    .line 533
    :cond_1
    const/4 v0, 0x0

    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 534
    iget-object v1, p0, Lcom/termux/app/ux/UxClickOverlay;->configRow:Landroid/widget/LinearLayout;

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/termux/app/ux/UxClickStore$Script;

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxClickOverlay;->configChip(Lcom/termux/app/ux/UxClickStore$Script;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 533
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 536
    :cond_2
    return-void

    .line 524
    :cond_3
    :goto_1
    new-instance p1, Landroid/widget/TextView;

    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->ctx:Landroid/content/Context;

    invoke-direct {p1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 525
    const-string v0, "\u6682\u65e0\u914d\u7f6e\uff0c\u5148\u5f55\u5236\u4e00\u4e2a"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 526
    const/high16 v0, 0x41280000    # 10.5f

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 527
    const v0, -0x75000001

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 528
    const/4 v0, 0x0

    const v1, 0x3f933333    # 1.15f

    invoke-virtual {p1, v0, v1}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 529
    const/high16 v0, 0x40000000    # 2.0f

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v1

    const/high16 v2, 0x40c00000    # 6.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v2

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v3

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v0

    invoke-virtual {p1, v1, v2, v3, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 530
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->configRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 531
    return-void
.end method

.method public setStatus(Ljava/lang/String;)V
    .locals 1

    .line 626
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->statusLine:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 627
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->statusLine:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 629
    :cond_0
    return-void
.end method

.method public setTouchThrough(Z)V
    .locals 0

    .line 580
    iput-boolean p1, p0, Lcom/termux/app/ux/UxClickOverlay;->markerTouchThrough:Z

    .line 581
    iput-boolean p1, p0, Lcom/termux/app/ux/UxClickOverlay;->menuTouchThrough:Z

    .line 582
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickOverlay;->applyMarkerFlags()V

    .line 583
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickOverlay;->applyMenuFlags()V

    .line 584
    return-void
.end method

.method public show(II)Z
    .locals 1

    .line 389
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/termux/app/ux/UxClickOverlay;->lastError:Ljava/lang/String;

    .line 390
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickOverlay;->registerDisplayWatcher()V

    .line 391
    if-ltz p1, :cond_0

    if-ltz p2, :cond_0

    .line 392
    iput p1, p0, Lcom/termux/app/ux/UxClickOverlay;->markerX:I

    .line 393
    iput p2, p0, Lcom/termux/app/ux/UxClickOverlay;->markerY:I

    .line 395
    :cond_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickOverlay;->adaptMarkerToScreen()V

    .line 399
    :try_start_0
    iget-object p1, p0, Lcom/termux/app/ux/UxClickOverlay;->marker:Landroid/view/View;

    if-nez p1, :cond_1

    iget p1, p0, Lcom/termux/app/ux/UxClickOverlay;->mode:I

    if-nez p1, :cond_1

    iget-boolean p1, p0, Lcom/termux/app/ux/UxClickOverlay;->markerShown:Z

    if-eqz p1, :cond_1

    .line 400
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickOverlay;->buildMarker()V

    .line 402
    :cond_1
    iget-object p1, p0, Lcom/termux/app/ux/UxClickOverlay;->menu:Landroid/view/View;

    if-nez p1, :cond_2

    .line 403
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickOverlay;->buildMenu()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 411
    :cond_2
    nop

    .line 412
    iget-object p1, p0, Lcom/termux/app/ux/UxClickOverlay;->marker:Landroid/view/View;

    if-eqz p1, :cond_3

    .line 413
    invoke-direct {p0}, Lcom/termux/app/ux/UxClickOverlay;->updateMarkerPosition()V

    .line 415
    :cond_3
    invoke-virtual {p0}, Lcom/termux/app/ux/UxClickOverlay;->isVisible()Z

    move-result p1

    if-nez p1, :cond_4

    .line 416
    const-string p1, "\u7a97\u53e3\u6ca1\u6709\u771f\u6b63\u6dfb\u52a0\u5230\u5c4f\u5e55\u4e0a"

    iput-object p1, p0, Lcom/termux/app/ux/UxClickOverlay;->lastError:Ljava/lang/String;

    .line 418
    :cond_4
    invoke-virtual {p0}, Lcom/termux/app/ux/UxClickOverlay;->isVisible()Z

    move-result p1

    return p1

    .line 405
    :catchall_0
    move-exception p1

    .line 408
    const-string p2, "UxClickOverlay"

    const-string v0, "build failed"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 409
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxClickOverlay;->describe(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/termux/app/ux/UxClickOverlay;->lastError:Ljava/lang/String;

    .line 410
    invoke-virtual {p0}, Lcom/termux/app/ux/UxClickOverlay;->isVisible()Z

    move-result p1

    return p1
.end method

.method public showNamePrompt(Ljava/lang/String;Lcom/termux/app/ux/UxClickOverlay$NameListener;)V
    .locals 16

    .line 1529
    move-object/from16 v1, p0

    move-object/from16 v0, p2

    iget-object v2, v1, Lcom/termux/app/ux/UxClickOverlay;->nameWin:Landroid/view/View;

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    .line 1530
    iget-object v2, v1, Lcom/termux/app/ux/UxClickOverlay;->nameWin:Landroid/view/View;

    invoke-direct {v1, v2}, Lcom/termux/app/ux/UxClickOverlay;->removeWindow(Landroid/view/View;)V

    .line 1531
    iput-object v3, v1, Lcom/termux/app/ux/UxClickOverlay;->nameWin:Landroid/view/View;

    .line 1533
    :cond_0
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v4, v1, Lcom/termux/app/ux/UxClickOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v2, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1534
    const/4 v4, 0x1

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1535
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1536
    sget v6, Lcom/termux/app/ux/UxTokens;->SURFACE:I

    invoke-virtual {v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1537
    const/high16 v6, 0x41800000    # 16.0f

    invoke-direct {v1, v6}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {v5, v7}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1538
    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v1, v7}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v7

    sget v8, Lcom/termux/app/ux/UxTokens;->BORDER:I

    invoke-virtual {v5, v7, v8}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1539
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1540
    const/high16 v5, 0x40c00000    # 6.0f

    invoke-direct {v1, v5}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 1541
    invoke-direct {v1, v6}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v5

    const/high16 v7, 0x41600000    # 14.0f

    invoke-direct {v1, v7}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v8

    invoke-direct {v1, v6}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v9

    invoke-direct {v1, v7}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v10

    invoke-virtual {v2, v5, v8, v9, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1543
    new-instance v5, Landroid/widget/TextView;

    iget-object v8, v1, Lcom/termux/app/ux/UxClickOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v5, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1544
    const-string v8, "\u4fdd\u5b58\u914d\u7f6e"

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1545
    const/high16 v8, 0x41700000    # 15.0f

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1546
    const-string v8, "sans-serif-medium"

    const/4 v9, 0x0

    invoke-static {v8, v9}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v10

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1547
    const v10, -0xf5f5f6

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1548
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1550
    new-instance v5, Landroid/widget/TextView;

    iget-object v10, v1, Lcom/termux/app/ux/UxClickOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v5, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1551
    const-string v10, "\u7ed9\u8fd9\u4e2a\u914d\u7f6e\u8d77\u4e2a\u540d\u5b57"

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1552
    const/high16 v10, 0x41400000    # 12.0f

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1553
    sget v11, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-virtual {v5, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1554
    const/high16 v11, 0x40400000    # 3.0f

    invoke-direct {v1, v11}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v11

    const/high16 v12, 0x41100000    # 9.0f

    invoke-direct {v1, v12}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v13

    invoke-virtual {v5, v9, v11, v9, v13}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1555
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1557
    new-instance v5, Landroid/widget/EditText;

    iget-object v11, v1, Lcom/termux/app/ux/UxClickOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v5, v11}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v5, v1, Lcom/termux/app/ux/UxClickOverlay;->nameInput:Landroid/widget/EditText;

    .line 1558
    iget-object v5, v1, Lcom/termux/app/ux/UxClickOverlay;->nameInput:Landroid/widget/EditText;

    invoke-virtual {v5, v4}, Landroid/widget/EditText;->setInputType(I)V

    .line 1559
    iget-object v5, v1, Lcom/termux/app/ux/UxClickOverlay;->nameInput:Landroid/widget/EditText;

    invoke-virtual {v5, v7}, Landroid/widget/EditText;->setTextSize(F)V

    .line 1560
    iget-object v5, v1, Lcom/termux/app/ux/UxClickOverlay;->nameInput:Landroid/widget/EditText;

    sget v7, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-virtual {v5, v7}, Landroid/widget/EditText;->setTextColor(I)V

    .line 1561
    iget-object v5, v1, Lcom/termux/app/ux/UxClickOverlay;->nameInput:Landroid/widget/EditText;

    sget v7, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-virtual {v5, v7}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 1562
    iget-object v5, v1, Lcom/termux/app/ux/UxClickOverlay;->nameInput:Landroid/widget/EditText;

    invoke-virtual {v5, v4}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 1563
    iget-object v4, v1, Lcom/termux/app/ux/UxClickOverlay;->nameInput:Landroid/widget/EditText;

    const-string v5, "\u4f8b\u5982\uff1a\u7b7e\u5230\u6d41\u7a0b"

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 1564
    iget-object v4, v1, Lcom/termux/app/ux/UxClickOverlay;->nameInput:Landroid/widget/EditText;

    iget-object v5, v1, Lcom/termux/app/ux/UxClickOverlay;->ctx:Landroid/content/Context;

    invoke-static {v5}, Lcom/termux/app/ux/UxTokens;->field(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1565
    iget-object v4, v1, Lcom/termux/app/ux/UxClickOverlay;->nameInput:Landroid/widget/EditText;

    invoke-direct {v1, v10}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v5

    invoke-direct {v1, v12}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v7

    invoke-direct {v1, v10}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v11

    invoke-direct {v1, v12}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v13

    invoke-virtual {v4, v5, v7, v11, v13}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 1566
    iget-object v4, v1, Lcom/termux/app/ux/UxClickOverlay;->nameInput:Landroid/widget/EditText;

    move-object/from16 v5, p1

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1567
    iget-object v4, v1, Lcom/termux/app/ux/UxClickOverlay;->nameInput:Landroid/widget/EditText;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setSelection(I)V

    .line 1568
    iget-object v4, v1, Lcom/termux/app/ux/UxClickOverlay;->nameInput:Landroid/widget/EditText;

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1570
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v5, v1, Lcom/termux/app/ux/UxClickOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1571
    invoke-virtual {v4, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1572
    const v5, 0x800005

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1573
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x1

    const/4 v11, -0x2

    invoke-direct {v5, v7, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1574
    invoke-direct {v1, v10}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v10

    iput v10, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1575
    invoke-virtual {v2, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1577
    new-instance v5, Landroid/widget/TextView;

    iget-object v10, v1, Lcom/termux/app/ux/UxClickOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v5, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1578
    const-string v10, "\u53d6\u6d88"

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1579
    const/high16 v10, 0x41500000    # 13.0f

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1580
    const v13, -0x757576

    invoke-virtual {v5, v13}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1581
    const/16 v13, 0x11

    invoke-virtual {v5, v13}, Landroid/widget/TextView;->setGravity(I)V

    .line 1582
    const v14, -0x111112

    const/16 v15, 0xa

    invoke-direct {v1, v14, v15, v9}, Lcom/termux/app/ux/UxClickOverlay;->round(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v14

    invoke-virtual {v5, v14}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1583
    invoke-direct {v1, v6}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v14

    invoke-direct {v1, v12}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v3

    invoke-direct {v1, v6}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v11

    invoke-direct {v1, v12}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v6

    invoke-virtual {v5, v14, v3, v11, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1584
    new-instance v3, Lcom/termux/app/ux/UxClickOverlay$18;

    invoke-direct {v3, v1, v0}, Lcom/termux/app/ux/UxClickOverlay$18;-><init>(Lcom/termux/app/ux/UxClickOverlay;Lcom/termux/app/ux/UxClickOverlay$NameListener;)V

    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1591
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1593
    new-instance v3, Landroid/widget/TextView;

    iget-object v5, v1, Lcom/termux/app/ux/UxClickOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v3, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1594
    const-string v5, "\u4fdd\u5b58"

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1595
    invoke-virtual {v3, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1596
    invoke-static {v8, v9}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1597
    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1598
    invoke-virtual {v3, v13}, Landroid/widget/TextView;->setGravity(I)V

    .line 1599
    sget v5, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-direct {v1, v5, v15, v9}, Lcom/termux/app/ux/UxClickOverlay;->round(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1600
    const/high16 v5, 0x41800000    # 16.0f

    invoke-direct {v1, v5}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v6

    invoke-direct {v1, v12}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v7

    invoke-direct {v1, v5}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v5

    invoke-direct {v1, v12}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v8

    invoke-virtual {v3, v6, v7, v5, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1601
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v5, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1602
    const/high16 v6, 0x41000000    # 8.0f

    invoke-direct {v1, v6}, Lcom/termux/app/ux/UxClickOverlay;->dp(F)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1603
    invoke-virtual {v4, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1604
    new-instance v4, Lcom/termux/app/ux/UxClickOverlay$19;

    invoke-direct {v4, v1, v0}, Lcom/termux/app/ux/UxClickOverlay$19;-><init>(Lcom/termux/app/ux/UxClickOverlay;Lcom/termux/app/ux/UxClickOverlay$NameListener;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1613
    new-instance v5, Landroid/view/WindowManager$LayoutParams;

    invoke-static {}, Lcom/termux/app/ux/UxClickOverlay;->overlayType()I

    move-result v8

    const/16 v9, 0x120

    const/4 v10, -0x3

    const/4 v6, -0x2

    const/4 v7, -0x2

    invoke-direct/range {v5 .. v10}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 1619
    iput v13, v5, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 1620
    const/4 v0, 0x5

    iput v0, v5, Landroid/view/WindowManager$LayoutParams;->softInputMode:I

    .line 1622
    iput-object v2, v1, Lcom/termux/app/ux/UxClickOverlay;->nameWin:Landroid/view/View;

    .line 1624
    :try_start_0
    iget-object v0, v1, Lcom/termux/app/ux/UxClickOverlay;->wm:Landroid/view/WindowManager;

    invoke-interface {v0, v2, v5}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1625
    iget-object v0, v1, Lcom/termux/app/ux/UxClickOverlay;->nameInput:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    .line 1626
    iget-object v0, v1, Lcom/termux/app/ux/UxClickOverlay;->nameInput:Landroid/widget/EditText;

    invoke-direct {v1, v0}, Lcom/termux/app/ux/UxClickOverlay;->raiseKeyboard(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1629
    goto :goto_0

    .line 1627
    :catchall_0
    move-exception v0

    .line 1628
    const/4 v2, 0x0

    iput-object v2, v1, Lcom/termux/app/ux/UxClickOverlay;->nameWin:Landroid/view/View;

    .line 1630
    :goto_0
    return-void
.end method
