.class public final Lorg/mozilla/geckoview/GeckoRuntime;
.super Ljava/lang/Object;
.source "GeckoRuntime.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/GeckoRuntime$ServiceWorkerDelegate;,
        Lorg/mozilla/geckoview/GeckoRuntime$LifecycleListener;,
        Lorg/mozilla/geckoview/GeckoRuntime$Delegate;,
        Lorg/mozilla/geckoview/GeckoRuntime$ActivityDelegate;,
        Lorg/mozilla/geckoview/GeckoRuntime$CrashedProcessVisibility;
    }
.end annotation


# static fields
.field public static final ACTION_CRASHED:Ljava/lang/String; = "org.mozilla.gecko.ACTION_CRASHED"

.field private static final CONFIG_FILE_PATH_TEMPLATE:Ljava/lang/String; = "/data/local/tmp/%s-geckoview-config.yaml"

.field public static final CRASHED_PROCESS_VISIBILITY_BACKGROUND_CHILD:Ljava/lang/String; = "BACKGROUND_CHILD"

.field public static final CRASHED_PROCESS_VISIBILITY_FOREGROUND_CHILD:Ljava/lang/String; = "FOREGROUND_CHILD"

.field public static final CRASHED_PROCESS_VISIBILITY_MAIN:Ljava/lang/String; = "MAIN"

.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lorg/mozilla/geckoview/GeckoRuntime;",
            ">;"
        }
    .end annotation
.end field

.field private static final DEBUG:Z = false

.field public static final EXTRA_CRASH_PROCESS_TYPE:Ljava/lang/String; = "processType"

.field public static final EXTRA_CRASH_PROCESS_VISIBILITY:Ljava/lang/String; = "processVisibility"

.field public static final EXTRA_CRASH_REMOTE_TYPE:Ljava/lang/String; = "remoteType"

.field public static final EXTRA_EXTRAS_PATH:Ljava/lang/String; = "extrasPath"

.field public static final EXTRA_MINIDUMP_PATH:Ljava/lang/String; = "minidumpPath"

.field private static final LOGTAG:Ljava/lang/String; = "GeckoRuntime"

.field private static sDefaultRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

.field private static sHasWarmedUpChildProcesses:Z

.field private static sRuntime:Lorg/mozilla/geckoview/GeckoRuntime;


# instance fields
.field private mActivityDelegate:Lorg/mozilla/geckoview/GeckoRuntime$ActivityDelegate;

.field private final mAutocompleteStorageProxy:Lorg/mozilla/geckoview/Autocomplete$StorageProxy;

.field private final mContentBlockingController:Lorg/mozilla/geckoview/ContentBlockingController;

.field private final mCrashPullProxy:Lorg/mozilla/geckoview/CrashPullController$CrashPullProxy;

.field private mDelegate:Lorg/mozilla/geckoview/GeckoRuntime$Delegate;

.field private final mEventListener:Lorg/mozilla/gecko/util/BundleEventListener;

.field private mIPProtectionController:Lorg/mozilla/geckoview/IPProtectionController;

.field private final mMemoryController:Lorg/mozilla/gecko/process/MemoryController;

.field private mNotificationDelegate:Lorg/mozilla/geckoview/WebNotificationDelegate;

.field private mOrientationController:Lorg/mozilla/geckoview/OrientationController;

.field private mPreferencesObserverDelegate:Lorg/mozilla/geckoview/GeckoPreferenceController$Observer$Delegate;

.field private mPushController:Lorg/mozilla/geckoview/WebPushController;

.field private final mScreenChangeListener:Lorg/mozilla/gecko/GeckoScreenChangeListener;

.field private mServiceWorkerDelegate:Lorg/mozilla/geckoview/GeckoRuntime$ServiceWorkerDelegate;

.field private mSettings:Lorg/mozilla/geckoview/GeckoRuntimeSettings;

.field private mStorageController:Lorg/mozilla/geckoview/StorageController;

.field private final mWebExtensionController:Lorg/mozilla/geckoview/WebExtensionController;


# direct methods
.method public static synthetic $r8$lambda$PbRbkMKD89Rx4t7M-dYuCrqrsb0(Lorg/mozilla/geckoview/GeckoRuntime;Lorg/mozilla/geckoview/GeckoResult;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoRuntime;->lambda$lockScreenOrientation$0(Lorg/mozilla/geckoview/GeckoResult;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$ZP-5oXlDpQDZ_S0HTEuiQFAs2cU(Lorg/mozilla/geckoview/GeckoRuntime;Lorg/mozilla/geckoview/WebNotification;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoRuntime;->lambda$notifyOnShow$0(Lorg/mozilla/geckoview/WebNotification;)V

    return-void
.end method

.method public static synthetic $r8$lambda$adRfuUSBVyxUapOTU_egxaGu88U(Lorg/mozilla/geckoview/GeckoRuntime;Lorg/mozilla/geckoview/WebNotification;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoRuntime;->lambda$notifyOnClose$0(Lorg/mozilla/geckoview/WebNotification;)V

    return-void
.end method

.method public static synthetic $r8$lambda$mOuETm_a2tOMh1fNhKOjbiWtg9U(Lorg/mozilla/geckoview/GeckoRuntime;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoRuntime;->lambda$unlockScreenOrientation$0()V

    return-void
.end method

.method public static synthetic $r8$lambda$xJWGOWpUkMPvO4aE6p-g1-D-E1s(Lorg/mozilla/geckoview/GeckoRuntime;Landroid/app/PendingIntent;Lorg/mozilla/geckoview/GeckoResult;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoRuntime;->lambda$startActivityForResult$0(Landroid/app/PendingIntent;Lorg/mozilla/geckoview/GeckoResult;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmDelegate(Lorg/mozilla/geckoview/GeckoRuntime;)Lorg/mozilla/geckoview/GeckoRuntime$Delegate;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mDelegate:Lorg/mozilla/geckoview/GeckoRuntime$Delegate;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmEventListener(Lorg/mozilla/geckoview/GeckoRuntime;)Lorg/mozilla/gecko/util/BundleEventListener;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mEventListener:Lorg/mozilla/gecko/util/BundleEventListener;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPreferencesObserverDelegate(Lorg/mozilla/geckoview/GeckoRuntime;)Lorg/mozilla/geckoview/GeckoPreferenceController$Observer$Delegate;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mPreferencesObserverDelegate:Lorg/mozilla/geckoview/GeckoPreferenceController$Observer$Delegate;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$sfgetsRuntime()Lorg/mozilla/geckoview/GeckoRuntime;
    .locals 1

    sget-object v0, Lorg/mozilla/geckoview/GeckoRuntime;->sRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smserviceWorkerOpenWindow(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoRuntime;->serviceWorkerOpenWindow(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 256
    const/4 v0, 0x0

    sput-boolean v0, Lorg/mozilla/geckoview/GeckoRuntime;->sHasWarmedUpChildProcesses:Z

    .line 1263
    new-instance v0, Lorg/mozilla/geckoview/GeckoRuntime$2;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoRuntime$2;-><init>()V

    sput-object v0, Lorg/mozilla/geckoview/GeckoRuntime;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    .line 279
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 149
    new-instance v0, Lorg/mozilla/gecko/process/MemoryController;

    invoke-direct {v0}, Lorg/mozilla/gecko/process/MemoryController;-><init>()V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mMemoryController:Lorg/mozilla/gecko/process/MemoryController;

    .line 335
    new-instance v0, Lorg/mozilla/geckoview/GeckoRuntime$1;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/GeckoRuntime$1;-><init>(Lorg/mozilla/geckoview/GeckoRuntime;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mEventListener:Lorg/mozilla/gecko/util/BundleEventListener;

    .line 280
    new-instance v0, Lorg/mozilla/geckoview/WebExtensionController;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/WebExtensionController;-><init>(Lorg/mozilla/geckoview/GeckoRuntime;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mWebExtensionController:Lorg/mozilla/geckoview/WebExtensionController;

    .line 281
    new-instance v0, Lorg/mozilla/geckoview/ContentBlockingController;

    invoke-direct {v0}, Lorg/mozilla/geckoview/ContentBlockingController;-><init>()V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mContentBlockingController:Lorg/mozilla/geckoview/ContentBlockingController;

    .line 282
    new-instance v0, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;

    invoke-direct {v0}, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;-><init>()V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mAutocompleteStorageProxy:Lorg/mozilla/geckoview/Autocomplete$StorageProxy;

    .line 283
    new-instance v0, Lorg/mozilla/geckoview/CrashPullController$CrashPullProxy;

    invoke-direct {v0}, Lorg/mozilla/geckoview/CrashPullController$CrashPullProxy;-><init>()V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mCrashPullProxy:Lorg/mozilla/geckoview/CrashPullController$CrashPullProxy;

    .line 284
    new-instance v0, Lorg/mozilla/gecko/GeckoScreenChangeListener;

    invoke-direct {v0}, Lorg/mozilla/gecko/GeckoScreenChangeListener;-><init>()V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mScreenChangeListener:Lorg/mozilla/gecko/GeckoScreenChangeListener;

    .line 286
    sget-object v0, Lorg/mozilla/geckoview/GeckoRuntime;->sRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    if-nez v0, :cond_0

    .line 289
    sput-object p0, Lorg/mozilla/geckoview/GeckoRuntime;->sRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    .line 290
    return-void

    .line 287
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Only one GeckoRuntime instance is allowed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoRuntime-IA;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoRuntime;-><init>()V

    return-void
.end method

.method public static create(Landroid/content/Context;)Lorg/mozilla/geckoview/GeckoRuntime;
    .locals 1

    .line 643
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 644
    new-instance v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;-><init>()V

    invoke-static {p0, v0}, Lorg/mozilla/geckoview/GeckoRuntime;->create(Landroid/content/Context;Lorg/mozilla/geckoview/GeckoRuntimeSettings;)Lorg/mozilla/geckoview/GeckoRuntime;

    move-result-object p0

    return-object p0
.end method

.method public static create(Landroid/content/Context;Lorg/mozilla/geckoview/GeckoRuntimeSettings;)Lorg/mozilla/geckoview/GeckoRuntime;
    .locals 1

    .line 695
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 700
    new-instance v0, Lorg/mozilla/geckoview/GeckoRuntime;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoRuntime;-><init>()V

    .line 701
    invoke-virtual {v0, p0}, Lorg/mozilla/geckoview/GeckoRuntime;->attachTo(Landroid/content/Context;)V

    .line 703
    invoke-virtual {v0, p0, p1}, Lorg/mozilla/geckoview/GeckoRuntime;->init(Landroid/content/Context;Lorg/mozilla/geckoview/GeckoRuntimeSettings;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 707
    iget-object p1, v0, Lorg/mozilla/geckoview/GeckoRuntime;->mMemoryController:Lorg/mozilla/gecko/process/MemoryController;

    invoke-virtual {p0, p1}, Landroid/content/Context;->registerComponentCallbacks(Landroid/content/ComponentCallbacks;)V

    .line 709
    return-object v0

    .line 704
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Failed to initialize GeckoRuntime"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static declared-synchronized getDefault(Landroid/content/Context;)Lorg/mozilla/geckoview/GeckoRuntime;
    .locals 3

    const-class v0, Lorg/mozilla/geckoview/GeckoRuntime;

    monitor-enter v0

    .line 242
    :try_start_0
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 246
    sget-object v1, Lorg/mozilla/geckoview/GeckoRuntime;->sDefaultRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    if-nez v1, :cond_0

    .line 247
    new-instance v1, Lorg/mozilla/geckoview/GeckoRuntime;

    invoke-direct {v1}, Lorg/mozilla/geckoview/GeckoRuntime;-><init>()V

    sput-object v1, Lorg/mozilla/geckoview/GeckoRuntime;->sDefaultRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    .line 248
    sget-object v1, Lorg/mozilla/geckoview/GeckoRuntime;->sDefaultRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    invoke-virtual {v1, p0}, Lorg/mozilla/geckoview/GeckoRuntime;->attachTo(Landroid/content/Context;)V

    .line 249
    sget-object v1, Lorg/mozilla/geckoview/GeckoRuntime;->sDefaultRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    new-instance v2, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    invoke-direct {v2}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;-><init>()V

    invoke-virtual {v1, p0, v2}, Lorg/mozilla/geckoview/GeckoRuntime;->init(Landroid/content/Context;Lorg/mozilla/geckoview/GeckoRuntimeSettings;)Z

    .line 252
    :cond_0
    sget-object p0, Lorg/mozilla/geckoview/GeckoRuntime;->sDefaultRuntime:Lorg/mozilla/geckoview/GeckoRuntime;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    .line 241
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method static getInstance()Lorg/mozilla/geckoview/GeckoRuntime;
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 296
    sget-object v0, Lorg/mozilla/geckoview/GeckoRuntime;->sRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    return-object v0
.end method

.method private static getProcessName(Landroid/content/Context;)Ljava/lang/String;
    .locals 4

    .line 420
    nop

    .line 421
    const-string v0, "activity"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/ActivityManager;

    .line 422
    invoke-virtual {p0}, Landroid/app/ActivityManager;->getRunningAppProcesses()Ljava/util/List;

    move-result-object p0

    .line 423
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 424
    return-object v0

    .line 426
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/ActivityManager$RunningAppProcessInfo;

    .line 427
    iget v2, v1, Landroid/app/ActivityManager$RunningAppProcessInfo;->pid:I

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v3

    if-ne v2, v3, :cond_1

    .line 428
    iget-object p0, v1, Landroid/app/ActivityManager$RunningAppProcessInfo;->processName:Ljava/lang/String;

    return-object p0

    .line 430
    :cond_1
    goto :goto_0

    .line 432
    :cond_2
    return-object v0
.end method

.method private isApplicationCurrentDebugApp(Landroid/content/Context;)Z
    .locals 2

    .line 621
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    .line 623
    nop

    .line 624
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string v1, "debug_app"

    invoke-static {p1, v1}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 625
    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method private isApplicationDebuggable(Landroid/content/Context;)Z
    .locals 0

    .line 616
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object p1

    .line 617
    iget p1, p1, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit8 p1, p1, 0x2

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private synthetic lambda$lockScreenOrientation$0(Lorg/mozilla/geckoview/GeckoResult;I)V
    .locals 2

    .line 1121
    nop

    .line 1122
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntime;->getOrientationController()Lorg/mozilla/geckoview/OrientationController;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/geckoview/OrientationController;->getDelegate()Lorg/mozilla/geckoview/OrientationController$OrientationDelegate;

    move-result-object v0

    .line 1123
    const-string v1, "Not supported"

    if-nez v0, :cond_0

    .line 1125
    new-instance p2, Ljava/lang/Exception;

    invoke-direct {p2, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 1126
    return-void

    .line 1128
    :cond_0
    nop

    .line 1129
    invoke-direct {p0, p2}, Lorg/mozilla/geckoview/GeckoRuntime;->toAndroidOrientation(I)I

    move-result p2

    invoke-interface {v0, p2}, Lorg/mozilla/geckoview/OrientationController$OrientationDelegate;->onOrientationLock(I)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p2

    .line 1130
    if-nez p2, :cond_1

    .line 1132
    new-instance p2, Ljava/lang/Exception;

    invoke-direct {p2, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 1133
    return-void

    .line 1135
    :cond_1
    new-instance v0, Lorg/mozilla/geckoview/GeckoRuntime$$ExternalSyntheticLambda5;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoRuntime$$ExternalSyntheticLambda5;-><init>()V

    invoke-virtual {p2, v0}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p2

    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->completeFrom(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 1136
    return-void
.end method

.method static synthetic lambda$lockScreenOrientation$1(Lorg/mozilla/geckoview/AllowOrDeny;)Ljava/lang/Boolean;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1135
    sget-object v0, Lorg/mozilla/geckoview/AllowOrDeny;->ALLOW:Lorg/mozilla/geckoview/AllowOrDeny;

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$notifyOnClose$0(Lorg/mozilla/geckoview/WebNotification;)V
    .locals 1

    .line 938
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mNotificationDelegate:Lorg/mozilla/geckoview/WebNotificationDelegate;

    if-eqz v0, :cond_0

    .line 939
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mNotificationDelegate:Lorg/mozilla/geckoview/WebNotificationDelegate;

    invoke-interface {v0, p1}, Lorg/mozilla/geckoview/WebNotificationDelegate;->onCloseNotification(Lorg/mozilla/geckoview/WebNotification;)V

    goto :goto_0

    .line 941
    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/geckoview/WebNotification;->dismiss()V

    .line 943
    :goto_0
    return-void
.end method

.method private synthetic lambda$notifyOnShow$0(Lorg/mozilla/geckoview/WebNotification;)V
    .locals 1

    .line 923
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mNotificationDelegate:Lorg/mozilla/geckoview/WebNotificationDelegate;

    if-eqz v0, :cond_0

    .line 924
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mNotificationDelegate:Lorg/mozilla/geckoview/WebNotificationDelegate;

    invoke-interface {v0, p1}, Lorg/mozilla/geckoview/WebNotificationDelegate;->onShowNotification(Lorg/mozilla/geckoview/WebNotification;)V

    goto :goto_0

    .line 926
    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/geckoview/WebNotification;->dismiss()V

    .line 928
    :goto_0
    return-void
.end method

.method private synthetic lambda$startActivityForResult$0(Landroid/app/PendingIntent;Lorg/mozilla/geckoview/GeckoResult;)V
    .locals 2

    .line 1003
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoRuntime;->startActivityForResult(Landroid/app/PendingIntent;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 1004
    if-eqz p1, :cond_0

    .line 1005
    new-instance v0, Lorg/mozilla/geckoview/GeckoRuntime$$ExternalSyntheticLambda2;

    invoke-direct {v0, p2}, Lorg/mozilla/geckoview/GeckoRuntime$$ExternalSyntheticLambda2;-><init>(Lorg/mozilla/geckoview/GeckoResult;)V

    new-instance v1, Lorg/mozilla/geckoview/GeckoRuntime$$ExternalSyntheticLambda3;

    invoke-direct {v1, p2}, Lorg/mozilla/geckoview/GeckoRuntime$$ExternalSyntheticLambda3;-><init>(Lorg/mozilla/geckoview/GeckoResult;)V

    invoke-virtual {p1, v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    goto :goto_0

    .line 1008
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "No result"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 1010
    :goto_0
    return-void
.end method

.method static synthetic lambda$startActivityForResult$1(Lorg/mozilla/geckoview/GeckoResult;Landroid/content/Intent;)V
    .locals 0

    .line 1006
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$startActivityForResult$2(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Throwable;)V
    .locals 0

    .line 1006
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    return-void
.end method

.method private synthetic lambda$unlockScreenOrientation$0()V
    .locals 1

    .line 1145
    nop

    .line 1146
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntime;->getOrientationController()Lorg/mozilla/geckoview/OrientationController;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/geckoview/OrientationController;->getDelegate()Lorg/mozilla/geckoview/OrientationController$OrientationDelegate;

    move-result-object v0

    .line 1147
    if-eqz v0, :cond_0

    .line 1148
    invoke-interface {v0}, Lorg/mozilla/geckoview/OrientationController$OrientationDelegate;->onOrientationUnlock()V

    .line 1150
    :cond_0
    return-void
.end method

.method private lockScreenOrientation(I)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 1118
    new-instance v0, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 1119
    new-instance v1, Lorg/mozilla/geckoview/GeckoRuntime$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, v0, p1}, Lorg/mozilla/geckoview/GeckoRuntime$$ExternalSyntheticLambda4;-><init>(Lorg/mozilla/geckoview/GeckoRuntime;Lorg/mozilla/geckoview/GeckoResult;I)V

    invoke-static {v1}, Lorg/mozilla/gecko/util/ThreadUtils;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1137
    return-object v0
.end method

.method private notifyOnClose(Lorg/mozilla/geckoview/WebNotification;)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 936
    new-instance v0, Lorg/mozilla/geckoview/GeckoRuntime$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0, p1}, Lorg/mozilla/geckoview/GeckoRuntime$$ExternalSyntheticLambda7;-><init>(Lorg/mozilla/geckoview/GeckoRuntime;Lorg/mozilla/geckoview/WebNotification;)V

    invoke-static {v0}, Lorg/mozilla/gecko/util/ThreadUtils;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 944
    return-void
.end method

.method private notifyOnShow(Lorg/mozilla/geckoview/WebNotification;)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 921
    new-instance v0, Lorg/mozilla/geckoview/GeckoRuntime$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1}, Lorg/mozilla/geckoview/GeckoRuntime$$ExternalSyntheticLambda1;-><init>(Lorg/mozilla/geckoview/GeckoRuntime;Lorg/mozilla/geckoview/WebNotification;)V

    invoke-static {v0}, Lorg/mozilla/gecko/util/ThreadUtils;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 929
    return-void
.end method

.method private static serviceWorkerOpenWindow(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/GeckoSession;",
            ">;"
        }
    .end annotation

    .line 310
    sget-object v0, Lorg/mozilla/geckoview/GeckoRuntime;->sRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    if-eqz v0, :cond_0

    sget-object v0, Lorg/mozilla/geckoview/GeckoRuntime;->sRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoRuntime;->mServiceWorkerDelegate:Lorg/mozilla/geckoview/GeckoRuntime$ServiceWorkerDelegate;

    if-eqz v0, :cond_0

    .line 311
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 312
    sget-object v0, Lorg/mozilla/geckoview/GeckoRuntime;->sRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoRuntime;->mServiceWorkerDelegate:Lorg/mozilla/geckoview/GeckoRuntime$ServiceWorkerDelegate;

    invoke-interface {v0, p0}, Lorg/mozilla/geckoview/GeckoRuntime$ServiceWorkerDelegate;->onOpenWindow(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0

    .line 314
    :cond_0
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v0, "No available Service Worker delegate."

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method private startCrashHelper()[I
    .locals 7

    .line 442
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 443
    invoke-static {}, Lorg/mozilla/gecko/crashhelper/CrashHelper;->createCrashHelperPipes()Lorg/mozilla/gecko/crashhelper/CrashHelper$Pipes;

    move-result-object v1

    .line 445
    const-string v2, "GeckoRuntime"

    if-nez v1, :cond_0

    .line 446
    const-string v0, "Could not create the crash reporter IPC pipes"

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 447
    const/4 v0, -0x1

    filled-new-array {v0, v0}, [I

    move-result-object v0

    return-object v0

    .line 451
    :cond_0
    :try_start_0
    const-string v3, "org.mozilla.gecko.crashhelper.CrashHelper"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 452
    new-instance v4, Landroid/content/Intent;

    invoke-direct {v4, v0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 453
    new-instance v3, Ljava/io/File;

    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v5

    const-string v6, "minidumps"

    invoke-direct {v3, v5, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 454
    iget-object v5, v1, Lorg/mozilla/gecko/crashhelper/CrashHelper$Pipes;->mBreakpadServer:Landroid/os/ParcelFileDescriptor;

    .line 456
    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    iget-object v6, v1, Lorg/mozilla/gecko/crashhelper/CrashHelper$Pipes;->mServer:Landroid/os/ParcelFileDescriptor;

    invoke-static {v5, v3, v6}, Lorg/mozilla/gecko/crashhelper/CrashHelper;->createConnection(Landroid/os/ParcelFileDescriptor;Ljava/lang/String;Landroid/os/ParcelFileDescriptor;)Landroid/content/ServiceConnection;

    move-result-object v3

    .line 454
    const/4 v5, 0x1

    invoke-virtual {v0, v4, v3, v5}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 460
    goto :goto_0

    .line 458
    :catch_0
    move-exception v0

    .line 459
    const-string v0, "Couldn\'t find the crash helper class"

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 462
    :goto_0
    iget-object v0, v1, Lorg/mozilla/gecko/crashhelper/CrashHelper$Pipes;->mBreakpadClient:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v0}, Landroid/os/ParcelFileDescriptor;->detachFd()I

    move-result v0

    iget-object v1, v1, Lorg/mozilla/gecko/crashhelper/CrashHelper$Pipes;->mClient:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v1}, Landroid/os/ParcelFileDescriptor;->detachFd()I

    move-result v1

    filled-new-array {v0, v1}, [I

    move-result-object v0

    return-object v0
.end method

.method private toAndroidOrientation(I)I
    .locals 2

    .line 1091
    sget-object v0, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->PORTRAIT_PRIMARY:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    iget-short v0, v0, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->value:S

    const/4 v1, 0x1

    if-ne p1, v0, :cond_0

    .line 1092
    return v1

    .line 1093
    :cond_0
    sget-object v0, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->PORTRAIT_SECONDARY:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    iget-short v0, v0, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->value:S

    if-ne p1, v0, :cond_1

    .line 1094
    const/16 p1, 0x9

    return p1

    .line 1095
    :cond_1
    sget-object v0, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->LANDSCAPE_PRIMARY:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    iget-short v0, v0, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->value:S

    if-ne p1, v0, :cond_2

    .line 1096
    const/4 p1, 0x0

    return p1

    .line 1097
    :cond_2
    sget-object v0, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->LANDSCAPE_SECONDARY:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    iget-short v0, v0, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->value:S

    if-ne p1, v0, :cond_3

    .line 1098
    const/16 p1, 0x8

    return p1

    .line 1099
    :cond_3
    sget-object v0, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->DEFAULT:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    iget-short v0, v0, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->value:S

    if-ne p1, v0, :cond_4

    .line 1100
    const/4 p1, -0x1

    return p1

    .line 1101
    :cond_4
    sget-object v0, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->PORTRAIT:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    iget-short v0, v0, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->value:S

    if-ne p1, v0, :cond_5

    .line 1102
    const/4 p1, 0x7

    return p1

    .line 1103
    :cond_5
    sget-object v0, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->LANDSCAPE:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    iget-short v0, v0, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->value:S

    if-ne p1, v0, :cond_6

    .line 1104
    const/4 p1, 0x6

    return p1

    .line 1105
    :cond_6
    sget-object v0, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->ANY:Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    iget-short v0, v0, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->value:S

    if-ne p1, v0, :cond_7

    .line 1106
    const/16 p1, 0xa

    return p1

    .line 1108
    :cond_7
    return v1
.end method

.method private unlockScreenOrientation()V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 1143
    new-instance v0, Lorg/mozilla/geckoview/GeckoRuntime$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/GeckoRuntime$$ExternalSyntheticLambda6;-><init>(Lorg/mozilla/geckoview/GeckoRuntime;)V

    invoke-static {v0}, Lorg/mozilla/gecko/util/ThreadUtils;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1151
    return-void
.end method


# virtual methods
.method public appendAppNotesToCrashReport(Ljava/lang/String;)V
    .locals 4

    .line 1222
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1223
    sget-object v1, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {v1}, Lorg/mozilla/gecko/GeckoThread;->isStateAtLeast(Lorg/mozilla/gecko/GeckoThread$State;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1224
    invoke-static {v0}, Lorg/mozilla/gecko/GeckoAppShell;->nativeAppendAppNotesToCrashReport(Ljava/lang/String;)V

    goto :goto_0

    .line 1226
    :cond_0
    sget-object v1, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    const-class v2, Lorg/mozilla/gecko/GeckoAppShell;

    const-class v3, Ljava/lang/String;

    filled-new-array {v3, v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v3, "nativeAppendAppNotesToCrashReport"

    invoke-static {v1, v2, v3, v0}, Lorg/mozilla/gecko/GeckoThread;->queueNativeCallUntil(Lorg/mozilla/gecko/GeckoThread$State;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1234
    :goto_0
    invoke-static {p1}, Lorg/mozilla/gecko/GeckoAppShell;->appendAppNotesToCrashReport(Ljava/lang/String;)V

    .line 1235
    return-void
.end method

.method public attachTo(Landroid/content/Context;)V
    .locals 1

    .line 325
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 329
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    .line 330
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 331
    invoke-static {p1}, Lorg/mozilla/gecko/GeckoAppShell;->setApplicationContext(Landroid/content/Context;)V

    .line 333
    :cond_0
    return-void
.end method

.method public configurationChanged(Landroid/content/res/Configuration;)V
    .locals 1

    .line 1052
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 1053
    invoke-static {}, Lorg/mozilla/gecko/GeckoSystemStateListener;->getInstance()Lorg/mozilla/gecko/GeckoSystemStateListener;

    move-result-object v0

    iget p1, p1, Landroid/content/res/Configuration;->uiMode:I

    invoke-virtual {v0, p1}, Lorg/mozilla/gecko/GeckoSystemStateListener;->updateNightMode(I)V

    .line 1054
    return-void
.end method

.method public describeContents()I
    .locals 1

    .line 1240
    const/4 v0, 0x0

    return v0
.end method

.method public getActivityDelegate()Lorg/mozilla/geckoview/GeckoRuntime$ActivityDelegate;
    .locals 1

    .line 991
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 992
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mActivityDelegate:Lorg/mozilla/geckoview/GeckoRuntime$ActivityDelegate;

    return-object v0
.end method

.method public getAutocompleteStorageDelegate()Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;
    .locals 1

    .line 780
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 781
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mAutocompleteStorageProxy:Lorg/mozilla/geckoview/Autocomplete$StorageProxy;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->getDelegate()Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;

    move-result-object v0

    return-object v0
.end method

.method public getContentBlockingController()Lorg/mozilla/geckoview/ContentBlockingController;
    .locals 1

    .line 679
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mContentBlockingController:Lorg/mozilla/geckoview/ContentBlockingController;

    return-object v0
.end method

.method public getCrashPullDelegate()Lorg/mozilla/geckoview/CrashPullController$Delegate;
    .locals 1

    .line 803
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 804
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mCrashPullProxy:Lorg/mozilla/geckoview/CrashPullController$CrashPullProxy;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/CrashPullController$CrashPullProxy;->getDelegate()Lorg/mozilla/geckoview/CrashPullController$Delegate;

    move-result-object v0

    return-object v0
.end method

.method public getDelegate()Lorg/mozilla/geckoview/GeckoRuntime$Delegate;
    .locals 1

    .line 756
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mDelegate:Lorg/mozilla/geckoview/GeckoRuntime$Delegate;

    return-object v0
.end method

.method public getIPProtectionController()Lorg/mozilla/geckoview/IPProtectionController;
    .locals 1

    .line 1195
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 1197
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mIPProtectionController:Lorg/mozilla/geckoview/IPProtectionController;

    if-nez v0, :cond_0

    .line 1198
    new-instance v0, Lorg/mozilla/geckoview/IPProtectionController;

    invoke-direct {v0}, Lorg/mozilla/geckoview/IPProtectionController;-><init>()V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mIPProtectionController:Lorg/mozilla/geckoview/IPProtectionController;

    .line 1201
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mIPProtectionController:Lorg/mozilla/geckoview/IPProtectionController;

    return-object v0
.end method

.method public getOrientationController()Lorg/mozilla/geckoview/OrientationController;
    .locals 1

    .line 1076
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 1078
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mOrientationController:Lorg/mozilla/geckoview/OrientationController;

    if-nez v0, :cond_0

    .line 1079
    new-instance v0, Lorg/mozilla/geckoview/OrientationController;

    invoke-direct {v0}, Lorg/mozilla/geckoview/OrientationController;-><init>()V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mOrientationController:Lorg/mozilla/geckoview/OrientationController;

    .line 1081
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mOrientationController:Lorg/mozilla/geckoview/OrientationController;

    return-object v0
.end method

.method public getPreferencesObserverDelegate()Lorg/mozilla/geckoview/GeckoPreferenceController$Observer$Delegate;
    .locals 1

    .line 848
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mPreferencesObserverDelegate:Lorg/mozilla/geckoview/GeckoPreferenceController$Observer$Delegate;

    return-object v0
.end method

.method public getServiceWorkerDelegate()Lorg/mozilla/geckoview/GeckoRuntime$ServiceWorkerDelegate;
    .locals 1

    .line 872
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mServiceWorkerDelegate:Lorg/mozilla/geckoview/GeckoRuntime$ServiceWorkerDelegate;

    return-object v0
.end method

.method public getSettings()Lorg/mozilla/geckoview/GeckoRuntimeSettings;
    .locals 1

    .line 1035
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mSettings:Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    return-object v0
.end method

.method public getStorageController()Lorg/mozilla/geckoview/StorageController;
    .locals 1

    .line 1161
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 1163
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mStorageController:Lorg/mozilla/geckoview/StorageController;

    if-nez v0, :cond_0

    .line 1164
    new-instance v0, Lorg/mozilla/geckoview/StorageController;

    invoke-direct {v0}, Lorg/mozilla/geckoview/StorageController;-><init>()V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mStorageController:Lorg/mozilla/geckoview/StorageController;

    .line 1166
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mStorageController:Lorg/mozilla/geckoview/StorageController;

    return-object v0
.end method

.method public getWebExtensionController()Lorg/mozilla/geckoview/WebExtensionController;
    .locals 1

    .line 669
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mWebExtensionController:Lorg/mozilla/geckoview/WebExtensionController;

    return-object v0
.end method

.method public getWebNotificationDelegate()Lorg/mozilla/geckoview/WebNotificationDelegate;
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 913
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mNotificationDelegate:Lorg/mozilla/geckoview/WebNotificationDelegate;

    return-object v0
.end method

.method public getWebPushController()Lorg/mozilla/geckoview/WebPushController;
    .locals 1

    .line 1177
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 1179
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mPushController:Lorg/mozilla/geckoview/WebPushController;

    if-nez v0, :cond_0

    .line 1180
    new-instance v0, Lorg/mozilla/geckoview/WebPushController;

    invoke-direct {v0}, Lorg/mozilla/geckoview/WebPushController;-><init>()V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mPushController:Lorg/mozilla/geckoview/WebPushController;

    .line 1183
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mPushController:Lorg/mozilla/geckoview/WebPushController;

    return-object v0
.end method

.method init(Landroid/content/Context;Lorg/mozilla/geckoview/GeckoRuntimeSettings;)Z
    .locals 11

    .line 470
    nop

    .line 472
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getPauseForDebuggerEnabled()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 473
    move v0, v1

    goto :goto_0

    .line 472
    :cond_0
    move v0, v2

    .line 476
    :goto_0
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getLowMemoryDetection()Z

    move-result v3

    if-nez v3, :cond_1

    .line 477
    or-int/lit8 v0, v0, 0x8

    .line 480
    :cond_1
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getCrashHandler()Ljava/lang/Class;

    move-result-object v3

    .line 481
    if-eqz v3, :cond_3

    .line 483
    nop

    .line 484
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    new-instance v5, Landroid/content/ComponentName;

    invoke-direct {v5, p1, v3}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v4, v5, v2}, Landroid/content/pm/PackageManager;->getServiceInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ServiceInfo;

    move-result-object v3

    .line 485
    iget-object v3, v3, Landroid/content/pm/ServiceInfo;->processName:Ljava/lang/String;

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoRuntime;->getProcessName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    .line 490
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v3

    iget-object v4, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mEventListener:Lorg/mozilla/gecko/util/BundleEventListener;

    const-string v5, "GeckoView:ChildCrashReport"

    filled-new-array {v5}, [Ljava/lang/String;

    move-result-object v5

    .line 491
    invoke-virtual {v3, v4, v5}, Lorg/mozilla/gecko/EventDispatcher;->registerUiThreadListener(Lorg/mozilla/gecko/util/BundleEventListener;[Ljava/lang/String;)V

    .line 493
    or-int/lit8 v0, v0, 0x4

    .line 496
    goto :goto_1

    .line 486
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Crash handler service must run in a separate process"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 494
    :catch_0
    move-exception p1

    .line 495
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Crash handler must be registered as a service"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 499
    :cond_3
    :goto_1
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getUseMaxScreenDepth()Z

    move-result v3

    invoke-static {v3}, Lorg/mozilla/gecko/GeckoAppShell;->useMaxScreenDepth(Z)V

    .line 500
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getDisplayDensityOverride()Ljava/lang/Float;

    move-result-object v3

    invoke-static {v3}, Lorg/mozilla/gecko/GeckoAppShell;->setDisplayDensityOverride(Ljava/lang/Float;)V

    .line 501
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getDisplayDpiOverride()Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v3}, Lorg/mozilla/gecko/GeckoAppShell;->setDisplayDpiOverride(Ljava/lang/Integer;)V

    .line 502
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getScreenSizeOverride()Landroid/graphics/Rect;

    move-result-object v3

    invoke-static {v3}, Lorg/mozilla/gecko/GeckoAppShell;->setScreenSizeOverride(Landroid/graphics/Rect;)V

    .line 503
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getCrashHandler()Ljava/lang/Class;

    move-result-object v3

    invoke-static {v3}, Lorg/mozilla/gecko/GeckoAppShell;->setCrashHandlerService(Ljava/lang/Class;)V

    .line 504
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getProguardUuid()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lorg/mozilla/gecko/GeckoJavaSampler;->setProguardUuid(Ljava/lang/String;)V

    .line 505
    invoke-static {}, Lorg/mozilla/geckoview/GeckoFontScaleListener;->getInstance()Lorg/mozilla/geckoview/GeckoFontScaleListener;

    move-result-object v3

    invoke-virtual {v3, p1, p2}, Lorg/mozilla/geckoview/GeckoFontScaleListener;->attachToContext(Landroid/content/Context;Lorg/mozilla/geckoview/GeckoRuntimeSettings;)V

    .line 507
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getExtras()Landroid/os/Bundle;

    move-result-object v3

    .line 508
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getArguments()[Ljava/lang/String;

    move-result-object v4

    .line 509
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getPrefsMap()Ljava/util/Map;

    move-result-object v5

    .line 512
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getConfigFilePath()Ljava/lang/String;

    move-result-object v6

    .line 513
    if-nez v6, :cond_5

    .line 517
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoRuntime;->isApplicationDebuggable(Landroid/content/Context;)Z

    move-result v7

    if-nez v7, :cond_4

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoRuntime;->isApplicationCurrentDebugApp(Landroid/content/Context;)Z

    move-result v7

    if-eqz v7, :cond_5

    .line 518
    :cond_4
    nop

    .line 519
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v6

    iget-object v6, v6, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    const-string v7, "/data/local/tmp/%s-geckoview-config.yaml"

    invoke-static {v7, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    .line 523
    :cond_5
    const-string v7, "GeckoRuntime"

    if-eqz v6, :cond_6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_6

    .line 525
    :try_start_1
    new-instance v8, Ljava/io/File;

    invoke-direct {v8, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v8}, Lorg/mozilla/gecko/util/DebugConfig;->fromFile(Ljava/io/File;)Lorg/mozilla/gecko/util/DebugConfig;

    move-result-object v8

    .line 526
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Adding debug configuration from: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v7, v9}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 527
    invoke-virtual {v8, v5}, Lorg/mozilla/gecko/util/DebugConfig;->mergeIntoPrefs(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v5

    .line 528
    invoke-virtual {v8, v4}, Lorg/mozilla/gecko/util/DebugConfig;->mergeIntoArgs([Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 529
    invoke-virtual {v8, v3}, Lorg/mozilla/gecko/util/DebugConfig;->mergeIntoExtras(Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v3
    :try_end_1
    .catch Lorg/mozilla/gecko/util/DebugConfig$ConfigException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    .line 532
    :catch_1
    move-exception v6

    goto :goto_3

    .line 530
    :catch_2
    move-exception v8

    .line 531
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Failed to add debug configuration from: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v7, v6, v8}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 533
    :goto_2
    nop

    .line 536
    :cond_6
    :goto_3
    invoke-static {}, Lorg/mozilla/gecko/process/GeckoProcessManager;->getInstance()Lorg/mozilla/gecko/process/GeckoProcessManager;

    move-result-object v6

    .line 539
    invoke-static {v3}, Lorg/mozilla/gecko/GeckoThread;->getEnvFromExtras(Landroid/os/Bundle;)Ljava/util/ArrayList;

    move-result-object v8

    .line 540
    const-string v9, "MOZ_ANDROID_CONTENT_SERVICE_ISOLATED_PROCESS=1"

    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_7

    .line 541
    const-string v8, "Enabling isolated process mode for content service processes at force"

    invoke-static {v7, v8}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 542
    invoke-virtual {v6, v1}, Lorg/mozilla/gecko/process/GeckoProcessManager;->setIsolatedProcessEnabled(Z)V

    goto :goto_4

    .line 544
    :cond_7
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getIsolatedProcessEnabled()Z

    move-result v8

    invoke-virtual {v6, v8}, Lorg/mozilla/gecko/process/GeckoProcessManager;->setIsolatedProcessEnabled(Z)V

    .line 547
    :goto_4
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getAppZygoteProcessEnabled()Z

    move-result v8

    invoke-virtual {v6, v8}, Lorg/mozilla/gecko/process/GeckoProcessManager;->setAppZygoteEnabled(Z)V

    .line 549
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoRuntime;->startCrashHelper()[I

    move-result-object v6

    .line 552
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread$InitInfo;->builder()Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;

    move-result-object v8

    .line 553
    invoke-virtual {v8, v4}, Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;->args([Ljava/lang/String;)Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;

    move-result-object v4

    .line 554
    invoke-virtual {v4, v3}, Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;->extras(Landroid/os/Bundle;)Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;

    move-result-object v4

    .line 555
    invoke-virtual {v4, v0}, Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;->flags(I)Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;

    move-result-object v0

    .line 556
    invoke-virtual {v0, v5}, Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;->prefs(Ljava/util/Map;)Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;

    move-result-object v0

    .line 557
    if-eqz v3, :cond_8

    const-string v4, "out_file"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_5

    :cond_8
    const/4 v3, 0x0

    :goto_5
    invoke-virtual {v0, v3}, Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;->outFilePath(Ljava/lang/String;)Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;

    move-result-object v0

    .line 558
    invoke-virtual {v0, v6}, Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;->fds([I)Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;

    move-result-object v0

    .line 559
    invoke-virtual {v0}, Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;->build()Lorg/mozilla/gecko/GeckoThread$InitInfo;

    move-result-object v0

    .line 561
    iget-boolean v3, v0, Lorg/mozilla/gecko/GeckoThread$InitInfo;->xpcshell:Z

    if-eqz v3, :cond_a

    .line 563
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    const-string v3, "org.mozilla.geckoview.test_runner"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_9

    goto :goto_6

    .line 564
    :cond_9
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Only the test app can run -xpcshell."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 567
    :cond_a
    :goto_6
    iget-boolean p1, v0, Lorg/mozilla/gecko/GeckoThread$InitInfo;->xpcshell:Z

    if-eqz p1, :cond_b

    .line 569
    const/16 p1, 0x28

    invoke-virtual {p2, p1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->setProcessCount(I)Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 572
    :cond_b
    invoke-static {v0}, Lorg/mozilla/gecko/GeckoThread;->init(Lorg/mozilla/gecko/GeckoThread$InitInfo;)Z

    move-result p1

    if-nez p1, :cond_c

    .line 573
    const-string p1, "init failed (could not initiate GeckoThread)"

    invoke-static {v7, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 574
    return v2

    .line 577
    :cond_c
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->launch()Z

    move-result p1

    if-nez p1, :cond_d

    .line 578
    const-string p1, "init failed (GeckoThread already launched)"

    invoke-static {v7, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 579
    return v2

    .line 582
    :cond_d
    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mSettings:Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 585
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p1

    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mEventListener:Lorg/mozilla/gecko/util/BundleEventListener;

    const-string v0, "GeckoView:ServiceWorkerOpenWindow"

    const-string v2, "GeckoView:GeckoPreferences:Change"

    const-string v3, "Gecko:Exited"

    const-string v4, "GeckoView:Test:NewTab"

    filled-new-array {v3, v4, v0, v2}, [Ljava/lang/String;

    move-result-object v0

    .line 586
    invoke-virtual {p1, p2, v0}, Lorg/mozilla/gecko/EventDispatcher;->registerUiThreadListener(Lorg/mozilla/gecko/util/BundleEventListener;[Ljava/lang/String;)V

    .line 594
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mSettings:Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    invoke-virtual {p1, p0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->attachTo(Lorg/mozilla/geckoview/GeckoRuntime;)V

    .line 597
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string p2, "clipboard"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 600
    invoke-static {}, Landroidx/lifecycle/ProcessLifecycleOwner;->get()Landroidx/lifecycle/LifecycleOwner;

    move-result-object p1

    invoke-interface {p1}, Landroidx/lifecycle/LifecycleOwner;->getLifecycle()Landroidx/lifecycle/Lifecycle;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/GeckoRuntime$LifecycleListener;

    invoke-direct {p2, p0}, Lorg/mozilla/geckoview/GeckoRuntime$LifecycleListener;-><init>(Lorg/mozilla/geckoview/GeckoRuntime;)V

    invoke-virtual {p1, p2}, Landroidx/lifecycle/Lifecycle;->addObserver(Landroidx/lifecycle/LifecycleObserver;)V

    .line 603
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mScreenChangeListener:Lorg/mozilla/gecko/GeckoScreenChangeListener;

    if-eqz p1, :cond_e

    .line 604
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mScreenChangeListener:Lorg/mozilla/gecko/GeckoScreenChangeListener;

    invoke-virtual {p1}, Lorg/mozilla/gecko/GeckoScreenChangeListener;->enable()V

    .line 608
    :cond_e
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->maybeInitScreen()V

    .line 610
    nop

    .line 611
    invoke-static {}, Lorg/mozilla/geckoview/ProfilerController;->getProfilerTime()Ljava/lang/Double;

    move-result-object p1

    .line 610
    const-string p2, "GeckoView Initialization START"

    invoke-static {p2, p1}, Lorg/mozilla/geckoview/ProfilerController;->addMarker(Ljava/lang/String;Ljava/lang/Double;)V

    .line 612
    return v1
.end method

.method public isInteractiveWidgetDefaultResizesVisual()Z
    .locals 1

    .line 1287
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->JNI_READY:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {v0}, Lorg/mozilla/gecko/GeckoThread;->isStateAtLeast(Lorg/mozilla/gecko/GeckoThread$State;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1288
    const/4 v0, 0x0

    return v0

    .line 1290
    :cond_0
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->isInteractiveWidgetDefaultResizesVisual()Z

    move-result v0

    return v0
.end method

.method public notifyTelemetryPrefChanged(Z)V
    .locals 1

    .line 1211
    nop

    .line 1212
    if-eqz p1, :cond_0

    const-string p1, "enabled"

    goto :goto_0

    :cond_0
    const-string p1, "disabled"

    .line 1211
    :goto_0
    const-string v0, "mobile-telemetry-pref-changed"

    invoke-static {v0, p1}, Lorg/mozilla/gecko/GeckoAppShell;->notifyObservers(Ljava/lang/String;Ljava/lang/String;)V

    .line 1213
    return-void
.end method

.method public orientationChanged()V
    .locals 1

    .line 1041
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 1042
    invoke-static {}, Lorg/mozilla/gecko/GeckoScreenOrientation;->getInstance()Lorg/mozilla/gecko/GeckoScreenOrientation;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/gecko/GeckoScreenOrientation;->update()Z

    .line 1043
    return-void
.end method

.method public orientationChanged(I)V
    .locals 1

    .line 1064
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 1065
    invoke-static {}, Lorg/mozilla/gecko/GeckoScreenOrientation;->getInstance()Lorg/mozilla/gecko/GeckoScreenOrientation;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/mozilla/gecko/GeckoScreenOrientation;->update(I)Z

    .line 1066
    return-void
.end method

.method public readFromParcel(Landroid/os/Parcel;)V
    .locals 2

    .line 1257
    nop

    .line 1259
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const-class v1, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 1258
    invoke-static {p1, v0, v1}, Landroidx/core/os/ParcelCompat;->readParcelable(Landroid/os/Parcel;Ljava/lang/ClassLoader;Ljava/lang/Class;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mSettings:Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 1260
    return-void
.end method

.method public setActivityDelegate(Lorg/mozilla/geckoview/GeckoRuntime$ActivityDelegate;)V
    .locals 0

    .line 980
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 981
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mActivityDelegate:Lorg/mozilla/geckoview/GeckoRuntime$ActivityDelegate;

    .line 982
    return-void
.end method

.method public setAutocompleteStorageDelegate(Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;)V
    .locals 1

    .line 769
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 770
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mAutocompleteStorageProxy:Lorg/mozilla/geckoview/Autocomplete$StorageProxy;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->setDelegate(Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;)V

    .line 771
    return-void
.end method

.method public setCrashPullDelegate(Lorg/mozilla/geckoview/CrashPullController$Delegate;)V
    .locals 1

    .line 792
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 793
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mCrashPullProxy:Lorg/mozilla/geckoview/CrashPullController$CrashPullProxy;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/CrashPullController$CrashPullProxy;->setDelegate(Lorg/mozilla/geckoview/CrashPullController$Delegate;)V

    .line 794
    return-void
.end method

.method setDefaultPrefs(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 629
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    const-string v1, "GeckoView:SetDefaultPrefs"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 630
    return-void
.end method

.method public setDelegate(Lorg/mozilla/geckoview/GeckoRuntime$Delegate;)V
    .locals 0

    .line 745
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 746
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mDelegate:Lorg/mozilla/geckoview/GeckoRuntime$Delegate;

    .line 747
    return-void
.end method

.method public setPreferencesObserverDelegate(Lorg/mozilla/geckoview/GeckoPreferenceController$Observer$Delegate;)V
    .locals 0

    .line 836
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mPreferencesObserverDelegate:Lorg/mozilla/geckoview/GeckoPreferenceController$Observer$Delegate;

    .line 837
    return-void
.end method

.method public setServiceWorkerDelegate(Lorg/mozilla/geckoview/GeckoRuntime$ServiceWorkerDelegate;)V
    .locals 0

    .line 861
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mServiceWorkerDelegate:Lorg/mozilla/geckoview/GeckoRuntime$ServiceWorkerDelegate;

    .line 862
    return-void
.end method

.method public setWebNotificationDelegate(Lorg/mozilla/geckoview/WebNotificationDelegate;)V
    .locals 0

    .line 884
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mNotificationDelegate:Lorg/mozilla/geckoview/WebNotificationDelegate;

    .line 885
    return-void
.end method

.method public shutdown()V
    .locals 1

    .line 719
    invoke-static {}, Lorg/mozilla/gecko/GeckoSystemStateListener;->getInstance()Lorg/mozilla/gecko/GeckoSystemStateListener;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/gecko/GeckoSystemStateListener;->shutdown()V

    .line 721
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mScreenChangeListener:Lorg/mozilla/gecko/GeckoScreenChangeListener;

    if-eqz v0, :cond_0

    .line 722
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mScreenChangeListener:Lorg/mozilla/gecko/GeckoScreenChangeListener;

    invoke-virtual {v0}, Lorg/mozilla/gecko/GeckoScreenChangeListener;->disable()V

    .line 725
    :cond_0
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->forceQuit()V

    .line 726
    return-void
.end method

.method startActivityForResult(Landroid/app/PendingIntent;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/PendingIntent;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Landroid/content/Intent;",
            ">;"
        }
    .end annotation

    .line 997
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->isOnUiThread()Z

    move-result v0

    if-nez v0, :cond_0

    .line 999
    new-instance v0, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 1001
    new-instance v1, Lorg/mozilla/geckoview/GeckoRuntime$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, v0}, Lorg/mozilla/geckoview/GeckoRuntime$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/geckoview/GeckoRuntime;Landroid/app/PendingIntent;Lorg/mozilla/geckoview/GeckoResult;)V

    invoke-static {v1}, Lorg/mozilla/gecko/util/ThreadUtils;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1012
    return-object v0

    .line 1015
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mActivityDelegate:Lorg/mozilla/geckoview/GeckoRuntime$ActivityDelegate;

    if-nez v0, :cond_1

    .line 1016
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "No delegate attached"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1

    .line 1020
    :cond_1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mActivityDelegate:Lorg/mozilla/geckoview/GeckoRuntime$ActivityDelegate;

    invoke-interface {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntime$ActivityDelegate;->onStartActivityForResult(Landroid/app/PendingIntent;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 1021
    if-nez p1, :cond_2

    .line 1022
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "No result"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 1025
    :cond_2
    return-object p1
.end method

.method textScaleFactor()F
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 889
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntime;->getSettings()Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getFontSizeFactor()F

    move-result v0

    return v0
.end method

.method usesDarkTheme()Z
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 894
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntime;->getSettings()Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getPreferredColorScheme()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    .line 901
    :pswitch_0
    const/4 v0, 0x0

    return v0

    .line 898
    :pswitch_1
    const/4 v0, 0x1

    return v0

    .line 896
    :pswitch_2
    invoke-static {}, Lorg/mozilla/gecko/GeckoSystemStateListener;->getInstance()Lorg/mozilla/gecko/GeckoSystemStateListener;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/gecko/GeckoSystemStateListener;->isNightMode()Z

    move-result v0

    return v0

    :pswitch_data_0
    .packed-switch -0x1
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public warmUp()V
    .locals 5

    .line 653
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 654
    sget-boolean v0, Lorg/mozilla/geckoview/GeckoRuntime;->sHasWarmedUpChildProcesses:Z

    if-eqz v0, :cond_0

    .line 655
    return-void

    .line 658
    :cond_0
    invoke-static {}, Lorg/mozilla/gecko/process/GeckoProcessManager;->getInstance()Lorg/mozilla/gecko/process/GeckoProcessManager;

    move-result-object v0

    const/4 v1, 0x1

    new-array v2, v1, [Lorg/mozilla/gecko/process/GeckoProcessType;

    const/4 v3, 0x0

    sget-object v4, Lorg/mozilla/gecko/process/GeckoProcessType;->CONTENT:Lorg/mozilla/gecko/process/GeckoProcessType;

    aput-object v4, v2, v3

    invoke-virtual {v0, v2}, Lorg/mozilla/gecko/process/GeckoProcessManager;->preload([Lorg/mozilla/gecko/process/GeckoProcessType;)V

    .line 659
    sput-boolean v1, Lorg/mozilla/geckoview/GeckoRuntime;->sHasWarmedUpChildProcesses:Z

    .line 660
    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 1

    .line 1246
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime;->mSettings:Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 1247
    return-void
.end method
