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
.field private curX:F

.field private curY:F

.field private downAt:J

.field private downRawX:F

.field private downRawY:F

.field private downX:F

.field private downY:F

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

.field private tracking:Z


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxClickService;)V
    .locals 2

    .line 1047
    iput-object p1, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    .line 1048
    invoke-static {p1}, Lcom/termux/app/ux/UxClickService;->access$1300(Lcom/termux/app/ux/UxClickService;)Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1021
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->ring:Landroid/graphics/Paint;

    .line 1022
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->fill:Landroid/graphics/Paint;

    .line 1023
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->text:Landroid/graphics/Paint;

    .line 1024
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->r:Landroid/graphics/Rect;

    .line 1035
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->marks:Ljava/util/List;

    .line 1049
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->ring:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1050
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->ring:Landroid/graphics/Paint;

    const/high16 v1, 0x40000000    # 2.0f

    invoke-static {p1, v1}, Lcom/termux/app/ux/UxClickService;->access$1400(Lcom/termux/app/ux/UxClickService;F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1051
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->ring:Landroid/graphics/Paint;

    const v1, -0x9495

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1052
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->fill:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1053
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->fill:Landroid/graphics/Paint;

    const v1, 0x33ff6b6b

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1054
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->text:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1055
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->text:Landroid/graphics/Paint;

    const/high16 v1, 0x41300000    # 11.0f

    invoke-static {p1, v1}, Lcom/termux/app/ux/UxClickService;->access$1400(Lcom/termux/app/ux/UxClickService;F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1056
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->text:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 1057
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 14

    .line 1121
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 1123
    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->tracking:Z

    if-eqz v0, :cond_0

    .line 1124
    iget v2, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->downX:F

    iget v3, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->downY:F

    iget v4, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->curX:F

    iget v5, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->curY:F

    iget-object v6, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->ring:Landroid/graphics/Paint;

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto :goto_0

    .line 1123
    :cond_0
    move-object v1, p1

    .line 1126
    :goto_0
    const/4 p1, 0x0

    const/4 v0, 0x0

    :goto_1
    iget-object v2, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->marks:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_2

    .line 1127
    iget-object v2, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->marks:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [F

    .line 1128
    add-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    .line 1129
    const/4 v4, 0x4

    aget v4, v2, v4

    const/4 v5, 0x0

    const/high16 v6, 0x40000000    # 2.0f

    const/4 v13, 0x1

    cmpl-float v4, v4, v5

    if-lez v4, :cond_1

    .line 1131
    aget v8, v2, p1

    aget v9, v2, v13

    const/4 v4, 0x2

    aget v10, v2, v4

    const/4 v5, 0x3

    aget v11, v2, v5

    iget-object v12, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->ring:Landroid/graphics/Paint;

    move-object v7, v1

    invoke-virtual/range {v7 .. v12}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 1132
    aget v7, v2, v4

    aget v8, v2, v5

    iget-object v9, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    const/high16 v10, 0x40c00000    # 6.0f

    invoke-static {v9, v10}, Lcom/termux/app/ux/UxClickService;->access$1400(Lcom/termux/app/ux/UxClickService;F)I

    move-result v9

    int-to-float v9, v9

    iget-object v11, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->fill:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v8, v9, v11}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1133
    aget v4, v2, v4

    aget v5, v2, v5

    iget-object v7, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v7, v10}, Lcom/termux/app/ux/UxClickService;->access$1400(Lcom/termux/app/ux/UxClickService;F)I

    move-result v7

    int-to-float v7, v7

    iget-object v8, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->ring:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v5, v7, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1134
    iget-object v4, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->text:Landroid/graphics/Paint;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    iget-object v7, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->r:Landroid/graphics/Rect;

    invoke-virtual {v4, v3, p1, v5, v7}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 1135
    aget v4, v2, p1

    aget v2, v2, v13

    iget-object v5, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->r:Landroid/graphics/Rect;

    invoke-virtual {v5}, Landroid/graphics/Rect;->height()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v5, v6

    add-float/2addr v2, v5

    iget-object v5, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->text:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v4, v2, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_2

    .line 1137
    :cond_1
    aget v4, v2, p1

    aget v5, v2, v13

    iget-object v7, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    const/high16 v8, 0x41500000    # 13.0f

    invoke-static {v7, v8}, Lcom/termux/app/ux/UxClickService;->access$1400(Lcom/termux/app/ux/UxClickService;F)I

    move-result v7

    int-to-float v7, v7

    iget-object v9, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->fill:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v5, v7, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1138
    aget v4, v2, p1

    aget v5, v2, v13

    iget-object v7, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v7, v8}, Lcom/termux/app/ux/UxClickService;->access$1400(Lcom/termux/app/ux/UxClickService;F)I

    move-result v7

    int-to-float v7, v7

    iget-object v8, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->ring:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v5, v7, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1139
    iget-object v4, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->text:Landroid/graphics/Paint;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    iget-object v7, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->r:Landroid/graphics/Rect;

    invoke-virtual {v4, v3, p1, v5, v7}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 1140
    aget v4, v2, p1

    aget v2, v2, v13

    iget-object v5, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->r:Landroid/graphics/Rect;

    invoke-virtual {v5}, Landroid/graphics/Rect;->height()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v5, v6

    add-float/2addr v2, v5

    iget-object v5, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->text:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v4, v2, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1126
    :goto_2
    goto/16 :goto_1

    .line 1143
    :cond_2
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 1061
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 1064
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {p1}, Lcom/termux/app/ux/UxClickService;->access$1500(Lcom/termux/app/ux/UxClickService;)V

    .line 1065
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 12

    .line 1076
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x1

    packed-switch v0, :pswitch_data_0

    .line 1115
    return v1

    .line 1089
    :pswitch_0
    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->tracking:Z

    if-eqz v0, :cond_0

    .line 1090
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->curX:F

    .line 1091
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->curY:F

    .line 1092
    invoke-virtual {p0}, Lcom/termux/app/ux/UxClickService$CaptureView;->invalidate()V

    .line 1094
    :cond_0
    return v1

    .line 1097
    :pswitch_1
    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->tracking:Z

    if-nez v0, :cond_1

    .line 1098
    return v1

    .line 1100
    :cond_1
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->tracking:Z

    .line 1101
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v5

    .line 1102
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v6

    .line 1103
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iget-wide v7, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->downAt:J

    sub-long/2addr v2, v7

    long-to-int v7, v2

    .line 1104
    iget v2, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->downRawX:F

    sub-float v2, v5, v2

    float-to-double v2, v2

    iget v4, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->downRawY:F

    sub-float v4, v6, v4

    float-to-double v8, v4

    invoke-static {v2, v3, v8, v9}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v2

    iget-object v4, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    const/high16 v8, 0x41c00000    # 24.0f

    invoke-static {v4, v8}, Lcom/termux/app/ux/UxClickService;->access$1400(Lcom/termux/app/ux/UxClickService;F)I

    move-result v4

    int-to-double v8, v4

    cmpl-double v4, v2, v8

    if-lez v4, :cond_2

    const/4 v2, 0x1

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    .line 1105
    :goto_0
    const/4 v8, 0x4

    const/4 v9, 0x3

    const/4 v10, 0x2

    const/4 v11, 0x5

    if-eqz v2, :cond_3

    .line 1106
    iget-object v2, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    iget v3, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->downRawX:F

    iget v4, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->downRawY:F

    invoke-static/range {v2 .. v7}, Lcom/termux/app/ux/UxClickService;->access$1600(Lcom/termux/app/ux/UxClickService;FFFFI)V

    .line 1107
    iget-object v2, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->marks:Ljava/util/List;

    iget v3, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->downX:F

    iget v4, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->downY:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v5

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    new-array v6, v11, [F

    aput v3, v6, v0

    aput v4, v6, v1

    aput v5, v6, v10

    aput p1, v6, v9

    const/high16 p1, 0x3f800000    # 1.0f

    aput p1, v6, v8

    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 1109
    :cond_3
    iget-object v2, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v2, v5, v6}, Lcom/termux/app/ux/UxClickService;->access$1700(Lcom/termux/app/ux/UxClickService;FF)V

    .line 1110
    iget-object v2, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->marks:Ljava/util/List;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    new-array v4, v11, [F

    aput v3, v4, v0

    aput p1, v4, v1

    const/4 p1, 0x0

    aput p1, v4, v10

    aput p1, v4, v9

    aput p1, v4, v8

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1112
    :goto_1
    invoke-virtual {p0}, Lcom/termux/app/ux/UxClickService$CaptureView;->invalidate()V

    .line 1113
    return v1

    .line 1078
    :pswitch_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->downRawX:F

    .line 1079
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->downRawY:F

    .line 1080
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->downX:F

    .line 1081
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->downY:F

    .line 1082
    iget p1, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->downX:F

    iput p1, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->curX:F

    .line 1083
    iget p1, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->downY:F

    iput p1, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->curY:F

    .line 1084
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->downAt:J

    .line 1085
    iput-boolean v1, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->tracking:Z

    .line 1086
    invoke-virtual {p0}, Lcom/termux/app/ux/UxClickService$CaptureView;->invalidate()V

    .line 1087
    return v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method
