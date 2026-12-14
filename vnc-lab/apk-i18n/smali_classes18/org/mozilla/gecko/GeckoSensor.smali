.class Lorg/mozilla/gecko/GeckoSensor;
.super Ljava/lang/Object;
.source "GeckoSensor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/GeckoSensor$SensorListeners;
    }
.end annotation


# static fields
.field private static final LOGTAG:Ljava/lang/String; = "GeckoSensor"

.field private static final MOTION_SENSOR_DELAY:I = 0x411a

.field private static final ORIENTATION_SENSOR_DELAY:I = 0x411a

.field private static final SENSOR_ACCELERATION:I = 0x1

.field private static final SENSOR_GAME_ROTATION_VECTOR:I = 0x7

.field private static final SENSOR_GYROSCOPE:I = 0x4

.field private static final SENSOR_LIGHT:I = 0x5

.field private static final SENSOR_LINEAR_ACCELERATION:I = 0x3

.field private static final SENSOR_ORIENTATION:I = 0x0

.field private static final SENSOR_PROXIMITY:I = 0x2

.field private static final SENSOR_ROTATION_VECTOR:I = 0x6

.field private static final SENSOR_TYPE_ORIENTATION:I = 0x3

.field private static gAccelerometerSensor:Landroid/hardware/Sensor;

.field private static gGameRotationVectorSensor:Landroid/hardware/Sensor;

.field private static gGyroscopeSensor:Landroid/hardware/Sensor;

.field private static gLightSensor:Landroid/hardware/Sensor;

.field private static gLinearAccelerometerSensor:Landroid/hardware/Sensor;

.field private static gOrientationSensor:Landroid/hardware/Sensor;

.field private static gRotationVectorSensor:Landroid/hardware/Sensor;

.field private static sListeners:Lorg/mozilla/gecko/GeckoSensor$SensorListeners;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 116
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static disableSensor(I)V
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 214
    sget-object v0, Lorg/mozilla/gecko/GeckoSensor;->sListeners:Lorg/mozilla/gecko/GeckoSensor$SensorListeners;

    if-nez v0, :cond_0

    .line 215
    return-void

    .line 220
    :cond_0
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "sensor"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/SensorManager;

    .line 222
    packed-switch p0, :pswitch_data_0

    .line 267
    :pswitch_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Error! Can\'t disable unknown SENSOR type "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "GeckoSensor"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 224
    :pswitch_1
    sget-object p0, Lorg/mozilla/gecko/GeckoSensor;->gGameRotationVectorSensor:Landroid/hardware/Sensor;

    if-eqz p0, :cond_1

    .line 225
    sget-object p0, Lorg/mozilla/gecko/GeckoSensor;->sListeners:Lorg/mozilla/gecko/GeckoSensor$SensorListeners;

    sget-object v1, Lorg/mozilla/gecko/GeckoSensor;->gGameRotationVectorSensor:Landroid/hardware/Sensor;

    invoke-virtual {v0, p0, v1}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;)V

    .line 226
    goto :goto_0

    .line 231
    :cond_1
    :pswitch_2
    sget-object p0, Lorg/mozilla/gecko/GeckoSensor;->gRotationVectorSensor:Landroid/hardware/Sensor;

    if-eqz p0, :cond_2

    .line 232
    sget-object p0, Lorg/mozilla/gecko/GeckoSensor;->sListeners:Lorg/mozilla/gecko/GeckoSensor$SensorListeners;

    sget-object v1, Lorg/mozilla/gecko/GeckoSensor;->gRotationVectorSensor:Landroid/hardware/Sensor;

    invoke-virtual {v0, p0, v1}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;)V

    .line 233
    goto :goto_0

    .line 250
    :pswitch_3
    sget-object p0, Lorg/mozilla/gecko/GeckoSensor;->gLightSensor:Landroid/hardware/Sensor;

    if-eqz p0, :cond_3

    .line 251
    sget-object p0, Lorg/mozilla/gecko/GeckoSensor;->sListeners:Lorg/mozilla/gecko/GeckoSensor$SensorListeners;

    sget-object v1, Lorg/mozilla/gecko/GeckoSensor;->gLightSensor:Landroid/hardware/Sensor;

    invoke-virtual {v0, p0, v1}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;)V

    goto :goto_0

    .line 262
    :pswitch_4
    sget-object p0, Lorg/mozilla/gecko/GeckoSensor;->gGyroscopeSensor:Landroid/hardware/Sensor;

    if-eqz p0, :cond_3

    .line 263
    sget-object p0, Lorg/mozilla/gecko/GeckoSensor;->sListeners:Lorg/mozilla/gecko/GeckoSensor$SensorListeners;

    sget-object v1, Lorg/mozilla/gecko/GeckoSensor;->gGyroscopeSensor:Landroid/hardware/Sensor;

    invoke-virtual {v0, p0, v1}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;)V

    goto :goto_0

    .line 256
    :pswitch_5
    sget-object p0, Lorg/mozilla/gecko/GeckoSensor;->gLinearAccelerometerSensor:Landroid/hardware/Sensor;

    if-eqz p0, :cond_3

    .line 257
    sget-object p0, Lorg/mozilla/gecko/GeckoSensor;->sListeners:Lorg/mozilla/gecko/GeckoSensor$SensorListeners;

    sget-object v1, Lorg/mozilla/gecko/GeckoSensor;->gLinearAccelerometerSensor:Landroid/hardware/Sensor;

    invoke-virtual {v0, p0, v1}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;)V

    goto :goto_0

    .line 244
    :pswitch_6
    sget-object p0, Lorg/mozilla/gecko/GeckoSensor;->gAccelerometerSensor:Landroid/hardware/Sensor;

    if-eqz p0, :cond_3

    .line 245
    sget-object p0, Lorg/mozilla/gecko/GeckoSensor;->sListeners:Lorg/mozilla/gecko/GeckoSensor$SensorListeners;

    sget-object v1, Lorg/mozilla/gecko/GeckoSensor;->gAccelerometerSensor:Landroid/hardware/Sensor;

    invoke-virtual {v0, p0, v1}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;)V

    goto :goto_0

    .line 238
    :cond_2
    :pswitch_7
    sget-object p0, Lorg/mozilla/gecko/GeckoSensor;->gOrientationSensor:Landroid/hardware/Sensor;

    if-eqz p0, :cond_3

    .line 239
    sget-object p0, Lorg/mozilla/gecko/GeckoSensor;->sListeners:Lorg/mozilla/gecko/GeckoSensor$SensorListeners;

    sget-object v1, Lorg/mozilla/gecko/GeckoSensor;->gOrientationSensor:Landroid/hardware/Sensor;

    invoke-virtual {v0, p0, v1}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;)V

    .line 269
    :cond_3
    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_7
        :pswitch_6
        :pswitch_0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method private static enableSensor(I)V
    .locals 5
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 121
    sget-object v0, Lorg/mozilla/gecko/GeckoSensor;->sListeners:Lorg/mozilla/gecko/GeckoSensor$SensorListeners;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 122
    new-instance v0, Lorg/mozilla/gecko/GeckoSensor$SensorListeners;

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/GeckoSensor$SensorListeners;-><init>(Lorg/mozilla/gecko/GeckoSensor$SensorListeners-IA;)V

    sput-object v0, Lorg/mozilla/gecko/GeckoSensor;->sListeners:Lorg/mozilla/gecko/GeckoSensor$SensorListeners;

    .line 127
    :cond_0
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v2, "sensor"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/SensorManager;

    .line 129
    const/4 v2, 0x4

    const/4 v3, 0x3

    const/16 v4, 0x411a

    packed-switch p0, :pswitch_data_0

    .line 207
    :pswitch_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Error! Can\'t enable unknown SENSOR type "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "GeckoSensor"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_0

    .line 131
    :pswitch_1
    sget-object p0, Lorg/mozilla/gecko/GeckoSensor;->gGameRotationVectorSensor:Landroid/hardware/Sensor;

    if-nez p0, :cond_1

    .line 132
    const/16 p0, 0xf

    invoke-virtual {v0, p0}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object p0

    sput-object p0, Lorg/mozilla/gecko/GeckoSensor;->gGameRotationVectorSensor:Landroid/hardware/Sensor;

    .line 134
    :cond_1
    sget-object p0, Lorg/mozilla/gecko/GeckoSensor;->gGameRotationVectorSensor:Landroid/hardware/Sensor;

    if-eqz p0, :cond_4

    .line 138
    sget-object p0, Lorg/mozilla/gecko/GeckoSensor;->gGyroscopeSensor:Landroid/hardware/Sensor;

    if-nez p0, :cond_2

    .line 139
    invoke-virtual {v0, v2}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object p0

    sput-object p0, Lorg/mozilla/gecko/GeckoSensor;->gGyroscopeSensor:Landroid/hardware/Sensor;

    .line 141
    :cond_2
    sget-object p0, Lorg/mozilla/gecko/GeckoSensor;->gGyroscopeSensor:Landroid/hardware/Sensor;

    if-eqz p0, :cond_3

    .line 142
    sget-object p0, Lorg/mozilla/gecko/GeckoSensor;->sListeners:Lorg/mozilla/gecko/GeckoSensor$SensorListeners;

    sget-object v1, Lorg/mozilla/gecko/GeckoSensor;->gGameRotationVectorSensor:Landroid/hardware/Sensor;

    invoke-virtual {v0, p0, v1, v4}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    .line 143
    goto/16 :goto_0

    .line 147
    :cond_3
    sput-object v1, Lorg/mozilla/gecko/GeckoSensor;->gGameRotationVectorSensor:Landroid/hardware/Sensor;

    .line 152
    :cond_4
    :pswitch_2
    sget-object p0, Lorg/mozilla/gecko/GeckoSensor;->gRotationVectorSensor:Landroid/hardware/Sensor;

    if-nez p0, :cond_5

    .line 153
    const/16 p0, 0xb

    invoke-virtual {v0, p0}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object p0

    sput-object p0, Lorg/mozilla/gecko/GeckoSensor;->gRotationVectorSensor:Landroid/hardware/Sensor;

    .line 155
    :cond_5
    sget-object p0, Lorg/mozilla/gecko/GeckoSensor;->gRotationVectorSensor:Landroid/hardware/Sensor;

    if-eqz p0, :cond_a

    .line 156
    sget-object p0, Lorg/mozilla/gecko/GeckoSensor;->sListeners:Lorg/mozilla/gecko/GeckoSensor$SensorListeners;

    sget-object v1, Lorg/mozilla/gecko/GeckoSensor;->gRotationVectorSensor:Landroid/hardware/Sensor;

    invoke-virtual {v0, p0, v1, v4}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    .line 157
    goto/16 :goto_0

    .line 180
    :pswitch_3
    sget-object p0, Lorg/mozilla/gecko/GeckoSensor;->gLightSensor:Landroid/hardware/Sensor;

    if-nez p0, :cond_6

    .line 181
    const/4 p0, 0x5

    invoke-virtual {v0, p0}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object p0

    sput-object p0, Lorg/mozilla/gecko/GeckoSensor;->gLightSensor:Landroid/hardware/Sensor;

    .line 183
    :cond_6
    sget-object p0, Lorg/mozilla/gecko/GeckoSensor;->gLightSensor:Landroid/hardware/Sensor;

    if-eqz p0, :cond_c

    .line 184
    sget-object p0, Lorg/mozilla/gecko/GeckoSensor;->sListeners:Lorg/mozilla/gecko/GeckoSensor$SensorListeners;

    sget-object v1, Lorg/mozilla/gecko/GeckoSensor;->gLightSensor:Landroid/hardware/Sensor;

    invoke-virtual {v0, p0, v1, v3}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    goto :goto_0

    .line 198
    :pswitch_4
    sget-object p0, Lorg/mozilla/gecko/GeckoSensor;->gGyroscopeSensor:Landroid/hardware/Sensor;

    if-nez p0, :cond_7

    .line 199
    invoke-virtual {v0, v2}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object p0

    sput-object p0, Lorg/mozilla/gecko/GeckoSensor;->gGyroscopeSensor:Landroid/hardware/Sensor;

    .line 201
    :cond_7
    sget-object p0, Lorg/mozilla/gecko/GeckoSensor;->gGyroscopeSensor:Landroid/hardware/Sensor;

    if-eqz p0, :cond_c

    .line 202
    sget-object p0, Lorg/mozilla/gecko/GeckoSensor;->sListeners:Lorg/mozilla/gecko/GeckoSensor$SensorListeners;

    sget-object v1, Lorg/mozilla/gecko/GeckoSensor;->gGyroscopeSensor:Landroid/hardware/Sensor;

    invoke-virtual {v0, p0, v1, v4}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    goto :goto_0

    .line 189
    :pswitch_5
    sget-object p0, Lorg/mozilla/gecko/GeckoSensor;->gLinearAccelerometerSensor:Landroid/hardware/Sensor;

    if-nez p0, :cond_8

    .line 190
    const/16 p0, 0xa

    invoke-virtual {v0, p0}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object p0

    sput-object p0, Lorg/mozilla/gecko/GeckoSensor;->gLinearAccelerometerSensor:Landroid/hardware/Sensor;

    .line 192
    :cond_8
    sget-object p0, Lorg/mozilla/gecko/GeckoSensor;->gLinearAccelerometerSensor:Landroid/hardware/Sensor;

    if-eqz p0, :cond_c

    .line 193
    sget-object p0, Lorg/mozilla/gecko/GeckoSensor;->sListeners:Lorg/mozilla/gecko/GeckoSensor$SensorListeners;

    sget-object v1, Lorg/mozilla/gecko/GeckoSensor;->gLinearAccelerometerSensor:Landroid/hardware/Sensor;

    invoke-virtual {v0, p0, v1, v4}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    goto :goto_0

    .line 171
    :pswitch_6
    sget-object p0, Lorg/mozilla/gecko/GeckoSensor;->gAccelerometerSensor:Landroid/hardware/Sensor;

    if-nez p0, :cond_9

    .line 172
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object p0

    sput-object p0, Lorg/mozilla/gecko/GeckoSensor;->gAccelerometerSensor:Landroid/hardware/Sensor;

    .line 174
    :cond_9
    sget-object p0, Lorg/mozilla/gecko/GeckoSensor;->gAccelerometerSensor:Landroid/hardware/Sensor;

    if-eqz p0, :cond_c

    .line 175
    sget-object p0, Lorg/mozilla/gecko/GeckoSensor;->sListeners:Lorg/mozilla/gecko/GeckoSensor$SensorListeners;

    sget-object v1, Lorg/mozilla/gecko/GeckoSensor;->gAccelerometerSensor:Landroid/hardware/Sensor;

    invoke-virtual {v0, p0, v1, v4}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    goto :goto_0

    .line 162
    :cond_a
    :pswitch_7
    sget-object p0, Lorg/mozilla/gecko/GeckoSensor;->gOrientationSensor:Landroid/hardware/Sensor;

    if-nez p0, :cond_b

    .line 163
    invoke-virtual {v0, v3}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object p0

    sput-object p0, Lorg/mozilla/gecko/GeckoSensor;->gOrientationSensor:Landroid/hardware/Sensor;

    .line 165
    :cond_b
    sget-object p0, Lorg/mozilla/gecko/GeckoSensor;->gOrientationSensor:Landroid/hardware/Sensor;

    if-eqz p0, :cond_c

    .line 166
    sget-object p0, Lorg/mozilla/gecko/GeckoSensor;->sListeners:Lorg/mozilla/gecko/GeckoSensor$SensorListeners;

    sget-object v1, Lorg/mozilla/gecko/GeckoSensor;->gOrientationSensor:Landroid/hardware/Sensor;

    invoke-virtual {v0, p0, v1, v4}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    .line 209
    :cond_c
    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_7
        :pswitch_6
        :pswitch_0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method static native onSensorChanged(IFFFFJ)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "ui"
        dispatchTo = "gecko"
    .end annotation
.end method
