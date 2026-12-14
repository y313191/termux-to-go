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


# static fields
.field private static final MAX_TRAIL_POINTS:I = 0xf0

.field private static final TRAIL_MIN_STEP_PX:F = 2.0f


# instance fields
.field private curX:F

.field private curY:F

.field private downAt:J

.field private downRawX:F

.field private downRawY:F

.field private downX:F

.field private downY:F

.field private final fill:Landroid/graphics/Paint;

.field private final fingerTrails:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end field

.field private final marks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "[F>;"
        }
    .end annotation
.end field

.field private final pointerOrder:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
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

    .line 1064
    iput-object p1, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    .line 1065
    invoke-static {p1}, Lcom/termux/app/ux/UxClickService;->access$1300(Lcom/termux/app/ux/UxClickService;)Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1019
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->ring:Landroid/graphics/Paint;

    .line 1020
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->fill:Landroid/graphics/Paint;

    .line 1021
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->text:Landroid/graphics/Paint;

    .line 1022
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->r:Landroid/graphics/Rect;

    .line 1033
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->marks:Ljava/util/List;

    .line 1055
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->fingerTrails:Ljava/util/HashMap;

    .line 1058
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->pointerOrder:Ljava/util/List;

    .line 1066
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->ring:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1067
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->ring:Landroid/graphics/Paint;

    const/high16 v1, 0x40000000    # 2.0f

    invoke-static {p1, v1}, Lcom/termux/app/ux/UxClickService;->access$1400(Lcom/termux/app/ux/UxClickService;F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1068
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->ring:Landroid/graphics/Paint;

    const v1, -0x94cb

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1069
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->fill:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1070
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->fill:Landroid/graphics/Paint;

    const v1, 0x33ff6b6b

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1071
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->text:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1072
    iget-object v0, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->text:Landroid/graphics/Paint;

    const/high16 v1, 0x41300000    # 11.0f

    invoke-static {p1, v1}, Lcom/termux/app/ux/UxClickService;->access$1400(Lcom/termux/app/ux/UxClickService;F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1073
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->text:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 1074
    return-void
.end method

.method private appendSample(Ljava/util/List;FF)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;FF)V"
        }
    .end annotation

    .line 1226
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0x1e0

    if-lt v0, v1, :cond_0

    .line 1227
    return-void

    .line 1229
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x2

    if-lt v0, v1, :cond_1

    .line 1230
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    sub-int/2addr v0, v1

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    int-to-float v0, v0

    .line 1231
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    int-to-float v1, v1

    .line 1232
    sub-float v0, p2, v0

    float-to-double v2, v0

    sub-float v0, p3, v1

    float-to-double v0, v0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v0

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    cmpg-double v0, v0, v2

    if-gez v0, :cond_1

    .line 1233
    return-void

    .line 1236
    :cond_1
    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1237
    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1238
    return-void
.end method

.method private toIntArray(Ljava/util/List;)[I
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)[I"
        }
    .end annotation

    .line 1241
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    new-array v1, v0, [I

    .line 1242
    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 1243
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    aput v3, v1, v2

    .line 1242
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1245
    :cond_0
    return-object v1
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 14

    .line 1250
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 1252
    iget-boolean v0, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->tracking:Z

    if-eqz v0, :cond_0

    .line 1253
    iget v2, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->downX:F

    iget v3, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->downY:F

    iget v4, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->curX:F

    iget v5, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->curY:F

    iget-object v6, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->ring:Landroid/graphics/Paint;

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto :goto_0

    .line 1252
    :cond_0
    move-object v1, p1

    .line 1255
    :goto_0
    const/4 p1, 0x0

    move v0, p1

    :goto_1
    iget-object v2, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->marks:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_2

    .line 1256
    iget-object v2, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->marks:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [F

    .line 1257
    add-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    .line 1258
    const/4 v4, 0x4

    aget v4, v2, v4

    const/4 v5, 0x0

    cmpl-float v4, v4, v5

    const/high16 v5, 0x40000000    # 2.0f

    const/4 v6, 0x1

    if-lez v4, :cond_1

    .line 1260
    aget v8, v2, p1

    aget v9, v2, v6

    const/4 v4, 0x2

    aget v10, v2, v4

    const/4 v13, 0x3

    aget v11, v2, v13

    iget-object v12, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->ring:Landroid/graphics/Paint;

    move-object v7, v1

    invoke-virtual/range {v7 .. v12}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 1261
    aget v7, v2, v4

    aget v8, v2, v13

    iget-object v9, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    const/high16 v10, 0x40c00000    # 6.0f

    invoke-static {v9, v10}, Lcom/termux/app/ux/UxClickService;->access$1400(Lcom/termux/app/ux/UxClickService;F)I

    move-result v9

    int-to-float v9, v9

    iget-object v11, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->fill:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v8, v9, v11}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1262
    aget v4, v2, v4

    aget v7, v2, v13

    iget-object v8, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v8, v10}, Lcom/termux/app/ux/UxClickService;->access$1400(Lcom/termux/app/ux/UxClickService;F)I

    move-result v8

    int-to-float v8, v8

    iget-object v9, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->ring:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v7, v8, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1263
    iget-object v4, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->text:Landroid/graphics/Paint;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v7

    iget-object v8, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->r:Landroid/graphics/Rect;

    invoke-virtual {v4, v3, p1, v7, v8}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 1264
    aget v4, v2, p1

    aget v2, v2, v6

    iget-object v6, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->r:Landroid/graphics/Rect;

    invoke-virtual {v6}, Landroid/graphics/Rect;->height()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v6, v5

    add-float/2addr v2, v6

    iget-object v5, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->text:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v4, v2, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_2

    .line 1266
    :cond_1
    aget v4, v2, p1

    aget v7, v2, v6

    iget-object v8, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    const/high16 v9, 0x41500000    # 13.0f

    invoke-static {v8, v9}, Lcom/termux/app/ux/UxClickService;->access$1400(Lcom/termux/app/ux/UxClickService;F)I

    move-result v8

    int-to-float v8, v8

    iget-object v10, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->fill:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v7, v8, v10}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1267
    aget v4, v2, p1

    aget v7, v2, v6

    iget-object v8, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v8, v9}, Lcom/termux/app/ux/UxClickService;->access$1400(Lcom/termux/app/ux/UxClickService;F)I

    move-result v8

    int-to-float v8, v8

    iget-object v9, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->ring:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v7, v8, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1268
    iget-object v4, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->text:Landroid/graphics/Paint;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v7

    iget-object v8, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->r:Landroid/graphics/Rect;

    invoke-virtual {v4, v3, p1, v7, v8}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 1269
    aget v4, v2, p1

    aget v2, v2, v6

    iget-object v6, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->r:Landroid/graphics/Rect;

    invoke-virtual {v6}, Landroid/graphics/Rect;->height()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v6, v5

    add-float/2addr v2, v6

    iget-object v5, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->text:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v4, v2, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1255
    :goto_2
    goto/16 :goto_1

    .line 1272
    :cond_2
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 1078
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 1081
    iget-object p1, p0, Lcom/termux/app/ux/UxClickService$CaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {p1}, Lcom/termux/app/ux/UxClickService;->access$1500(Lcom/termux/app/ux/UxClickService;)V

    .line 1082
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 21

    .line 1093
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    packed-switch v2, :pswitch_data_0

    .line 1220
    :pswitch_0
    move v15, v4

    return v15

    .line 1148
    :pswitch_1
    invoke-virtual {v1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v2

    .line 1149
    invoke-virtual {v1, v2}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v3

    .line 1150
    iget-object v5, v0, Lcom/termux/app/ux/UxClickService$CaptureView;->fingerTrails:Ljava/util/HashMap;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 1151
    if-eqz v3, :cond_0

    .line 1152
    invoke-virtual {v1, v2}, Landroid/view/MotionEvent;->getX(I)F

    move-result v5

    invoke-virtual {v1, v2}, Landroid/view/MotionEvent;->getY(I)F

    move-result v1

    invoke-direct {v0, v3, v5, v1}, Lcom/termux/app/ux/UxClickService$CaptureView;->appendSample(Ljava/util/List;FF)V

    .line 1154
    :cond_0
    invoke-virtual {v0}, Lcom/termux/app/ux/UxClickService$CaptureView;->invalidate()V

    .line 1155
    return v4

    .line 1113
    :pswitch_2
    invoke-virtual {v1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v2

    .line 1114
    invoke-virtual {v1, v2}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v3

    .line 1115
    iget-object v5, v0, Lcom/termux/app/ux/UxClickService$CaptureView;->pointerOrder:Ljava/util/List;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    .line 1116
    iget-object v5, v0, Lcom/termux/app/ux/UxClickService$CaptureView;->pointerOrder:Ljava/util/List;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1118
    :cond_1
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 1119
    invoke-virtual {v1, v2}, Landroid/view/MotionEvent;->getX(I)F

    move-result v6

    invoke-virtual {v1, v2}, Landroid/view/MotionEvent;->getY(I)F

    move-result v1

    invoke-direct {v0, v5, v6, v1}, Lcom/termux/app/ux/UxClickService$CaptureView;->appendSample(Ljava/util/List;FF)V

    .line 1120
    iget-object v1, v0, Lcom/termux/app/ux/UxClickService$CaptureView;->fingerTrails:Ljava/util/HashMap;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1121
    invoke-virtual {v0}, Lcom/termux/app/ux/UxClickService$CaptureView;->invalidate()V

    .line 1122
    return v4

    .line 1125
    :pswitch_3
    iget-boolean v2, v0, Lcom/termux/app/ux/UxClickService$CaptureView;->tracking:Z

    if-eqz v2, :cond_5

    .line 1128
    move v2, v3

    :goto_0
    invoke-virtual {v1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v5

    if-ge v2, v5, :cond_4

    .line 1129
    invoke-virtual {v1, v2}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v5

    .line 1130
    iget-object v6, v0, Lcom/termux/app/ux/UxClickService$CaptureView;->fingerTrails:Ljava/util/HashMap;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    .line 1131
    if-nez v6, :cond_2

    .line 1132
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 1133
    iget-object v7, v0, Lcom/termux/app/ux/UxClickService$CaptureView;->fingerTrails:Ljava/util/HashMap;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v7, v5, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1135
    :cond_2
    invoke-virtual {v1}, Landroid/view/MotionEvent;->getHistorySize()I

    move-result v5

    .line 1136
    move v7, v3

    :goto_1
    if-ge v7, v5, :cond_3

    .line 1137
    invoke-virtual {v1, v2, v7}, Landroid/view/MotionEvent;->getHistoricalX(II)F

    move-result v8

    invoke-virtual {v1, v2, v7}, Landroid/view/MotionEvent;->getHistoricalY(II)F

    move-result v9

    invoke-direct {v0, v6, v8, v9}, Lcom/termux/app/ux/UxClickService$CaptureView;->appendSample(Ljava/util/List;FF)V

    .line 1136
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 1139
    :cond_3
    invoke-virtual {v1, v2}, Landroid/view/MotionEvent;->getX(I)F

    move-result v5

    invoke-virtual {v1, v2}, Landroid/view/MotionEvent;->getY(I)F

    move-result v7

    invoke-direct {v0, v6, v5, v7}, Lcom/termux/app/ux/UxClickService$CaptureView;->appendSample(Ljava/util/List;FF)V

    .line 1128
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1141
    :cond_4
    invoke-virtual {v1, v3}, Landroid/view/MotionEvent;->getX(I)F

    move-result v2

    iput v2, v0, Lcom/termux/app/ux/UxClickService$CaptureView;->curX:F

    .line 1142
    invoke-virtual {v1, v3}, Landroid/view/MotionEvent;->getY(I)F

    move-result v1

    iput v1, v0, Lcom/termux/app/ux/UxClickService$CaptureView;->curY:F

    .line 1143
    invoke-virtual {v0}, Lcom/termux/app/ux/UxClickService$CaptureView;->invalidate()V

    .line 1145
    :cond_5
    return v4

    .line 1159
    :pswitch_4
    iget-boolean v2, v0, Lcom/termux/app/ux/UxClickService$CaptureView;->tracking:Z

    if-nez v2, :cond_6

    .line 1160
    return v4

    .line 1162
    :cond_6
    iput-boolean v3, v0, Lcom/termux/app/ux/UxClickService$CaptureView;->tracking:Z

    .line 1164
    move v2, v3

    :goto_2
    invoke-virtual {v1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v5

    if-ge v2, v5, :cond_8

    .line 1165
    iget-object v5, v0, Lcom/termux/app/ux/UxClickService$CaptureView;->fingerTrails:Ljava/util/HashMap;

    invoke-virtual {v1, v2}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 1166
    if-eqz v5, :cond_7

    .line 1167
    invoke-virtual {v1, v2}, Landroid/view/MotionEvent;->getX(I)F

    move-result v6

    invoke-virtual {v1, v2}, Landroid/view/MotionEvent;->getY(I)F

    move-result v7

    invoke-direct {v0, v5, v6, v7}, Lcom/termux/app/ux/UxClickService$CaptureView;->appendSample(Ljava/util/List;FF)V

    .line 1164
    :cond_7
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 1170
    :cond_8
    invoke-virtual {v1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v8

    .line 1171
    invoke-virtual {v1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v9

    .line 1172
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    iget-wide v10, v0, Lcom/termux/app/ux/UxClickService$CaptureView;->downAt:J

    sub-long/2addr v5, v10

    long-to-int v10, v5

    .line 1175
    iget v2, v0, Lcom/termux/app/ux/UxClickService$CaptureView;->downRawX:F

    .line 1176
    iget v5, v0, Lcom/termux/app/ux/UxClickService$CaptureView;->downRawY:F

    .line 1177
    iget-object v6, v0, Lcom/termux/app/ux/UxClickService$CaptureView;->fingerTrails:Ljava/util/HashMap;

    invoke-virtual {v1, v3}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    const/4 v12, 0x4

    if-eqz v6, :cond_9

    iget-object v6, v0, Lcom/termux/app/ux/UxClickService$CaptureView;->pointerOrder:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_9

    .line 1178
    iget-object v6, v0, Lcom/termux/app/ux/UxClickService$CaptureView;->fingerTrails:Ljava/util/HashMap;

    iget-object v7, v0, Lcom/termux/app/ux/UxClickService$CaptureView;->pointerOrder:Ljava/util/List;

    invoke-interface {v7, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    .line 1179
    if-eqz v6, :cond_9

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v7

    if-lt v7, v12, :cond_9

    .line 1180
    invoke-interface {v6, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    int-to-float v2, v2

    .line 1181
    invoke-interface {v6, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    int-to-float v5, v5

    move v6, v2

    move v7, v5

    goto :goto_3

    .line 1184
    :cond_9
    move v6, v2

    move v7, v5

    :goto_3
    sub-float v2, v8, v6

    float-to-double v13, v2

    sub-float v2, v9, v7

    move v15, v4

    float-to-double v4, v2

    invoke-static {v13, v14, v4, v5}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v4

    iget-object v2, v0, Lcom/termux/app/ux/UxClickService$CaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    const/high16 v11, 0x41c00000    # 24.0f

    invoke-static {v2, v11}, Lcom/termux/app/ux/UxClickService;->access$1400(Lcom/termux/app/ux/UxClickService;F)I

    move-result v2

    int-to-double v13, v2

    cmpl-double v2, v4, v13

    if-lez v2, :cond_a

    move v2, v15

    goto :goto_4

    :cond_a
    move v2, v3

    .line 1187
    :goto_4
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 1188
    iget-object v5, v0, Lcom/termux/app/ux/UxClickService$CaptureView;->pointerOrder:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_5
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    const/4 v14, 0x2

    if-eqz v13, :cond_10

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Integer;

    .line 1189
    move/from16 v16, v15

    iget-object v15, v0, Lcom/termux/app/ux/UxClickService$CaptureView;->fingerTrails:Ljava/util/HashMap;

    invoke-virtual {v15, v13}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    .line 1190
    if-eqz v13, :cond_f

    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v15

    if-ge v15, v12, :cond_b

    .line 1191
    move/from16 v15, v16

    goto :goto_5

    .line 1194
    :cond_b
    nop

    .line 1195
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v15

    if-lez v15, :cond_d

    .line 1196
    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v15

    sub-int/2addr v15, v14

    invoke-interface {v13, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Integer;

    invoke-virtual {v14}, Ljava/lang/Integer;->intValue()I

    move-result v14

    invoke-interface {v13, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Integer;

    invoke-virtual {v15}, Ljava/lang/Integer;->intValue()I

    move-result v15

    sub-int/2addr v14, v15

    int-to-double v14, v14

    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v17

    move/from16 v18, v12

    add-int/lit8 v12, v17, -0x1

    invoke-interface {v13, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Integer;

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    move/from16 v17, v3

    move/from16 v3, v16

    invoke-interface {v13, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v16

    move/from16 v20, v12

    move-wide v11, v14

    check-cast v16, Ljava/lang/Integer;

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Integer;->intValue()I

    move-result v3

    sub-int v3, v20, v3

    move/from16 v16, v2

    int-to-double v2, v3

    invoke-static {v11, v12, v2, v3}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v2

    iget-object v11, v0, Lcom/termux/app/ux/UxClickService$CaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    const/high16 v12, 0x41c00000    # 24.0f

    invoke-static {v11, v12}, Lcom/termux/app/ux/UxClickService;->access$1400(Lcom/termux/app/ux/UxClickService;F)I

    move-result v11

    move-object/from16 v19, v13

    int-to-double v12, v11

    cmpl-double v2, v2, v12

    if-lez v2, :cond_c

    const/4 v2, 0x1

    goto :goto_6

    :cond_c
    move/from16 v2, v17

    goto :goto_6

    .line 1195
    :cond_d
    move/from16 v16, v2

    move/from16 v17, v3

    move/from16 v18, v12

    move-object/from16 v19, v13

    const/4 v2, 0x1

    .line 1198
    :goto_6
    if-eqz v2, :cond_e

    .line 1199
    move-object/from16 v13, v19

    invoke-direct {v0, v13}, Lcom/termux/app/ux/UxClickService$CaptureView;->toIntArray(Ljava/util/List;)[I

    move-result-object v2

    invoke-interface {v4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1201
    :cond_e
    move/from16 v2, v16

    move/from16 v3, v17

    move/from16 v12, v18

    const/high16 v11, 0x41c00000    # 24.0f

    const/4 v15, 0x1

    goto/16 :goto_5

    .line 1190
    :cond_f
    move/from16 v16, v2

    move/from16 v17, v3

    move/from16 v18, v12

    const/high16 v11, 0x41c00000    # 24.0f

    const/4 v15, 0x1

    goto/16 :goto_5

    .line 1202
    :cond_10
    move/from16 v16, v2

    move/from16 v17, v3

    move/from16 v18, v12

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x3

    const/4 v12, 0x5

    if-eqz v16, :cond_11

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v5

    if-lt v5, v14, :cond_11

    .line 1204
    iget-object v5, v0, Lcom/termux/app/ux/UxClickService$CaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v5, v4, v10}, Lcom/termux/app/ux/UxClickService;->access$1600(Lcom/termux/app/ux/UxClickService;Ljava/util/List;I)V

    .line 1205
    iget-object v4, v0, Lcom/termux/app/ux/UxClickService$CaptureView;->marks:Ljava/util/List;

    iget v5, v0, Lcom/termux/app/ux/UxClickService$CaptureView;->downX:F

    iget v6, v0, Lcom/termux/app/ux/UxClickService$CaptureView;->downY:F

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getX()F

    move-result v7

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    new-array v8, v12, [F

    aput v5, v8, v17

    const/4 v15, 0x1

    aput v6, v8, v15

    aput v7, v8, v14

    aput v1, v8, v3

    aput v2, v8, v18

    invoke-interface {v4, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_8

    .line 1206
    :cond_11
    if-eqz v16, :cond_13

    .line 1207
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_12

    const/4 v4, 0x0

    goto :goto_7

    :cond_12
    move/from16 v5, v17

    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [I

    :goto_7
    move-object v11, v4

    .line 1208
    iget-object v5, v0, Lcom/termux/app/ux/UxClickService$CaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static/range {v5 .. v11}, Lcom/termux/app/ux/UxClickService;->access$1700(Lcom/termux/app/ux/UxClickService;FFFFI[I)V

    .line 1209
    iget-object v4, v0, Lcom/termux/app/ux/UxClickService$CaptureView;->marks:Ljava/util/List;

    iget v5, v0, Lcom/termux/app/ux/UxClickService$CaptureView;->downX:F

    iget v6, v0, Lcom/termux/app/ux/UxClickService$CaptureView;->downY:F

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getX()F

    move-result v7

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    new-array v8, v12, [F

    const/16 v17, 0x0

    aput v5, v8, v17

    const/4 v15, 0x1

    aput v6, v8, v15

    aput v7, v8, v14

    aput v1, v8, v3

    aput v2, v8, v18

    invoke-interface {v4, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1210
    goto :goto_8

    .line 1211
    :cond_13
    iget-object v2, v0, Lcom/termux/app/ux/UxClickService$CaptureView;->this$0:Lcom/termux/app/ux/UxClickService;

    invoke-static {v2, v8, v9}, Lcom/termux/app/ux/UxClickService;->access$1800(Lcom/termux/app/ux/UxClickService;FF)V

    .line 1212
    iget-object v2, v0, Lcom/termux/app/ux/UxClickService$CaptureView;->marks:Ljava/util/List;

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    new-array v5, v12, [F

    const/16 v17, 0x0

    aput v4, v5, v17

    const/4 v15, 0x1

    aput v1, v5, v15

    const/4 v1, 0x0

    aput v1, v5, v14

    aput v1, v5, v3

    aput v1, v5, v18

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1214
    :goto_8
    iget-object v1, v0, Lcom/termux/app/ux/UxClickService$CaptureView;->pointerOrder:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 1215
    iget-object v1, v0, Lcom/termux/app/ux/UxClickService$CaptureView;->fingerTrails:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->clear()V

    .line 1216
    invoke-virtual {v0}, Lcom/termux/app/ux/UxClickService$CaptureView;->invalidate()V

    .line 1217
    const/4 v15, 0x1

    return v15

    .line 1095
    :pswitch_5
    invoke-virtual {v1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v2

    iput v2, v0, Lcom/termux/app/ux/UxClickService$CaptureView;->downRawX:F

    .line 1096
    invoke-virtual {v1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v2

    iput v2, v0, Lcom/termux/app/ux/UxClickService$CaptureView;->downRawY:F

    .line 1097
    invoke-virtual {v1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    iput v2, v0, Lcom/termux/app/ux/UxClickService$CaptureView;->downX:F

    .line 1098
    invoke-virtual {v1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    iput v2, v0, Lcom/termux/app/ux/UxClickService$CaptureView;->downY:F

    .line 1099
    iget v2, v0, Lcom/termux/app/ux/UxClickService$CaptureView;->downX:F

    iput v2, v0, Lcom/termux/app/ux/UxClickService$CaptureView;->curX:F

    .line 1100
    iget v2, v0, Lcom/termux/app/ux/UxClickService$CaptureView;->downY:F

    iput v2, v0, Lcom/termux/app/ux/UxClickService$CaptureView;->curY:F

    .line 1101
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iput-wide v2, v0, Lcom/termux/app/ux/UxClickService$CaptureView;->downAt:J

    .line 1102
    const/4 v15, 0x1

    iput-boolean v15, v0, Lcom/termux/app/ux/UxClickService$CaptureView;->tracking:Z

    .line 1103
    iget-object v2, v0, Lcom/termux/app/ux/UxClickService$CaptureView;->pointerOrder:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 1104
    iget-object v2, v0, Lcom/termux/app/ux/UxClickService$CaptureView;->fingerTrails:Ljava/util/HashMap;

    invoke-virtual {v2}, Ljava/util/HashMap;->clear()V

    .line 1105
    iget-object v2, v0, Lcom/termux/app/ux/UxClickService$CaptureView;->pointerOrder:Ljava/util/List;

    const/4 v5, 0x0

    invoke-virtual {v1, v5}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1106
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 1107
    iget v3, v0, Lcom/termux/app/ux/UxClickService$CaptureView;->downX:F

    iget v4, v0, Lcom/termux/app/ux/UxClickService$CaptureView;->downY:F

    invoke-direct {v0, v2, v3, v4}, Lcom/termux/app/ux/UxClickService$CaptureView;->appendSample(Ljava/util/List;FF)V

    .line 1108
    iget-object v3, v0, Lcom/termux/app/ux/UxClickService$CaptureView;->fingerTrails:Ljava/util/HashMap;

    const/4 v5, 0x0

    invoke-virtual {v1, v5}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v3, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1109
    invoke-virtual {v0}, Lcom/termux/app/ux/UxClickService$CaptureView;->invalidate()V

    .line 1110
    const/4 v15, 0x1

    return v15

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_4
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method
