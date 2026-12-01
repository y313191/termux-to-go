.class Lcom/termux/app/ux/UxSmartFlow$GestureCapture;
.super Landroid/view/View;
.source "UxSmartFlow.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/UxSmartFlow;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "GestureCapture"
.end annotation


# instance fields
.field private drawing:Z

.field private final fill:Landroid/graphics/Paint;

.field private final path:Landroid/graphics/Path;

.field private t0:J

.field final synthetic this$0:Lcom/termux/app/ux/UxSmartFlow;

.field private x0:F

.field private x1:F

.field private y0:F

.field private y1:F


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxSmartFlow;)V
    .locals 2

    .line 1314
    iput-object p1, p0, Lcom/termux/app/ux/UxSmartFlow$GestureCapture;->this$0:Lcom/termux/app/ux/UxSmartFlow;

    .line 1315
    invoke-static {p1}, Lcom/termux/app/ux/UxSmartFlow;->access$2200(Lcom/termux/app/ux/UxSmartFlow;)Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1305
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/termux/app/ux/UxSmartFlow$GestureCapture;->fill:Landroid/graphics/Paint;

    .line 1306
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/termux/app/ux/UxSmartFlow$GestureCapture;->path:Landroid/graphics/Path;

    .line 1316
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartFlow$GestureCapture;->fill:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1317
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartFlow$GestureCapture;->fill:Landroid/graphics/Paint;

    const/high16 v1, 0x40400000    # 3.0f

    invoke-static {p1, v1}, Lcom/termux/app/ux/UxSmartFlow;->access$2000(Lcom/termux/app/ux/UxSmartFlow;F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1318
    iget-object p1, p0, Lcom/termux/app/ux/UxSmartFlow$GestureCapture;->fill:Landroid/graphics/Paint;

    const v0, -0xc47d0a

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 1319
    const/high16 p1, 0xd000000

    invoke-virtual {p0, p1}, Lcom/termux/app/ux/UxSmartFlow$GestureCapture;->setBackgroundColor(I)V

    .line 1320
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 2

    .line 1363
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 1364
    iget-boolean v0, p0, Lcom/termux/app/ux/UxSmartFlow$GestureCapture;->drawing:Z

    if-eqz v0, :cond_0

    .line 1365
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartFlow$GestureCapture;->path:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/termux/app/ux/UxSmartFlow$GestureCapture;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1367
    :cond_0
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 11

    .line 1324
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x1

    packed-switch v0, :pswitch_data_0

    .line 1357
    return v1

    .line 1337
    :pswitch_0
    iget-boolean v0, p0, Lcom/termux/app/ux/UxSmartFlow$GestureCapture;->drawing:Z

    if-eqz v0, :cond_0

    .line 1338
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxSmartFlow$GestureCapture;->x1:F

    .line 1339
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxSmartFlow$GestureCapture;->y1:F

    .line 1340
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartFlow$GestureCapture;->path:Landroid/graphics/Path;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-virtual {v0, v2, p1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1341
    invoke-virtual {p0}, Lcom/termux/app/ux/UxSmartFlow$GestureCapture;->invalidate()V

    .line 1343
    :cond_0
    return v1

    .line 1346
    :pswitch_1
    iget-boolean v0, p0, Lcom/termux/app/ux/UxSmartFlow$GestureCapture;->drawing:Z

    if-nez v0, :cond_1

    .line 1347
    return v1

    .line 1349
    :cond_1
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxSmartFlow$GestureCapture;->drawing:Z

    .line 1350
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v2

    iput v2, p0, Lcom/termux/app/ux/UxSmartFlow$GestureCapture;->x1:F

    .line 1351
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Lcom/termux/app/ux/UxSmartFlow$GestureCapture;->y1:F

    .line 1352
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/termux/app/ux/UxSmartFlow$GestureCapture;->t0:J

    sub-long/2addr v2, v4

    long-to-int v9, v2

    .line 1353
    iget p1, p0, Lcom/termux/app/ux/UxSmartFlow$GestureCapture;->x1:F

    iget v2, p0, Lcom/termux/app/ux/UxSmartFlow$GestureCapture;->x0:F

    sub-float/2addr p1, v2

    float-to-double v2, p1

    iget p1, p0, Lcom/termux/app/ux/UxSmartFlow$GestureCapture;->y1:F

    iget v4, p0, Lcom/termux/app/ux/UxSmartFlow$GestureCapture;->y0:F

    sub-float/2addr p1, v4

    float-to-double v4, p1

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v2

    iget-object p1, p0, Lcom/termux/app/ux/UxSmartFlow$GestureCapture;->this$0:Lcom/termux/app/ux/UxSmartFlow;

    const/high16 v4, 0x41c00000    # 24.0f

    invoke-static {p1, v4}, Lcom/termux/app/ux/UxSmartFlow;->access$2000(Lcom/termux/app/ux/UxSmartFlow;F)I

    move-result p1

    int-to-double v4, p1

    cmpl-double p1, v2, v4

    if-lez p1, :cond_2

    const/4 v10, 0x1

    goto :goto_0

    :cond_2
    const/4 v10, 0x0

    .line 1354
    :goto_0
    iget-object v4, p0, Lcom/termux/app/ux/UxSmartFlow$GestureCapture;->this$0:Lcom/termux/app/ux/UxSmartFlow;

    iget v5, p0, Lcom/termux/app/ux/UxSmartFlow$GestureCapture;->x0:F

    iget v6, p0, Lcom/termux/app/ux/UxSmartFlow$GestureCapture;->y0:F

    iget v7, p0, Lcom/termux/app/ux/UxSmartFlow$GestureCapture;->x1:F

    iget v8, p0, Lcom/termux/app/ux/UxSmartFlow$GestureCapture;->y1:F

    invoke-static/range {v4 .. v10}, Lcom/termux/app/ux/UxSmartFlow;->access$2300(Lcom/termux/app/ux/UxSmartFlow;FFFFIZ)V

    .line 1355
    return v1

    .line 1326
    :pswitch_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxSmartFlow$GestureCapture;->x0:F

    .line 1327
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxSmartFlow$GestureCapture;->y0:F

    .line 1328
    iget v0, p0, Lcom/termux/app/ux/UxSmartFlow$GestureCapture;->x0:F

    iput v0, p0, Lcom/termux/app/ux/UxSmartFlow$GestureCapture;->x1:F

    .line 1329
    iget v0, p0, Lcom/termux/app/ux/UxSmartFlow$GestureCapture;->y0:F

    iput v0, p0, Lcom/termux/app/ux/UxSmartFlow$GestureCapture;->y1:F

    .line 1330
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/termux/app/ux/UxSmartFlow$GestureCapture;->t0:J

    .line 1331
    iput-boolean v1, p0, Lcom/termux/app/ux/UxSmartFlow$GestureCapture;->drawing:Z

    .line 1332
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartFlow$GestureCapture;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 1333
    iget-object v0, p0, Lcom/termux/app/ux/UxSmartFlow$GestureCapture;->path:Landroid/graphics/Path;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-virtual {v0, v2, p1}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1334
    invoke-virtual {p0}, Lcom/termux/app/ux/UxSmartFlow$GestureCapture;->invalidate()V

    .line 1335
    return v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method
