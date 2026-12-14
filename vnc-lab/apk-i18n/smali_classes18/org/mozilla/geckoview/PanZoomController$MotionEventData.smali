.class Lorg/mozilla/geckoview/PanZoomController$MotionEventData;
.super Ljava/lang/Object;
.source "PanZoomController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/PanZoomController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "MotionEventData"
.end annotation

.annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
.end annotation


# instance fields
.field public final action:I

.field public final actionIndex:I

.field public final historicalOrientation:[F

.field public final historicalPressure:[F

.field public final historicalTime:[J

.field public final historicalToolMajor:[F

.field public final historicalToolMinor:[F

.field public final historicalX:[F

.field public final historicalY:[F

.field public final historySize:I

.field public final metaState:I

.field public final orientation:[F

.field public final pointerId:[I

.field public final pressure:[F

.field public final tilt:[F

.field public final time:J

.field public final toolMajor:[F

.field public final toolMinor:[F

.field public final toolType:I

.field public final x:[F

.field public final y:[F


# direct methods
.method public constructor <init>(Landroid/view/MotionEvent;)V
    .locals 8

    .line 245
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 246
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    .line 247
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    iput v1, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->action:I

    .line 248
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v1

    iput v1, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->actionIndex:I

    .line 249
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v1

    iput-wide v1, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->time:J

    .line 250
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getMetaState()I

    move-result v1

    iput v1, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->metaState:I

    .line 251
    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getToolType(I)I

    move-result v2

    iput v2, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->toolType:I

    .line 252
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getHistorySize()I

    move-result v2

    iput v2, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->historySize:I

    .line 253
    iget v2, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->historySize:I

    new-array v2, v2, [J

    iput-object v2, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->historicalTime:[J

    .line 254
    iget v2, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->historySize:I

    mul-int/2addr v2, v0

    new-array v2, v2, [F

    iput-object v2, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->historicalX:[F

    .line 255
    iget v2, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->historySize:I

    mul-int/2addr v2, v0

    new-array v2, v2, [F

    iput-object v2, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->historicalY:[F

    .line 256
    iget v2, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->historySize:I

    mul-int/2addr v2, v0

    new-array v2, v2, [F

    iput-object v2, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->historicalOrientation:[F

    .line 257
    iget v2, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->historySize:I

    mul-int/2addr v2, v0

    new-array v2, v2, [F

    iput-object v2, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->historicalPressure:[F

    .line 258
    iget v2, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->historySize:I

    mul-int/2addr v2, v0

    new-array v2, v2, [F

    iput-object v2, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->historicalToolMajor:[F

    .line 259
    iget v2, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->historySize:I

    mul-int/2addr v2, v0

    new-array v2, v2, [F

    iput-object v2, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->historicalToolMinor:[F

    .line 260
    new-array v2, v0, [I

    iput-object v2, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->pointerId:[I

    .line 261
    new-array v2, v0, [F

    iput-object v2, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->x:[F

    .line 262
    new-array v2, v0, [F

    iput-object v2, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->y:[F

    .line 263
    new-array v2, v0, [F

    iput-object v2, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->orientation:[F

    .line 264
    new-array v2, v0, [F

    iput-object v2, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->pressure:[F

    .line 265
    new-array v2, v0, [F

    iput-object v2, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->tilt:[F

    .line 266
    new-array v2, v0, [F

    iput-object v2, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->toolMajor:[F

    .line 267
    new-array v2, v0, [F

    iput-object v2, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->toolMinor:[F

    .line 269
    move v2, v1

    :goto_0
    iget v3, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->historySize:I

    if-ge v2, v3, :cond_0

    .line 270
    iget-object v3, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->historicalTime:[J

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getHistoricalEventTime(I)J

    move-result-wide v4

    aput-wide v4, v3, v2

    .line 269
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 273
    :cond_0
    new-instance v2, Landroid/view/MotionEvent$PointerCoords;

    invoke-direct {v2}, Landroid/view/MotionEvent$PointerCoords;-><init>()V

    .line 274
    move v3, v1

    :goto_1
    if-ge v3, v0, :cond_2

    .line 275
    iget-object v4, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->pointerId:[I

    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v5

    aput v5, v4, v3

    .line 277
    move v4, v1

    :goto_2
    iget v5, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->historySize:I

    if-ge v4, v5, :cond_1

    .line 278
    invoke-virtual {p1, v3, v4, v2}, Landroid/view/MotionEvent;->getHistoricalPointerCoords(IILandroid/view/MotionEvent$PointerCoords;)V

    .line 280
    mul-int v5, v4, v0

    add-int/2addr v5, v3

    .line 281
    iget-object v6, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->historicalX:[F

    iget v7, v2, Landroid/view/MotionEvent$PointerCoords;->x:F

    aput v7, v6, v5

    .line 282
    iget-object v6, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->historicalY:[F

    iget v7, v2, Landroid/view/MotionEvent$PointerCoords;->y:F

    aput v7, v6, v5

    .line 284
    iget-object v6, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->historicalOrientation:[F

    iget v7, v2, Landroid/view/MotionEvent$PointerCoords;->orientation:F

    aput v7, v6, v5

    .line 285
    iget-object v6, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->historicalPressure:[F

    iget v7, v2, Landroid/view/MotionEvent$PointerCoords;->pressure:F

    aput v7, v6, v5

    .line 288
    iget-object v6, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->historicalToolMajor:[F

    iget v7, v2, Landroid/view/MotionEvent$PointerCoords;->toolMajor:F

    aput v7, v6, v5

    .line 289
    iget-object v6, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->historicalToolMinor:[F

    iget v7, v2, Landroid/view/MotionEvent$PointerCoords;->toolMinor:F

    aput v7, v6, v5

    .line 277
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 292
    :cond_1
    invoke-virtual {p1, v3, v2}, Landroid/view/MotionEvent;->getPointerCoords(ILandroid/view/MotionEvent$PointerCoords;)V

    .line 294
    iget-object v4, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->x:[F

    iget v5, v2, Landroid/view/MotionEvent$PointerCoords;->x:F

    aput v5, v4, v3

    .line 295
    iget-object v4, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->y:[F

    iget v5, v2, Landroid/view/MotionEvent$PointerCoords;->y:F

    aput v5, v4, v3

    .line 297
    iget-object v4, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->orientation:[F

    iget v5, v2, Landroid/view/MotionEvent$PointerCoords;->orientation:F

    aput v5, v4, v3

    .line 298
    iget-object v4, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->pressure:[F

    iget v5, v2, Landroid/view/MotionEvent$PointerCoords;->pressure:F

    aput v5, v4, v3

    .line 299
    iget-object v4, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->tilt:[F

    const/16 v5, 0x19

    invoke-virtual {v2, v5}, Landroid/view/MotionEvent$PointerCoords;->getAxisValue(I)F

    move-result v5

    aput v5, v4, v3

    .line 302
    iget-object v4, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->toolMajor:[F

    iget v5, v2, Landroid/view/MotionEvent$PointerCoords;->toolMajor:F

    aput v5, v4, v3

    .line 303
    iget-object v4, p0, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;->toolMinor:[F

    iget v5, v2, Landroid/view/MotionEvent$PointerCoords;->toolMinor:F

    aput v5, v4, v3

    .line 274
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 305
    :cond_2
    return-void
.end method
