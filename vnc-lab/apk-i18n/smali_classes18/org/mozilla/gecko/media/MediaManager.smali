.class public final Lorg/mozilla/gecko/media/MediaManager;
.super Landroid/app/Service;
.source "MediaManager.java"


# static fields
.field private static final DEBUG:Z = false

.field private static final LOGTAG:Ljava/lang/String; = "GeckoMediaManager"

.field private static sNativeLibLoaded:Z


# instance fields
.field private mBinder:Landroid/os/Binder;

.field private mNumActiveRequests:I


# direct methods
.method static bridge synthetic -$$Nest$fgetmNumActiveRequests(Lorg/mozilla/gecko/media/MediaManager;)I
    .locals 0

    iget p0, p0, Lorg/mozilla/gecko/media/MediaManager;->mNumActiveRequests:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fputmNumActiveRequests(Lorg/mozilla/gecko/media/MediaManager;I)V
    .locals 0

    iput p1, p0, Lorg/mozilla/gecko/media/MediaManager;->mNumActiveRequests:I

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 17
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 21
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/gecko/media/MediaManager;->mNumActiveRequests:I

    .line 23
    new-instance v0, Lorg/mozilla/gecko/media/MediaManager$1;

    invoke-direct {v0, p0}, Lorg/mozilla/gecko/media/MediaManager$1;-><init>(Lorg/mozilla/gecko/media/MediaManager;)V

    iput-object v0, p0, Lorg/mozilla/gecko/media/MediaManager;->mBinder:Landroid/os/Binder;

    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    .line 74
    iget-object p1, p0, Lorg/mozilla/gecko/media/MediaManager;->mBinder:Landroid/os/Binder;

    return-object p1
.end method

.method public declared-synchronized onCreate()V
    .locals 1

    monitor-enter p0

    .line 65
    :try_start_0
    sget-boolean v0, Lorg/mozilla/gecko/media/MediaManager;->sNativeLibLoaded:Z

    if-nez v0, :cond_0

    .line 66
    const-string v0, "mozglue"

    invoke-static {p0, v0}, Lorg/mozilla/gecko/mozglue/GeckoLoader;->doLoadLibrary(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Throwable;

    .line 67
    invoke-static {}, Lorg/mozilla/gecko/mozglue/GeckoLoader;->suppressCrashDialog()V

    .line 68
    const/4 v0, 0x1

    sput-boolean v0, Lorg/mozilla/gecko/media/MediaManager;->sNativeLibLoaded:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 70
    :cond_0
    monitor-exit p0

    return-void

    .line 64
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public onUnbind(Landroid/content/Intent;)Z
    .locals 1

    .line 79
    const-string p1, "Media service has been unbound. Stopping."

    const-string v0, "GeckoMediaManager"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 80
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/MediaManager;->stopSelf()V

    .line 81
    iget p1, p0, Lorg/mozilla/gecko/media/MediaManager;->mNumActiveRequests:I

    if-eqz p1, :cond_0

    .line 83
    const-string p1, "unbound while client still active."

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 84
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result p1

    invoke-static {p1}, Landroid/os/Process;->killProcess(I)V

    .line 86
    :cond_0
    const/4 p1, 0x0

    return p1
.end method
