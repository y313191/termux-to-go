.class public Lorg/mozilla/gecko/GeckoAppShell;
.super Ljava/lang/Object;
.source "GeckoAppShell.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/GeckoAppShell$GeckoCrashHandler;,
        Lorg/mozilla/gecko/GeckoAppShell$AndroidListeners;,
        Lorg/mozilla/gecko/GeckoAppShell$ScreenCompat;,
        Lorg/mozilla/gecko/GeckoAppShell$AndroidSScreenCompat;,
        Lorg/mozilla/gecko/GeckoAppShell$JellyBeanMR1ScreenCompat;
    }
.end annotation


# static fields
.field private static final ADDITIONAL_SEARCH_HEADER_RAM_THRESHOLD_MEGABYTES:I = 0x400

.field public static final APP_PREFS_NAME:Ljava/lang/String; = "GeckoApp"

.field private static final COARSE_POINTER:I = 0x1

.field private static final FINE_POINTER:I = 0x2

.field private static final HIGH_MEMORY_DEVICE_THRESHOLD_MB:I = 0x300

.field private static final HOVER_CAPABLE_POINTER:I = 0x4

.field public static final LINK_TYPE_ETHERNET:I = 0x1

.field public static final LINK_TYPE_MOBILE:I = 0x9

.field public static final LINK_TYPE_UNKNOWN:I = 0x0

.field public static final LINK_TYPE_USB:I = 0x2

.field public static final LINK_TYPE_WIFI:I = 0x3

.field public static final LINK_TYPE_WIMAX:I = 0x4

.field private static final LOGTAG:Ljava/lang/String; = "GeckoAppShell"

.field private static final NO_POINTER:I = 0x0

.field private static final POINTING_DEVICE_MOUSE:I = 0x1

.field private static final POINTING_DEVICE_NONE:I = 0x0

.field private static final POINTING_DEVICE_PEN:I = 0x4

.field private static final POINTING_DEVICE_TOUCH:I = 0x2

.field public static final PREFS_OOM_EXCEPTION:Ljava/lang/String; = "OOMException"

.field private static final SCREEN_BRIGHT_WAKE_LOCK:I = 0xa

.field static final WAKE_LOCKS_COUNT:I = 0x2

.field static final WAKE_LOCK_AUDIO_PLAYING:Ljava/lang/String; = "audio-playing"

.field static final WAKE_LOCK_CPU:Ljava/lang/String; = "cpu"

.field static final WAKE_LOCK_SCREEN:Ljava/lang/String; = "screen"

.field static final WAKE_LOCK_STATE_LOCKED_BACKGROUND:I = 0x2

.field static final WAKE_LOCK_STATE_LOCKED_FOREGROUND:I = 0x1

.field static final WAKE_LOCK_STATE_UNLOCKED:I = 0x0

.field static final WAKE_LOCK_VIDEO_PLAYING:Ljava/lang/String; = "video-playing"

.field public static final WPL_STATE_IS_DOCUMENT:I = 0x20000

.field public static final WPL_STATE_IS_NETWORK:I = 0x40000

.field public static final WPL_STATE_START:I = 0x1

.field public static final WPL_STATE_STOP:I = 0x10

.field private static volatile locationHighAccuracyEnabled:Z

.field private static volatile locationListeningRequested:Z

.field private static volatile locationPaused:Z

.field private static final sAndroidListeners:Lorg/mozilla/gecko/GeckoAppShell$AndroidListeners;

.field private static sAppNotes:Ljava/lang/String;

.field private static sApplicationContext:Landroid/content/Context;

.field private static sBluetoothScoRequested:Z

.field private static final sCommunicationDeviceLock:Ljava/lang/Object;

.field private static sConnectivityManager:Landroid/net/ConnectivityManager;

.field private static sCrashHandler:Lorg/mozilla/geckoview/CrashHandler;

.field private static sCrashHandlerService:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "+",
            "Landroid/app/Service;",
            ">;"
        }
    .end annotation
.end field

.field private static sDensityDpiOverride:I

.field private static sDensityOverride:Ljava/lang/Float;

.field private static volatile sDisplayId:I

.field private static sIs24HourFormat:Ljava/lang/Boolean;

.field static final sScreenCompat:Lorg/mozilla/gecko/GeckoAppShell$ScreenCompat;

.field private static sScreenRefreshRate:Ljava/lang/Float;

.field private static sScreenSizeOverride:Landroid/graphics/Rect;

.field private static sTotalRam:I

.field private static sUseMaxScreenDepth:Z

.field private static sVibrationEndTime:J

.field private static sViewConfiguration:Landroid/view/ViewConfiguration;

.field private static sWakeLocks:Landroidx/collection/SimpleArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/collection/SimpleArrayMap<",
            "Ljava/lang/String;",
            "Landroid/os/PowerManager$WakeLock;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$sfgetsDisplayId()I
    .locals 1

    sget v0, Lorg/mozilla/gecko/GeckoAppShell;->sDisplayId:I

    return v0
.end method

.method static constructor <clinit>()V
    .locals 4

    .line 172
    const/4 v0, 0x0

    sput-boolean v0, Lorg/mozilla/gecko/GeckoAppShell;->locationListeningRequested:Z

    .line 173
    sput-boolean v0, Lorg/mozilla/gecko/GeckoAppShell;->locationPaused:Z

    .line 448
    new-instance v1, Lorg/mozilla/gecko/GeckoAppShell$AndroidListeners;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lorg/mozilla/gecko/GeckoAppShell$AndroidListeners;-><init>(Lorg/mozilla/gecko/GeckoAppShell$AndroidListeners-IA;)V

    sput-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sAndroidListeners:Lorg/mozilla/gecko/GeckoAppShell$AndroidListeners;

    .line 1005
    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    sput-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sIs24HourFormat:Ljava/lang/Boolean;

    .line 1410
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1f

    if-lt v1, v3, :cond_0

    .line 1411
    new-instance v1, Lorg/mozilla/gecko/GeckoAppShell$AndroidSScreenCompat;

    invoke-direct {v1, v2}, Lorg/mozilla/gecko/GeckoAppShell$AndroidSScreenCompat;-><init>(Lorg/mozilla/gecko/GeckoAppShell$AndroidSScreenCompat-IA;)V

    sput-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sScreenCompat:Lorg/mozilla/gecko/GeckoAppShell$ScreenCompat;

    goto :goto_0

    .line 1413
    :cond_0
    new-instance v1, Lorg/mozilla/gecko/GeckoAppShell$JellyBeanMR1ScreenCompat;

    invoke-direct {v1, v2}, Lorg/mozilla/gecko/GeckoAppShell$JellyBeanMR1ScreenCompat;-><init>(Lorg/mozilla/gecko/GeckoAppShell$JellyBeanMR1ScreenCompat-IA;)V

    sput-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sScreenCompat:Lorg/mozilla/gecko/GeckoAppShell$ScreenCompat;

    .line 1418
    :goto_0
    sput v0, Lorg/mozilla/gecko/GeckoAppShell;->sDisplayId:I

    .line 1500
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lorg/mozilla/gecko/GeckoAppShell;->sCommunicationDeviceLock:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static declared-synchronized appendAppNotesToCrashReport(Ljava/lang/String;)V
    .locals 3

    const-class v0, Lorg/mozilla/gecko/GeckoAppShell;

    monitor-enter v0

    .line 164
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sAppNotes:Ljava/lang/String;

    if-nez v1, :cond_0

    .line 165
    sput-object p0, Lorg/mozilla/gecko/GeckoAppShell;->sAppNotes:Ljava/lang/String;

    goto :goto_0

    .line 167
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lorg/mozilla/gecko/GeckoAppShell;->sAppNotes:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0xa

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lorg/mozilla/gecko/GeckoAppShell;->sAppNotes:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 169
    :goto_0
    monitor-exit v0

    return-void

    .line 163
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static cancelVibrate()V
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 777
    const-wide/16 v0, 0x0

    sput-wide v0, Lorg/mozilla/gecko/GeckoAppShell;->sVibrationEndTime:J

    .line 779
    :try_start_0
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->vibrator()Landroid/os/Vibrator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Vibrator;->cancel()V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 782
    goto :goto_0

    .line 780
    :catch_0
    move-exception v0

    .line 781
    const-string v0, "GeckoAppShell"

    const-string v1, "No VIBRATE permission"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 783
    :goto_0
    return-void
.end method

.method private static crashByUncaughtException()V
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1595
    new-instance v0, Lorg/mozilla/gecko/GeckoAppShell$3;

    const-string v1, "UncaughtExceptionThread"

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/GeckoAppShell$3;-><init>(Ljava/lang/String;)V

    .line 1602
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 1603
    return-void
.end method

.method private static determineReliableLocation(Landroid/location/Location;Landroid/location/Location;)Landroid/location/Location;
    .locals 8

    .line 278
    nop

    .line 279
    invoke-virtual {p0}, Landroid/location/Location;->getElapsedRealtimeNanos()J

    move-result-wide v0

    invoke-virtual {p1}, Landroid/location/Location;->getElapsedRealtimeNanos()J

    move-result-wide v2

    sub-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(J)J

    move-result-wide v0

    const-wide v2, 0x165a0bc00L

    cmp-long v0, v0, v2

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-gtz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    .line 280
    :goto_0
    invoke-static {p0}, Lorg/mozilla/gecko/GeckoAppShell;->getLocationAccuracy(Landroid/location/Location;)F

    move-result v3

    invoke-static {p1}, Lorg/mozilla/gecko/GeckoAppShell;->getLocationAccuracy(Landroid/location/Location;)F

    move-result v4

    cmpg-float v3, v3, v4

    if-gez v3, :cond_1

    move v3, v1

    goto :goto_1

    :cond_1
    move v3, v2

    .line 281
    :goto_1
    invoke-virtual {p0}, Landroid/location/Location;->getElapsedRealtimeNanos()J

    move-result-wide v4

    invoke-virtual {p1}, Landroid/location/Location;->getElapsedRealtimeNanos()J

    move-result-wide v6

    cmp-long v4, v4, v6

    if-lez v4, :cond_2

    goto :goto_2

    :cond_2
    move v1, v2

    .line 282
    :goto_2
    if-eqz v0, :cond_4

    .line 283
    if-eqz v3, :cond_3

    goto :goto_3

    :cond_3
    move-object p0, p1

    :goto_3
    return-object p0

    .line 285
    :cond_4
    if-eqz v1, :cond_5

    goto :goto_4

    :cond_5
    move-object p0, p1

    :goto_4
    return-object p0
.end method

.method private static disableBatteryNotifications()V
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 1026
    invoke-static {}, Lorg/mozilla/gecko/GeckoBatteryManager;->disableNotifications()V

    .line 1027
    return-void
.end method

.method private static disableNetworkNotifications()V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 1052
    new-instance v0, Lorg/mozilla/gecko/GeckoAppShell$1;

    invoke-direct {v0}, Lorg/mozilla/gecko/GeckoAppShell$1;-><init>()V

    invoke-static {v0}, Lorg/mozilla/gecko/util/ThreadUtils;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1059
    return-void
.end method

.method private static enableBatteryNotifications()V
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 1021
    invoke-static {}, Lorg/mozilla/gecko/GeckoBatteryManager;->enableNotifications()V

    .line 1022
    return-void
.end method

.method private static enableLocationHighAccuracy(Z)V
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 395
    sput-boolean p0, Lorg/mozilla/gecko/GeckoAppShell;->locationHighAccuracyEnabled:Z

    .line 396
    return-void
.end method

.method private static declared-synchronized enableLocationUpdates(Z)Z
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    const-class v0, Lorg/mozilla/gecko/GeckoAppShell;

    monitor-enter v0

    .line 312
    :try_start_0
    sput-boolean p0, Lorg/mozilla/gecko/GeckoAppShell;->locationListeningRequested:Z

    .line 313
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->updateLocationListeners()Z

    move-result p0

    .line 315
    if-nez p0, :cond_0

    sget-boolean v1, Lorg/mozilla/gecko/GeckoAppShell;->locationListeningRequested:Z

    if-eqz v1, :cond_0

    .line 317
    const/4 v1, 0x0

    sput-boolean v1, Lorg/mozilla/gecko/GeckoAppShell;->locationListeningRequested:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 319
    :cond_0
    monitor-exit v0

    return p0

    .line 311
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static enableNetworkNotifications()V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 1047
    new-instance v0, Lorg/mozilla/gecko/GeckoAppShell$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/mozilla/gecko/GeckoAppShell$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0}, Lorg/mozilla/gecko/util/ThreadUtils;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1048
    return-void
.end method

.method private static ensureConnectivityManager()V
    .locals 2

    .line 788
    sget-object v0, Lorg/mozilla/gecko/GeckoAppShell;->sConnectivityManager:Landroid/net/ConnectivityManager;

    if-nez v0, :cond_0

    .line 791
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "connectivity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    sput-object v0, Lorg/mozilla/gecko/GeckoAppShell;->sConnectivityManager:Landroid/net/ConnectivityManager;

    .line 793
    :cond_0
    return-void
.end method

.method public static declared-synchronized ensureCrashHandling(Ljava/lang/Class;)Lorg/mozilla/geckoview/CrashHandler;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Landroid/app/Service;",
            ">;)",
            "Lorg/mozilla/geckoview/CrashHandler;"
        }
    .end annotation

    const-class v0, Lorg/mozilla/gecko/GeckoAppShell;

    monitor-enter v0

    .line 140
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sCrashHandler:Lorg/mozilla/geckoview/CrashHandler;

    if-nez v1, :cond_0

    .line 141
    new-instance v1, Lorg/mozilla/gecko/GeckoAppShell$GeckoCrashHandler;

    invoke-direct {v1, p0}, Lorg/mozilla/gecko/GeckoAppShell$GeckoCrashHandler;-><init>(Ljava/lang/Class;)V

    sput-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sCrashHandler:Lorg/mozilla/geckoview/CrashHandler;

    .line 144
    :cond_0
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->sCrashHandler:Lorg/mozilla/geckoview/CrashHandler;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    .line 139
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method static getAllPointerCapabilities()I
    .locals 6

    .line 1171
    nop

    .line 1173
    invoke-static {}, Landroid/view/InputDevice;->getDeviceIds()[I

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v2, v1, :cond_2

    aget v4, v0, v2

    .line 1174
    invoke-static {v4}, Landroid/view/InputDevice;->getDevice(I)Landroid/view/InputDevice;

    move-result-object v4

    .line 1175
    if-eqz v4, :cond_1

    invoke-static {v4}, Lorg/mozilla/gecko/util/InputDeviceUtils;->isPointerTypeDevice(Landroid/view/InputDevice;)Z

    move-result v5

    if-nez v5, :cond_0

    .line 1176
    goto :goto_1

    .line 1179
    :cond_0
    invoke-static {v4}, Lorg/mozilla/gecko/GeckoAppShell;->getPointerCapabilities(Landroid/view/InputDevice;)I

    move-result v4

    or-int/2addr v3, v4

    .line 1173
    :cond_1
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1182
    :cond_2
    return v3
.end method

.method public static getAppName()Ljava/lang/String;
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1572
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 1573
    invoke-virtual {v0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    .line 1574
    iget v2, v1, Landroid/content/pm/ApplicationInfo;->labelRes:I

    .line 1575
    if-nez v2, :cond_0

    iget-object v0, v1, Landroid/content/pm/ApplicationInfo;->nonLocalizedLabel:Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method public static declared-synchronized getAppNotes()Ljava/lang/String;
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        exceptionMode = "ignore"
    .end annotation

    const-class v0, Lorg/mozilla/gecko/GeckoAppShell;

    monitor-enter v0

    .line 160
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sAppNotes:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    .line 160
    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static getApplicationContext()Landroid/content/Context;
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1009
    sget-object v0, Lorg/mozilla/gecko/GeckoAppShell;->sApplicationContext:Landroid/content/Context;

    return-object v0
.end method

.method private static getBitmapFromDrawable(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;
    .locals 5

    .line 950
    instance-of v0, p0, Landroid/graphics/drawable/BitmapDrawable;

    if-eqz v0, :cond_0

    .line 951
    check-cast p0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    .line 954
    :cond_0
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v0

    .line 955
    const/4 v1, 0x1

    if-lez v0, :cond_1

    goto :goto_0

    :cond_1
    move v0, v1

    .line 956
    :goto_0
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v2

    .line 957
    if-lez v2, :cond_2

    move v1, v2

    .line 959
    :cond_2
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 960
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 961
    invoke-virtual {v1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v2

    invoke-virtual {v1}, Landroid/graphics/Canvas;->getHeight()I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {p0, v4, v4, v2, v3}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 962
    invoke-virtual {p0, v1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 964
    return-object v0
.end method

.method public static declared-synchronized getCrashHandlerService()Ljava/lang/Class;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "+",
            "Landroid/app/Service;",
            ">;"
        }
    .end annotation

    const-class v0, Lorg/mozilla/gecko/GeckoAppShell;

    monitor-enter v0

    .line 155
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sCrashHandlerService:Ljava/lang/Class;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    .line 155
    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private static getCurrentBatteryInformation()[D
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 1031
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/gecko/GeckoBatteryManager;->getCurrentInformation(Landroid/content/Context;)[D

    move-result-object v0

    return-object v0
.end method

.method private static getCurrentNetworkInformation()[D
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 1042
    invoke-static {}, Lorg/mozilla/gecko/GeckoNetworkManager;->getInstance()Lorg/mozilla/gecko/GeckoNetworkManager;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/gecko/GeckoNetworkManager;->getCurrentInformation()[D

    move-result-object v0

    return-object v0
.end method

.method private static getDNSDomains()Ljava/lang/String;
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
        exceptionMode = "nsresult"
    .end annotation

    .line 843
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->ensureConnectivityManager()V

    .line 844
    sget-object v0, Lorg/mozilla/gecko/GeckoAppShell;->sConnectivityManager:Landroid/net/ConnectivityManager;

    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v0

    .line 845
    const-string v1, ""

    if-nez v0, :cond_0

    .line 846
    return-object v1

    .line 849
    :cond_0
    sget-object v2, Lorg/mozilla/gecko/GeckoAppShell;->sConnectivityManager:Landroid/net/ConnectivityManager;

    invoke-virtual {v2, v0}, Landroid/net/ConnectivityManager;->getLinkProperties(Landroid/net/Network;)Landroid/net/LinkProperties;

    move-result-object v0

    .line 850
    if-nez v0, :cond_1

    .line 851
    return-object v1

    .line 854
    :cond_1
    invoke-virtual {v0}, Landroid/net/LinkProperties;->getDomains()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getDefaultLocales()[Ljava/lang/String;
    .locals 5
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1540
    invoke-static {}, Landroid/os/LocaleList;->getDefault()Landroid/os/LocaleList;

    move-result-object v0

    .line 1541
    invoke-virtual {v0}, Landroid/os/LocaleList;->size()I

    move-result v1

    .line 1542
    new-array v2, v1, [Ljava/lang/String;

    .line 1543
    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_0

    .line 1544
    invoke-virtual {v0, v3}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/Locale;->toLanguageTag()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    .line 1543
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1546
    :cond_0
    return-object v2
.end method

.method private static declared-synchronized getDensity()F
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    const-class v0, Lorg/mozilla/gecko/GeckoAppShell;

    monitor-enter v0

    .line 637
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sDensityOverride:Ljava/lang/Float;

    if-eqz v1, :cond_0

    .line 638
    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sDensityOverride:Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return v1

    .line 641
    :cond_0
    :try_start_1
    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sScreenCompat:Lorg/mozilla/gecko/GeckoAppShell$ScreenCompat;

    sget v2, Lorg/mozilla/gecko/GeckoAppShell;->sDisplayId:I

    invoke-interface {v1, v2}, Lorg/mozilla/gecko/GeckoAppShell$ScreenCompat;->getDensity(I)F

    move-result v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return v1

    .line 636
    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method static getDisplayId()I
    .locals 1

    .line 1454
    sget v0, Lorg/mozilla/gecko/GeckoAppShell;->sDisplayId:I

    return v0
.end method

.method private static declared-synchronized getDpi()I
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    const-class v0, Lorg/mozilla/gecko/GeckoAppShell;

    monitor-enter v0

    .line 618
    :try_start_0
    sget v1, Lorg/mozilla/gecko/GeckoAppShell;->sDensityDpiOverride:I

    if-eqz v1, :cond_0

    .line 619
    sget v1, Lorg/mozilla/gecko/GeckoAppShell;->sDensityDpiOverride:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return v1

    .line 621
    :cond_0
    :try_start_1
    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sScreenCompat:Lorg/mozilla/gecko/GeckoAppShell$ScreenCompat;

    sget v2, Lorg/mozilla/gecko/GeckoAppShell;->sDisplayId:I

    invoke-interface {v1, v2}, Lorg/mozilla/gecko/GeckoAppShell$ScreenCompat;->getDensityDpi(I)I

    move-result v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return v1

    .line 617
    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private static getDrawableForExtension(Landroid/content/pm/PackageManager;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .locals 3

    .line 973
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 974
    invoke-static {p1}, Lorg/mozilla/gecko/GeckoAppShell;->getMimeTypeFromExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 975
    const/4 v1, 0x0

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_2

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 978
    const/4 p1, 0x0

    invoke-virtual {p0, v0, p1}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v0

    .line 979
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-nez v2, :cond_0

    return-object v1

    .line 981
    :cond_0
    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/pm/ResolveInfo;

    .line 983
    if-nez p1, :cond_1

    return-object v1

    .line 985
    :cond_1
    iget-object p1, p1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    .line 987
    invoke-virtual {p1, p0}, Landroid/content/pm/ActivityInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0

    .line 976
    :cond_2
    return-object v1
.end method

.method private static getExceptionStackTrace(Ljava/lang/Throwable;)Ljava/lang/String;
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        exceptionMode = "ignore"
    .end annotation

    .line 259
    invoke-static {p0}, Lorg/mozilla/geckoview/CrashHandler;->getRootException(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    move-result-object p0

    invoke-static {p0}, Lorg/mozilla/geckoview/CrashHandler;->getExceptionStackTrace(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getExtensionFromMimeType(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 526
    invoke-static {}, Landroid/webkit/MimeTypeMap;->getSingleton()Landroid/webkit/MimeTypeMap;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/webkit/MimeTypeMap;->getExtensionFromMimeType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getHDRPeakBrightness()F
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 725
    sget-object v0, Lorg/mozilla/gecko/GeckoAppShell;->sScreenCompat:Lorg/mozilla/gecko/GeckoAppShell$ScreenCompat;

    sget v1, Lorg/mozilla/gecko/GeckoAppShell;->sDisplayId:I

    invoke-interface {v0, v1}, Lorg/mozilla/gecko/GeckoAppShell$ScreenCompat;->getDisplay(I)Landroid/view/Display;

    move-result-object v0

    .line 726
    if-eqz v0, :cond_0

    .line 727
    invoke-virtual {v0}, Landroid/view/Display;->getHdrCapabilities()Landroid/view/Display$HdrCapabilities;

    move-result-object v0

    .line 728
    if-eqz v0, :cond_0

    .line 729
    invoke-virtual {v0}, Landroid/view/Display$HdrCapabilities;->getDesiredMaxLuminance()F

    move-result v0

    return v0

    .line 732
    :cond_0
    const/high16 v0, 0x42a00000    # 80.0f

    return v0
.end method

.method private static getIconForExtension(Ljava/lang/String;I)[B
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 913
    nop

    .line 914
    if-gtz p1, :cond_0

    .line 915
    const/16 p1, 0x10

    .line 918
    :cond_0
    nop

    .line 919
    const/4 v0, 0x1

    if-eqz p0, :cond_1

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-le v1, v0, :cond_1

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x2e

    if-ne v1, v2, :cond_1

    .line 920
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 923
    :cond_1
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 924
    invoke-static {v1, p0}, Lorg/mozilla/gecko/GeckoAppShell;->getDrawableForExtension(Landroid/content/pm/PackageManager;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    .line 925
    if-nez p0, :cond_2

    .line 929
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget v1, Lorg/mozilla/geckoview/R$drawable;->ic_generic_file:I

    .line 931
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v2

    .line 928
    invoke-static {p0, v1, v2}, Landroidx/core/content/res/ResourcesCompat;->getDrawable(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    .line 934
    :cond_2
    invoke-static {p0}, Lorg/mozilla/gecko/GeckoAppShell;->getBitmapFromDrawable(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 935
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    if-ne v1, p1, :cond_3

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    if-eq v1, p1, :cond_4

    .line 936
    :cond_3
    invoke-static {p0, p1, p1, v0}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 939
    :cond_4
    mul-int/2addr p1, p1

    mul-int/lit8 p1, p1, 0x4

    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 940
    invoke-virtual {p0, p1}, Landroid/graphics/Bitmap;->copyPixelsToBuffer(Ljava/nio/Buffer;)V

    .line 942
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 943
    :catch_0
    move-exception p0

    .line 944
    const-string p1, "GeckoAppShell"

    const-string v0, "getIconForExtension failed."

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 945
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getIs24HourFormat()Z
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1555
    sget-object v0, Lorg/mozilla/gecko/GeckoAppShell;->sIs24HourFormat:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method private static getKeyboardLayout()Ljava/lang/String;
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 898
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 899
    invoke-virtual {v0}, Landroid/view/inputmethod/InputMethodManager;->getCurrentInputMethodSubtype()Landroid/view/inputmethod/InputMethodSubtype;

    move-result-object v0

    .line 900
    if-nez v0, :cond_0

    .line 901
    const/4 v0, 0x0

    return-object v0

    .line 907
    :cond_0
    invoke-virtual {v0}, Landroid/view/inputmethod/InputMethodSubtype;->getLanguageTag()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static getLastKnownLocation(Landroid/location/LocationManager;)Landroid/location/Location;
    .locals 3

    .line 291
    nop

    .line 292
    invoke-virtual {p0}, Landroid/location/LocationManager;->getAllProviders()Ljava/util/List;

    move-result-object v0

    .line 294
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 295
    invoke-virtual {p0, v2}, Landroid/location/LocationManager;->getLastKnownLocation(Ljava/lang/String;)Landroid/location/Location;

    move-result-object v2

    .line 296
    if-nez v2, :cond_0

    .line 297
    goto :goto_0

    .line 300
    :cond_0
    if-nez v1, :cond_1

    .line 301
    nop

    .line 302
    move-object v1, v2

    goto :goto_0

    .line 304
    :cond_1
    invoke-static {v1, v2}, Lorg/mozilla/gecko/GeckoAppShell;->determineReliableLocation(Landroid/location/Location;Landroid/location/Location;)Landroid/location/Location;

    move-result-object v1

    .line 305
    goto :goto_0

    .line 306
    :cond_2
    return-object v1
.end method

.method private static getLocationAccuracy(Landroid/location/Location;)F
    .locals 1

    .line 270
    invoke-virtual {p0}, Landroid/location/Location;->getAccuracy()F

    move-result v0

    .line 271
    invoke-virtual {p0}, Landroid/location/Location;->hasAccuracy()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    cmpl-float p0, v0, p0

    if-lez p0, :cond_0

    goto :goto_0

    :cond_0
    const v0, 0x447a4000    # 1001.0f

    :goto_0
    return v0
.end method

.method private static getLocationManager(Landroid/content/Context;)Landroid/location/LocationManager;
    .locals 2

    .line 382
    :try_start_0
    const-string v0, "location"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/location/LocationManager;
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 383
    :catch_0
    move-exception p0

    .line 388
    const-string v0, "GeckoAppShell"

    const-string v1, "LOCATION_SERVICE not found?!"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 389
    const/4 p0, 0x0

    return-object p0
.end method

.method private static getMaxTouchPoints()I
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 1115
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 1116
    const-string v1, "android.hardware.touchscreen.multitouch.jazzhand"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1118
    const/4 v0, 0x5

    return v0

    .line 1119
    :cond_0
    const-string v1, "android.hardware.touchscreen.multitouch.distinct"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x2

    if-eqz v1, :cond_1

    .line 1121
    return v2

    .line 1122
    :cond_1
    const-string v1, "android.hardware.touchscreen.multitouch"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1124
    return v2

    .line 1125
    :cond_2
    const-string v1, "android.hardware.touchscreen"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1127
    const/4 v0, 0x1

    return v0

    .line 1129
    :cond_3
    const/4 v0, 0x0

    return v0
.end method

.method private static getMemoryUsage(Ljava/lang/String;)I
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 1580
    new-instance v0, Landroid/os/Debug$MemoryInfo;

    invoke-direct {v0}, Landroid/os/Debug$MemoryInfo;-><init>()V

    .line 1581
    invoke-static {v0}, Landroid/os/Debug;->getMemoryInfo(Landroid/os/Debug$MemoryInfo;)V

    .line 1582
    invoke-virtual {v0, p0}, Landroid/os/Debug$MemoryInfo;->getMemoryStat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1583
    const/4 v0, -0x1

    if-nez p0, :cond_0

    .line 1584
    return v0

    .line 1587
    :cond_0
    :try_start_0
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    .line 1588
    :catch_0
    move-exception p0

    .line 1589
    return v0
.end method

.method public static getMimeTypeFromExtension(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 968
    invoke-static {}, Landroid/webkit/MimeTypeMap;->getSingleton()Landroid/webkit/MimeTypeMap;

    move-result-object v0

    .line 969
    invoke-virtual {v0, p0}, Landroid/webkit/MimeTypeMap;->getMimeTypeFromExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getMimeTypeFromExtensions(Ljava/lang/String;)Ljava/lang/String;
    .locals 7
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 531
    new-instance v0, Ljava/util/StringTokenizer;

    const-string v1, ".,; "

    invoke-direct {v0, p0, v1}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 532
    nop

    .line 533
    const/4 p0, 0x0

    move-object v1, p0

    .line 534
    :goto_0
    invoke-virtual {v0}, Ljava/util/StringTokenizer;->hasMoreElements()Z

    move-result v2

    const-string v3, "*"

    if-eqz v2, :cond_5

    .line 535
    invoke-virtual {v0}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v2

    .line 536
    invoke-static {v2}, Lorg/mozilla/gecko/GeckoAppShell;->getMimeTypeFromExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 537
    if-nez v2, :cond_0

    goto :goto_0

    .line 538
    :cond_0
    const/16 v4, 0x2f

    invoke-virtual {v2, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    .line 539
    const/4 v5, 0x0

    invoke-virtual {v2, v5, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    .line 540
    invoke-virtual {v5, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_2

    if-nez p0, :cond_1

    goto :goto_1

    :cond_1
    move-object v5, v3

    :goto_1
    move-object p0, v5

    .line 541
    :cond_2
    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v2, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    .line 542
    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_4

    if-nez v1, :cond_3

    move-object v3, v2

    :cond_3
    move-object v1, v3

    .line 543
    :cond_4
    goto :goto_0

    .line 544
    :cond_5
    if-nez p0, :cond_6

    move-object p0, v3

    .line 545
    :cond_6
    if-nez v1, :cond_7

    move-object v1, v3

    .line 546
    :cond_7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "/"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getNetworkLinkType()I
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 820
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->ensureConnectivityManager()V

    .line 821
    sget-object v0, Lorg/mozilla/gecko/GeckoAppShell;->sConnectivityManager:Landroid/net/ConnectivityManager;

    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v0

    .line 822
    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 823
    return v1

    .line 826
    :cond_0
    invoke-virtual {v0}, Landroid/net/NetworkInfo;->getType()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    .line 836
    const-string v0, "GeckoAppShell"

    const-string v2, "Ignoring the current network type."

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 837
    return v1

    .line 828
    :sswitch_0
    const/4 v0, 0x1

    return v0

    .line 832
    :sswitch_1
    const/4 v0, 0x4

    return v0

    .line 830
    :sswitch_2
    const/4 v0, 0x3

    return v0

    .line 834
    :sswitch_3
    const/16 v0, 0x9

    return v0

    nop

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_3
        0x1 -> :sswitch_2
        0x6 -> :sswitch_1
        0x9 -> :sswitch_0
    .end sparse-switch
.end method

.method public static getPackageResourcePath()Ljava/lang/String;
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1477
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageResourcePath()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static getPointerCapabilities(Landroid/view/InputDevice;)I
    .locals 5

    .line 1141
    nop

    .line 1142
    invoke-virtual {p0}, Landroid/view/InputDevice;->getSources()I

    move-result p0

    .line 1149
    const/16 v0, 0x2002

    invoke-static {p0, v0}, Lorg/mozilla/gecko/GeckoAppShell;->hasInputDeviceSource(II)Z

    move-result v1

    const v2, 0x1000010

    const v3, 0x10004

    const v4, 0x100008

    if-nez v1, :cond_3

    .line 1150
    const/16 v1, 0x4002

    invoke-static {p0, v1}, Lorg/mozilla/gecko/GeckoAppShell;->hasInputDeviceSource(II)Z

    move-result v1

    if-nez v1, :cond_3

    .line 1151
    invoke-static {p0, v4}, Lorg/mozilla/gecko/GeckoAppShell;->hasInputDeviceSource(II)Z

    move-result v1

    if-nez v1, :cond_3

    .line 1152
    invoke-static {p0, v3}, Lorg/mozilla/gecko/GeckoAppShell;->hasInputDeviceSource(II)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 1154
    :cond_0
    const/16 v1, 0x1002

    invoke-static {p0, v1}, Lorg/mozilla/gecko/GeckoAppShell;->hasInputDeviceSource(II)Z

    move-result v1

    if-nez v1, :cond_2

    .line 1155
    invoke-static {p0, v2}, Lorg/mozilla/gecko/GeckoAppShell;->hasInputDeviceSource(II)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    goto :goto_2

    .line 1156
    :cond_2
    :goto_0
    const/4 v1, 0x1

    goto :goto_2

    .line 1153
    :cond_3
    :goto_1
    const/4 v1, 0x2

    .line 1159
    :goto_2
    invoke-static {p0, v0}, Lorg/mozilla/gecko/GeckoAppShell;->hasInputDeviceSource(II)Z

    move-result v0

    if-nez v0, :cond_4

    .line 1160
    invoke-static {p0, v4}, Lorg/mozilla/gecko/GeckoAppShell;->hasInputDeviceSource(II)Z

    move-result v0

    if-nez v0, :cond_4

    .line 1161
    invoke-static {p0, v3}, Lorg/mozilla/gecko/GeckoAppShell;->hasInputDeviceSource(II)Z

    move-result v0

    if-nez v0, :cond_4

    .line 1162
    invoke-static {p0, v2}, Lorg/mozilla/gecko/GeckoAppShell;->hasInputDeviceSource(II)Z

    move-result p0

    if-eqz p0, :cond_5

    .line 1163
    :cond_4
    or-int/lit8 v1, v1, 0x4

    .line 1166
    :cond_5
    return v1
.end method

.method static getPointingDeviceKinds()I
    .locals 6

    .line 1221
    nop

    .line 1223
    invoke-static {}, Landroid/view/InputDevice;->getDeviceIds()[I

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v2, v1, :cond_2

    aget v4, v0, v2

    .line 1224
    invoke-static {v4}, Landroid/view/InputDevice;->getDevice(I)Landroid/view/InputDevice;

    move-result-object v4

    .line 1225
    if-eqz v4, :cond_1

    invoke-static {v4}, Lorg/mozilla/gecko/util/InputDeviceUtils;->isPointerTypeDevice(Landroid/view/InputDevice;)Z

    move-result v5

    if-nez v5, :cond_0

    .line 1226
    goto :goto_1

    .line 1229
    :cond_0
    invoke-static {v4}, Lorg/mozilla/gecko/GeckoAppShell;->getPointingDeviceKinds(Landroid/view/InputDevice;)I

    move-result v4

    or-int/2addr v3, v4

    .line 1223
    :cond_1
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1232
    :cond_2
    return v3
.end method

.method private static getPointingDeviceKinds(Landroid/view/InputDevice;)I
    .locals 2

    .line 1194
    nop

    .line 1195
    invoke-virtual {p0}, Landroid/view/InputDevice;->getSources()I

    move-result p0

    .line 1203
    const/16 v0, 0x2002

    invoke-static {p0, v0}, Lorg/mozilla/gecko/GeckoAppShell;->hasInputDeviceSource(II)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1204
    const/4 v0, 0x1

    goto :goto_0

    .line 1203
    :cond_0
    const/4 v0, 0x0

    .line 1206
    :goto_0
    const/16 v1, 0x1002

    invoke-static {p0, v1}, Lorg/mozilla/gecko/GeckoAppShell;->hasInputDeviceSource(II)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1207
    or-int/lit8 v0, v0, 0x2

    .line 1209
    :cond_1
    const/16 v1, 0x4002

    invoke-static {p0, v1}, Lorg/mozilla/gecko/GeckoAppShell;->hasInputDeviceSource(II)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1210
    or-int/lit8 v0, v0, 0x4

    .line 1212
    :cond_2
    const v1, 0xc002

    invoke-static {p0, v1}, Lorg/mozilla/gecko/GeckoAppShell;->hasInputDeviceSource(II)Z

    move-result p0

    if-eqz p0, :cond_3

    .line 1213
    or-int/lit8 v0, v0, 0x4

    .line 1216
    :cond_3
    return v0
.end method

.method private static getProxyForURI(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 1093
    new-instance p0, Lorg/mozilla/gecko/util/ProxySelector;

    invoke-direct {p0}, Lorg/mozilla/gecko/util/ProxySelector;-><init>()V

    .line 1095
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/gecko/util/ProxySelector;->select(Ljava/lang/String;Ljava/lang/String;)Ljava/net/Proxy;

    move-result-object p0

    .line 1096
    sget-object p1, Ljava/net/Proxy;->NO_PROXY:Ljava/net/Proxy;

    invoke-virtual {p1, p0}, Ljava/net/Proxy;->equals(Ljava/lang/Object;)Z

    move-result p1

    const-string p2, "DIRECT"

    if-eqz p1, :cond_0

    .line 1097
    return-object p2

    .line 1100
    :cond_0
    invoke-virtual {p0}, Ljava/net/Proxy;->address()Ljava/net/SocketAddress;

    move-result-object p1

    check-cast p1, Ljava/net/InetSocketAddress;

    .line 1101
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/net/InetSocketAddress;->getHostString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, ":"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p1}, Ljava/net/InetSocketAddress;->getPort()I

    move-result p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1103
    sget-object p3, Lorg/mozilla/gecko/GeckoAppShell$4;->$SwitchMap$java$net$Proxy$Type:[I

    invoke-virtual {p0}, Ljava/net/Proxy;->type()Ljava/net/Proxy$Type;

    move-result-object p0

    invoke-virtual {p0}, Ljava/net/Proxy$Type;->ordinal()I

    move-result p0

    aget p0, p3, p0

    packed-switch p0, :pswitch_data_0

    .line 1110
    return-object p2

    .line 1107
    :pswitch_0
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "SOCKS "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1105
    :pswitch_1
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "PROXY "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method static getRotation()I
    .locals 2

    .line 1067
    sget-object v0, Lorg/mozilla/gecko/GeckoAppShell;->sScreenCompat:Lorg/mozilla/gecko/GeckoAppShell$ScreenCompat;

    sget v1, Lorg/mozilla/gecko/GeckoAppShell;->sDisplayId:I

    invoke-interface {v0, v1}, Lorg/mozilla/gecko/GeckoAppShell$ScreenCompat;->getRotation(I)I

    move-result v0

    return v0
.end method

.method private static getSDRContentBrightness()F
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 710
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x22

    const/high16 v2, 0x42a00000    # 80.0f

    if-ge v0, v1, :cond_0

    .line 711
    return v2

    .line 713
    :cond_0
    sget-object v0, Lorg/mozilla/gecko/GeckoAppShell;->sScreenCompat:Lorg/mozilla/gecko/GeckoAppShell$ScreenCompat;

    sget v1, Lorg/mozilla/gecko/GeckoAppShell;->sDisplayId:I

    invoke-interface {v0, v1}, Lorg/mozilla/gecko/GeckoAppShell$ScreenCompat;->getDisplay(I)Landroid/view/Display;

    move-result-object v0

    .line 714
    if-eqz v0, :cond_1

    .line 715
    invoke-virtual {v0}, Landroid/view/Display;->getHdrCapabilities()Landroid/view/Display$HdrCapabilities;

    move-result-object v1

    .line 716
    if-eqz v1, :cond_1

    .line 717
    invoke-virtual {v1}, Landroid/view/Display$HdrCapabilities;->getDesiredMaxLuminance()F

    move-result v1

    invoke-virtual {v0}, Landroid/view/Display;->getHdrSdrRatio()F

    move-result v0

    div-float/2addr v1, v0

    return v1

    .line 720
    :cond_1
    return v2
.end method

.method private static getScreenAngle()I
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 1072
    invoke-static {}, Lorg/mozilla/gecko/GeckoScreenOrientation;->getInstance()Lorg/mozilla/gecko/GeckoScreenOrientation;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/gecko/GeckoScreenOrientation;->getAngle()S

    move-result v0

    return v0
.end method

.method public static declared-synchronized getScreenDepth()I
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    const-class v0, Lorg/mozilla/gecko/GeckoAppShell;

    monitor-enter v0

    .line 681
    :try_start_0
    sget-boolean v1, Lorg/mozilla/gecko/GeckoAppShell;->sUseMaxScreenDepth:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    const/16 v1, 0x20

    goto :goto_0

    :cond_0
    const/16 v1, 0x18

    :goto_0
    monitor-exit v0

    return v1

    .line 681
    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private static getScreenOrientation()S
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 1063
    invoke-static {}, Lorg/mozilla/gecko/GeckoScreenOrientation;->getInstance()Lorg/mozilla/gecko/GeckoScreenOrientation;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/gecko/GeckoScreenOrientation;->getScreenOrientation()Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    move-result-object v0

    iget-short v0, v0, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->value:S

    return v0
.end method

.method private static declared-synchronized getScreenRefreshRate()F
    .locals 4
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    const-class v0, Lorg/mozilla/gecko/GeckoAppShell;

    monitor-enter v0

    .line 686
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sScreenRefreshRate:Ljava/lang/Float;

    if-eqz v1, :cond_0

    .line 687
    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sScreenRefreshRate:Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return v1

    .line 690
    :cond_0
    :try_start_1
    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sScreenCompat:Lorg/mozilla/gecko/GeckoAppShell$ScreenCompat;

    sget v2, Lorg/mozilla/gecko/GeckoAppShell;->sDisplayId:I

    invoke-interface {v1, v2}, Lorg/mozilla/gecko/GeckoAppShell$ScreenCompat;->getDisplay(I)Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Display;->getRefreshRate()F

    move-result v1

    .line 693
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1e

    if-ge v2, v3, :cond_1

    .line 695
    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    sput-object v2, Lorg/mozilla/gecko/GeckoAppShell;->sScreenRefreshRate:Ljava/lang/Float;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 697
    :cond_1
    monitor-exit v0

    return v1

    .line 685
    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private static declared-synchronized getScreenSize()Landroid/graphics/Rect;
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    const-class v0, Lorg/mozilla/gecko/GeckoAppShell;

    monitor-enter v0

    .line 1442
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sScreenSizeOverride:Landroid/graphics/Rect;

    if-eqz v1, :cond_0

    .line 1443
    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sScreenSizeOverride:Landroid/graphics/Rect;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    .line 1446
    :cond_0
    :try_start_1
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getScreenSizeIgnoreOverride()Landroid/graphics/Rect;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return-object v1

    .line 1441
    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method static getScreenSizeIgnoreOverride()Landroid/graphics/Rect;
    .locals 2

    .line 1437
    sget-object v0, Lorg/mozilla/gecko/GeckoAppShell;->sScreenCompat:Lorg/mozilla/gecko/GeckoAppShell$ScreenCompat;

    sget v1, Lorg/mozilla/gecko/GeckoAppShell;->sDisplayId:I

    invoke-interface {v0, v1}, Lorg/mozilla/gecko/GeckoAppShell$ScreenCompat;->getScreenSize(I)Landroid/graphics/Rect;

    move-result-object v0

    return-object v0
.end method

.method private static getShowPasswordSetting()Z
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 996
    const/4 v0, 0x1

    :try_start_0
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "show_password"

    invoke-static {v1, v2, v0}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 997
    if-lez v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0

    .line 998
    :catch_0
    move-exception v1

    .line 999
    return v0
.end method

.method private static getSystemColors()[I
    .locals 6
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 861
    const/16 v0, 0xc

    new-array v1, v0, [I

    fill-array-data v1, :array_0

    .line 876
    new-array v0, v0, [I

    .line 878
    new-instance v2, Landroid/view/ContextThemeWrapper;

    .line 879
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    const v4, 0x103003e

    invoke-direct {v2, v3, v4}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    .line 881
    invoke-virtual {v2, v1}, Landroid/view/ContextThemeWrapper;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    move-result-object v1

    .line 883
    if-eqz v1, :cond_1

    .line 884
    const/4 v2, 0x0

    move v3, v2

    :goto_0
    invoke-virtual {v1}, Landroid/content/res/TypedArray;->getIndexCount()I

    move-result v4

    if-ge v3, v4, :cond_0

    .line 885
    invoke-virtual {v1, v3}, Landroid/content/res/TypedArray;->getIndex(I)I

    move-result v4

    .line 886
    invoke-virtual {v1, v4, v2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v5

    .line 887
    aput v5, v0, v4

    .line 884
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 889
    :cond_0
    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    .line 892
    :cond_1
    return-object v0

    :array_0
    .array-data 4
        0x1010036
        0x1010039
        0x1010038
        0x101003a
        0x1010212
        0x1010213
        0x1010099
        0x1010030
        0x1010031
        0x1010060
        0x1010061
        0x1010435
    .end array-data
.end method

.method private static getTextCursorBlinkIntervalMillis()I
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1560
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT_FULL:I

    const v1, 0x36ee81

    if-ge v0, v1, :cond_0

    goto :goto_0

    .line 1564
    :cond_0
    sget-object v0, Lorg/mozilla/gecko/GeckoAppShell;->sViewConfiguration:Landroid/view/ViewConfiguration;

    if-nez v0, :cond_1

    .line 1565
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v0

    sput-object v0, Lorg/mozilla/gecko/GeckoAppShell;->sViewConfiguration:Landroid/view/ViewConfiguration;

    .line 1567
    :cond_1
    sget-object v0, Lorg/mozilla/gecko/GeckoAppShell;->sViewConfiguration:Landroid/view/ViewConfiguration;

    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getTextCursorBlinkIntervalMillis()I

    move-result v0

    return v0

    .line 1562
    :cond_2
    :goto_0
    const/16 v0, 0x1f4

    return v0
.end method

.method private static getTotalRam(Landroid/content/Context;)I
    .locals 4

    .line 647
    sget v0, Lorg/mozilla/gecko/GeckoAppShell;->sTotalRam:I

    if-nez v0, :cond_0

    .line 648
    new-instance v0, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v0}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    .line 649
    nop

    .line 650
    const-string v1, "activity"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/ActivityManager;

    .line 651
    invoke-virtual {p0, v0}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    .line 652
    iget-wide v0, v0, Landroid/app/ActivityManager$MemoryInfo;->totalMem:J

    const-wide/32 v2, 0x100000

    div-long/2addr v0, v2

    long-to-int p0, v0

    sput p0, Lorg/mozilla/gecko/GeckoAppShell;->sTotalRam:I

    .line 653
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "System memory: "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget v0, Lorg/mozilla/gecko/GeckoAppShell;->sTotalRam:I

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "MB."

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "GeckoAppShell"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 656
    :cond_0
    sget p0, Lorg/mozilla/gecko/GeckoAppShell;->sTotalRam:I

    return p0
.end method

.method private static declared-synchronized handleUncaughtException(Ljava/lang/Throwable;)V
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        exceptionMode = "ignore"
    .end annotation

    const-class v0, Lorg/mozilla/gecko/GeckoAppShell;

    monitor-enter v0

    .line 264
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sCrashHandler:Lorg/mozilla/geckoview/CrashHandler;

    if-eqz v1, :cond_0

    .line 265
    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sCrashHandler:Lorg/mozilla/geckoview/CrashHandler;

    const/4 v2, 0x0

    invoke-virtual {v1, v2, p0}, Lorg/mozilla/geckoview/CrashHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 267
    :cond_0
    monitor-exit v0

    return-void

    .line 263
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static hasHDRScreen()Z
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 702
    sget-object v0, Lorg/mozilla/gecko/GeckoAppShell;->sScreenCompat:Lorg/mozilla/gecko/GeckoAppShell$ScreenCompat;

    sget v1, Lorg/mozilla/gecko/GeckoAppShell;->sDisplayId:I

    invoke-interface {v0, v1}, Lorg/mozilla/gecko/GeckoAppShell$ScreenCompat;->getDisplay(I)Landroid/view/Display;

    move-result-object v0

    .line 703
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/Display;->isHdr()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static hasInputDeviceSource(II)Z
    .locals 0

    .line 1236
    and-int/2addr p0, p1

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static declared-synchronized isDeviceRamThresholdOkay()Z
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    const-class v0, Lorg/mozilla/gecko/GeckoAppShell;

    monitor-enter v0

    .line 661
    :try_start_0
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 662
    invoke-static {v1}, Lorg/mozilla/gecko/GeckoAppShell;->getTotalRam(Landroid/content/Context;)I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 v2, 0x400

    if-le v1, v2, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    monitor-exit v0

    return v1

    .line 660
    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static native isGpuProcessEnabled()Z
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method private static isHighMemoryDevice(Landroid/content/Context;)Z
    .locals 1

    .line 666
    invoke-static {p0}, Lorg/mozilla/gecko/GeckoAppShell;->getTotalRam(Landroid/content/Context;)I

    move-result p0

    const/16 v0, 0x300

    if-le p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static native isInteractiveWidgetDefaultResizesVisual()Z
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method public static isIsolatedProcess()Z
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1619
    invoke-static {}, Landroid/os/Process;->isIsolated()Z

    move-result v0

    return v0
.end method

.method private static isNetworkLinkKnown()Z
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 809
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->ensureConnectivityManager()V

    .line 811
    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sConnectivityManager:Landroid/net/ConnectivityManager;

    invoke-virtual {v1}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v1, :cond_0

    return v0

    .line 814
    :cond_0
    nop

    .line 815
    const/4 v0, 0x1

    return v0

    .line 812
    :catch_0
    move-exception v1

    .line 813
    return v0
.end method

.method private static isNetworkLinkUp()Z
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 797
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->ensureConnectivityManager()V

    .line 799
    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sConnectivityManager:Landroid/net/ConnectivityManager;

    invoke-virtual {v1}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v1

    .line 800
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v1, :cond_0

    goto :goto_0

    .line 803
    :cond_0
    nop

    .line 804
    const/4 v0, 0x1

    return v0

    .line 800
    :cond_1
    :goto_0
    return v0

    .line 801
    :catch_0
    move-exception v1

    .line 802
    return v0
.end method

.method public static native isParentProcess()Z
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method public static isTablet()Z
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 1037
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/gecko/util/HardwareUtils;->isTablet(Landroid/content/Context;)Z

    move-result v0

    return v0
.end method

.method static synthetic lambda$enableNetworkNotifications$0()V
    .locals 1

    .line 1047
    invoke-static {}, Lorg/mozilla/gecko/GeckoNetworkManager;->getInstance()Lorg/mozilla/gecko/GeckoNetworkManager;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/gecko/GeckoNetworkManager;->enableNotifications()V

    return-void
.end method

.method public static native logGpuProcessLaunchFailure(Ljava/lang/String;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method public static maybeInitScreen()V
    .locals 2

    .line 1422
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-ge v0, v1, :cond_0

    .line 1423
    return-void

    .line 1426
    :cond_0
    new-instance v0, Lorg/mozilla/gecko/GeckoAppShell$2;

    invoke-direct {v0}, Lorg/mozilla/gecko/GeckoAppShell$2;-><init>()V

    invoke-static {v0}, Lorg/mozilla/gecko/util/ThreadUtils;->postToBackgroundThread(Ljava/lang/Runnable;)V

    .line 1434
    return-void
.end method

.method private static moveTaskToBack()V
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 517
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 518
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.MAIN"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 519
    const-string v2, "android.intent.category.HOME"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 520
    const/high16 v2, 0x10000000

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 521
    invoke-virtual {v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 522
    return-void
.end method

.method public static native nativeAppendAppNotesToCrashReport(Ljava/lang/String;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
        stubName = "AppendAppNotesToCrashReport"
    .end annotation
.end method

.method private static native nativeNotifyObservers(Ljava/lang/String;Ljava/lang/String;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
        stubName = "NotifyObservers"
    .end annotation
.end method

.method private static native notifyAlertListener(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method

.method public static notifyObservers(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 234
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->RUNNING:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {p0, p1, v0}, Lorg/mozilla/gecko/GeckoAppShell;->notifyObservers(Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/gecko/GeckoThread$State;)V

    .line 235
    return-void
.end method

.method public static notifyObservers(Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/gecko/GeckoThread$State;)V
    .locals 2

    .line 239
    invoke-static {p2}, Lorg/mozilla/gecko/GeckoThread;->isStateAtLeast(Lorg/mozilla/gecko/GeckoThread$State;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 240
    invoke-static {p0, p1}, Lorg/mozilla/gecko/GeckoAppShell;->nativeNotifyObservers(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 242
    :cond_0
    const-class v0, Ljava/lang/String;

    const-class v1, Ljava/lang/String;

    filled-new-array {v0, p0, v1, p1}, [Ljava/lang/Object;

    move-result-object p0

    const-class p1, Lorg/mozilla/gecko/GeckoAppShell;

    const-string v0, "nativeNotifyObservers"

    invoke-static {p2, p1, v0, p0}, Lorg/mozilla/gecko/GeckoThread;->queueNativeCallUntil(Lorg/mozilla/gecko/GeckoThread$State;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 251
    :goto_0
    return-void
.end method

.method private static notifyWakeLockChanged(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 1078
    const-string v0, "unlocked"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1079
    const/4 p1, 0x0

    goto :goto_0

    .line 1080
    :cond_0
    const-string v0, "locked-foreground"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1081
    const/4 p1, 0x1

    goto :goto_0

    .line 1082
    :cond_1
    const-string v0, "locked-background"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 1083
    const/4 p1, 0x2

    .line 1087
    :goto_0
    invoke-static {p0, p1}, Lorg/mozilla/gecko/GeckoAppShell;->setWakeLockState(Ljava/lang/String;I)V

    .line 1088
    return-void

    .line 1085
    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0
.end method

.method static onDisplayRemoved(I)V
    .locals 1

    .line 1450
    sget-object v0, Lorg/mozilla/gecko/GeckoAppShell;->sScreenCompat:Lorg/mozilla/gecko/GeckoAppShell$ScreenCompat;

    invoke-interface {v0, p0}, Lorg/mozilla/gecko/GeckoAppShell$ScreenCompat;->onDisplayRemoved(I)V

    .line 1451
    return-void
.end method

.method static native onLocationChanged(DDDFFFF)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "any"
        dispatchTo = "gecko"
    .end annotation
.end method

.method public static onNotificationClick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 590
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->isRunning()Z

    move-result v0

    const-string v1, "alertclickcallback"

    if-eqz v0, :cond_0

    .line 591
    invoke-static {p0, v1, p1, p2}, Lorg/mozilla/gecko/GeckoAppShell;->notifyAlertListener(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 593
    :cond_0
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    const-class v2, Ljava/lang/String;

    filled-new-array {p0, v1, v2, p1, p2}, [Ljava/lang/Object;

    move-result-object p0

    const-class p1, Lorg/mozilla/gecko/GeckoAppShell;

    const-string p2, "notifyAlertListener"

    invoke-static {v0, p1, p2, p0}, Lorg/mozilla/gecko/GeckoThread;->queueNativeCallUntil(Lorg/mozilla/gecko/GeckoThread$State;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 603
    :goto_0
    return-void
.end method

.method public static onNotificationClose(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 575
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 576
    const-string v0, "alertfinished"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1, p1}, Lorg/mozilla/gecko/GeckoAppShell;->notifyAlertListener(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 578
    :cond_0
    return-void
.end method

.method public static onNotificationShow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 562
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 563
    const-string v0, "alertshow"

    invoke-static {p0, v0, p1, p2}, Lorg/mozilla/gecko/GeckoAppShell;->notifyAlertListener(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 565
    :cond_0
    return-void
.end method

.method public static native onSystemLocaleChanged()V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method

.method public static native onTimezoneChanged()V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method

.method public static pauseLocation()V
    .locals 1

    .line 371
    const/4 v0, 0x1

    sput-boolean v0, Lorg/mozilla/gecko/GeckoAppShell;->locationPaused:Z

    .line 372
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->updateLocationListeners()Z

    .line 373
    return-void
.end method

.method static native reportJavaCrash(Ljava/lang/Throwable;Ljava/lang/String;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method public static resumeLocation()V
    .locals 1

    .line 376
    const/4 v0, 0x0

    sput-boolean v0, Lorg/mozilla/gecko/GeckoAppShell;->locationPaused:Z

    .line 377
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->updateLocationListeners()Z

    .line 378
    return-void
.end method

.method public static setApplicationContext(Landroid/content/Context;)V
    .locals 0

    .line 1013
    sput-object p0, Lorg/mozilla/gecko/GeckoAppShell;->sApplicationContext:Landroid/content/Context;

    .line 1014
    return-void
.end method

.method private static setBluetoothCommunicationDevice(Landroid/media/AudioManager;Z)V
    .locals 4

    .line 1505
    sget-object v0, Lorg/mozilla/gecko/GeckoAppShell;->sCommunicationDeviceLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1506
    const/4 v1, 0x7

    if-nez p1, :cond_2

    .line 1507
    :try_start_0
    sget-boolean p1, Lorg/mozilla/gecko/GeckoAppShell;->sBluetoothScoRequested:Z

    if-eqz p1, :cond_1

    .line 1508
    invoke-virtual {p0}, Landroid/media/AudioManager;->getCommunicationDevice()Landroid/media/AudioDeviceInfo;

    move-result-object p1

    .line 1509
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result p1

    if-ne p1, v1, :cond_0

    .line 1510
    invoke-virtual {p0}, Landroid/media/AudioManager;->clearCommunicationDevice()V

    .line 1512
    :cond_0
    const/4 p0, 0x0

    sput-boolean p0, Lorg/mozilla/gecko/GeckoAppShell;->sBluetoothScoRequested:Z

    .line 1514
    :cond_1
    monitor-exit v0

    return-void

    .line 1516
    :cond_2
    invoke-virtual {p0}, Landroid/media/AudioManager;->getAvailableCommunicationDevices()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/media/AudioDeviceInfo;

    .line 1517
    invoke-virtual {v2}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result v3

    if-ne v3, v1, :cond_3

    .line 1518
    sget-boolean p1, Lorg/mozilla/gecko/GeckoAppShell;->sBluetoothScoRequested:Z

    invoke-virtual {p0, v2}, Landroid/media/AudioManager;->setCommunicationDevice(Landroid/media/AudioDeviceInfo;)Z

    move-result p0

    or-int/2addr p0, p1

    sput-boolean p0, Lorg/mozilla/gecko/GeckoAppShell;->sBluetoothScoRequested:Z

    .line 1519
    monitor-exit v0

    return-void

    .line 1521
    :cond_3
    goto :goto_0

    .line 1522
    :cond_4
    monitor-exit v0

    .line 1523
    return-void

    .line 1522
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private static setBluetoothSco(Landroid/media/AudioManager;Z)V
    .locals 0

    .line 1527
    if-eqz p1, :cond_0

    .line 1530
    invoke-virtual {p0}, Landroid/media/AudioManager;->startBluetoothSco()V

    .line 1531
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Landroid/media/AudioManager;->setBluetoothScoOn(Z)V

    goto :goto_0

    .line 1533
    :cond_0
    invoke-virtual {p0}, Landroid/media/AudioManager;->stopBluetoothSco()V

    .line 1534
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/media/AudioManager;->setBluetoothScoOn(Z)V

    .line 1536
    :goto_0
    return-void
.end method

.method public static setCommunicationAudioModeOn(Z)V
    .locals 4
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "any"
    .end annotation

    .line 1483
    const-string v0, "GeckoAppShell"

    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "audio"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/AudioManager;

    .line 1484
    if-nez v1, :cond_0

    .line 1485
    return-void

    .line 1489
    :cond_0
    :try_start_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Setting communication mode "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-eqz p0, :cond_1

    const-string v3, "ON"

    goto :goto_0

    :cond_1
    const-string v3, "OFF"

    :goto_0
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1490
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1f

    if-lt v2, v3, :cond_2

    .line 1491
    invoke-static {v1, p0}, Lorg/mozilla/gecko/GeckoAppShell;->setBluetoothCommunicationDevice(Landroid/media/AudioManager;Z)V

    goto :goto_1

    .line 1493
    :cond_2
    invoke-static {v1, p0}, Lorg/mozilla/gecko/GeckoAppShell;->setBluetoothSco(Landroid/media/AudioManager;Z)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1497
    :goto_1
    goto :goto_3

    .line 1495
    :catch_0
    move-exception p0

    goto :goto_2

    :catch_1
    move-exception p0

    goto :goto_2

    :catch_2
    move-exception p0

    .line 1496
    :goto_2
    const-string v1, "could not set communication mode"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1498
    :goto_3
    return-void
.end method

.method public static declared-synchronized setCrashHandlerService(Ljava/lang/Class;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Landroid/app/Service;",
            ">;)V"
        }
    .end annotation

    const-class v0, Lorg/mozilla/gecko/GeckoAppShell;

    monitor-enter v0

    .line 151
    :try_start_0
    sput-object p0, Lorg/mozilla/gecko/GeckoAppShell;->sCrashHandlerService:Ljava/lang/Class;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 152
    monitor-exit v0

    return-void

    .line 150
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized setDisplayDensityOverride(Ljava/lang/Float;)V
    .locals 2

    const-class v0, Lorg/mozilla/gecko/GeckoAppShell;

    monitor-enter v0

    .line 625
    if-nez p0, :cond_0

    .line 626
    monitor-exit v0

    return-void

    .line 628
    :cond_0
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sDensityOverride:Ljava/lang/Float;

    if-eqz v1, :cond_1

    .line 629
    const-string p0, "GeckoAppShell"

    const-string v1, "Tried to override screen density after it\'s already been set"

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 630
    monitor-exit v0

    return-void

    .line 632
    :cond_1
    :try_start_1
    sput-object p0, Lorg/mozilla/gecko/GeckoAppShell;->sDensityOverride:Ljava/lang/Float;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 633
    monitor-exit v0

    return-void

    .line 624
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized setDisplayDpiOverride(Ljava/lang/Integer;)V
    .locals 2

    const-class v0, Lorg/mozilla/gecko/GeckoAppShell;

    monitor-enter v0

    .line 606
    if-nez p0, :cond_0

    .line 607
    monitor-exit v0

    return-void

    .line 609
    :cond_0
    :try_start_0
    sget v1, Lorg/mozilla/gecko/GeckoAppShell;->sDensityDpiOverride:I

    if-eqz v1, :cond_1

    .line 610
    const-string p0, "GeckoAppShell"

    const-string v1, "Tried to override screen DPI after it\'s already been set"

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 611
    monitor-exit v0

    return-void

    .line 613
    :cond_1
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    sput p0, Lorg/mozilla/gecko/GeckoAppShell;->sDensityDpiOverride:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 614
    monitor-exit v0

    return-void

    .line 605
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static setDisplayId(I)V
    .locals 1

    .line 1463
    sget v0, Lorg/mozilla/gecko/GeckoAppShell;->sDisplayId:I

    if-eq v0, p0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 1464
    :goto_0
    sput p0, Lorg/mozilla/gecko/GeckoAppShell;->sDisplayId:I

    .line 1466
    if-eqz v0, :cond_2

    .line 1467
    invoke-static {}, Lorg/mozilla/gecko/GeckoScreenOrientation;->getInstance()Lorg/mozilla/gecko/GeckoScreenOrientation;

    move-result-object p0

    invoke-virtual {p0}, Lorg/mozilla/gecko/GeckoScreenOrientation;->update()Z

    move-result p0

    if-eqz p0, :cond_1

    .line 1469
    return-void

    .line 1471
    :cond_1
    invoke-static {}, Lorg/mozilla/gecko/ScreenManagerHelper;->refreshScreenInfo()V

    .line 1473
    :cond_2
    return-void
.end method

.method public static setIs24HourFormat(Ljava/lang/Boolean;)V
    .locals 0

    .line 1550
    sput-object p0, Lorg/mozilla/gecko/GeckoAppShell;->sIs24HourFormat:Ljava/lang/Boolean;

    .line 1551
    return-void
.end method

.method public static declared-synchronized setScreenSizeOverride(Landroid/graphics/Rect;)V
    .locals 1

    const-class v0, Lorg/mozilla/gecko/GeckoAppShell;

    monitor-enter v0

    .line 1240
    :try_start_0
    sput-object p0, Lorg/mozilla/gecko/GeckoAppShell;->sScreenSizeOverride:Landroid/graphics/Rect;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1241
    monitor-exit v0

    return-void

    .line 1239
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static setWakeLockState(Ljava/lang/String;I)V
    .locals 4

    .line 481
    sget-object v0, Lorg/mozilla/gecko/GeckoAppShell;->sWakeLocks:Landroidx/collection/SimpleArrayMap;

    const/4 v1, 0x2

    if-nez v0, :cond_0

    .line 482
    new-instance v0, Landroidx/collection/SimpleArrayMap;

    invoke-direct {v0, v1}, Landroidx/collection/SimpleArrayMap;-><init>(I)V

    sput-object v0, Lorg/mozilla/gecko/GeckoAppShell;->sWakeLocks:Landroidx/collection/SimpleArrayMap;

    .line 485
    :cond_0
    sget-object v0, Lorg/mozilla/gecko/GeckoAppShell;->sWakeLocks:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0, p0}, Landroidx/collection/SimpleArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager$WakeLock;

    .line 488
    const-string v2, "audio-playing"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    if-ne p1, v1, :cond_1

    .line 489
    return-void

    .line 492
    :cond_1
    const/4 v1, 0x1

    if-ne p1, v1, :cond_6

    if-nez v0, :cond_6

    .line 494
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "power"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/PowerManager;

    .line 496
    const-string v0, "cpu"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_1

    .line 498
    :cond_2
    const-string v0, "screen"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    const-string v0, "video-playing"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_0

    .line 503
    :cond_3
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Unsupported wake-lock: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "GeckoAppShell"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 504
    return-void

    .line 501
    :cond_4
    :goto_0
    const v0, 0x2000000a

    invoke-virtual {p1, v0, p0}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object p1

    goto :goto_2

    .line 497
    :cond_5
    :goto_1
    invoke-virtual {p1, v1, p0}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object p1

    .line 507
    :goto_2
    invoke-virtual {p1}, Landroid/os/PowerManager$WakeLock;->acquire()V

    .line 508
    sget-object v0, Lorg/mozilla/gecko/GeckoAppShell;->sWakeLocks:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0, p0, p1}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    .line 509
    :cond_6
    if-eq p1, v1, :cond_7

    if-eqz v0, :cond_7

    .line 510
    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V

    .line 511
    sget-object p1, Lorg/mozilla/gecko/GeckoAppShell;->sWakeLocks:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {p1, p0}, Landroidx/collection/SimpleArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4

    .line 509
    :cond_7
    :goto_3
    nop

    .line 513
    :goto_4
    return-void
.end method

.method private static declared-synchronized updateLocationListeners()Z
    .locals 12

    const-class v0, Lorg/mozilla/gecko/GeckoAppShell;

    monitor-enter v0

    .line 326
    :try_start_0
    sget-boolean v1, Lorg/mozilla/gecko/GeckoAppShell;->locationListeningRequested:Z

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    sget-boolean v1, Lorg/mozilla/gecko/GeckoAppShell;->locationPaused:Z

    if-nez v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v3

    .line 327
    :goto_0
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lorg/mozilla/gecko/GeckoAppShell;->getLocationManager(Landroid/content/Context;)Landroid/location/LocationManager;

    move-result-object v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 328
    if-nez v5, :cond_1

    .line 329
    monitor-exit v0

    return v3

    .line 332
    :cond_1
    if-nez v1, :cond_3

    .line 333
    :try_start_1
    sget-boolean v1, Lorg/mozilla/gecko/GeckoAppShell;->locationListeningRequested:Z

    if-nez v1, :cond_2

    .line 335
    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sAndroidListeners:Lorg/mozilla/gecko/GeckoAppShell$AndroidListeners;

    invoke-virtual {v5, v1}, Landroid/location/LocationManager;->removeUpdates(Landroid/location/LocationListener;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 337
    :cond_2
    monitor-exit v0

    return v2

    .line 340
    :cond_3
    :try_start_2
    const-string v1, "gps"

    invoke-virtual {v5, v1}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "network"

    .line 341
    invoke-virtual {v5, v1}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-nez v1, :cond_4

    .line 342
    monitor-exit v0

    return v3

    .line 345
    :cond_4
    :try_start_3
    invoke-static {v5}, Lorg/mozilla/gecko/GeckoAppShell;->getLastKnownLocation(Landroid/location/LocationManager;)Landroid/location/Location;

    move-result-object v1

    .line 346
    if-eqz v1, :cond_5

    .line 347
    sget-object v4, Lorg/mozilla/gecko/GeckoAppShell;->sAndroidListeners:Lorg/mozilla/gecko/GeckoAppShell$AndroidListeners;

    invoke-virtual {v4, v1}, Lorg/mozilla/gecko/GeckoAppShell$AndroidListeners;->onLocationChanged(Landroid/location/Location;)V

    .line 350
    :cond_5
    new-instance v1, Landroid/location/Criteria;

    invoke-direct {v1}, Landroid/location/Criteria;-><init>()V

    .line 351
    invoke-virtual {v1, v3}, Landroid/location/Criteria;->setSpeedRequired(Z)V

    .line 352
    invoke-virtual {v1, v3}, Landroid/location/Criteria;->setBearingRequired(Z)V

    .line 353
    invoke-virtual {v1, v3}, Landroid/location/Criteria;->setAltitudeRequired(Z)V

    .line 354
    sget-boolean v4, Lorg/mozilla/gecko/GeckoAppShell;->locationHighAccuracyEnabled:Z

    if-eqz v4, :cond_6

    .line 355
    invoke-virtual {v1, v2}, Landroid/location/Criteria;->setAccuracy(I)V

    goto :goto_1

    .line 357
    :cond_6
    const/4 v4, 0x2

    invoke-virtual {v1, v4}, Landroid/location/Criteria;->setAccuracy(I)V

    .line 360
    :goto_1
    invoke-virtual {v5, v1, v2}, Landroid/location/LocationManager;->getBestProvider(Landroid/location/Criteria;Z)Ljava/lang/String;

    move-result-object v6
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 361
    if-nez v6, :cond_7

    .line 362
    monitor-exit v0

    return v3

    .line 365
    :cond_7
    :try_start_4
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v11

    .line 366
    sget-object v10, Lorg/mozilla/gecko/GeckoAppShell;->sAndroidListeners:Lorg/mozilla/gecko/GeckoAppShell$AndroidListeners;

    const-wide/16 v7, 0x64

    const/high16 v9, 0x3f000000    # 0.5f

    invoke-virtual/range {v5 .. v11}, Landroid/location/LocationManager;->requestLocationUpdates(Ljava/lang/String;JFLandroid/location/LocationListener;Landroid/os/Looper;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 367
    monitor-exit v0

    return v2

    .line 325
    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized useMaxScreenDepth(Z)V
    .locals 1

    const-class v0, Lorg/mozilla/gecko/GeckoAppShell;

    monitor-enter v0

    .line 670
    :try_start_0
    sput-boolean p0, Lorg/mozilla/gecko/GeckoAppShell;->sUseMaxScreenDepth:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 671
    monitor-exit v0

    return-void

    .line 669
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static vibrate(J)V
    .locals 5
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 742
    const-string v0, "GeckoAppShell"

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v1

    const-wide/32 v3, 0xf4240

    mul-long/2addr v3, p0

    add-long/2addr v1, v3

    sput-wide v1, Lorg/mozilla/gecko/GeckoAppShell;->sVibrationEndTime:J

    .line 744
    :try_start_0
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->vibrator()Landroid/os/Vibrator;

    move-result-object v1

    .line 745
    const/4 v2, -0x1

    invoke-static {p0, p1, v2}, Landroid/os/VibrationEffect;->createOneShot(JI)Landroid/os/VibrationEffect;

    move-result-object p0

    invoke-virtual {v1, p0}, Landroid/os/Vibrator;->vibrate(Landroid/os/VibrationEffect;)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 748
    :catch_0
    move-exception p0

    .line 749
    const-string p1, "Invalid vibration"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_1

    .line 746
    :catch_1
    move-exception p0

    .line 747
    const-string p0, "No VIBRATE permission"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 750
    :goto_0
    nop

    .line 751
    :goto_1
    return-void
.end method

.method private static vibrate([JI)V
    .locals 8
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 758
    const-string v0, "GeckoAppShell"

    .line 759
    array-length v1, p0

    and-int/lit8 v1, v1, -0x2

    .line 760
    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v1, :cond_0

    .line 761
    aget-wide v5, p0, v4

    add-long/2addr v2, v5

    .line 760
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 764
    :cond_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    const-wide/32 v6, 0xf4240

    mul-long/2addr v2, v6

    add-long/2addr v4, v2

    sput-wide v4, Lorg/mozilla/gecko/GeckoAppShell;->sVibrationEndTime:J

    .line 766
    :try_start_0
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->vibrator()Landroid/os/Vibrator;

    move-result-object v1

    invoke-static {p0, p1}, Landroid/os/VibrationEffect;->createWaveform([JI)Landroid/os/VibrationEffect;

    move-result-object p0

    invoke-virtual {v1, p0}, Landroid/os/Vibrator;->vibrate(Landroid/os/VibrationEffect;)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 769
    :catch_0
    move-exception p0

    .line 770
    const-string p1, "Invalid vibration"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_2

    .line 767
    :catch_1
    move-exception p0

    .line 768
    const-string p0, "No VIBRATE permission"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 771
    :goto_1
    nop

    .line 772
    :goto_2
    return-void
.end method

.method private static vibrator()Landroid/os/Vibrator;
    .locals 2

    .line 736
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Landroid/os/Vibrator;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Vibrator;

    return-object v0
.end method
