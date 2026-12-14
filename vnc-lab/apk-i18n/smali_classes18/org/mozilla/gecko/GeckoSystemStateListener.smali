.class public Lorg/mozilla/gecko/GeckoSystemStateListener;
.super Ljava/lang/Object;
.source "GeckoSystemStateListener.java"

# interfaces
.implements Landroid/hardware/input/InputManager$InputDeviceListener;


# static fields
.field private static final LOGTAG:Ljava/lang/String; = "SystemStateListener"

.field private static final listenerInstance:Lorg/mozilla/gecko/GeckoSystemStateListener;

.field private static sApplicationContext:Landroid/content/Context;


# instance fields
.field private volatile mAllPointerCapabilities:I

.field private mBroadcastReceiver:Landroid/content/BroadcastReceiver;

.field private mContentObserver:Landroid/database/ContentObserver;

.field private mContrastChangeListener:Landroid/app/UiModeManager$ContrastChangeListener;

.field private mInitialized:Z

.field private mInputManager:Landroid/hardware/input/InputManager;

.field private mIntentFilter:Landroid/content/IntentFilter;

.field private mIsNightMode:Z

.field private volatile mPointingDeviceKinds:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 34
    new-instance v0, Lorg/mozilla/gecko/GeckoSystemStateListener;

    invoke-direct {v0}, Lorg/mozilla/gecko/GeckoSystemStateListener;-><init>()V

    sput-object v0, Lorg/mozilla/gecko/GeckoSystemStateListener;->listenerInstance:Lorg/mozilla/gecko/GeckoSystemStateListener;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static getAllPointerCapabilities()I
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 234
    invoke-static {}, Lorg/mozilla/gecko/GeckoSystemStateListener;->getInstance()Lorg/mozilla/gecko/GeckoSystemStateListener;

    move-result-object v0

    iget v0, v0, Lorg/mozilla/gecko/GeckoSystemStateListener;->mAllPointerCapabilities:I

    return v0
.end method

.method public static getInstance()Lorg/mozilla/gecko/GeckoSystemStateListener;
    .locals 1

    .line 50
    sget-object v0, Lorg/mozilla/gecko/GeckoSystemStateListener;->listenerInstance:Lorg/mozilla/gecko/GeckoSystemStateListener;

    return-object v0
.end method

.method private static getPointingDeviceKinds()I
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 239
    invoke-static {}, Lorg/mozilla/gecko/GeckoSystemStateListener;->getInstance()Lorg/mozilla/gecko/GeckoSystemStateListener;

    move-result-object v0

    iget v0, v0, Lorg/mozilla/gecko/GeckoSystemStateListener;->mPointingDeviceKinds:I

    return v0
.end method

.method private static isInvertedColors()Z
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 182
    sget-object v0, Lorg/mozilla/gecko/GeckoSystemStateListener;->sApplicationContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 184
    const-string v1, "accessibility_display_inversion_enabled"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    move v2, v1

    :cond_0
    return v2
.end method

.method private static native nativeOnDeviceChanged()V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "any"
        dispatchTo = "gecko"
        stubName = "OnDeviceChanged"
    .end annotation
.end method

.method private notifyDeviceChanged(I)V
    .locals 0

    .line 267
    invoke-static {p1}, Landroid/view/InputDevice;->getDevice(I)Landroid/view/InputDevice;

    move-result-object p1

    .line 268
    if-eqz p1, :cond_2

    invoke-static {p1}, Lorg/mozilla/gecko/util/InputDeviceUtils;->isPointerTypeDevice(Landroid/view/InputDevice;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 272
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/gecko/GeckoSystemStateListener;->updatePointerCapabilities()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 273
    invoke-static {}, Lorg/mozilla/gecko/GeckoSystemStateListener;->onDeviceChanged()V

    .line 275
    :cond_1
    return-void

    .line 269
    :cond_2
    :goto_0
    return-void
.end method

.method public static onDeviceChanged()V
    .locals 4

    .line 246
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {v0}, Lorg/mozilla/gecko/GeckoThread;->isStateAtLeast(Lorg/mozilla/gecko/GeckoThread$State;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 247
    invoke-static {}, Lorg/mozilla/gecko/GeckoSystemStateListener;->nativeOnDeviceChanged()V

    goto :goto_0

    .line 249
    :cond_0
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-class v2, Lorg/mozilla/gecko/GeckoSystemStateListener;

    const-string v3, "nativeOnDeviceChanged"

    invoke-static {v0, v2, v3, v1}, Lorg/mozilla/gecko/GeckoThread;->queueNativeCallUntil(Lorg/mozilla/gecko/GeckoThread$State;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 252
    :goto_0
    return-void
.end method

.method private static prefersContrast()Z
    .locals 5
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 197
    sget-object v0, Lorg/mozilla/gecko/GeckoSystemStateListener;->sApplicationContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 199
    nop

    .line 200
    const-string v1, "high_text_contrast_enabled"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    .line 206
    :goto_0
    nop

    .line 208
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x22

    if-lt v3, v4, :cond_1

    .line 209
    sget-object v3, Lorg/mozilla/gecko/GeckoSystemStateListener;->sApplicationContext:Landroid/content/Context;

    .line 210
    const-string v4, "uimode"

    invoke-virtual {v3, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/UiModeManager;

    .line 211
    invoke-virtual {v3}, Landroid/app/UiModeManager;->getContrast()F

    move-result v3

    goto :goto_1

    .line 208
    :cond_1
    const/4 v3, 0x0

    .line 214
    :goto_1
    if-nez v0, :cond_2

    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v0, v3, v0

    if-nez v0, :cond_3

    :cond_2
    move v2, v1

    :cond_3
    return v2
.end method

.method private static prefersReducedMotion()Z
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 168
    sget-object v0, Lorg/mozilla/gecko/GeckoSystemStateListener;->sApplicationContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 170
    const-string v1, "animator_duration_scale"

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Global;->getFloat(Landroid/content/ContentResolver;Ljava/lang/String;F)F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private updatePointerCapabilities()Z
    .locals 3

    .line 255
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getAllPointerCapabilities()I

    move-result v0

    .line 256
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getPointingDeviceKinds()I

    move-result v1

    .line 257
    iget v2, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->mAllPointerCapabilities:I

    if-ne v2, v0, :cond_0

    iget v2, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->mPointingDeviceKinds:I

    if-ne v2, v1, :cond_0

    .line 259
    const/4 v0, 0x0

    return v0

    .line 261
    :cond_0
    iput v0, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->mAllPointerCapabilities:I

    .line 262
    iput v1, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->mPointingDeviceKinds:I

    .line 263
    const/4 v0, 0x1

    return v0
.end method


# virtual methods
.method public declared-synchronized initialize(Landroid/content/Context;)V
    .locals 5

    monitor-enter p0

    .line 56
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->mInitialized:Z

    if-eqz v0, :cond_0

    .line 57
    const-string p1, "SystemStateListener"

    const-string v0, "Already initialized!"

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 58
    monitor-exit p0

    return-void

    .line 60
    :cond_0
    :try_start_1
    const-string v0, "input"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/input/InputManager;

    iput-object v0, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->mInputManager:Landroid/hardware/input/InputManager;

    .line 61
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->mInputManager:Landroid/hardware/input/InputManager;

    sget-object v1, Lorg/mozilla/gecko/GeckoSystemStateListener;->listenerInstance:Lorg/mozilla/gecko/GeckoSystemStateListener;

    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->getUiHandler()Landroid/os/Handler;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/hardware/input/InputManager;->registerInputDeviceListener(Landroid/hardware/input/InputManager$InputDeviceListener;Landroid/os/Handler;)V

    .line 63
    sput-object p1, Lorg/mozilla/gecko/GeckoSystemStateListener;->sApplicationContext:Landroid/content/Context;

    .line 64
    sget-object v0, Lorg/mozilla/gecko/GeckoSystemStateListener;->sApplicationContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 65
    const-string v1, "animator_duration_scale"

    invoke-static {v1}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 66
    new-instance v2, Lorg/mozilla/gecko/GeckoSystemStateListener$1;

    new-instance v3, Landroid/os/Handler;

    .line 67
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-direct {v2, p0, v3}, Lorg/mozilla/gecko/GeckoSystemStateListener$1;-><init>(Lorg/mozilla/gecko/GeckoSystemStateListener;Landroid/os/Handler;)V

    iput-object v2, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->mContentObserver:Landroid/database/ContentObserver;

    .line 73
    iget-object v2, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->mContentObserver:Landroid/database/ContentObserver;

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 75
    const-string v1, "accessibility_display_inversion_enabled"

    .line 76
    invoke-static {v1}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 77
    iget-object v2, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->mContentObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1, v3, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 79
    const-string v1, "high_text_contrast_enabled"

    .line 80
    invoke-static {v1}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 82
    iget-object v2, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->mContentObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1, v3, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 84
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x22

    if-lt v0, v1, :cond_1

    .line 85
    sget-object v0, Lorg/mozilla/gecko/GeckoSystemStateListener;->sApplicationContext:Landroid/content/Context;

    const-string v1, "uimode"

    .line 86
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/UiModeManager;

    .line 87
    new-instance v1, Lorg/mozilla/gecko/GeckoSystemStateListener$2;

    invoke-direct {v1, p0}, Lorg/mozilla/gecko/GeckoSystemStateListener$2;-><init>(Lorg/mozilla/gecko/GeckoSystemStateListener;)V

    iput-object v1, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->mContrastChangeListener:Landroid/app/UiModeManager$ContrastChangeListener;

    .line 94
    sget-object v1, Lorg/mozilla/gecko/GeckoSystemStateListener;->sApplicationContext:Landroid/content/Context;

    .line 95
    invoke-virtual {v1}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->mContrastChangeListener:Landroid/app/UiModeManager$ContrastChangeListener;

    .line 94
    invoke-virtual {v0, v1, v2}, Landroid/app/UiModeManager;->addContrastChangeListener(Ljava/util/concurrent/Executor;Landroid/app/UiModeManager$ContrastChangeListener;)V

    .line 98
    :cond_1
    new-instance v0, Lorg/mozilla/gecko/GeckoSystemStateListener$3;

    invoke-direct {v0, p0}, Lorg/mozilla/gecko/GeckoSystemStateListener$3;-><init>(Lorg/mozilla/gecko/GeckoSystemStateListener;)V

    iput-object v0, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    .line 115
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 116
    const-string v1, "android.intent.action.LOCALE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 117
    const-string v1, "android.intent.action.TIMEZONE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 118
    iget-object v1, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p1, v1, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 120
    sget-object p1, Lorg/mozilla/gecko/GeckoSystemStateListener;->sApplicationContext:Landroid/content/Context;

    .line 121
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    iget p1, p1, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 p1, p1, 0x30

    const/16 v0, 0x20

    const/4 v1, 0x1

    if-ne p1, v0, :cond_2

    move v3, v1

    :cond_2
    iput-boolean v3, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->mIsNightMode:Z

    .line 125
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getAllPointerCapabilities()I

    move-result p1

    iput p1, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->mAllPointerCapabilities:I

    .line 126
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getPointingDeviceKinds()I

    move-result p1

    iput p1, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->mPointingDeviceKinds:I

    .line 128
    iput-boolean v1, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->mInitialized:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 129
    monitor-exit p0

    return-void

    .line 55
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public isNightMode()Z
    .locals 1

    .line 219
    iget-boolean v0, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->mIsNightMode:Z

    return v0
.end method

.method public onInputDeviceAdded(I)V
    .locals 0

    .line 279
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/GeckoSystemStateListener;->notifyDeviceChanged(I)V

    .line 280
    return-void
.end method

.method public onInputDeviceChanged(I)V
    .locals 0

    .line 294
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/GeckoSystemStateListener;->notifyDeviceChanged(I)V

    .line 295
    return-void
.end method

.method public onInputDeviceRemoved(I)V
    .locals 0

    .line 287
    invoke-direct {p0}, Lorg/mozilla/gecko/GeckoSystemStateListener;->updatePointerCapabilities()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 288
    invoke-static {}, Lorg/mozilla/gecko/GeckoSystemStateListener;->onDeviceChanged()V

    .line 290
    :cond_0
    return-void
.end method

.method public declared-synchronized shutdown()V
    .locals 2

    monitor-enter p0

    .line 132
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->mInitialized:Z

    if-nez v0, :cond_0

    .line 133
    const-string v0, "SystemStateListener"

    const-string v1, "Already shut down!"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 134
    monitor-exit p0

    return-void

    .line 137
    :cond_0
    :try_start_1
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->mInputManager:Landroid/hardware/input/InputManager;

    if-nez v0, :cond_1

    .line 138
    const-string v0, "SystemStateListener"

    const-string v1, "mInputManager should be valid!"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 139
    monitor-exit p0

    return-void

    .line 142
    :cond_1
    :try_start_2
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->mInputManager:Landroid/hardware/input/InputManager;

    sget-object v1, Lorg/mozilla/gecko/GeckoSystemStateListener;->listenerInstance:Lorg/mozilla/gecko/GeckoSystemStateListener;

    invoke-virtual {v0, v1}, Landroid/hardware/input/InputManager;->unregisterInputDeviceListener(Landroid/hardware/input/InputManager$InputDeviceListener;)V

    .line 144
    sget-object v0, Lorg/mozilla/gecko/GeckoSystemStateListener;->sApplicationContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 145
    iget-object v1, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->mContentObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 147
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x22

    if-lt v0, v1, :cond_2

    .line 148
    sget-object v0, Lorg/mozilla/gecko/GeckoSystemStateListener;->sApplicationContext:Landroid/content/Context;

    const-string v1, "uimode"

    .line 149
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/UiModeManager;

    .line 150
    iget-object v1, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->mContrastChangeListener:Landroid/app/UiModeManager$ContrastChangeListener;

    invoke-virtual {v0, v1}, Landroid/app/UiModeManager;->removeContrastChangeListener(Landroid/app/UiModeManager$ContrastChangeListener;)V

    .line 153
    :cond_2
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 155
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->mInitialized:Z

    .line 156
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->mInputManager:Landroid/hardware/input/InputManager;

    .line 157
    iput-object v0, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->mContentObserver:Landroid/database/ContentObserver;

    .line 158
    iput-object v0, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 159
    monitor-exit p0

    return-void

    .line 131
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public updateNightMode(I)V
    .locals 1

    .line 223
    and-int/lit8 p1, p1, 0x30

    const/16 v0, 0x20

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 225
    :goto_0
    iget-boolean v0, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->mIsNightMode:Z

    if-ne p1, v0, :cond_1

    .line 226
    return-void

    .line 228
    :cond_1
    iput-boolean p1, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->mIsNightMode:Z

    .line 229
    invoke-static {}, Lorg/mozilla/gecko/GeckoSystemStateListener;->onDeviceChanged()V

    .line 230
    return-void
.end method
