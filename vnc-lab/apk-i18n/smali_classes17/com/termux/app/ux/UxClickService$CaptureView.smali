.class Lcom/termux/app/ux/UxClickService$CaptureView;
.super Landroid/view/View;
.source "UxClickService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/UxClickService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CaptureView"
.end annotation


# instance fields
.field private final fill:Landroid/graphics/Paint;

.field private final marks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "[F>;"
        }
    .end annotation
.end field

.field private final r:Landroid/graphics/Rect;

.field private final ring:Landroid/graphics/Paint;

.field private final text:Landroid/graphics/Paint;

.field final synthetic this$0:Lcom/termux/app/ux/UxClickService;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxClickService;)V
    .locals 2

    .line 986
    iput-object p1, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    .line 987
    invoke-static {p1}, Lcom/termux/app/ux/UxClickService;->access$1300(Lcom/termux/app/ux/UxClickService;)Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 970
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->ring:Landroid/graphics/Paint;

    .line 971
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->fill:Landroid/graphics/Paint;

    .line 972
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->text:Landroid/graphics/Paint;

    .line 973
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->r:Landroid/graphics/Rect;

    .line 984
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->marks:Ljava/util/List;

    .line 988
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->ring:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 989
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->ring:Landroid/graphics/Paint;

    const/high16 v1, 0x40000000    # 2.0f

    invoke-static {p1, v1}, Lcom/termux/app/ux/UxClickService;->access$1400(Lcom/termux/app/ux/UxClickService;F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 990
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->ring:Landroid/graphics/Paint;

    const v1, -0x9495

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 991
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->fill:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 992
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->fill:Landroid/graphics/Paint;

    const v1, 0x33ff6b6b

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 993
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->text:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 994
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->text:Landroid/graphics/Paint;

    const/high16 v1, 0x41300000    # 11.0f

    invoke-static {p1, v1}, Lcom/termux/app/ux/UxClickService;->access$1400(Lcom/termux/app/ux/UxClickService;F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 995
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->text:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 996
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 9

    .line 1022
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 1023
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->marks:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 1024
    iget-object v2, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->marks:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [F

    .line 1025
    aget v3, v2, v0

    const/4 v4, 0x1

    aget v5, v2, v4

    iget-object v6, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    const/high16 v7, 0x41500000    # 13.0f

    invoke-static {v6, v7}, Lcom/termux/app/ux/UxClickService;->access$1400(Lcom/termux/app/ux/UxClickService;F)I

    move-result v6

    int-to-float v6, v6

    iget-object v8, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v5, v6, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1026
    aget v3, v2, v0

    aget v5, v2, v4

    iget-object v6, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v6, v7}, Lcom/termux/app/ux/UxClickService;->access$1400(Lcom/termux/app/ux/UxClickService;F)I

    move-result v6

    int-to-float v6, v6

    iget-object v7, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->ring:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v5, v6, v7}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1027
    add-int/lit8 v1, v1, 0x1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    .line 1028
    iget-object v5, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->text:Landroid/graphics/Paint;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v6

    iget-object v7, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->r:Landroid/graphics/Rect;

    invoke-virtual {v5, v3, v0, v6, v7}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 1029
    aget v5, v2, v0

    aget v2, v2, v4

    iget-object v4, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->r:Landroid/graphics/Rect;

    invoke-virtual {v4}, Landroid/graphics/Rect;->height()I

    move-result v4

    int-to-float v4, v4

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v4, v6

    add-float/2addr v2, v4

    iget-object v4, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->text:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v5, v2, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1023
    goto :goto_0

    .line 1031
    :cond_0
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 1000
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 1003
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {p1}, Lcom/termux/app/ux/UxClickService;->access$1500(Lcom/termux/app/ux/UxClickService;)V

    .line 1004
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 5

    .line 1008
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 1012
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v3

    invoke-static {v0, v2, v3}, Lcom/termux/app/ux/UxClickService;->access$1600(Lcom/termux/app/ux/UxClickService;FF)V

    .line 1013
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->marks:Ljava/util/List;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    const/4 v3, 0x2

    new-array v3, v3, [F

    const/4 v4, 0x0

    aput v2, v3, v4

    aput p1, v3, v1

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1014
    invoke-virtual {p0}, Lcom/termux/app/ux/UxClickService$CaptureView;->invalidate()V

    .line 1015
    return v1

    .line 1017
    :cond_0
    return v1
.end method
