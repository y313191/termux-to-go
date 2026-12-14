.class public final Lorg/mozilla/gecko/crashhelper/CrashHelper;
.super Landroid/app/Service;
.source "CrashHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/crashhelper/CrashHelper$CrashHelperBinder;,
        Lorg/mozilla/gecko/crashhelper/CrashHelper$Pipes;
    }
.end annotation


# static fields
.field private static final DEBUG:Z = false

.field private static final LOGTAG:Ljava/lang/String; = "GeckoCrashHelper"

.field private static sDisconnected:Z

.field private static sNativeLibLoaded:Z


# instance fields
.field private final mBinder:Landroid/os/Binder;


# direct methods
.method static bridge synthetic -$$Nest$sfgetsDisconnected()Z
    .locals 1

    sget-boolean v0, Lorg/mozilla/gecko/crashhelper/CrashHelper;->sDisconnected:Z

    return v0
.end method

.method static bridge synthetic -$$Nest$sfputsDisconnected(Z)V
    .locals 0

    sput-boolean p0, Lorg/mozilla/gecko/crashhelper/CrashHelper;->sDisconnected:Z

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 31
    const/4 v0, 0x0

    sput-boolean v0, Lorg/mozilla/gecko/crashhelper/CrashHelper;->sDisconnected:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 26
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 33
    new-instance v0, Lorg/mozilla/gecko/crashhelper/CrashHelper$CrashHelperBinder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/crashhelper/CrashHelper$CrashHelperBinder;-><init>(Lorg/mozilla/gecko/crashhelper/CrashHelper$CrashHelperBinder-IA;)V

    iput-object v0, p0, Lorg/mozilla/gecko/crashhelper/CrashHelper;->mBinder:Landroid/os/Binder;

    return-void
.end method

.method protected static native crash_generator(Ljava/lang/String;IILjava/lang/String;I)V
.end method

.method public static createConnection(Landroid/os/ParcelFileDescriptor;Ljava/lang/String;Landroid/os/ParcelFileDescriptor;)Landroid/content/ServiceConnection;
    .locals 1

    .line 131
    new-instance v0, Lorg/mozilla/gecko/crashhelper/CrashHelper$1CrashHelperConnection;

    invoke-direct {v0, p0, p1, p2}, Lorg/mozilla/gecko/crashhelper/CrashHelper$1CrashHelperConnection;-><init>(Landroid/os/ParcelFileDescriptor;Ljava/lang/String;Landroid/os/ParcelFileDescriptor;)V

    return-object v0
.end method

.method public static createCrashHelperPipes()Lorg/mozilla/gecko/crashhelper/CrashHelper$Pipes;
    .locals 7

    .line 160
    :try_start_0
    new-instance v0, Ljava/io/FileDescriptor;

    invoke-direct {v0}, Ljava/io/FileDescriptor;-><init>()V

    .line 161
    new-instance v1, Ljava/io/FileDescriptor;

    invoke-direct {v1}, Ljava/io/FileDescriptor;-><init>()V

    .line 162
    sget v2, Landroid/system/OsConstants;->AF_UNIX:I

    sget v3, Landroid/system/OsConstants;->SOCK_SEQPACKET:I

    const/4 v4, 0x0

    invoke-static {v2, v3, v4, v0, v1}, Landroid/system/Os;->socketpair(IIILjava/io/FileDescriptor;Ljava/io/FileDescriptor;)V

    .line 168
    sget v2, Landroid/system/OsConstants;->SOL_SOCKET:I

    sget v3, Landroid/system/OsConstants;->SO_PASSCRED:I

    const/4 v5, 0x1

    invoke-static {v1, v2, v3, v5}, Landroid/system/Os;->setsockoptInt(Ljava/io/FileDescriptor;III)V

    .line 170
    new-instance v2, Ljava/io/FileDescriptor;

    invoke-direct {v2}, Ljava/io/FileDescriptor;-><init>()V

    .line 171
    new-instance v3, Ljava/io/FileDescriptor;

    invoke-direct {v3}, Ljava/io/FileDescriptor;-><init>()V

    .line 172
    sget v5, Landroid/system/OsConstants;->AF_UNIX:I

    sget v6, Landroid/system/OsConstants;->SOCK_SEQPACKET:I

    invoke-static {v5, v6, v4, v2, v3}, Landroid/system/Os;->socketpair(IIILjava/io/FileDescriptor;Ljava/io/FileDescriptor;)V

    .line 174
    new-instance v4, Lorg/mozilla/gecko/crashhelper/CrashHelper$Pipes;

    invoke-direct {v4, v0, v1, v2, v3}, Lorg/mozilla/gecko/crashhelper/CrashHelper$Pipes;-><init>(Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;)V

    .line 180
    invoke-static {v0}, Landroid/system/Os;->close(Ljava/io/FileDescriptor;)V

    .line 181
    invoke-static {v1}, Landroid/system/Os;->close(Ljava/io/FileDescriptor;)V

    .line 182
    invoke-static {v2}, Landroid/system/Os;->close(Ljava/io/FileDescriptor;)V

    .line 183
    invoke-static {v3}, Landroid/system/Os;->close(Ljava/io/FileDescriptor;)V
    :try_end_0
    .catch Landroid/system/ErrnoException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 184
    return-object v4

    .line 185
    :catch_0
    move-exception v0

    goto :goto_0

    :catch_1
    move-exception v0

    goto :goto_0

    :catch_2
    move-exception v0

    .line 186
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Could not create the crash helper pipes: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GeckoCrashHelper"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 187
    const/4 v0, 0x0

    return-object v0
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    .line 71
    iget-object p1, p0, Lorg/mozilla/gecko/crashhelper/CrashHelper;->mBinder:Landroid/os/Binder;

    return-object p1
.end method

.method public declared-synchronized onCreate()V
    .locals 1

    monitor-enter p0

    .line 37
    :try_start_0
    sget-boolean v0, Lorg/mozilla/gecko/crashhelper/CrashHelper;->sNativeLibLoaded:Z

    if-nez v0, :cond_0

    .line 38
    const-string v0, "crashhelper"

    invoke-static {p0, v0}, Lorg/mozilla/gecko/mozglue/GeckoLoader;->doLoadLibrary(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Throwable;

    .line 39
    const/4 v0, 0x1

    sput-boolean v0, Lorg/mozilla/gecko/crashhelper/CrashHelper;->sNativeLibLoaded:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 41
    :cond_0
    monitor-exit p0

    return-void

    .line 36
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
