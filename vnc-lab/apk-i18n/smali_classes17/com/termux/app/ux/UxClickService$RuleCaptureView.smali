.class Lcom/termux/app/ux/UxClickService$RuleCaptureView;
.super Landroid/view/View;
.source "UxClickService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/UxClickService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "RuleCaptureView"
.end annotation


# instance fields
.field private dragging:Z

.field private ex:F

.field private ey:F

.field private final fill:Landroid/graphics/Paint;

.field private final label:Landroid/graphics/Paint;

.field private final line:Landroid/graphics/Paint;

.field private final ring:Landroid/graphics/Paint;

.field private sx:F

.field private sy:F

.field final synthetic this$0:Lcom/termux/app/ux/UxClickService;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxClickService;)V
    .locals 3

    .line 1354
    iput-object p1, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    .line 1355
    invoke-static {p1}, Lcom/termux/app/ux/UxClickService;->access$1300(Lcom/termux/app/ux/UxClickService;)Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1344
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->ring:Landroid/graphics/Paint;

    .line 1345
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->fill:Landroid/graphics/Paint;

    .line 1346
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->line:Landroid/graphics/Paint;

    .line 1347
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->label:Landroid/graphics/Paint;

    .line 1356
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->ring:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1357
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->ring:Landroid/graphics/Paint;

    const/high16 v1, 0x40000000    # 2.0f

    invoke-static {p1, v1}, Lcom/termux/app/ux/UxClickService;->access$1400(Lcom/termux/app/ux/UxClickService;F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1358
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->ring:Landroid/graphics/Paint;

    const v1, -0xcb2c67

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1359
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->fill:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1360
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->fill:Landroid/graphics/Paint;

    const v2, 0x3334d399

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1361
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->line:Landroid/graphics/Paint;

    const/high16 v2, 0x40400000    # 3.0f

    invoke-static {p1, v2}, Lcom/termux/app/ux/UxClickService;->access$1400(Lcom/termux/app/ux/UxClickService;F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1362
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->line:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1363
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->label:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1364
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->label:Landroid/graphics/Paint;

    const/high16 v1, 0x41400000    # 12.0f

    invoke-static {p1, v1}, Lcom/termux/app/ux/UxClickService;->access$1400(Lcom/termux/app/ux/UxClickService;F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1365
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 8

    .line 1426
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 1427
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickService;->access$3000(Lcom/termux/app/ux/UxClickService;)Z

    move-result v0

    if-nez v0, :cond_0

    iget v0, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->sx:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    iget v0, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->sy:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    .line 1428
    return-void

    .line 1430
    :cond_0
    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->dragging:Z

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickService;->access$3000(Lcom/termux/app/ux/UxClickService;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickService;->access$3100(Lcom/termux/app/ux/UxClickService;)[I

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    .line 1431
    invoke-static {v0}, Lcom/termux/app/ux/UxClickService;->access$3100(Lcom/termux/app/ux/UxClickService;)[I

    move-result-object v0

    const/4 v1, 0x0

    aget v0, v0, v1

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    goto :goto_0

    :cond_1
    move-object v2, p1

    goto :goto_1

    .line 1430
    :cond_2
    move-object v2, p1

    goto :goto_1

    .line 1432
    :cond_3
    :goto_0
    iget v3, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->sx:F

    iget v4, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->sy:F

    iget v5, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->ex:F

    iget v6, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->ey:F

    iget-object v7, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->line:Landroid/graphics/Paint;

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 1434
    :goto_1
    iget p1, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->sx:F

    iget v0, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->sy:F

    iget-object v1, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    const/high16 v3, 0x41600000    # 14.0f

    invoke-static {v1, v3}, Lcom/termux/app/ux/UxClickService;->access$1400(Lcom/termux/app/ux/UxClickService;F)I

    move-result v1

    int-to-float v1, v1

    iget-object v4, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->fill:Landroid/graphics/Paint;

    invoke-virtual {v2, p1, v0, v1, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1435
    iget p1, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->sx:F

    iget v0, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->sy:F

    iget-object v1, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v1, v3}, Lcom/termux/app/ux/UxClickService;->access$1400(Lcom/termux/app/ux/UxClickService;F)I

    move-result v1

    int-to-float v1, v1

    iget-object v4, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->ring:Landroid/graphics/Paint;

    invoke-virtual {v2, p1, v0, v1, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1436
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u8d77\u70b9 ("

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickService;->access$2500(Lcom/termux/app/ux/UxClickService;)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ","

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v1, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v1}, Lcom/termux/app/ux/UxClickService;->access$2600(Lcom/termux/app/ux/UxClickService;)F

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ")"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget v4, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->sx:F

    iget-object v5, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    .line 1437
    const/high16 v6, 0x41900000    # 18.0f

    invoke-static {v5, v6}, Lcom/termux/app/ux/UxClickService;->access$1400(Lcom/termux/app/ux/UxClickService;F)I

    move-result v5

    int-to-float v5, v5

    add-float/2addr v4, v5

    iget v5, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->sy:F

    iget-object v6, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    const/high16 v7, 0x41000000    # 8.0f

    invoke-static {v6, v7}, Lcom/termux/app/ux/UxClickService;->access$1400(Lcom/termux/app/ux/UxClickService;F)I

    move-result v6

    int-to-float v6, v6

    sub-float/2addr v5, v6

    iget-object v6, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->label:Landroid/graphics/Paint;

    .line 1436
    invoke-virtual {v2, p1, v4, v5, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1438
    iget-boolean p1, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->dragging:Z

    if-nez p1, :cond_4

    iget-object p1, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {p1}, Lcom/termux/app/ux/UxClickService;->access$3000(Lcom/termux/app/ux/UxClickService;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 1439
    :cond_4
    iget p1, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->ex:F

    iget v4, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->ey:F

    iget-object v5, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    const/high16 v6, 0x41200000    # 10.0f

    invoke-static {v5, v6}, Lcom/termux/app/ux/UxClickService;->access$1400(Lcom/termux/app/ux/UxClickService;F)I

    move-result v5

    int-to-float v5, v5

    iget-object v7, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->fill:Landroid/graphics/Paint;

    invoke-virtual {v2, p1, v4, v5, v7}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1440
    iget p1, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->ex:F

    iget v4, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->ey:F

    iget-object v5, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v5, v6}, Lcom/termux/app/ux/UxClickService;->access$1400(Lcom/termux/app/ux/UxClickService;F)I

    move-result v5

    int-to-float v5, v5

    iget-object v6, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->ring:Landroid/graphics/Paint;

    invoke-virtual {v2, p1, v4, v5, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1441
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u7ec8\u70b9 ("

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v4, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v4}, Lcom/termux/app/ux/UxClickService;->access$2700(Lcom/termux/app/ux/UxClickService;)F

    move-result v4

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickService;->access$2800(Lcom/termux/app/ux/UxClickService;)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget v0, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->ex:F

    iget-object v1, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    .line 1442
    invoke-static {v1, v3}, Lcom/termux/app/ux/UxClickService;->access$1400(Lcom/termux/app/ux/UxClickService;F)I

    move-result v1

    int-to-float v1, v1

    add-float/2addr v0, v1

    iget v1, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->ey:F

    iget-object v3, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    const/high16 v4, 0x41b00000    # 22.0f

    invoke-static {v3, v4}, Lcom/termux/app/ux/UxClickService;->access$1400(Lcom/termux/app/ux/UxClickService;F)I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v1, v3

    iget-object v3, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->label:Landroid/graphics/Paint;

    .line 1441
    invoke-virtual {v2, p1, v0, v1, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1444
    :cond_5
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 11

    .line 1369
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickService;->access$2400(Lcom/termux/app/ux/UxClickService;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 1370
    return v1

    .line 1372
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 1373
    const/4 v2, 0x1

    if-nez v0, :cond_1

    .line 1374
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v3

    invoke-static {v0, v3}, Lcom/termux/app/ux/UxClickService;->access$2502(Lcom/termux/app/ux/UxClickService;F)F

    .line 1375
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v3

    invoke-static {v0, v3}, Lcom/termux/app/ux/UxClickService;->access$2602(Lcom/termux/app/ux/UxClickService;F)F

    .line 1376
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    iget-object v3, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v3}, Lcom/termux/app/ux/UxClickService;->access$2500(Lcom/termux/app/ux/UxClickService;)F

    move-result v3

    invoke-static {v0, v3}, Lcom/termux/app/ux/UxClickService;->access$2702(Lcom/termux/app/ux/UxClickService;F)F

    .line 1377
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    iget-object v3, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v3}, Lcom/termux/app/ux/UxClickService;->access$2600(Lcom/termux/app/ux/UxClickService;)F

    move-result v3

    invoke-static {v0, v3}, Lcom/termux/app/ux/UxClickService;->access$2802(Lcom/termux/app/ux/UxClickService;F)F

    .line 1378
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    invoke-static {v0, v3, v4}, Lcom/termux/app/ux/UxClickService;->access$2902(Lcom/termux/app/ux/UxClickService;J)J

    .line 1379
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxClickService;->access$3002(Lcom/termux/app/ux/UxClickService;Z)Z

    .line 1380
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->sx:F

    .line 1381
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->sy:F

    .line 1382
    iget p1, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->sx:F

    iput p1, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->ex:F

    .line 1383
    iget p1, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->sy:F

    iput p1, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->ey:F

    .line 1384
    iput-boolean v1, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->dragging:Z

    .line 1385
    invoke-virtual {p0}, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->invalidate()V

    .line 1386
    return v2

    .line 1388
    :cond_1
    const/4 v3, 0x2

    if-ne v0, v3, :cond_3

    .line 1389
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->ex:F

    .line 1390
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->ey:F

    .line 1391
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v3

    invoke-static {v0, v3}, Lcom/termux/app/ux/UxClickService;->access$2702(Lcom/termux/app/ux/UxClickService;F)F

    .line 1392
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    invoke-static {v0, p1}, Lcom/termux/app/ux/UxClickService;->access$2802(Lcom/termux/app/ux/UxClickService;F)F

    .line 1393
    iget p1, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->ex:F

    iget v0, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->sx:F

    sub-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    iget v0, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->ey:F

    iget v3, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->sy:F

    sub-float/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    add-float/2addr p1, v0

    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    const/high16 v3, 0x41400000    # 12.0f

    invoke-static {v0, v3}, Lcom/termux/app/ux/UxClickService;->access$1400(Lcom/termux/app/ux/UxClickService;F)I

    move-result v0

    int-to-float v0, v0

    cmpl-float p1, p1, v0

    if-lez p1, :cond_2

    const/4 v1, 0x1

    :cond_2
    iput-boolean v1, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->dragging:Z

    .line 1394
    invoke-virtual {p0}, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->invalidate()V

    .line 1395
    return v2

    .line 1397
    :cond_3
    const/4 v3, 0x3

    if-eq v0, v2, :cond_5

    if-ne v0, v3, :cond_4

    goto :goto_0

    .line 1421
    :cond_4
    return v2

    .line 1398
    :cond_5
    :goto_0
    if-ne v0, v3, :cond_6

    .line 1399
    return v2

    .line 1401
    :cond_6
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    .line 1402
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v3

    .line 1403
    iget-object v4, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v4, v0}, Lcom/termux/app/ux/UxClickService;->access$2702(Lcom/termux/app/ux/UxClickService;F)F

    .line 1404
    iget-object v4, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v4, v3}, Lcom/termux/app/ux/UxClickService;->access$2802(Lcom/termux/app/ux/UxClickService;F)F

    .line 1405
    iget-object v4, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v4}, Lcom/termux/app/ux/UxClickService;->access$2500(Lcom/termux/app/ux/UxClickService;)F

    move-result v4

    sub-float v4, v0, v4

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    iget-object v5, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v5}, Lcom/termux/app/ux/UxClickService;->access$2600(Lcom/termux/app/ux/UxClickService;)F

    move-result v5

    sub-float v5, v3, v5

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    add-float/2addr v4, v5

    iget-object v5, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    const/high16 v6, 0x41c00000    # 24.0f

    invoke-static {v5, v6}, Lcom/termux/app/ux/UxClickService;->access$1400(Lcom/termux/app/ux/UxClickService;F)I

    move-result v5

    int-to-float v5, v5

    cmpl-float v4, v4, v5

    if-lez v4, :cond_7

    const/4 v5, 0x1

    goto :goto_1

    :cond_7
    const/4 v5, 0x0

    .line 1406
    :goto_1
    nop

    .line 1407
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    iget-object v1, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v1}, Lcom/termux/app/ux/UxClickService;->access$2900(Lcom/termux/app/ux/UxClickService;)J

    move-result-wide v8

    sub-long/2addr v6, v8

    .line 1406
    const-wide/16 v8, 0x1388

    invoke-static {v8, v9, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v6

    const-wide/16 v8, 0x64

    invoke-static {v8, v9, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    long-to-int v1, v6

    .line 1408
    iget-object v4, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    .line 1409
    iget-object v6, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    .line 1410
    invoke-static {v6}, Lcom/termux/app/ux/UxClickService;->access$2500(Lcom/termux/app/ux/UxClickService;)F

    move-result v6

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    iget-object v7, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v7}, Lcom/termux/app/ux/UxClickService;->access$2600(Lcom/termux/app/ux/UxClickService;)F

    move-result v7

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    .line 1411
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v8

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v9

    .line 1412
    if-eqz v5, :cond_8

    move v10, v1

    goto :goto_2

    :cond_8
    const/16 v1, 0x1f4

    const/16 v10, 0x1f4

    :goto_2
    filled-new-array/range {v5 .. v10}, [I

    move-result-object v0

    .line 1408
    invoke-static {v4, v0}, Lcom/termux/app/ux/UxClickService;->access$3102(Lcom/termux/app/ux/UxClickService;[I)[I

    .line 1414
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v0, v2}, Lcom/termux/app/ux/UxClickService;->access$3002(Lcom/termux/app/ux/UxClickService;Z)Z

    .line 1415
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->ex:F

    .line 1416
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->ey:F

    .line 1417
    invoke-virtual {p0}, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->invalidate()V

    .line 1418
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService$RuleCaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {p1}, Lcom/termux/app/ux/UxClickService;->access$3200(Lcom/termux/app/ux/UxClickService;)V

    .line 1419
    return v2
.end method
