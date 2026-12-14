.class public Lorg/mozilla/gecko/AndroidGamepadManager;
.super Ljava/lang/Object;
.source "AndroidGamepadManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/AndroidGamepadManager$Gamepad;,
        Lorg/mozilla/gecko/AndroidGamepadManager$Axis;,
        Lorg/mozilla/gecko/AndroidGamepadManager$Trigger;,
        Lorg/mozilla/gecko/AndroidGamepadManager$DpadAxis;,
        Lorg/mozilla/gecko/AndroidGamepadManager$Button;
    }
.end annotation


# static fields
.field private static final FIRST_DPAD_BUTTON:I = 0xc

.field private static final POLL_TIMER_PERIOD:J = 0x3e8L

.field private static final TRIGGER_PRESSED_THRESHOLD:F = 0.25f

.field private static sDeadZoneThresholdOverride:F

.field private static final sGamepads:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lorg/mozilla/gecko/AndroidGamepadManager$Gamepad;",
            ">;"
        }
    .end annotation
.end field

.field private static sListener:Landroid/hardware/input/InputManager$InputDeviceListener;

.field private static final sPendingGamepads:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/util/List<",
            "Landroid/view/KeyEvent;",
            ">;>;"
        }
    .end annotation
.end field

.field private static sPollTimer:Ljava/util/Timer;

.field private static sStarted:Z


# direct methods
.method static bridge synthetic -$$Nest$sfgetsGamepads()Landroid/util/SparseArray;
    .locals 1

    sget-object v0, Lorg/mozilla/gecko/AndroidGamepadManager;->sGamepads:Landroid/util/SparseArray;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetsPendingGamepads()Landroid/util/SparseArray;
    .locals 1

    sget-object v0, Lorg/mozilla/gecko/AndroidGamepadManager;->sPendingGamepads:Landroid/util/SparseArray;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smaddGamepad(Landroid/view/InputDevice;)V
    .locals 0

    invoke-static {p0}, Lorg/mozilla/gecko/AndroidGamepadManager;->addGamepad(Landroid/view/InputDevice;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smremoveGamepad(I)V
    .locals 0

    invoke-static {p0}, Lorg/mozilla/gecko/AndroidGamepadManager;->removeGamepad(I)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 141
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    sput-object v0, Lorg/mozilla/gecko/AndroidGamepadManager;->sGamepads:Landroid/util/SparseArray;

    .line 142
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    sput-object v0, Lorg/mozilla/gecko/AndroidGamepadManager;->sPendingGamepads:Landroid/util/SparseArray;

    .line 212
    const v0, 0x3c23d70a    # 0.01f

    sput v0, Lorg/mozilla/gecko/AndroidGamepadManager;->sDeadZoneThresholdOverride:F

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 146
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addDeviceListener(Landroid/content/Context;)V
    .locals 2

    .line 386
    new-instance v0, Lorg/mozilla/gecko/AndroidGamepadManager$4;

    invoke-direct {v0}, Lorg/mozilla/gecko/AndroidGamepadManager$4;-><init>()V

    sput-object v0, Lorg/mozilla/gecko/AndroidGamepadManager;->sListener:Landroid/hardware/input/InputManager$InputDeviceListener;

    .line 415
    const-string v0, "input"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/input/InputManager;

    .line 416
    sget-object v0, Lorg/mozilla/gecko/AndroidGamepadManager;->sListener:Landroid/hardware/input/InputManager$InputDeviceListener;

    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->getUiHandler()Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/hardware/input/InputManager;->registerInputDeviceListener(Landroid/hardware/input/InputManager$InputDeviceListener;Landroid/os/Handler;)V

    .line 417
    return-void
.end method

.method private static addGamepad(Landroid/view/InputDevice;)V
    .locals 3

    .line 364
    sget-object v0, Lorg/mozilla/gecko/AndroidGamepadManager;->sPendingGamepads:Landroid/util/SparseArray;

    invoke-virtual {p0}, Landroid/view/InputDevice;->getId()I

    move-result v1

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 365
    invoke-virtual {p0}, Landroid/view/InputDevice;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/gecko/AndroidGamepadManager;->nativeAddGamepad(Ljava/lang/String;)[B

    move-result-object v0

    .line 366
    if-nez v0, :cond_0

    .line 368
    return-void

    .line 370
    :cond_0
    new-instance v1, Lorg/mozilla/gecko/AndroidGamepadManager$3;

    invoke-direct {v1, p0, v0}, Lorg/mozilla/gecko/AndroidGamepadManager$3;-><init>(Landroid/view/InputDevice;[B)V

    invoke-static {v1}, Lorg/mozilla/gecko/util/ThreadUtils;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 377
    return-void
.end method

.method private static deadZone(Landroid/view/MotionEvent;I)F
    .locals 1

    .line 227
    invoke-static {p0, p1}, Lorg/mozilla/gecko/AndroidGamepadManager;->isValueInDeadZone(Landroid/view/MotionEvent;I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 228
    const/4 p0, 0x0

    return p0

    .line 230
    :cond_0
    invoke-virtual {p0, p1}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result p0

    return p0
.end method

.method static doStart(Landroid/content/Context;)V
    .locals 1

    .line 161
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 162
    sget-boolean v0, Lorg/mozilla/gecko/AndroidGamepadManager;->sStarted:Z

    if-nez v0, :cond_0

    .line 163
    const/4 v0, 0x1

    sput-boolean v0, Lorg/mozilla/gecko/AndroidGamepadManager;->sStarted:Z

    .line 164
    invoke-static {}, Lorg/mozilla/gecko/AndroidGamepadManager;->scanForGamepads()V

    .line 165
    invoke-static {p0}, Lorg/mozilla/gecko/AndroidGamepadManager;->addDeviceListener(Landroid/content/Context;)V

    .line 167
    :cond_0
    return-void
.end method

.method static doStop(Landroid/content/Context;)V
    .locals 1

    .line 182
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 183
    sget-boolean v0, Lorg/mozilla/gecko/AndroidGamepadManager;->sStarted:Z

    if-eqz v0, :cond_0

    .line 184
    invoke-static {p0}, Lorg/mozilla/gecko/AndroidGamepadManager;->removeDeviceListener(Landroid/content/Context;)V

    .line 185
    sget-object p0, Lorg/mozilla/gecko/AndroidGamepadManager;->sPendingGamepads:Landroid/util/SparseArray;

    invoke-virtual {p0}, Landroid/util/SparseArray;->clear()V

    .line 186
    sget-object p0, Lorg/mozilla/gecko/AndroidGamepadManager;->sGamepads:Landroid/util/SparseArray;

    invoke-virtual {p0}, Landroid/util/SparseArray;->clear()V

    .line 187
    const/4 p0, 0x0

    sput-boolean p0, Lorg/mozilla/gecko/AndroidGamepadManager;->sStarted:Z

    .line 189
    :cond_0
    return-void
.end method

.method static handleGamepadAdded(I[B)V
    .locals 3

    .line 193
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 194
    sget-boolean v0, Lorg/mozilla/gecko/AndroidGamepadManager;->sStarted:Z

    if-nez v0, :cond_0

    .line 195
    return-void

    .line 198
    :cond_0
    sget-object v0, Lorg/mozilla/gecko/AndroidGamepadManager;->sPendingGamepads:Landroid/util/SparseArray;

    invoke-virtual {v0, p0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 199
    if-nez v0, :cond_1

    .line 200
    invoke-static {p0}, Lorg/mozilla/gecko/AndroidGamepadManager;->removeGamepad(I)V

    .line 201
    return-void

    .line 204
    :cond_1
    sget-object v1, Lorg/mozilla/gecko/AndroidGamepadManager;->sPendingGamepads:Landroid/util/SparseArray;

    invoke-virtual {v1, p0}, Landroid/util/SparseArray;->remove(I)V

    .line 205
    sget-object v1, Lorg/mozilla/gecko/AndroidGamepadManager;->sGamepads:Landroid/util/SparseArray;

    new-instance v2, Lorg/mozilla/gecko/AndroidGamepadManager$Gamepad;

    invoke-direct {v2, p1, p0}, Lorg/mozilla/gecko/AndroidGamepadManager$Gamepad;-><init>([BI)V

    invoke-virtual {v1, p0, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 207
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/KeyEvent;

    .line 208
    invoke-static {p1}, Lorg/mozilla/gecko/AndroidGamepadManager;->handleKeyEvent(Landroid/view/KeyEvent;)Z

    .line 209
    goto :goto_0

    .line 210
    :cond_2
    return-void
.end method

.method public static handleKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 10

    .line 297
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 298
    sget-boolean v0, Lorg/mozilla/gecko/AndroidGamepadManager;->sStarted:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 299
    return v1

    .line 302
    :cond_0
    invoke-virtual {p0}, Landroid/view/KeyEvent;->getDeviceId()I

    move-result v0

    .line 303
    sget-object v2, Lorg/mozilla/gecko/AndroidGamepadManager;->sPendingGamepads:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 304
    const/4 v3, 0x1

    if-eqz v2, :cond_1

    .line 306
    invoke-interface {v2, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 307
    return v3

    .line 310
    :cond_1
    sget-object v2, Lorg/mozilla/gecko/AndroidGamepadManager;->sGamepads:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_3

    .line 311
    invoke-virtual {p0}, Landroid/view/KeyEvent;->getDevice()Landroid/view/InputDevice;

    move-result-object v2

    .line 312
    if-eqz v2, :cond_2

    .line 313
    invoke-virtual {v2}, Landroid/view/InputDevice;->getSources()I

    move-result v4

    const/16 v5, 0x401

    and-int/2addr v4, v5

    if-ne v4, v5, :cond_2

    .line 315
    invoke-static {v2}, Lorg/mozilla/gecko/AndroidGamepadManager;->addGamepad(Landroid/view/InputDevice;)V

    .line 316
    sget-object v1, Lorg/mozilla/gecko/AndroidGamepadManager;->sPendingGamepads:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 317
    return v3

    .line 320
    :cond_2
    return v1

    .line 323
    :cond_3
    nop

    .line 324
    invoke-static {}, Lorg/mozilla/gecko/AndroidGamepadManager$Button;->values()[Lorg/mozilla/gecko/AndroidGamepadManager$Button;

    move-result-object v2

    array-length v4, v2

    move v5, v1

    :goto_0
    const/4 v6, -0x1

    if-ge v5, v4, :cond_5

    aget-object v7, v2, v5

    .line 325
    iget v8, v7, Lorg/mozilla/gecko/AndroidGamepadManager$Button;->button:I

    invoke-virtual {p0}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v9

    if-ne v8, v9, :cond_4

    .line 326
    invoke-virtual {v7}, Lorg/mozilla/gecko/AndroidGamepadManager$Button;->ordinal()I

    move-result v2

    .line 327
    goto :goto_1

    .line 324
    :cond_4
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_5
    move v2, v6

    .line 330
    :goto_1
    if-ne v2, v6, :cond_6

    .line 332
    return v1

    .line 334
    :cond_6
    invoke-virtual {p0}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v4

    if-lez v4, :cond_7

    .line 337
    return v3

    .line 340
    :cond_7
    sget-object v4, Lorg/mozilla/gecko/AndroidGamepadManager;->sGamepads:Landroid/util/SparseArray;

    invoke-virtual {v4, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/gecko/AndroidGamepadManager$Gamepad;

    .line 341
    invoke-virtual {p0}, Landroid/view/KeyEvent;->getAction()I

    move-result p0

    if-nez p0, :cond_8

    move v1, v3

    .line 342
    :cond_8
    iget-object p0, v0, Lorg/mozilla/gecko/AndroidGamepadManager$Gamepad;->handle:[B

    if-eqz v1, :cond_9

    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_2

    :cond_9
    const/4 v0, 0x0

    :goto_2
    invoke-static {p0, v2, v1, v0}, Lorg/mozilla/gecko/AndroidGamepadManager;->onButtonChange([BIZF)V

    .line 343
    return v3
.end method

.method public static handleMotionEvent(Landroid/view/MotionEvent;)Z
    .locals 12

    .line 243
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 244
    sget-boolean v0, Lorg/mozilla/gecko/AndroidGamepadManager;->sStarted:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 245
    return v1

    .line 248
    :cond_0
    sget-object v0, Lorg/mozilla/gecko/AndroidGamepadManager;->sGamepads:Landroid/util/SparseArray;

    invoke-virtual {p0}, Landroid/view/MotionEvent;->getDeviceId()I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/gecko/AndroidGamepadManager$Gamepad;

    .line 249
    if-nez v0, :cond_1

    .line 251
    return v1

    .line 255
    :cond_1
    invoke-static {}, Lorg/mozilla/gecko/AndroidGamepadManager$Axis;->values()[Lorg/mozilla/gecko/AndroidGamepadManager$Axis;

    move-result-object v2

    array-length v2, v2

    new-array v2, v2, [Z

    .line 256
    invoke-static {}, Lorg/mozilla/gecko/AndroidGamepadManager$Axis;->values()[Lorg/mozilla/gecko/AndroidGamepadManager$Axis;

    move-result-object v3

    array-length v3, v3

    new-array v3, v3, [F

    .line 257
    nop

    .line 258
    invoke-static {}, Lorg/mozilla/gecko/AndroidGamepadManager$Axis;->values()[Lorg/mozilla/gecko/AndroidGamepadManager$Axis;

    move-result-object v4

    array-length v5, v4

    move v6, v1

    move v7, v6

    :goto_0
    const/4 v8, 0x1

    if-ge v6, v5, :cond_3

    aget-object v9, v4, v6

    .line 259
    iget v10, v9, Lorg/mozilla/gecko/AndroidGamepadManager$Axis;->axis:I

    invoke-static {p0, v10}, Lorg/mozilla/gecko/AndroidGamepadManager;->deadZone(Landroid/view/MotionEvent;I)F

    move-result v10

    .line 260
    invoke-virtual {v9}, Lorg/mozilla/gecko/AndroidGamepadManager$Axis;->ordinal()I

    move-result v9

    .line 261
    iget-object v11, v0, Lorg/mozilla/gecko/AndroidGamepadManager$Gamepad;->axes:[F

    aget v11, v11, v9

    cmpl-float v11, v10, v11

    if-eqz v11, :cond_2

    .line 262
    aput v10, v3, v9

    .line 263
    iget-object v7, v0, Lorg/mozilla/gecko/AndroidGamepadManager$Gamepad;->axes:[F

    aput v10, v7, v9

    .line 264
    aput-boolean v8, v2, v9

    .line 265
    move v7, v8

    .line 258
    :cond_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 268
    :cond_3
    if-eqz v7, :cond_4

    .line 270
    iget-object v4, v0, Lorg/mozilla/gecko/AndroidGamepadManager$Gamepad;->handle:[B

    invoke-static {v4, v2, v3}, Lorg/mozilla/gecko/AndroidGamepadManager;->onAxisChange([B[Z[F)V

    .line 274
    :cond_4
    iget-object v2, v0, Lorg/mozilla/gecko/AndroidGamepadManager$Gamepad;->triggerAxes:[I

    if-eqz v2, :cond_7

    .line 275
    invoke-static {}, Lorg/mozilla/gecko/AndroidGamepadManager$Trigger;->values()[Lorg/mozilla/gecko/AndroidGamepadManager$Trigger;

    move-result-object v2

    array-length v3, v2

    move v4, v1

    :goto_1
    if-ge v4, v3, :cond_7

    aget-object v5, v2, v4

    .line 276
    invoke-virtual {v5}, Lorg/mozilla/gecko/AndroidGamepadManager$Trigger;->ordinal()I

    move-result v6

    .line 277
    iget-object v7, v0, Lorg/mozilla/gecko/AndroidGamepadManager$Gamepad;->triggerAxes:[I

    aget v7, v7, v6

    .line 278
    invoke-static {p0, v7}, Lorg/mozilla/gecko/AndroidGamepadManager;->deadZone(Landroid/view/MotionEvent;I)F

    move-result v7

    .line 279
    iget-object v9, v0, Lorg/mozilla/gecko/AndroidGamepadManager$Gamepad;->triggers:[F

    aget v9, v9, v6

    cmpl-float v9, v7, v9

    if-eqz v9, :cond_6

    .line 280
    iget-object v9, v0, Lorg/mozilla/gecko/AndroidGamepadManager$Gamepad;->triggers:[F

    aput v7, v9, v6

    .line 281
    const/high16 v6, 0x3e800000    # 0.25f

    cmpl-float v6, v7, v6

    if-lez v6, :cond_5

    move v6, v8

    goto :goto_2

    :cond_5
    move v6, v1

    .line 282
    :goto_2
    iget-object v9, v0, Lorg/mozilla/gecko/AndroidGamepadManager$Gamepad;->handle:[B

    iget v5, v5, Lorg/mozilla/gecko/AndroidGamepadManager$Trigger;->button:I

    invoke-static {v9, v5, v6, v7}, Lorg/mozilla/gecko/AndroidGamepadManager;->onButtonChange([BIZF)V

    .line 275
    :cond_6
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 287
    :cond_7
    invoke-static {}, Lorg/mozilla/gecko/AndroidGamepadManager$DpadAxis;->values()[Lorg/mozilla/gecko/AndroidGamepadManager$DpadAxis;

    move-result-object v2

    array-length v3, v2

    move v4, v1

    :goto_3
    if-ge v4, v3, :cond_a

    aget-object v5, v2, v4

    .line 288
    iget v6, v5, Lorg/mozilla/gecko/AndroidGamepadManager$DpadAxis;->axis:I

    invoke-static {p0, v6}, Lorg/mozilla/gecko/AndroidGamepadManager;->deadZone(Landroid/view/MotionEvent;I)F

    move-result v6

    .line 289
    const/4 v7, 0x0

    cmpg-float v9, v6, v7

    if-gez v9, :cond_8

    move v9, v8

    goto :goto_4

    :cond_8
    move v9, v1

    :goto_4
    iget v10, v5, Lorg/mozilla/gecko/AndroidGamepadManager$DpadAxis;->negativeButton:I

    invoke-static {v0, v9, v6, v10}, Lorg/mozilla/gecko/AndroidGamepadManager;->mapDpadAxis(Lorg/mozilla/gecko/AndroidGamepadManager$Gamepad;ZFI)V

    .line 290
    cmpl-float v7, v6, v7

    if-lez v7, :cond_9

    move v7, v8

    goto :goto_5

    :cond_9
    move v7, v1

    :goto_5
    iget v5, v5, Lorg/mozilla/gecko/AndroidGamepadManager$DpadAxis;->positiveButton:I

    invoke-static {v0, v7, v6, v5}, Lorg/mozilla/gecko/AndroidGamepadManager;->mapDpadAxis(Lorg/mozilla/gecko/AndroidGamepadManager$Gamepad;ZFI)V

    .line 287
    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    .line 292
    :cond_a
    return v8
.end method

.method private static isValueInDeadZone(Landroid/view/MotionEvent;I)Z
    .locals 2

    .line 216
    sget v0, Lorg/mozilla/gecko/AndroidGamepadManager;->sDeadZoneThresholdOverride:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_0

    .line 217
    sget v0, Lorg/mozilla/gecko/AndroidGamepadManager;->sDeadZoneThresholdOverride:F

    goto :goto_0

    .line 219
    :cond_0
    invoke-virtual {p0}, Landroid/view/MotionEvent;->getDevice()Landroid/view/InputDevice;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/InputDevice;->getMotionRange(I)Landroid/view/InputDevice$MotionRange;

    move-result-object v0

    .line 220
    invoke-virtual {v0}, Landroid/view/InputDevice$MotionRange;->getFlat()F

    move-result v1

    invoke-virtual {v0}, Landroid/view/InputDevice$MotionRange;->getFuzz()F

    move-result v0

    add-float/2addr v0, v1

    .line 222
    :goto_0
    invoke-virtual {p0, p1}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result p0

    .line 223
    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    cmpg-float p0, p0, v0

    if-gez p0, :cond_1

    const/4 p0, 0x1

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    :goto_1
    return p0
.end method

.method private static mapDpadAxis(Lorg/mozilla/gecko/AndroidGamepadManager$Gamepad;ZFI)V
    .locals 1

    .line 235
    iget-object v0, p0, Lorg/mozilla/gecko/AndroidGamepadManager$Gamepad;->dpad:[Z

    aget-boolean v0, v0, p3

    if-eq p1, v0, :cond_0

    .line 236
    iget-object v0, p0, Lorg/mozilla/gecko/AndroidGamepadManager$Gamepad;->dpad:[Z

    aput-boolean p1, v0, p3

    .line 237
    iget-object p0, p0, Lorg/mozilla/gecko/AndroidGamepadManager$Gamepad;->handle:[B

    add-int/lit8 p3, p3, 0xc

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    invoke-static {p0, p3, p1, p2}, Lorg/mozilla/gecko/AndroidGamepadManager;->onButtonChange([BIZF)V

    .line 239
    :cond_0
    return-void
.end method

.method private static native nativeAddGamepad(Ljava/lang/String;)[B
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "ui"
    .end annotation
.end method

.method private static native nativeRemoveGamepad([B)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "ui"
    .end annotation
.end method

.method private static native onAxisChange([B[Z[F)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "ui"
    .end annotation
.end method

.method private static native onButtonChange([BIZF)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "ui"
    .end annotation
.end method

.method private static removeDeviceListener(Landroid/content/Context;)V
    .locals 1

    .line 420
    const-string v0, "input"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/input/InputManager;

    .line 421
    sget-object v0, Lorg/mozilla/gecko/AndroidGamepadManager;->sListener:Landroid/hardware/input/InputManager$InputDeviceListener;

    invoke-virtual {p0, v0}, Landroid/hardware/input/InputManager;->unregisterInputDeviceListener(Landroid/hardware/input/InputManager$InputDeviceListener;)V

    .line 422
    const/4 p0, 0x0

    sput-object p0, Lorg/mozilla/gecko/AndroidGamepadManager;->sListener:Landroid/hardware/input/InputManager$InputDeviceListener;

    .line 423
    return-void
.end method

.method private static removeGamepad(I)V
    .locals 1

    .line 380
    sget-object v0, Lorg/mozilla/gecko/AndroidGamepadManager;->sGamepads:Landroid/util/SparseArray;

    invoke-virtual {v0, p0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/gecko/AndroidGamepadManager$Gamepad;

    .line 381
    iget-object v0, v0, Lorg/mozilla/gecko/AndroidGamepadManager$Gamepad;->handle:[B

    invoke-static {v0}, Lorg/mozilla/gecko/AndroidGamepadManager;->nativeRemoveGamepad([B)V

    .line 382
    sget-object v0, Lorg/mozilla/gecko/AndroidGamepadManager;->sGamepads:Landroid/util/SparseArray;

    invoke-virtual {v0, p0}, Landroid/util/SparseArray;->remove(I)V

    .line 383
    return-void
.end method

.method private static scanForGamepads()V
    .locals 5

    .line 347
    invoke-static {}, Landroid/view/InputDevice;->getDeviceIds()[I

    move-result-object v0

    .line 348
    if-nez v0, :cond_0

    .line 349
    return-void

    .line 351
    :cond_0
    const/4 v1, 0x0

    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_3

    .line 352
    aget v2, v0, v1

    invoke-static {v2}, Landroid/view/InputDevice;->getDevice(I)Landroid/view/InputDevice;

    move-result-object v2

    .line 353
    if-nez v2, :cond_1

    .line 354
    goto :goto_1

    .line 356
    :cond_1
    invoke-virtual {v2}, Landroid/view/InputDevice;->getSources()I

    move-result v3

    const/16 v4, 0x401

    and-int/2addr v3, v4

    if-eq v3, v4, :cond_2

    .line 357
    goto :goto_1

    .line 359
    :cond_2
    invoke-static {v2}, Lorg/mozilla/gecko/AndroidGamepadManager;->addGamepad(Landroid/view/InputDevice;)V

    .line 351
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 361
    :cond_3
    return-void
.end method

.method private static start(Landroid/content/Context;)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 150
    new-instance v0, Lorg/mozilla/gecko/AndroidGamepadManager$1;

    invoke-direct {v0, p0}, Lorg/mozilla/gecko/AndroidGamepadManager$1;-><init>(Landroid/content/Context;)V

    invoke-static {v0}, Lorg/mozilla/gecko/util/ThreadUtils;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 157
    return-void
.end method

.method private static stop(Landroid/content/Context;)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 171
    new-instance v0, Lorg/mozilla/gecko/AndroidGamepadManager$2;

    invoke-direct {v0, p0}, Lorg/mozilla/gecko/AndroidGamepadManager$2;-><init>(Landroid/content/Context;)V

    invoke-static {v0}, Lorg/mozilla/gecko/util/ThreadUtils;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 178
    return-void
.end method
