.class Lorg/mozilla/gecko/GeckoSensor$SensorListeners;
.super Ljava/lang/Object;
.source "GeckoSensor.java"

# interfaces
.implements Landroid/hardware/SensorEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/GeckoSensor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SensorListeners"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/gecko/GeckoSensor$SensorListeners-IA;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/gecko/GeckoSensor$SensorListeners;-><init>()V

    return-void
.end method


# virtual methods
.method public onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .locals 0

    .line 48
    return-void
.end method

.method public onSensorChanged(Landroid/hardware/SensorEvent;)V
    .locals 14

    .line 52
    iget-object v0, p1, Landroid/hardware/SensorEvent;->sensor:Landroid/hardware/Sensor;

    invoke-virtual {v0}, Landroid/hardware/Sensor;->getType()I

    move-result v0

    .line 53
    nop

    .line 54
    nop

    .line 56
    iget-wide v1, p1, Landroid/hardware/SensorEvent;->timestamp:J

    const-wide/16 v3, 0x3e8

    div-long v10, v1, v3

    .line 58
    const/4 v1, 0x3

    const/4 v2, 0x4

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    sparse-switch v0, :sswitch_data_0

    move v7, v6

    move v8, v7

    move v9, v8

    goto/16 :goto_2

    .line 89
    :sswitch_0
    const/16 v7, 0xb

    if-ne v0, v7, :cond_0

    .line 90
    const/4 v0, 0x6

    goto :goto_0

    .line 91
    :cond_0
    const/4 v0, 0x7

    .line 92
    :goto_0
    iget-object v7, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v7, v7, v5

    .line 93
    iget-object v8, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v8, v8, v4

    .line 94
    iget-object v9, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v9, v9, v3

    .line 95
    iget-object v12, p1, Landroid/hardware/SensorEvent;->values:[F

    array-length v12, v12

    if-lt v12, v2, :cond_1

    .line 96
    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    aget p1, p1, v1

    move v5, v0

    move v6, v7

    move v7, v8

    move v8, v9

    move v9, p1

    goto/16 :goto_2

    .line 101
    :cond_1
    iget-object v1, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v1, v1, v5

    iget-object v2, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v2, v2, v5

    mul-float/2addr v1, v2

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float/2addr v2, v1

    iget-object v1, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v1, v1, v4

    iget-object v5, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v4, v5, v4

    mul-float/2addr v1, v4

    sub-float/2addr v2, v1

    iget-object v1, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v1, v1, v3

    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    aget p1, p1, v3

    mul-float/2addr v1, p1

    sub-float/2addr v2, v1

    .line 106
    cmpl-float p1, v2, v6

    if-lez p1, :cond_2

    float-to-double v1, v2

    invoke-static {v1, v2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v1

    double-to-float v6, v1

    :cond_2
    move v5, v0

    move v13, v9

    move v9, v6

    move v6, v7

    move v7, v8

    move v8, v13

    goto :goto_2

    .line 82
    :sswitch_1
    nop

    .line 83
    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    aget p1, p1, v5

    .line 84
    const/4 v0, 0x5

    move v5, v0

    move v7, v6

    move v8, v7

    move v9, v8

    move v6, p1

    goto :goto_2

    .line 75
    :sswitch_2
    nop

    .line 76
    iget-object v0, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v0, v0, v5

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v0

    double-to-float v0, v0

    .line 77
    iget-object v1, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v1, v1, v4

    float-to-double v4, v1

    invoke-static {v4, v5}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v4

    double-to-float v1, v4

    .line 78
    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    aget p1, p1, v3

    float-to-double v3, p1

    invoke-static {v3, v4}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v3

    double-to-float p1, v3

    .line 79
    move v8, p1

    move v7, v1

    move v5, v2

    move v9, v6

    move v6, v0

    goto :goto_2

    .line 62
    :sswitch_3
    if-ne v0, v4, :cond_3

    .line 63
    move v1, v4

    goto :goto_1

    .line 64
    :cond_3
    const/16 v2, 0xa

    if-ne v0, v2, :cond_4

    .line 65
    goto :goto_1

    .line 67
    :cond_4
    move v1, v5

    .line 69
    :goto_1
    iget-object v0, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v0, v0, v5

    .line 70
    iget-object v2, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v2, v2, v4

    .line 71
    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    aget p1, p1, v3

    .line 72
    move v8, p1

    move v5, v1

    move v7, v2

    move v9, v6

    move v6, v0

    .line 111
    :goto_2
    invoke-static/range {v5 .. v11}, Lorg/mozilla/gecko/GeckoSensor;->onSensorChanged(IFFFFJ)V

    .line 112
    return-void

    :sswitch_data_0
    .sparse-switch
        0x1 -> :sswitch_3
        0x3 -> :sswitch_3
        0x4 -> :sswitch_2
        0x5 -> :sswitch_1
        0xa -> :sswitch_3
        0xb -> :sswitch_0
        0xf -> :sswitch_0
    .end sparse-switch
.end method
