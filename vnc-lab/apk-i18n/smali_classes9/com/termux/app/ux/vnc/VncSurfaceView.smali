.class public Lcom/termux/app/ux/vnc/VncSurfaceView;
.super Landroid/view/SurfaceView;
.source "VncSurfaceView.java"

# interfaces
.implements Landroid/view/SurfaceHolder$Callback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/termux/app/ux/vnc/VncSurfaceView$Listener;,
        Lcom/termux/app/ux/vnc/VncSurfaceView$IOExceptionSafe;
    }
.end annotation


# static fields
.field private static final BIG_ENDIAN:Z = false

.field private static final BITS_PER_PIXEL:I = 0x20

.field private static final BLUE_MAX:I = 0xff

.field private static final BLUE_SHIFT:I = 0x0

.field private static final DEPTH:I = 0x18

.field private static final GREEN_MAX:I = 0xff

.field private static final GREEN_SHIFT:I = 0x8

.field private static final LONG_PRESS_MS:J = 0x1f4L

.field private static final RED_MAX:I = 0xff

.field private static final RED_SHIFT:I = 0x10

.field private static final TAG:Ljava/lang/String; = "VncSurfaceView"

.field private static final TAP_SLOP:F = 12.0f

.field private static final TRUE_COLOUR:Z = true


# instance fields
.field private activePointerId:I

.field private final bitmapCanvas:Landroid/graphics/Canvas;

.field private final bitmapPaint:Landroid/graphics/Paint;

.field private currentButtons:I

.field private downX:F

.field private downY:F

.field private drawOffsetX:F

.field private drawOffsetY:F

.field private drawScale:F

.field private fbHeight:I

.field private final fbLock:Ljava/lang/Object;

.field private fbWidth:I

.field private framebuffer:Landroid/graphics/Bitmap;

.field private host:Ljava/lang/String;

.field private inputHandler:Landroid/os/Handler;

.field private inputThread:Landroid/os/HandlerThread;

.field private lastEnterSentAt:J

.field private volatile lastPointerX:I

.field private volatile lastPointerY:I

.field private lastX:F

.field private lastY:F

.field private listener:Lcom/termux/app/ux/vnc/VncSurfaceView$Listener;

.field private longPressFired:Z

.field private final longPressRunnable:Ljava/lang/Runnable;

.field private final mainHandler:Landroid/os/Handler;

.field private mouseDown:Z

.field private mouseMode:Z

.field private lastTouchX:F

.field private lastTouchY:F

.field private downStartX:F

.field private downStartY:F

.field private downMoved:Z

.field private tapPending:Z

.field private lastTapTime:J

.field private password:Ljava/lang/String;

.field private port:I

.field private rfb:Lcom/termux/app/ux/vnc/RfbProto;

.field private final rfbLock:Ljava/lang/Object;

.field private volatile running:Z

.field private worker:Ljava/lang/Thread;


# direct methods
.method public static synthetic $r8$lambda$aFYWk3aYsfqplzbzuERN11lU5so(Lcom/termux/app/ux/vnc/VncSurfaceView;)V
    .locals 0

    invoke-direct {p0}, Lcom/termux/app/ux/vnc/VncSurfaceView;->performLongPressClick()V

    return-void
.end method

.method public static synthetic $r8$lambda$gY9YajwFOMcqtJ_AUaAgd2ZNl-U(Lcom/termux/app/ux/vnc/VncSurfaceView;)V
    .locals 0

    invoke-direct {p0}, Lcom/termux/app/ux/vnc/VncSurfaceView;->drawFrame()V

    return-void
.end method

.method public static synthetic $r8$lambda$mStNLlrC70f8YVQwdgL7lSO3VyM(Lcom/termux/app/ux/vnc/VncSurfaceView;)V
    .locals 0

    invoke-direct {p0}, Lcom/termux/app/ux/vnc/VncSurfaceView;->runConnection()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;

    .line 95
    invoke-direct {p0, p1}, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;)V

    .line 51
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->mainHandler:Landroid/os/Handler;

    .line 54
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->rfbLock:Ljava/lang/Object;

    .line 66
    new-instance v0, Landroid/graphics/Canvas;

    invoke-direct {v0}, Landroid/graphics/Canvas;-><init>()V

    iput-object v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->bitmapCanvas:Landroid/graphics/Canvas;

    .line 67
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->bitmapPaint:Landroid/graphics/Paint;

    .line 68
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->fbLock:Ljava/lang/Object;

    .line 81
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->drawScale:F

    const/4 v0, 0x0

    iput v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->drawOffsetX:F

    iput v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->drawOffsetY:F

    .line 86
    const/4 v0, -0x1

    iput v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->activePointerId:I

    .line 92
    new-instance v0, Lcom/termux/app/ux/vnc/VncSurfaceView$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/vnc/VncSurfaceView$$ExternalSyntheticLambda6;-><init>(Lcom/termux/app/ux/vnc/VncSurfaceView;)V

    iput-object v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->longPressRunnable:Ljava/lang/Runnable;

    .line 96
    invoke-direct {p0}, Lcom/termux/app/ux/vnc/VncSurfaceView;->init()V

    .line 97
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .line 100
    invoke-direct {p0, p1, p2}, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 51
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->mainHandler:Landroid/os/Handler;

    .line 54
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->rfbLock:Ljava/lang/Object;

    .line 66
    new-instance v0, Landroid/graphics/Canvas;

    invoke-direct {v0}, Landroid/graphics/Canvas;-><init>()V

    iput-object v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->bitmapCanvas:Landroid/graphics/Canvas;

    .line 67
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->bitmapPaint:Landroid/graphics/Paint;

    .line 68
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->fbLock:Ljava/lang/Object;

    .line 81
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->drawScale:F

    const/4 v0, 0x0

    iput v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->drawOffsetX:F

    iput v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->drawOffsetY:F

    .line 86
    const/4 v0, -0x1

    iput v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->activePointerId:I

    .line 92
    new-instance v0, Lcom/termux/app/ux/vnc/VncSurfaceView$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/vnc/VncSurfaceView$$ExternalSyntheticLambda6;-><init>(Lcom/termux/app/ux/vnc/VncSurfaceView;)V

    iput-object v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->longPressRunnable:Ljava/lang/Runnable;

    .line 101
    invoke-direct {p0}, Lcom/termux/app/ux/vnc/VncSurfaceView;->init()V

    .line 102
    return-void
.end method

.method static synthetic access$000(Lcom/termux/app/ux/vnc/VncSurfaceView;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/termux/app/ux/vnc/VncSurfaceView;
    .param p1, "x1"    # Ljava/lang/String;

    .line 41
    invoke-direct {p0, p1}, Lcom/termux/app/ux/vnc/VncSurfaceView;->sendText(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$100(Lcom/termux/app/ux/vnc/VncSurfaceView;)V
    .locals 0
    .param p0, "x0"    # Lcom/termux/app/ux/vnc/VncSurfaceView;

    .line 41
    invoke-direct {p0}, Lcom/termux/app/ux/vnc/VncSurfaceView;->sendEnterOnce()V

    return-void
.end method

.method static synthetic access$200(Lcom/termux/app/ux/vnc/VncSurfaceView;I)V
    .locals 0
    .param p0, "x0"    # Lcom/termux/app/ux/vnc/VncSurfaceView;
    .param p1, "x1"    # I

    .line 41
    invoke-direct {p0, p1}, Lcom/termux/app/ux/vnc/VncSurfaceView;->sendKeySym(I)V

    return-void
.end method

.method private cancelVncLongPress()V
    .locals 2

    .line 417
    iget-object v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->mainHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->longPressRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 418
    return-void
.end method

.method private decodeRaw(Lcom/termux/app/ux/vnc/RfbProto;IIII)V
    .locals 13
    .param p1, "proto"    # Lcom/termux/app/ux/vnc/RfbProto;
    .param p2, "x"    # I
    .param p3, "y"    # I
    .param p4, "w"    # I
    .param p5, "h"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 273
    move/from16 v3, p4

    move/from16 v8, p5

    if-lez v3, :cond_5

    if-gtz v8, :cond_0

    goto :goto_2

    .line 274
    :cond_0
    new-array v1, v3, [I

    .line 275
    .local v1, "pixels":[I
    mul-int/lit8 v0, v3, 0x4

    new-array v9, v0, [B

    .line 276
    .local v9, "row":[B
    iget-object v10, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->fbLock:Ljava/lang/Object;

    monitor-enter v10

    .line 277
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->framebuffer:Landroid/graphics/Bitmap;

    if-nez v0, :cond_1

    monitor-exit v10

    return-void

    .line 278
    :cond_1
    const/4 v0, 0x0

    move v11, v0

    .local v11, "rowIdx":I
    :goto_0
    if-ge v11, v8, :cond_4

    .line 279
    mul-int/lit8 v0, v3, 0x4

    const/4 v2, 0x0

    invoke-virtual {p1, v9, v2, v0}, Lcom/termux/app/ux/vnc/RfbProto;->readFully([BII)V

    .line 280
    const/4 v0, 0x0

    .local v0, "col":I
    :goto_1
    if-ge v0, v3, :cond_2

    .line 281
    mul-int/lit8 v2, v0, 0x4

    .line 282
    .local v2, "o":I
    aget-byte v4, v9, v2

    and-int/lit16 v4, v4, 0xff

    .line 283
    .local v4, "b":I
    add-int/lit8 v5, v2, 0x1

    aget-byte v5, v9, v5

    and-int/lit16 v5, v5, 0xff

    .line 284
    .local v5, "g":I
    add-int/lit8 v6, v2, 0x2

    aget-byte v6, v9, v6

    and-int/lit16 v6, v6, 0xff

    .line 285
    .local v6, "r":I
    shl-int/lit8 v7, v6, 0x10

    const/high16 v12, -0x1000000

    or-int/2addr v7, v12

    shl-int/lit8 v12, v5, 0x8

    or-int/2addr v7, v12

    or-int/2addr v7, v4

    aput v7, v1, v0

    .line 280
    .end local v2    # "o":I
    .end local v4    # "b":I
    .end local v5    # "g":I
    .end local v6    # "r":I
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 287
    .end local v0    # "col":I
    :cond_2
    add-int v5, p3, v11

    .line 288
    .local v5, "py":I
    if-ltz v5, :cond_3

    iget v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->fbHeight:I

    if-ge v5, v0, :cond_3

    iget-object v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->framebuffer:Landroid/graphics/Bitmap;

    const/4 v2, 0x0

    const/4 v7, 0x1

    move/from16 v6, p4

    move v4, p2

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 278
    .end local v5    # "py":I
    :cond_3
    add-int/lit8 v11, v11, 0x1

    move/from16 v3, p4

    goto :goto_0

    .line 290
    .end local v11    # "rowIdx":I
    :cond_4
    monitor-exit v10

    .line 291
    return-void

    .line 290
    :catchall_0
    move-exception v0

    monitor-exit v10
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    .line 273
    .end local v1    # "pixels":[I
    .end local v9    # "row":[B
    :cond_5
    :goto_2
    return-void
.end method

.method private drawMousePointer(Landroid/graphics/Canvas;)V
    .locals 5
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    iget v1, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->lastPointerX:I

    int-to-float v1, v1

    iget v2, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->drawScale:F

    mul-float/2addr v1, v2

    iget v2, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->drawOffsetX:F

    add-float/2addr v1, v2

    iget v2, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->lastPointerY:I

    int-to-float v2, v2

    iget v3, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->drawScale:F

    mul-float/2addr v2, v3

    iget v3, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->drawOffsetY:F

    add-float/2addr v2, v3

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    const v4, -0x1000000

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v3, 0x41c80000    # 25.0f

    invoke-virtual {p1, v1, v2, v3, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const v4, -0x1

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v3, 0x41a00000    # 20.0f

    invoke-virtual {p1, v1, v2, v3, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const v4, -0x1000000

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v3, 0x40e00000    # 7.0f

    invoke-virtual {p1, v1, v2, v3, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void
.end method

.method private drawFrame()V
    .locals 14

    .line 310
    invoke-virtual {p0}, Lcom/termux/app/ux/vnc/VncSurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    .line 311
    .local v0, "holder":Landroid/view/SurfaceHolder;
    if-nez v0, :cond_0

    return-void

    .line 312
    :cond_0
    const/4 v1, 0x0

    .line 314
    .local v1, "canvas":Landroid/graphics/Canvas;
    :try_start_0
    invoke-interface {v0}, Landroid/view/SurfaceHolder;->lockCanvas()Landroid/graphics/Canvas;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    move-object v1, v2

    .line 315
    if-nez v1, :cond_2

    .line 334
    if-eqz v1, :cond_1

    .line 335
    :try_start_1
    invoke-interface {v0, v1}, Landroid/view/SurfaceHolder;->unlockCanvasAndPost(Landroid/graphics/Canvas;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    .line 315
    :cond_1
    :goto_0
    return-void

    .line 316
    :cond_2
    const v2, -0xefefec

    :try_start_2
    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 317
    iget-object v2, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->fbLock:Ljava/lang/Object;

    monitor-enter v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_5

    .line 318
    :try_start_3
    iget-object v3, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->framebuffer:Landroid/graphics/Bitmap;

    if-nez v3, :cond_4

    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    .line 334
    if-eqz v1, :cond_3

    .line 335
    :try_start_4
    invoke-interface {v0, v1}, Landroid/view/SurfaceHolder;->unlockCanvasAndPost(Landroid/graphics/Canvas;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v2

    .line 318
    :cond_3
    :goto_1
    return-void

    .line 319
    :cond_4
    :try_start_5
    invoke-virtual {p0}, Lcom/termux/app/ux/vnc/VncSurfaceView;->getWidth()I

    move-result v3

    .local v3, "vw":I
    invoke-virtual {p0}, Lcom/termux/app/ux/vnc/VncSurfaceView;->getHeight()I

    move-result v4

    .line 320
    .local v4, "vh":I
    if-lez v3, :cond_6

    if-lez v4, :cond_6

    iget v5, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->fbWidth:I

    if-lez v5, :cond_6

    iget v5, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->fbHeight:I

    if-gtz v5, :cond_5

    goto :goto_3

    .line 323
    :cond_5
    int-to-float v5, v3

    iget v6, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->fbWidth:I

    int-to-float v6, v6

    div-float/2addr v5, v6

    int-to-float v6, v4

    iget v7, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->fbHeight:I

    int-to-float v7, v7

    div-float/2addr v6, v7

    invoke-static {v5, v6}, Ljava/lang/Math;->min(FF)F

    move-result v5

    iput v5, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->drawScale:F

    .line 324
    int-to-float v5, v3

    iget v6, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->fbWidth:I

    int-to-float v6, v6

    iget v7, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->drawScale:F

    mul-float v6, v6, v7

    sub-float/2addr v5, v6

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    iput v5, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->drawOffsetX:F

    .line 325
    int-to-float v5, v4

    iget v7, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->fbHeight:I

    int-to-float v7, v7

    iget v8, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->drawScale:F

    mul-float v7, v7, v8

    sub-float/2addr v5, v7

    div-float/2addr v5, v6

    iput v5, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->drawOffsetY:F

    .line 326
    new-instance v5, Landroid/graphics/Rect;

    iget v6, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->drawOffsetX:F

    float-to-int v6, v6

    iget v7, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->drawOffsetY:F

    float-to-int v7, v7

    iget v8, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->drawOffsetX:F

    iget v9, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->fbWidth:I

    int-to-float v9, v9

    iget v10, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->drawScale:F

    mul-float v9, v9, v10

    add-float/2addr v8, v9

    float-to-int v8, v8

    iget v9, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->drawOffsetY:F

    iget v10, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->fbHeight:I

    int-to-float v10, v10

    iget v11, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->drawScale:F

    mul-float v10, v10, v11

    add-float/2addr v9, v10

    float-to-int v9, v9

    invoke-direct {v5, v6, v7, v8, v9}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 329
    .local v5, "dst":Landroid/graphics/Rect;
    iget-object v6, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->framebuffer:Landroid/graphics/Bitmap;

    iget-object v7, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->bitmapPaint:Landroid/graphics/Paint;

    const/4 v8, 0x0

    invoke-virtual {v1, v6, v8, v5, v7}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    iget-boolean v12, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->mouseMode:Z

    if-eqz v12, :no_ptr

    invoke-direct {p0, v1}, Lcom/termux/app/ux/vnc/VncSurfaceView;->drawMousePointer(Landroid/graphics/Canvas;)V

    :no_ptr

    .line 330
    .end local v3    # "vw":I
    .end local v4    # "vh":I
    .end local v5    # "dst":Landroid/graphics/Rect;
    monitor-exit v2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    .line 334
    if-eqz v1, :cond_8

    .line 335
    :goto_2
    :try_start_6
    invoke-interface {v0, v1}, Landroid/view/SurfaceHolder;->unlockCanvasAndPost(Landroid/graphics/Canvas;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    goto :goto_5

    :catchall_2
    move-exception v2

    goto :goto_5

    .line 320
    .restart local v3    # "vw":I
    .restart local v4    # "vh":I
    :cond_6
    :goto_3
    :try_start_7
    monitor-exit v2
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    .line 334
    if-eqz v1, :cond_7

    .line 335
    :try_start_8
    invoke-interface {v0, v1}, Landroid/view/SurfaceHolder;->unlockCanvasAndPost(Landroid/graphics/Canvas;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    goto :goto_4

    :catchall_3
    move-exception v2

    .line 320
    :cond_7
    :goto_4
    return-void

    .line 330
    .end local v3    # "vw":I
    .end local v4    # "vh":I
    :catchall_4
    move-exception v3

    :try_start_9
    monitor-exit v2
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    .end local v0    # "holder":Landroid/view/SurfaceHolder;
    .end local v1    # "canvas":Landroid/graphics/Canvas;
    :try_start_a
    throw v3
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    .line 331
    .restart local v0    # "holder":Landroid/view/SurfaceHolder;
    .restart local v1    # "canvas":Landroid/graphics/Canvas;
    :catchall_5
    move-exception v2

    .line 332
    .local v2, "t":Ljava/lang/Throwable;
    :try_start_b
    const-string v3, "VncSurfaceView"

    const-string v4, "drawFrame"

    invoke-static {v3, v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_6

    .line 334
    nop

    .end local v2    # "t":Ljava/lang/Throwable;
    if-eqz v1, :cond_8

    .line 335
    goto :goto_2

    .line 338
    :cond_8
    :goto_5
    return-void

    .line 334
    :catchall_6
    move-exception v2

    if-eqz v1, :cond_9

    .line 335
    :try_start_c
    invoke-interface {v0, v1}, Landroid/view/SurfaceHolder;->unlockCanvasAndPost(Landroid/graphics/Canvas;)V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_7

    goto :goto_6

    :catchall_7
    move-exception v3

    .line 337
    :cond_9
    :goto_6
    throw v2
.end method

.method private init()V
    .locals 3

    .line 105
    invoke-virtual {p0}, Lcom/termux/app/ux/vnc/VncSurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    invoke-interface {v0, p0}, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V

    .line 106
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/termux/app/ux/vnc/VncSurfaceView;->setFocusable(Z)V

    .line 107
    invoke-virtual {p0, v0}, Lcom/termux/app/ux/vnc/VncSurfaceView;->setFocusableInTouchMode(Z)V

    .line 108
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "vnc-input"

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    iput-object v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->inputThread:Landroid/os/HandlerThread;

    .line 109
    iget-object v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->inputThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 110
    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->inputThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->inputHandler:Landroid/os/Handler;

    .line 111
    return-void
.end method

.method private handleMouseTouch(Landroid/view/MotionEvent;)Z
    .locals 14
    .param p1, "event"    # Landroid/view/MotionEvent;

    invoke-virtual {p0}, Lcom/termux/app/ux/vnc/VncSurfaceView;->requestFocus()Z

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_down

    const/4 v2, 0x1

    if-eq v0, v2, :cond_up

    const/4 v2, 0x2

    if-eq v0, v2, :cond_move

    const/4 v2, 0x5

    if-eq v0, v2, :cond_ptr_down

    return v1

    :cond_down
    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getX(I)F

    move-result v3

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getY(I)F

    move-result v4

    iput v3, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->lastTouchX:F

    iput v4, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->lastTouchY:F

    iput v3, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->downStartX:F

    iput v4, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->downStartY:F

    iput-boolean v2, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->downMoved:Z

    iput-boolean v2, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->mouseDown:Z

    iput v2, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->activePointerId:I

    return v1

    :cond_up
    invoke-direct {p0}, Lcom/termux/app/ux/vnc/VncSurfaceView;->handleMouseTapUp()V

    return v1

    :cond_move
    iget v2, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->activePointerId:I

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v2

    if-ltz v2, :move_return

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getX(I)F

    move-result v3

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getY(I)F

    move-result v4

    iget v5, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->lastTouchX:F

    sub-float v5, v3, v5

    iget v6, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->lastTouchY:F

    sub-float v6, v4, v6

    iput v3, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->lastTouchX:F

    iput v4, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->lastTouchY:F

    iget-boolean v8, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->downMoved:Z

    if-nez v8, :slop_done

    iget v9, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->downStartX:F

    sub-float v9, v3, v9

    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v9

    const/high16 v10, 0x41400000    # 12.0f

    cmpl-float v9, v9, v10

    if-lez v9, :slop_y

    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->downMoved:Z

    goto :slop_done

    :slop_y
    iget v9, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->downStartY:F

    sub-float v9, v4, v9

    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v9

    cmpl-float v9, v9, v10

    if-lez v9, :slop_done

    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->downMoved:Z

    :slop_done
    iget v11, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->drawScale:F

    const v12, 0x38d1b717    # 1.0E-4f

    invoke-static {v11, v12}, Ljava/lang/Math;->max(FF)F

    move-result v11

    div-float v5, v5, v11

    div-float v6, v6, v11

    float-to-int v5, v5

    float-to-int v6, v6

    iget v13, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->lastPointerX:I

    add-int/2addr v13, v5

    iget v7, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->lastPointerY:I

    add-int/2addr v7, v6

    iget v5, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->fbWidth:I

    add-int/lit8 v5, v5, -0x1

    invoke-static {v5, v13}, Ljava/lang/Math;->min(II)I

    move-result v5

    const/4 v6, 0x0

    invoke-static {v6, v5}, Ljava/lang/Math;->max(II)I

    move-result v13

    iget v5, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->fbHeight:I

    add-int/lit8 v5, v5, -0x1

    invoke-static {v5, v7}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-static {v6, v5}, Ljava/lang/Math;->max(II)I

    move-result v7

    iput v13, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->lastPointerX:I

    iput v7, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->lastPointerY:I

    iget v5, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->lastPointerX:I

    iget v6, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->lastPointerY:I

    const/4 v7, 0x0

    invoke-direct {p0, v5, v6, v7}, Lcom/termux/app/ux/vnc/VncSurfaceView;->sendPointerRaw(III)V

    :move_return
    return v1

    :cond_ptr_down
    iget v6, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->lastPointerX:I

    iget v7, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->lastPointerY:I

    const/4 v2, 0x4

    invoke-direct {p0, v6, v7, v2}, Lcom/termux/app/ux/vnc/VncSurfaceView;->sendPointerClick(III)V

    return v1
.end method

.method private handleMouseTapUp()V
    .locals 8

    iget-boolean v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->downMoved:Z

    if-nez v0, :tap_done

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-boolean v2, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->tapPending:Z

    if-eqz v2, :tap_single

    iget-wide v2, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->lastTapTime:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x190

    cmp-long v2, v2, v4

    if-gez v2, :tap_single

    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->tapPending:Z

    iget v3, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->lastPointerX:I

    iget v4, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->lastPointerY:I

    const/4 v5, 0x1

    invoke-direct {p0, v3, v4, v5}, Lcom/termux/app/ux/vnc/VncSurfaceView;->sendPointerClick(III)V

    goto :tap_done

    :tap_single
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->tapPending:Z

    iput-wide v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->lastTapTime:J

    :tap_done
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->downMoved:Z

    iput-boolean v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->mouseDown:Z

    return-void
.end method

.method private isConnected()Z
    .locals 1

    .line 615
    iget-boolean v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->running:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->rfb:Lcom/termux/app/ux/vnc/RfbProto;

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->fbWidth:I

    if-lez v0, :cond_0

    iget v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->fbHeight:I

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static keySymFromEvent(Landroid/view/KeyEvent;)I
    .locals 3
    .param p0, "evt"    # Landroid/view/KeyEvent;

    .line 498
    invoke-virtual {p0}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    .line 499
    .local v0, "keyCode":I
    sparse-switch v0, :sswitch_data_0

    .line 516
    const/16 v1, 0x83

    if-lt v0, v1, :cond_0

    const/16 v1, 0x8e

    if-gt v0, v1, :cond_0

    .line 517
    add-int/lit16 v1, v0, -0x83

    const v2, 0xffbe

    add-int/2addr v1, v2

    return v1

    .line 506
    :sswitch_0
    const v1, 0xff57

    return v1

    .line 507
    :sswitch_1
    const v1, 0xff50

    return v1

    .line 511
    :sswitch_2
    const v1, 0xffff

    return v1

    .line 508
    :sswitch_3
    const v1, 0xff56

    return v1

    .line 509
    :sswitch_4
    const v1, 0xff55

    return v1

    .line 510
    :sswitch_5
    const v1, 0xff08

    return v1

    .line 514
    :sswitch_6
    const v1, 0xff09

    return v1

    .line 513
    :sswitch_7
    const v1, 0xff0d

    return v1

    .line 504
    :sswitch_8
    const v1, 0xff53

    return v1

    .line 502
    :sswitch_9
    const v1, 0xff51

    return v1

    .line 505
    :sswitch_a
    const v1, 0xff54

    return v1

    .line 503
    :sswitch_b
    const v1, 0xff52

    return v1

    .line 501
    :sswitch_c
    const v1, 0xff1b

    return v1

    .line 521
    :cond_0
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Landroid/view/KeyEvent;->getUnicodeChar(I)I

    move-result v2

    .line 522
    .local v2, "ch":I
    if-lez v2, :cond_1

    move v1, v2

    :cond_1
    return v1

    nop

    :sswitch_data_0
    .sparse-switch
        0x4 -> :sswitch_c
        0x13 -> :sswitch_b
        0x14 -> :sswitch_a
        0x15 -> :sswitch_9
        0x16 -> :sswitch_8
        0x17 -> :sswitch_7
        0x3d -> :sswitch_6
        0x42 -> :sswitch_7
        0x43 -> :sswitch_5
        0x5c -> :sswitch_4
        0x5d -> :sswitch_3
        0x6f -> :sswitch_c
        0x70 -> :sswitch_2
        0x7a -> :sswitch_1
        0x7b -> :sswitch_0
    .end sparse-switch
.end method

.method private notifyConnected(II)V
    .locals 2
    .param p1, "w"    # I
    .param p2, "h"    # I

    .line 625
    iget-object v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/termux/app/ux/vnc/VncSurfaceView$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p1, p2}, Lcom/termux/app/ux/vnc/VncSurfaceView$$ExternalSyntheticLambda5;-><init>(Lcom/termux/app/ux/vnc/VncSurfaceView;II)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 626
    return-void
.end method

.method private notifyDisconnected(Ljava/lang/String;)V
    .locals 2
    .param p1, "msg"    # Ljava/lang/String;

    .line 628
    iget-object v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/termux/app/ux/vnc/VncSurfaceView$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/termux/app/ux/vnc/VncSurfaceView$$ExternalSyntheticLambda0;-><init>(Lcom/termux/app/ux/vnc/VncSurfaceView;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 629
    return-void
.end method

.method private notifyError(Ljava/lang/String;)V
    .locals 2
    .param p1, "msg"    # Ljava/lang/String;

    .line 631
    iget-object v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/termux/app/ux/vnc/VncSurfaceView$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0, p1}, Lcom/termux/app/ux/vnc/VncSurfaceView$$ExternalSyntheticLambda9;-><init>(Lcom/termux/app/ux/vnc/VncSurfaceView;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 632
    return-void
.end method

.method private performLongPressClick()V
    .locals 4

    .line 408
    invoke-direct {p0}, Lcom/termux/app/ux/vnc/VncSurfaceView;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->activePointerId:I

    if-ltz v0, :cond_1

    iget-boolean v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->longPressFired:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 409
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->longPressFired:Z

    .line 410
    iget v1, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->lastX:F

    iget v2, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->lastY:F

    invoke-direct {p0, v1, v2}, Lcom/termux/app/ux/vnc/VncSurfaceView;->toFramebuffer(FF)[I

    move-result-object v1

    .line 413
    .local v1, "p":[I
    const/4 v2, 0x0

    aget v2, v1, v2

    aget v0, v1, v0

    const/4 v3, 0x4

    invoke-direct {p0, v2, v0, v3}, Lcom/termux/app/ux/vnc/VncSurfaceView;->sendPointerClick(III)V

    .line 414
    return-void

    .line 408
    .end local v1    # "p":[I
    :cond_1
    :goto_0
    return-void
.end method

.method private redraw()V
    .locals 2

    .line 306
    iget-object v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/termux/app/ux/vnc/VncSurfaceView$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/vnc/VncSurfaceView$$ExternalSyntheticLambda3;-><init>(Lcom/termux/app/ux/vnc/VncSurfaceView;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 307
    return-void
.end method

.method private static rfbMetaState(I)I
    .locals 2
    .param p0, "androidMeta"    # I

    .line 528
    const/4 v0, 0x0

    .line 529
    .local v0, "m":I
    and-int/lit16 v1, p0, 0xc1

    if-eqz v1, :cond_0

    or-int/lit8 v0, v0, 0x2

    .line 530
    :cond_0
    and-int/lit8 v1, p0, 0x32

    if-eqz v1, :cond_1

    or-int/lit8 v0, v0, 0x8

    .line 531
    :cond_1
    and-int/lit16 v1, p0, 0x7000

    if-eqz v1, :cond_2

    or-int/lit8 v0, v0, 0x4

    .line 532
    :cond_2
    return v0
.end method

.method private runConnection()V
    .locals 22

    .line 165
    move-object/from16 v1, p0

    const/4 v7, 0x0

    const/4 v8, 0x0

    :try_start_0
    new-instance v2, Lcom/termux/app/ux/vnc/RfbProto;

    iget-object v0, v1, Lcom/termux/app/ux/vnc/VncSurfaceView;->host:Ljava/lang/String;

    iget v3, v1, Lcom/termux/app/ux/vnc/VncSurfaceView;->port:I

    invoke-direct {v2, v0, v3}, Lcom/termux/app/ux/vnc/RfbProto;-><init>(Ljava/lang/String;I)V

    move-object v9, v2

    .line 166
    .local v9, "proto":Lcom/termux/app/ux/vnc/RfbProto;
    iget-object v2, v1, Lcom/termux/app/ux/vnc/VncSurfaceView;->rfbLock:Ljava/lang/Object;

    monitor-enter v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_c

    :try_start_1
    iput-object v9, v1, Lcom/termux/app/ux/vnc/VncSurfaceView;->rfb:Lcom/termux/app/ux/vnc/RfbProto;

    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_b

    .line 168
    :try_start_2
    invoke-virtual {v9}, Lcom/termux/app/ux/vnc/RfbProto;->readVersionMsg()V

    .line 169
    invoke-virtual {v9}, Lcom/termux/app/ux/vnc/RfbProto;->writeVersionMsg()V

    .line 171
    const/4 v0, 0x1

    invoke-virtual {v9, v0}, Lcom/termux/app/ux/vnc/RfbProto;->negotiateSecurity(I)I

    move-result v2

    .line 172
    .local v2, "secType":I
    if-eqz v2, :cond_e

    .line 175
    invoke-virtual {v9}, Lcom/termux/app/ux/vnc/RfbProto;->initCapabilities()V

    .line 177
    const/4 v3, 0x2

    if-ne v2, v0, :cond_0

    .line 178
    invoke-virtual {v9}, Lcom/termux/app/ux/vnc/RfbProto;->authenticateNone()V

    goto :goto_1

    .line 179
    :cond_0
    if-ne v2, v3, :cond_1

    .line 180
    iget-object v0, v1, Lcom/termux/app/ux/vnc/VncSurfaceView;->password:Ljava/lang/String;

    invoke-virtual {v9, v0}, Lcom/termux/app/ux/vnc/RfbProto;->authenticateVNC(Ljava/lang/String;)V

    goto :goto_1

    .line 181
    :cond_1
    const/16 v4, 0x10

    if-ne v2, v4, :cond_d

    .line 182
    iget-object v4, v9, Lcom/termux/app/ux/vnc/RfbProto;->is:Ljava/io/DataInputStream;

    invoke-virtual {v4}, Ljava/io/DataInputStream;->readInt()I

    move-result v4

    .line 183
    .local v4, "subType":I
    if-ne v4, v0, :cond_2

    .line 184
    invoke-virtual {v9}, Lcom/termux/app/ux/vnc/RfbProto;->authenticateNone()V

    goto :goto_0

    .line 185
    :cond_2
    if-ne v4, v3, :cond_c

    .line 186
    iget-object v0, v1, Lcom/termux/app/ux/vnc/VncSurfaceView;->password:Ljava/lang/String;

    invoke-virtual {v9, v0}, Lcom/termux/app/ux/vnc/RfbProto;->authenticateVNC(Ljava/lang/String;)V

    .line 190
    .end local v4    # "subType":I
    :goto_0
    nop

    .line 194
    :goto_1
    invoke-virtual {v9}, Lcom/termux/app/ux/vnc/RfbProto;->writeClientInit()V

    .line 195
    invoke-virtual {v9}, Lcom/termux/app/ux/vnc/RfbProto;->readServerInit()V

    .line 197
    iget v0, v9, Lcom/termux/app/ux/vnc/RfbProto;->framebufferWidth:I

    iput v0, v1, Lcom/termux/app/ux/vnc/VncSurfaceView;->fbWidth:I

    .line 198
    iget v0, v9, Lcom/termux/app/ux/vnc/RfbProto;->framebufferHeight:I

    iput v0, v1, Lcom/termux/app/ux/vnc/VncSurfaceView;->fbHeight:I

    iget v0, v1, Lcom/termux/app/ux/vnc/VncSurfaceView;->fbWidth:I

    div-int/lit8 v0, v0, 0x4

    iput v0, v1, Lcom/termux/app/ux/vnc/VncSurfaceView;->lastPointerX:I

    iget v0, v1, Lcom/termux/app/ux/vnc/VncSurfaceView;->fbHeight:I

    div-int/lit8 v0, v0, 0x4

    iput v0, v1, Lcom/termux/app/ux/vnc/VncSurfaceView;->lastPointerY:I

    .line 199
    const-string v0, "VncSurfaceView"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Connected "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, v1, Lcom/termux/app/ux/vnc/VncSurfaceView;->fbWidth:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "x"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, v1, Lcom/termux/app/ux/vnc/VncSurfaceView;->fbHeight:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " bpp="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, v9, Lcom/termux/app/ux/vnc/RfbProto;->bitsPerPixel:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 201
    iget-object v4, v1, Lcom/termux/app/ux/vnc/VncSurfaceView;->fbLock:Ljava/lang/Object;

    monitor-enter v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_c

    .line 202
    :try_start_3
    iget v0, v1, Lcom/termux/app/ux/vnc/VncSurfaceView;->fbWidth:I

    iget v5, v1, Lcom/termux/app/ux/vnc/VncSurfaceView;->fbHeight:I

    sget-object v6, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v5, v6}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, v1, Lcom/termux/app/ux/vnc/VncSurfaceView;->framebuffer:Landroid/graphics/Bitmap;

    .line 203
    iget-object v0, v1, Lcom/termux/app/ux/vnc/VncSurfaceView;->bitmapCanvas:Landroid/graphics/Canvas;

    iget-object v5, v1, Lcom/termux/app/ux/vnc/VncSurfaceView;->framebuffer:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v5}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 204
    iget-object v0, v1, Lcom/termux/app/ux/vnc/VncSurfaceView;->framebuffer:Landroid/graphics/Bitmap;

    const/high16 v5, -0x1000000

    invoke-virtual {v0, v5}, Landroid/graphics/Bitmap;->eraseColor(I)V

    .line 205
    monitor-exit v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_a

    .line 208
    :try_start_4
    iget-object v4, v1, Lcom/termux/app/ux/vnc/VncSurfaceView;->rfbLock:Ljava/lang/Object;

    monitor-enter v4
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_c

    .line 209
    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v10, 0x20

    const/16 v11, 0x18

    const/4 v12, 0x0

    const/4 v13, 0x1

    const/16 v14, 0xff

    const/16 v15, 0xff

    const/16 v16, 0xff

    const/16 v17, 0x10

    const/16 v18, 0x8

    :try_start_5
    invoke-virtual/range {v9 .. v20}, Lcom/termux/app/ux/vnc/RfbProto;->writeSetPixelFormat(IIZZIIIIIIZ)V

    .line 211
    filled-new-array {v8}, [I

    move-result-object v0

    .line 212
    .local v0, "encodings":[I
    array-length v5, v0

    invoke-virtual {v9, v0, v5}, Lcom/termux/app/ux/vnc/RfbProto;->writeSetEncodings([II)V

    .line 213
    iget v12, v1, Lcom/termux/app/ux/vnc/VncSurfaceView;->fbWidth:I

    iget v13, v1, Lcom/termux/app/ux/vnc/VncSurfaceView;->fbHeight:I

    const/4 v14, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-virtual/range {v9 .. v14}, Lcom/termux/app/ux/vnc/RfbProto;->writeFramebufferUpdateRequest(IIIIZ)V

    .line 214
    .end local v0    # "encodings":[I
    monitor-exit v4
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_9

    .line 216
    :try_start_6
    iget v0, v1, Lcom/termux/app/ux/vnc/VncSurfaceView;->fbWidth:I

    iget v4, v1, Lcom/termux/app/ux/vnc/VncSurfaceView;->fbHeight:I

    invoke-direct {v1, v0, v4}, Lcom/termux/app/ux/vnc/VncSurfaceView;->notifyConnected(II)V

    .line 217
    invoke-direct {v1}, Lcom/termux/app/ux/vnc/VncSurfaceView;->redraw()V

    .line 219
    :goto_2
    iget-boolean v0, v1, Lcom/termux/app/ux/vnc/VncSurfaceView;->running:Z

    if-eqz v0, :cond_a

    .line 220
    invoke-virtual {v9}, Lcom/termux/app/ux/vnc/RfbProto;->readServerMessageType()I

    move-result v0

    move v15, v0

    .line 221
    .local v15, "msgType":I
    if-nez v15, :cond_7

    .line 222
    invoke-virtual {v9}, Lcom/termux/app/ux/vnc/RfbProto;->readFramebufferUpdate()V

    .line 223
    const/4 v0, 0x0

    move v4, v0

    .local v4, "i":I
    :goto_3
    iget v0, v9, Lcom/termux/app/ux/vnc/RfbProto;->updateNRects:I

    if-ge v4, v0, :cond_6

    iget-boolean v0, v1, Lcom/termux/app/ux/vnc/VncSurfaceView;->running:Z

    if-eqz v0, :cond_6

    .line 224
    invoke-virtual {v9}, Lcom/termux/app/ux/vnc/RfbProto;->readFramebufferUpdateRectHdr()V

    .line 225
    iget v0, v9, Lcom/termux/app/ux/vnc/RfbProto;->updateRectX:I

    move v5, v0

    .local v5, "rx":I
    iget v0, v9, Lcom/termux/app/ux/vnc/RfbProto;->updateRectY:I

    move v6, v0

    .line 226
    .local v6, "ry":I
    iget v0, v9, Lcom/termux/app/ux/vnc/RfbProto;->updateRectW:I

    move v10, v0

    .local v10, "rw":I
    iget v0, v9, Lcom/termux/app/ux/vnc/RfbProto;->updateRectH:I

    move v11, v0

    .line 228
    .local v11, "rh":I
    iget v0, v9, Lcom/termux/app/ux/vnc/RfbProto;->updateRectEncoding:I

    const/16 v12, -0xe0

    if-ne v0, v12, :cond_3

    move-object v0, v9

    move v9, v2

    move-object v2, v0

    const/4 v0, 0x2

    goto/16 :goto_7

    .line 229
    :cond_3
    iget v0, v9, Lcom/termux/app/ux/vnc/RfbProto;->updateRectEncoding:I

    const/16 v12, -0xdf

    if-ne v0, v12, :cond_4

    .line 230
    iput v10, v1, Lcom/termux/app/ux/vnc/VncSurfaceView;->fbWidth:I

    iput v11, v1, Lcom/termux/app/ux/vnc/VncSurfaceView;->fbHeight:I

    .line 231
    iget-object v12, v1, Lcom/termux/app/ux/vnc/VncSurfaceView;->fbLock:Ljava/lang/Object;

    monitor-enter v12
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_c

    .line 232
    :try_start_7
    iget v0, v1, Lcom/termux/app/ux/vnc/VncSurfaceView;->fbWidth:I

    iget v13, v1, Lcom/termux/app/ux/vnc/VncSurfaceView;->fbHeight:I

    sget-object v14, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v13, v14}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, v1, Lcom/termux/app/ux/vnc/VncSurfaceView;->framebuffer:Landroid/graphics/Bitmap;

    .line 233
    iget-object v0, v1, Lcom/termux/app/ux/vnc/VncSurfaceView;->bitmapCanvas:Landroid/graphics/Canvas;

    iget-object v13, v1, Lcom/termux/app/ux/vnc/VncSurfaceView;->framebuffer:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v13}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 234
    monitor-exit v12
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    .line 235
    :try_start_8
    iget-object v12, v1, Lcom/termux/app/ux/vnc/VncSurfaceView;->rfbLock:Ljava/lang/Object;

    monitor-enter v12
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_c

    .line 236
    move-object v13, v12

    :try_start_9
    iget v12, v1, Lcom/termux/app/ux/vnc/VncSurfaceView;->fbWidth:I
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    move-object v14, v13

    :try_start_a
    iget v13, v1, Lcom/termux/app/ux/vnc/VncSurfaceView;->fbHeight:I
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    move-object/from16 v16, v14

    const/4 v14, 0x0

    move/from16 v17, v10

    .end local v10    # "rw":I
    .local v17, "rw":I
    const/4 v10, 0x0

    move/from16 v18, v11

    .end local v11    # "rh":I
    .local v18, "rh":I
    const/4 v11, 0x0

    :try_start_b
    invoke-virtual/range {v9 .. v14}, Lcom/termux/app/ux/vnc/RfbProto;->writeFramebufferUpdateRequest(IIIIZ)V

    .line 237
    monitor-exit v16

    .line 238
    move-object v0, v9

    move v9, v2

    move-object v2, v0

    move v10, v4

    const/4 v0, 0x2

    goto :goto_6

    .line 237
    .end local v17    # "rw":I
    .end local v18    # "rh":I
    .restart local v10    # "rw":I
    .restart local v11    # "rh":I
    :catchall_0
    move-exception v0

    move/from16 v17, v10

    move/from16 v18, v11

    move-object/from16 v16, v14

    goto :goto_4

    :catchall_1
    move-exception v0

    move/from16 v17, v10

    move/from16 v18, v11

    move-object/from16 v16, v13

    .end local v10    # "rw":I
    .end local v11    # "rh":I
    .restart local v17    # "rw":I
    .restart local v18    # "rh":I
    :goto_4
    monitor-exit v16
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_2

    :try_start_c
    throw v0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_c

    :catchall_2
    move-exception v0

    goto :goto_4

    .line 234
    .end local v17    # "rw":I
    .end local v18    # "rh":I
    .restart local v10    # "rw":I
    .restart local v11    # "rh":I
    :catchall_3
    move-exception v0

    move/from16 v17, v10

    move/from16 v18, v11

    .end local v10    # "rw":I
    .end local v11    # "rh":I
    .restart local v17    # "rw":I
    .restart local v18    # "rh":I
    :goto_5
    :try_start_d
    monitor-exit v12
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_4

    :try_start_e
    throw v0

    :catchall_4
    move-exception v0

    goto :goto_5

    .line 240
    .end local v17    # "rw":I
    .end local v18    # "rh":I
    .restart local v10    # "rw":I
    .restart local v11    # "rh":I
    :cond_4
    move/from16 v17, v10

    move/from16 v18, v11

    .end local v10    # "rw":I
    .end local v11    # "rh":I
    .restart local v17    # "rw":I
    .restart local v18    # "rh":I
    iget v0, v9, Lcom/termux/app/ux/vnc/RfbProto;->updateRectEncoding:I

    if-nez v0, :cond_5

    .line 241
    move-object v0, v9

    move v9, v2

    move-object v2, v0

    move v10, v4

    move v3, v5

    move v4, v6

    move/from16 v5, v17

    move/from16 v6, v18

    const/4 v0, 0x2

    .end local v17    # "rw":I
    .end local v18    # "rh":I
    .local v2, "proto":Lcom/termux/app/ux/vnc/RfbProto;
    .local v3, "rx":I
    .local v4, "ry":I
    .local v5, "rw":I
    .local v6, "rh":I
    .local v9, "secType":I
    .local v10, "i":I
    invoke-direct/range {v1 .. v6}, Lcom/termux/app/ux/vnc/VncSurfaceView;->decodeRaw(Lcom/termux/app/ux/vnc/RfbProto;IIII)V

    goto :goto_6

    .line 243
    .end local v3    # "rx":I
    .end local v10    # "i":I
    .local v2, "secType":I
    .local v4, "i":I
    .local v5, "rx":I
    .local v6, "ry":I
    .local v9, "proto":Lcom/termux/app/ux/vnc/RfbProto;
    .restart local v17    # "rw":I
    .restart local v18    # "rh":I
    :cond_5
    move-object v0, v9

    move v9, v2

    move-object v2, v0

    move v10, v4

    move v3, v5

    move v4, v6

    move/from16 v5, v17

    move/from16 v6, v18

    const/4 v0, 0x2

    .end local v17    # "rw":I
    .end local v18    # "rh":I
    .local v2, "proto":Lcom/termux/app/ux/vnc/RfbProto;
    .restart local v3    # "rx":I
    .local v4, "ry":I
    .local v5, "rw":I
    .local v6, "rh":I
    .local v9, "secType":I
    .restart local v10    # "i":I
    iget v11, v2, Lcom/termux/app/ux/vnc/RfbProto;->updateRectEncoding:I

    invoke-direct {v1, v2, v11, v5, v6}, Lcom/termux/app/ux/vnc/VncSurfaceView;->skipRect(Lcom/termux/app/ux/vnc/RfbProto;III)V

    .line 223
    .end local v3    # "rx":I
    .end local v4    # "ry":I
    .end local v5    # "rw":I
    .end local v6    # "rh":I
    :goto_6
    add-int/lit8 v4, v10, 0x1

    move v3, v9

    move-object v9, v2

    move v2, v3

    const/4 v3, 0x2

    .end local v10    # "i":I
    .local v4, "i":I
    goto/16 :goto_3

    .local v2, "secType":I
    .local v9, "proto":Lcom/termux/app/ux/vnc/RfbProto;
    :cond_6
    move-object v0, v9

    move v9, v2

    move-object v2, v0

    move v10, v4

    const/4 v0, 0x2

    .line 246
    .end local v4    # "i":I
    .local v2, "proto":Lcom/termux/app/ux/vnc/RfbProto;
    .local v9, "secType":I
    :goto_7
    invoke-direct {v1}, Lcom/termux/app/ux/vnc/VncSurfaceView;->redraw()V

    .line 247
    iget-object v3, v1, Lcom/termux/app/ux/vnc/VncSurfaceView;->rfbLock:Ljava/lang/Object;

    monitor-enter v3
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_c

    .line 248
    :try_start_f
    iget v12, v1, Lcom/termux/app/ux/vnc/VncSurfaceView;->fbWidth:I

    iget v13, v1, Lcom/termux/app/ux/vnc/VncSurfaceView;->fbHeight:I
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_5

    const/4 v14, 0x1

    const/4 v10, 0x0

    const/4 v11, 0x0

    move/from16 v21, v9

    move-object v9, v2

    move/from16 v2, v21

    .local v2, "secType":I
    .local v9, "proto":Lcom/termux/app/ux/vnc/RfbProto;
    :try_start_10
    invoke-virtual/range {v9 .. v14}, Lcom/termux/app/ux/vnc/RfbProto;->writeFramebufferUpdateRequest(IIIIZ)V

    .line 249
    monitor-exit v3

    goto :goto_9

    .local v2, "proto":Lcom/termux/app/ux/vnc/RfbProto;
    .local v9, "secType":I
    :catchall_5
    move-exception v0

    move/from16 v21, v9

    move-object v9, v2

    move/from16 v2, v21

    .local v2, "secType":I
    .local v9, "proto":Lcom/termux/app/ux/vnc/RfbProto;
    :goto_8
    monitor-exit v3
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_6

    :try_start_11
    throw v0

    :catchall_6
    move-exception v0

    goto :goto_8

    .line 250
    :cond_7
    const/4 v0, 0x2

    const/4 v3, 0x3

    if-eq v15, v0, :cond_8

    if-ne v15, v3, :cond_9

    .line 251
    :cond_8
    if-ne v15, v3, :cond_9

    invoke-virtual {v9}, Lcom/termux/app/ux/vnc/RfbProto;->readServerCutText()Ljava/lang/String;
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_c

    .line 253
    .end local v15    # "msgType":I
    :cond_9
    :goto_9
    const/4 v3, 0x2

    goto/16 :goto_2

    .line 258
    .end local v2    # "secType":I
    .end local v9    # "proto":Lcom/termux/app/ux/vnc/RfbProto;
    :cond_a
    iget-object v2, v1, Lcom/termux/app/ux/vnc/VncSurfaceView;->rfbLock:Ljava/lang/Object;

    monitor-enter v2

    .line 259
    :try_start_12
    iget-object v0, v1, Lcom/termux/app/ux/vnc/VncSurfaceView;->rfb:Lcom/termux/app/ux/vnc/RfbProto;
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_8

    if-eqz v0, :cond_b

    .line 260
    :try_start_13
    iget-object v0, v1, Lcom/termux/app/ux/vnc/VncSurfaceView;->rfb:Lcom/termux/app/ux/vnc/RfbProto;

    invoke-virtual {v0}, Lcom/termux/app/ux/vnc/RfbProto;->close()V
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_7

    goto :goto_a

    :catchall_7
    move-exception v0

    .line 261
    :goto_a
    :try_start_14
    iput-object v7, v1, Lcom/termux/app/ux/vnc/VncSurfaceView;->rfb:Lcom/termux/app/ux/vnc/RfbProto;

    .line 263
    :cond_b
    monitor-exit v2
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_8

    .line 264
    iget-boolean v0, v1, Lcom/termux/app/ux/vnc/VncSurfaceView;->running:Z

    if-eqz v0, :cond_12

    .line 265
    goto/16 :goto_d

    .line 263
    :catchall_8
    move-exception v0

    :try_start_15
    monitor-exit v2
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_8

    throw v0

    .line 214
    .restart local v2    # "secType":I
    .restart local v9    # "proto":Lcom/termux/app/ux/vnc/RfbProto;
    :catchall_9
    move-exception v0

    :try_start_16
    monitor-exit v4
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_9

    :try_start_17
    throw v0
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_c

    .line 205
    :catchall_a
    move-exception v0

    :try_start_18
    monitor-exit v4
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_a

    :try_start_19
    throw v0

    .line 188
    .local v4, "subType":I
    :cond_c
    new-instance v0, Lcom/termux/app/ux/vnc/VncSurfaceView$IOExceptionSafe;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Unsupported Tight sub-security: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Lcom/termux/app/ux/vnc/VncSurfaceView$IOExceptionSafe;-><init>(Ljava/lang/String;)V

    throw v0

    .line 191
    .end local v4    # "subType":I
    :cond_d
    new-instance v0, Lcom/termux/app/ux/vnc/VncSurfaceView$IOExceptionSafe;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unsupported security type: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Lcom/termux/app/ux/vnc/VncSurfaceView$IOExceptionSafe;-><init>(Ljava/lang/String;)V

    throw v0

    .line 173
    :cond_e
    new-instance v0, Lcom/termux/app/ux/vnc/VncSurfaceView$IOExceptionSafe;

    const-string v3, "Server rejected security type"

    invoke-direct {v0, v3}, Lcom/termux/app/ux/vnc/VncSurfaceView$IOExceptionSafe;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_c

    .line 166
    .end local v2    # "secType":I
    :catchall_b
    move-exception v0

    :try_start_1a
    monitor-exit v2
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_b

    :try_start_1b
    throw v0
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_c

    .line 254
    .end local v9    # "proto":Lcom/termux/app/ux/vnc/RfbProto;
    :catchall_c
    move-exception v0

    .line 255
    .local v0, "t":Ljava/lang/Throwable;
    :try_start_1c
    const-string v2, "VncSurfaceView"

    const-string v3, "VNC connection error"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 256
    iget-boolean v2, v1, Lcom/termux/app/ux/vnc/VncSurfaceView;->running:Z

    if-eqz v2, :cond_10

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_f

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_b

    :cond_f
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    :goto_b
    invoke-direct {v1, v2}, Lcom/termux/app/ux/vnc/VncSurfaceView;->notifyError(Ljava/lang/String;)V
    :try_end_1c
    .catchall {:try_start_1c .. :try_end_1c} :catchall_f

    .line 258
    .end local v0    # "t":Ljava/lang/Throwable;
    :cond_10
    iget-object v2, v1, Lcom/termux/app/ux/vnc/VncSurfaceView;->rfbLock:Ljava/lang/Object;

    monitor-enter v2

    .line 259
    :try_start_1d
    iget-object v0, v1, Lcom/termux/app/ux/vnc/VncSurfaceView;->rfb:Lcom/termux/app/ux/vnc/RfbProto;
    :try_end_1d
    .catchall {:try_start_1d .. :try_end_1d} :catchall_e

    if-eqz v0, :cond_11

    .line 260
    :try_start_1e
    iget-object v0, v1, Lcom/termux/app/ux/vnc/VncSurfaceView;->rfb:Lcom/termux/app/ux/vnc/RfbProto;

    invoke-virtual {v0}, Lcom/termux/app/ux/vnc/RfbProto;->close()V
    :try_end_1e
    .catchall {:try_start_1e .. :try_end_1e} :catchall_d

    goto :goto_c

    :catchall_d
    move-exception v0

    .line 261
    :goto_c
    :try_start_1f
    iput-object v7, v1, Lcom/termux/app/ux/vnc/VncSurfaceView;->rfb:Lcom/termux/app/ux/vnc/RfbProto;

    .line 263
    :cond_11
    monitor-exit v2
    :try_end_1f
    .catchall {:try_start_1f .. :try_end_1f} :catchall_e

    .line 264
    iget-boolean v0, v1, Lcom/termux/app/ux/vnc/VncSurfaceView;->running:Z

    if-eqz v0, :cond_12

    .line 265
    :goto_d
    iput-boolean v8, v1, Lcom/termux/app/ux/vnc/VncSurfaceView;->running:Z

    .line 266
    const-string v0, "Connection closed"

    invoke-direct {v1, v0}, Lcom/termux/app/ux/vnc/VncSurfaceView;->notifyDisconnected(Ljava/lang/String;)V

    .line 269
    :cond_12
    return-void

    .line 263
    :catchall_e
    move-exception v0

    :try_start_20
    monitor-exit v2
    :try_end_20
    .catchall {:try_start_20 .. :try_end_20} :catchall_e

    throw v0

    .line 258
    :catchall_f
    move-exception v0

    move-object v2, v0

    iget-object v3, v1, Lcom/termux/app/ux/vnc/VncSurfaceView;->rfbLock:Ljava/lang/Object;

    monitor-enter v3

    .line 259
    :try_start_21
    iget-object v0, v1, Lcom/termux/app/ux/vnc/VncSurfaceView;->rfb:Lcom/termux/app/ux/vnc/RfbProto;
    :try_end_21
    .catchall {:try_start_21 .. :try_end_21} :catchall_11

    if-eqz v0, :cond_13

    .line 260
    :try_start_22
    iget-object v0, v1, Lcom/termux/app/ux/vnc/VncSurfaceView;->rfb:Lcom/termux/app/ux/vnc/RfbProto;

    invoke-virtual {v0}, Lcom/termux/app/ux/vnc/RfbProto;->close()V
    :try_end_22
    .catchall {:try_start_22 .. :try_end_22} :catchall_10

    goto :goto_e

    :catchall_10
    move-exception v0

    .line 261
    :goto_e
    :try_start_23
    iput-object v7, v1, Lcom/termux/app/ux/vnc/VncSurfaceView;->rfb:Lcom/termux/app/ux/vnc/RfbProto;

    .line 263
    :cond_13
    monitor-exit v3
    :try_end_23
    .catchall {:try_start_23 .. :try_end_23} :catchall_11

    .line 264
    iget-boolean v0, v1, Lcom/termux/app/ux/vnc/VncSurfaceView;->running:Z

    if-eqz v0, :cond_14

    .line 265
    iput-boolean v8, v1, Lcom/termux/app/ux/vnc/VncSurfaceView;->running:Z

    .line 266
    const-string v0, "Connection closed"

    invoke-direct {v1, v0}, Lcom/termux/app/ux/vnc/VncSurfaceView;->notifyDisconnected(Ljava/lang/String;)V

    .line 268
    :cond_14
    throw v2

    .line 263
    :catchall_11
    move-exception v0

    :try_start_24
    monitor-exit v3
    :try_end_24
    .catchall {:try_start_24 .. :try_end_24} :catchall_11

    throw v0
.end method

.method private sendEnterOnce()V
    .locals 7

    .line 571
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 572
    .local v0, "now":J
    iget-wide v2, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->lastEnterSentAt:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x15e

    cmp-long v6, v2, v4

    if-gez v6, :cond_0

    return-void

    .line 573
    :cond_0
    iput-wide v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->lastEnterSentAt:J

    .line 574
    const v2, 0xff0d

    invoke-direct {p0, v2}, Lcom/termux/app/ux/vnc/VncSurfaceView;->sendKeySym(I)V

    .line 575
    return-void
.end method

.method private sendKeySym(I)V
    .locals 2
    .param p1, "keySym"    # I

    .line 536
    if-gtz p1, :cond_0

    return-void

    .line 537
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->inputHandler:Landroid/os/Handler;

    new-instance v1, Lcom/termux/app/ux/vnc/VncSurfaceView$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lcom/termux/app/ux/vnc/VncSurfaceView$$ExternalSyntheticLambda1;-><init>(Lcom/termux/app/ux/vnc/VncSurfaceView;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 548
    return-void
.end method

.method private sendPointer(FFI)V
    .locals 3
    .param p1, "viewX"    # F
    .param p2, "viewY"    # F
    .param p3, "buttonMask"    # I

    .line 435
    invoke-direct {p0, p1, p2}, Lcom/termux/app/ux/vnc/VncSurfaceView;->toFramebuffer(FF)[I

    move-result-object v0

    .line 436
    .local v0, "p":[I
    const/4 v1, 0x0

    aget v1, v0, v1

    const/4 v2, 0x1

    aget v2, v0, v2

    invoke-direct {p0, v1, v2, p3}, Lcom/termux/app/ux/vnc/VncSurfaceView;->sendPointerRaw(III)V

    .line 437
    return-void
.end method

.method private sendPointerClick(III)V
    .locals 2
    .param p1, "x"    # I
    .param p2, "y"    # I
    .param p3, "buttonMask"    # I

    .line 421
    iget-object v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->inputHandler:Landroid/os/Handler;

    new-instance v1, Lcom/termux/app/ux/vnc/VncSurfaceView$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/termux/app/ux/vnc/VncSurfaceView$$ExternalSyntheticLambda2;-><init>(Lcom/termux/app/ux/vnc/VncSurfaceView;III)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 432
    return-void
.end method

.method private sendPointerRaw(III)V
    .locals 2
    .param p1, "x"    # I
    .param p2, "y"    # I
    .param p3, "buttonMask"    # I

    .line 441
    iget-object v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->inputHandler:Landroid/os/Handler;

    new-instance v1, Lcom/termux/app/ux/vnc/VncSurfaceView$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/termux/app/ux/vnc/VncSurfaceView$$ExternalSyntheticLambda7;-><init>(Lcom/termux/app/ux/vnc/VncSurfaceView;III)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 451
    return-void
.end method

.method private sendText(Ljava/lang/String;)V
    .locals 3
    .param p1, "text"    # Ljava/lang/String;

    .line 552
    if-nez p1, :cond_0

    return-void

    .line 553
    :cond_0
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_4

    .line 554
    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    .line 555
    .local v1, "c":C
    const/16 v2, 0xa

    if-eq v1, v2, :cond_2

    const/16 v2, 0xd

    if-ne v1, v2, :cond_1

    goto :goto_1

    .line 560
    :cond_1
    if-lez v1, :cond_3

    const/16 v2, 0x80

    if-ge v1, v2, :cond_3

    .line 561
    invoke-direct {p0, v1}, Lcom/termux/app/ux/vnc/VncSurfaceView;->sendKeySym(I)V

    goto :goto_2

    .line 559
    :cond_2
    :goto_1
    invoke-direct {p0}, Lcom/termux/app/ux/vnc/VncSurfaceView;->sendEnterOnce()V

    .line 553
    .end local v1    # "c":C
    :cond_3
    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 564
    .end local v0    # "i":I
    :cond_4
    return-void
.end method

.method private skipRect(Lcom/termux/app/ux/vnc/RfbProto;III)V
    .locals 3
    .param p1, "proto"    # Lcom/termux/app/ux/vnc/RfbProto;
    .param p2, "encoding"    # I
    .param p3, "w"    # I
    .param p4, "h"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 295
    const/4 v0, 0x1

    const/4 v1, 0x4

    if-ne p2, v0, :cond_0

    .line 296
    new-array v0, v1, [B

    invoke-virtual {p1, v0}, Lcom/termux/app/ux/vnc/RfbProto;->readFully([B)V

    goto :goto_1

    .line 297
    :cond_0
    const/16 v0, -0xf0

    if-eq p2, v0, :cond_2

    const/16 v0, -0xef

    if-ne p2, v0, :cond_1

    goto :goto_0

    .line 301
    :cond_1
    mul-int v0, p3, p4

    mul-int/lit8 v0, v0, 0x4

    new-array v0, v0, [B

    invoke-virtual {p1, v0}, Lcom/termux/app/ux/vnc/RfbProto;->readFully([B)V

    goto :goto_1

    .line 298
    :cond_2
    :goto_0
    mul-int v0, p3, p4

    const/16 v1, 0x100

    if-gt v0, v1, :cond_3

    mul-int v1, p3, p4

    .line 299
    .local v1, "nColors":I
    :cond_3
    mul-int/lit8 v0, v1, 0x4

    add-int/lit8 v2, p3, 0x7

    div-int/lit8 v2, v2, 0x8

    mul-int v2, v2, p4

    add-int/2addr v0, v2

    new-array v0, v0, [B

    invoke-virtual {p1, v0}, Lcom/termux/app/ux/vnc/RfbProto;->readFully([B)V

    .line 300
    .end local v1    # "nColors":I
    nop

    .line 303
    :goto_1
    return-void
.end method

.method private toFramebuffer(FF)[I
    .locals 5
    .param p1, "viewX"    # F
    .param p2, "viewY"    # F

    .line 454
    iget v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->drawOffsetX:F

    sub-float v0, p1, v0

    iget v1, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->drawScale:F

    const v2, 0x38d1b717    # 1.0E-4f

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    div-float/2addr v0, v1

    float-to-int v0, v0

    .line 455
    .local v0, "px":I
    iget v1, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->drawOffsetY:F

    sub-float v1, p2, v1

    iget v3, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->drawScale:F

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    div-float/2addr v1, v2

    float-to-int v1, v1

    .line 456
    .local v1, "py":I
    iget v2, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->fbWidth:I

    add-int/lit8 v2, v2, -0x1

    invoke-static {v2, v0}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/4 v3, 0x0

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 457
    .local v2, "x":I
    iget v4, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->fbHeight:I

    add-int/lit8 v4, v4, -0x1

    invoke-static {v4, v1}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 458
    .local v3, "y":I
    iput v2, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->lastPointerX:I

    .line 459
    iput v3, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->lastPointerY:I

    .line 460
    filled-new-array {v2, v3}, [I

    move-result-object v4

    return-object v4
.end method


# virtual methods
.method public connect(Ljava/lang/String;ILjava/lang/String;)V
    .locals 3
    .param p1, "host"    # Ljava/lang/String;
    .param p2, "port"    # I
    .param p3, "password"    # Ljava/lang/String;

    .line 129
    invoke-virtual {p0}, Lcom/termux/app/ux/vnc/VncSurfaceView;->disconnect()V

    .line 130
    iput-object p1, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->host:Ljava/lang/String;

    .line 131
    iput p2, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->port:I

    .line 132
    if-nez p3, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    move-object v0, p3

    :goto_0
    iput-object v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->password:Ljava/lang/String;

    .line 133
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->running:Z

    .line 134
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/termux/app/ux/vnc/VncSurfaceView$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/vnc/VncSurfaceView$$ExternalSyntheticLambda4;-><init>(Lcom/termux/app/ux/vnc/VncSurfaceView;)V

    const-string v2, "vnc-connection"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->worker:Ljava/lang/Thread;

    .line 135
    iget-object v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->worker:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 136
    return-void
.end method

.method public disconnect()V
    .locals 3

    .line 140
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->running:Z

    .line 141
    iget-object v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->inputHandler:Landroid/os/Handler;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->inputHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 142
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->mainHandler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->longPressRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 143
    iget-object v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->rfbLock:Ljava/lang/Object;

    monitor-enter v0

    .line 144
    :try_start_0
    iget-object v2, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->rfb:Lcom/termux/app/ux/vnc/RfbProto;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v2, :cond_1

    .line 145
    :try_start_1
    iget-object v2, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->rfb:Lcom/termux/app/ux/vnc/RfbProto;

    invoke-virtual {v2}, Lcom/termux/app/ux/vnc/RfbProto;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    .line 146
    :goto_0
    :try_start_2
    iput-object v1, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->rfb:Lcom/termux/app/ux/vnc/RfbProto;

    .line 148
    :cond_1
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 149
    iget-object v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->worker:Ljava/lang/Thread;

    if-eqz v0, :cond_2

    .line 150
    iget-object v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->worker:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 151
    iput-object v1, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->worker:Ljava/lang/Thread;

    .line 153
    :cond_2
    return-void

    .line 148
    :catchall_1
    move-exception v1

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v1
.end method

.method public injectKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 7
    .param p1, "event"    # Landroid/view/KeyEvent;

    .line 472
    invoke-direct {p0}, Lcom/termux/app/ux/vnc/VncSurfaceView;->isConnected()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 473
    :cond_0
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    .line 474
    .local v0, "action":I
    const/4 v2, 0x1

    if-eqz v0, :cond_1

    if-eq v0, v2, :cond_1

    return v1

    .line 475
    :cond_1
    invoke-static {p1}, Lcom/termux/app/ux/vnc/VncSurfaceView;->keySymFromEvent(Landroid/view/KeyEvent;)I

    move-result v3

    .line 476
    .local v3, "keySym":I
    if-nez v3, :cond_2

    return v1

    .line 477
    :cond_2
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getMetaState()I

    move-result v4

    invoke-static {v4}, Lcom/termux/app/ux/vnc/VncSurfaceView;->rfbMetaState(I)I

    move-result v4

    .line 478
    .local v4, "meta":I
    if-nez v0, :cond_3

    const/4 v1, 0x1

    .line 479
    .local v1, "down":Z
    :cond_3
    iget-object v5, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->inputHandler:Landroid/os/Handler;

    new-instance v6, Lcom/termux/app/ux/vnc/VncSurfaceView$$ExternalSyntheticLambda8;

    invoke-direct {v6, p0, v3, v4, v1}, Lcom/termux/app/ux/vnc/VncSurfaceView$$ExternalSyntheticLambda8;-><init>(Lcom/termux/app/ux/vnc/VncSurfaceView;IIZ)V

    invoke-virtual {v5, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 489
    return v2
.end method

.method synthetic lambda$injectKeyEvent$2$com-termux-app-ux-vnc-VncSurfaceView(IIZ)V
    .locals 4
    .param p1, "keySym"    # I
    .param p2, "meta"    # I
    .param p3, "down"    # Z

    .line 480
    iget-object v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->rfbLock:Ljava/lang/Object;

    monitor-enter v0

    .line 481
    :try_start_0
    iget-object v1, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->rfb:Lcom/termux/app/ux/vnc/RfbProto;

    if-eqz v1, :cond_1

    iget-boolean v1, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->running:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v1, :cond_0

    goto :goto_1

    .line 483
    :cond_0
    :try_start_1
    iget-object v1, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->rfb:Lcom/termux/app/ux/vnc/RfbProto;

    invoke-virtual {v1, p1, p2, p3}, Lcom/termux/app/ux/vnc/RfbProto;->writeKeyEvent(IIZ)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 486
    goto :goto_0

    .line 484
    :catchall_0
    move-exception v1

    .line 485
    .local v1, "t":Ljava/lang/Throwable;
    :try_start_2
    const-string v2, "VncSurfaceView"

    const-string v3, "key"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 487
    .end local v1    # "t":Ljava/lang/Throwable;
    :goto_0
    monitor-exit v0

    .line 488
    return-void

    .line 481
    :cond_1
    :goto_1
    monitor-exit v0

    return-void

    .line 487
    :catchall_1
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v1
.end method

.method synthetic lambda$notifyConnected$4$com-termux-app-ux-vnc-VncSurfaceView(II)V
    .locals 1
    .param p1, "w"    # I
    .param p2, "h"    # I

    .line 625
    iget-object v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->listener:Lcom/termux/app/ux/vnc/VncSurfaceView$Listener;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->listener:Lcom/termux/app/ux/vnc/VncSurfaceView$Listener;

    invoke-interface {v0, p1, p2}, Lcom/termux/app/ux/vnc/VncSurfaceView$Listener;->onConnected(II)V

    :cond_0
    return-void
.end method

.method synthetic lambda$notifyDisconnected$5$com-termux-app-ux-vnc-VncSurfaceView(Ljava/lang/String;)V
    .locals 1
    .param p1, "msg"    # Ljava/lang/String;

    .line 628
    iget-object v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->listener:Lcom/termux/app/ux/vnc/VncSurfaceView$Listener;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->listener:Lcom/termux/app/ux/vnc/VncSurfaceView$Listener;

    invoke-interface {v0, p1}, Lcom/termux/app/ux/vnc/VncSurfaceView$Listener;->onDisconnected(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$notifyError$6$com-termux-app-ux-vnc-VncSurfaceView(Ljava/lang/String;)V
    .locals 1
    .param p1, "msg"    # Ljava/lang/String;

    .line 631
    iget-object v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->listener:Lcom/termux/app/ux/vnc/VncSurfaceView$Listener;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->listener:Lcom/termux/app/ux/vnc/VncSurfaceView$Listener;

    invoke-interface {v0, p1}, Lcom/termux/app/ux/vnc/VncSurfaceView$Listener;->onError(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$sendKeySym$3$com-termux-app-ux-vnc-VncSurfaceView(I)V
    .locals 4
    .param p1, "keySym"    # I

    .line 538
    iget-object v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->rfbLock:Ljava/lang/Object;

    monitor-enter v0

    .line 539
    :try_start_0
    iget-object v1, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->rfb:Lcom/termux/app/ux/vnc/RfbProto;

    if-eqz v1, :cond_1

    iget-boolean v1, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->running:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v1, :cond_0

    goto :goto_1

    .line 541
    :cond_0
    :try_start_1
    iget-object v1, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->rfb:Lcom/termux/app/ux/vnc/RfbProto;

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-virtual {v1, p1, v3, v2}, Lcom/termux/app/ux/vnc/RfbProto;->writeKeyEvent(IIZ)V

    .line 542
    iget-object v1, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->rfb:Lcom/termux/app/ux/vnc/RfbProto;

    invoke-virtual {v1, p1, v3, v3}, Lcom/termux/app/ux/vnc/RfbProto;->writeKeyEvent(IIZ)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 545
    goto :goto_0

    .line 543
    :catchall_0
    move-exception v1

    .line 544
    .local v1, "t":Ljava/lang/Throwable;
    :try_start_2
    const-string v2, "VncSurfaceView"

    const-string v3, "text key"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 546
    .end local v1    # "t":Ljava/lang/Throwable;
    :goto_0
    monitor-exit v0

    .line 547
    return-void

    .line 539
    :cond_1
    :goto_1
    monitor-exit v0

    return-void

    .line 546
    :catchall_1
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v1
.end method

.method synthetic lambda$sendPointerClick$0$com-termux-app-ux-vnc-VncSurfaceView(III)V
    .locals 4
    .param p1, "x"    # I
    .param p2, "y"    # I
    .param p3, "buttonMask"    # I

    .line 422
    iget-object v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->rfbLock:Ljava/lang/Object;

    monitor-enter v0

    .line 423
    :try_start_0
    iget-object v1, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->rfb:Lcom/termux/app/ux/vnc/RfbProto;

    if-eqz v1, :cond_1

    iget-boolean v1, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->running:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v1, :cond_0

    goto :goto_1

    .line 425
    :cond_0
    :try_start_1
    iget-object v1, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->rfb:Lcom/termux/app/ux/vnc/RfbProto;

    const/4 v2, 0x0

    invoke-virtual {v1, p1, p2, v2, p3}, Lcom/termux/app/ux/vnc/RfbProto;->writePointerEvent(IIII)V

    .line 426
    iget-object v1, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->rfb:Lcom/termux/app/ux/vnc/RfbProto;

    invoke-virtual {v1, p1, p2, v2, v2}, Lcom/termux/app/ux/vnc/RfbProto;->writePointerEvent(IIII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 429
    goto :goto_0

    .line 427
    :catchall_0
    move-exception v1

    .line 428
    .local v1, "t":Ljava/lang/Throwable;
    :try_start_2
    const-string v2, "VncSurfaceView"

    const-string v3, "pointer click"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 430
    .end local v1    # "t":Ljava/lang/Throwable;
    :goto_0
    monitor-exit v0

    .line 431
    return-void

    .line 423
    :cond_1
    :goto_1
    monitor-exit v0

    return-void

    .line 430
    :catchall_1
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v1
.end method

.method synthetic lambda$sendPointerRaw$1$com-termux-app-ux-vnc-VncSurfaceView(III)V
    .locals 4
    .param p1, "x"    # I
    .param p2, "y"    # I
    .param p3, "buttonMask"    # I

    .line 442
    iget-object v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->rfbLock:Ljava/lang/Object;

    monitor-enter v0

    .line 443
    :try_start_0
    iget-object v1, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->rfb:Lcom/termux/app/ux/vnc/RfbProto;

    if-eqz v1, :cond_1

    iget-boolean v1, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->running:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v1, :cond_0

    goto :goto_1

    .line 445
    :cond_0
    :try_start_1
    iget-object v1, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->rfb:Lcom/termux/app/ux/vnc/RfbProto;

    const/4 v2, 0x0

    invoke-virtual {v1, p1, p2, v2, p3}, Lcom/termux/app/ux/vnc/RfbProto;->writePointerEvent(IIII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 448
    goto :goto_0

    .line 446
    :catchall_0
    move-exception v1

    .line 447
    .local v1, "t":Ljava/lang/Throwable;
    :try_start_2
    const-string v2, "VncSurfaceView"

    const-string v3, "pointer"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 449
    .end local v1    # "t":Ljava/lang/Throwable;
    :goto_0
    monitor-exit v0

    .line 450
    return-void

    .line 443
    :cond_1
    :goto_1
    monitor-exit v0

    return-void

    .line 449
    :catchall_1
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v1
.end method

.method public onCreateInputConnection(Landroid/view/inputmethod/EditorInfo;)Landroid/view/inputmethod/InputConnection;
    .locals 2
    .param p1, "outAttrs"    # Landroid/view/inputmethod/EditorInfo;

    .line 579
    const v0, 0x80001

    iput v0, p1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    .line 582
    const v0, 0x2000006

    iput v0, p1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    .line 583
    new-instance v0, Lcom/termux/app/ux/vnc/VncSurfaceView$1;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p0, v1}, Lcom/termux/app/ux/vnc/VncSurfaceView$1;-><init>(Lcom/termux/app/ux/vnc/VncSurfaceView;Landroid/view/View;Z)V

    return-object v0
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 115
    invoke-super {p0}, Landroid/view/SurfaceView;->onDetachedFromWindow()V

    .line 116
    iget-object v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->inputThread:Landroid/os/HandlerThread;

    if-eqz v0, :cond_0

    .line 117
    iget-object v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->inputThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->quit()Z

    .line 118
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->inputThread:Landroid/os/HandlerThread;

    .line 119
    iput-object v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->inputHandler:Landroid/os/Handler;

    .line 121
    :cond_0
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 9
    .param p1, "event"    # Landroid/view/MotionEvent;

    .line 346
    invoke-direct {p0}, Lcom/termux/app/ux/vnc/VncSurfaceView;->isConnected()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    .line 348
    :cond_0
    iget-boolean v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->mouseMode:Z

    if-eqz v0, :touch_legacy

    invoke-direct {p0, p1}, Lcom/termux/app/ux/vnc/VncSurfaceView;->handleMouseTouch(Landroid/view/MotionEvent;)Z

    move-result v0

    return v0

    :touch_legacy
    invoke-virtual {p0}, Lcom/termux/app/ux/vnc/VncSurfaceView;->requestFocus()Z

    .line 350
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 351
    .local v0, "action":I
    const/4 v2, 0x5

    const/4 v3, 0x2

    const/4 v4, 0x0

    if-ne v0, v2, :cond_1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v2

    if-lt v2, v3, :cond_1

    .line 352
    invoke-direct {p0}, Lcom/termux/app/ux/vnc/VncSurfaceView;->cancelVncLongPress()V

    .line 353
    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getX(I)F

    move-result v2

    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getY(I)F

    move-result v5

    invoke-direct {p0, v2, v5}, Lcom/termux/app/ux/vnc/VncSurfaceView;->toFramebuffer(FF)[I

    move-result-object v2

    .line 354
    .local v2, "p":[I
    aget v4, v2, v4

    aget v5, v2, v1

    invoke-direct {p0, v4, v5, v3}, Lcom/termux/app/ux/vnc/VncSurfaceView;->sendPointerClick(III)V

    .line 355
    return v1

    .line 358
    .end local v2    # "p":[I
    :cond_1
    if-nez v0, :cond_2

    .line 359
    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v2

    iput v2, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->activePointerId:I

    .line 360
    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getX(I)F

    move-result v2

    iput v2, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->lastX:F

    iput v2, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->downX:F

    .line 361
    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getY(I)F

    move-result v2

    iput v2, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->lastY:F

    iput v2, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->downY:F

    .line 362
    iput-boolean v4, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->longPressFired:Z

    .line 363
    iput v4, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->currentButtons:I

    .line 366
    iget v2, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->lastX:F

    iget v3, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->lastY:F

    invoke-direct {p0, v2, v3, v4}, Lcom/termux/app/ux/vnc/VncSurfaceView;->sendPointer(FFI)V

    .line 367
    iget-object v2, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->mainHandler:Landroid/os/Handler;

    iget-object v3, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->longPressRunnable:Ljava/lang/Runnable;

    const-wide/16 v4, 0x1f4

    invoke-virtual {v2, v3, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 368
    return v1

    .line 371
    :cond_2
    const/high16 v2, 0x41400000    # 12.0f

    if-ne v0, v3, :cond_6

    .line 372
    iget v3, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->activePointerId:I

    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v3

    .line 373
    .local v3, "idx":I
    if-gez v3, :cond_3

    return v1

    .line 374
    :cond_3
    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getX(I)F

    move-result v5

    iput v5, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->lastX:F

    .line 375
    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getY(I)F

    move-result v5

    iput v5, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->lastY:F

    .line 376
    iget-boolean v5, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->longPressFired:Z

    if-nez v5, :cond_5

    iget v5, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->lastX:F

    iget v6, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->downX:F

    sub-float/2addr v5, v6

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    cmpl-float v5, v5, v2

    if-gtz v5, :cond_4

    iget v5, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->lastY:F

    iget v6, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->downY:F

    sub-float/2addr v5, v6

    .line 377
    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    cmpl-float v2, v5, v2

    if-lez v2, :cond_5

    .line 378
    :cond_4
    invoke-direct {p0}, Lcom/termux/app/ux/vnc/VncSurfaceView;->cancelVncLongPress()V

    .line 381
    :cond_5
    iget v2, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->lastX:F

    iget v5, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->lastY:F

    invoke-direct {p0, v2, v5, v4}, Lcom/termux/app/ux/vnc/VncSurfaceView;->sendPointer(FFI)V

    .line 382
    return v1

    .line 385
    .end local v3    # "idx":I
    :cond_6
    if-eq v0, v1, :cond_8

    const/4 v3, 0x3

    if-ne v0, v3, :cond_7

    goto :goto_0

    .line 404
    :cond_7
    return v1

    .line 386
    :cond_8
    :goto_0
    iget v3, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->activePointerId:I

    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v3

    .line 387
    .restart local v3    # "idx":I
    if-ltz v3, :cond_9

    .line 388
    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getX(I)F

    move-result v5

    iput v5, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->lastX:F

    .line 389
    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getY(I)F

    move-result v5

    iput v5, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->lastY:F

    .line 391
    :cond_9
    iget-boolean v5, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->longPressFired:Z

    .line 392
    .local v5, "wasLongPress":Z
    iget v6, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->lastX:F

    iget v7, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->downX:F

    sub-float/2addr v6, v7

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    cmpl-float v6, v6, v2

    if-gtz v6, :cond_b

    iget v6, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->lastY:F

    iget v7, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->downY:F

    sub-float/2addr v6, v7

    .line 393
    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    cmpl-float v2, v6, v2

    if-lez v2, :cond_a

    goto :goto_1

    :cond_a
    const/4 v2, 0x0

    goto :goto_2

    :cond_b
    :goto_1
    const/4 v2, 0x1

    .line 394
    .local v2, "moved":Z
    :goto_2
    invoke-direct {p0}, Lcom/termux/app/ux/vnc/VncSurfaceView;->cancelVncLongPress()V

    .line 395
    if-nez v5, :cond_c

    if-nez v2, :cond_c

    if-ne v0, v1, :cond_c

    .line 397
    iget v6, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->lastX:F

    iget v7, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->lastY:F

    invoke-direct {p0, v6, v7}, Lcom/termux/app/ux/vnc/VncSurfaceView;->toFramebuffer(FF)[I

    move-result-object v6

    .line 398
    .local v6, "p":[I
    aget v7, v6, v4

    aget v8, v6, v1

    invoke-direct {p0, v7, v8, v1}, Lcom/termux/app/ux/vnc/VncSurfaceView;->sendPointerClick(III)V

    .line 400
    .end local v6    # "p":[I
    :cond_c
    iput v4, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->currentButtons:I

    .line 401
    const/4 v4, -0x1

    iput v4, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->activePointerId:I

    .line 402
    return v1
.end method

.method public setListener(Lcom/termux/app/ux/vnc/VncSurfaceView$Listener;)V
    .locals 0
    .param p1, "listener"    # Lcom/termux/app/ux/vnc/VncSurfaceView$Listener;

    .line 124
    iput-object p1, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->listener:Lcom/termux/app/ux/vnc/VncSurfaceView$Listener;

    .line 125
    return-void
.end method

.method public isMouseMode()Z
    .locals 1

    iget-boolean v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->mouseMode:Z

    return v0
.end method

.method public setMouseMode(Z)V
    .locals 1
    .param p1, "on"    # Z

    iput-boolean p1, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->mouseMode:Z

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->mouseDown:Z

    iput-boolean v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->tapPending:Z

    iput-boolean v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView;->downMoved:Z

    :cond_0
    invoke-direct {p0}, Lcom/termux/app/ux/vnc/VncSurfaceView;->redraw()V

    return-void
.end method

.method public showKeyboard()V
    .locals 2

    .line 157
    invoke-virtual {p0}, Lcom/termux/app/ux/vnc/VncSurfaceView;->requestFocus()Z

    .line 158
    invoke-virtual {p0}, Lcom/termux/app/ux/vnc/VncSurfaceView;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 159
    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 160
    .local v0, "imm":Landroid/view/inputmethod/InputMethodManager;
    if-eqz v0, :cond_0

    const/4 v1, 0x1

    invoke-virtual {v0, p0, v1}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    .line 161
    :cond_0
    return-void
.end method

.method public surfaceChanged(Landroid/view/SurfaceHolder;III)V
    .locals 0
    .param p1, "holder"    # Landroid/view/SurfaceHolder;
    .param p2, "format"    # I
    .param p3, "width"    # I
    .param p4, "height"    # I

    .line 620
    invoke-direct {p0}, Lcom/termux/app/ux/vnc/VncSurfaceView;->drawFrame()V

    return-void
.end method

.method public surfaceCreated(Landroid/view/SurfaceHolder;)V
    .locals 0
    .param p1, "holder"    # Landroid/view/SurfaceHolder;

    .line 619
    invoke-direct {p0}, Lcom/termux/app/ux/vnc/VncSurfaceView;->drawFrame()V

    return-void
.end method

.method public surfaceDestroyed(Landroid/view/SurfaceHolder;)V
    .locals 0
    .param p1, "holder"    # Landroid/view/SurfaceHolder;

    .line 621
    return-void
.end method
