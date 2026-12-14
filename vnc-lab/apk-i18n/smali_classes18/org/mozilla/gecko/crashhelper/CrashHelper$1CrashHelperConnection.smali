.class Lorg/mozilla/gecko/crashhelper/CrashHelper$1CrashHelperConnection;
.super Ljava/lang/Object;
.source "CrashHelper.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/gecko/crashhelper/CrashHelper;->createConnection(Landroid/os/ParcelFileDescriptor;Ljava/lang/String;Landroid/os/ParcelFileDescriptor;)Landroid/content/ServiceConnection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "CrashHelperConnection"
.end annotation


# instance fields
.field mBreakpadFd:Landroid/os/ParcelFileDescriptor;

.field mMinidumpPath:Ljava/lang/String;

.field mServerFd:Landroid/os/ParcelFileDescriptor;


# direct methods
.method public constructor <init>(Landroid/os/ParcelFileDescriptor;Ljava/lang/String;Landroid/os/ParcelFileDescriptor;)V
    .locals 0

    .line 82
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 83
    iput-object p1, p0, Lorg/mozilla/gecko/crashhelper/CrashHelper$1CrashHelperConnection;->mBreakpadFd:Landroid/os/ParcelFileDescriptor;

    .line 84
    iput-object p2, p0, Lorg/mozilla/gecko/crashhelper/CrashHelper$1CrashHelperConnection;->mMinidumpPath:Ljava/lang/String;

    .line 85
    iput-object p3, p0, Lorg/mozilla/gecko/crashhelper/CrashHelper$1CrashHelperConnection;->mServerFd:Landroid/os/ParcelFileDescriptor;

    .line 86
    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 5

    .line 90
    const-string p1, "Could not close the crash helper IPC endpoints"

    const-string v0, "GeckoCrashHelper"

    invoke-static {}, Lorg/mozilla/gecko/crashhelper/CrashHelper;->-$$Nest$sfgetsDisconnected()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 94
    return-void

    .line 97
    :cond_0
    invoke-static {p2}, Lorg/mozilla/gecko/crashhelper/ICrashHelper$Stub;->asInterface(Landroid/os/IBinder;)Lorg/mozilla/gecko/crashhelper/ICrashHelper;

    move-result-object p2

    .line 99
    :try_start_0
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v1

    iget-object v2, p0, Lorg/mozilla/gecko/crashhelper/CrashHelper$1CrashHelperConnection;->mBreakpadFd:Landroid/os/ParcelFileDescriptor;

    iget-object v3, p0, Lorg/mozilla/gecko/crashhelper/CrashHelper$1CrashHelperConnection;->mMinidumpPath:Ljava/lang/String;

    iget-object v4, p0, Lorg/mozilla/gecko/crashhelper/CrashHelper$1CrashHelperConnection;->mServerFd:Landroid/os/ParcelFileDescriptor;

    invoke-interface {p2, v1, v2, v3, v4}, Lorg/mozilla/gecko/crashhelper/ICrashHelper;->start(ILandroid/os/ParcelFileDescriptor;Ljava/lang/String;Landroid/os/ParcelFileDescriptor;)Z
    :try_end_0
    .catch Landroid/os/DeadObjectException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 113
    :try_start_1
    iget-object p2, p0, Lorg/mozilla/gecko/crashhelper/CrashHelper$1CrashHelperConnection;->mBreakpadFd:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {p2}, Landroid/os/ParcelFileDescriptor;->close()V

    .line 114
    iget-object p2, p0, Lorg/mozilla/gecko/crashhelper/CrashHelper$1CrashHelperConnection;->mServerFd:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {p2}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_2

    goto :goto_0

    .line 112
    :catchall_0
    move-exception p2

    goto :goto_2

    .line 105
    :catch_0
    move-exception p2

    .line 106
    :try_start_2
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    .line 100
    :catch_1
    move-exception p2

    .line 104
    const-string p2, "The crash helper process died before we could start the service"

    invoke-static {v0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 113
    :try_start_3
    iget-object p2, p0, Lorg/mozilla/gecko/crashhelper/CrashHelper$1CrashHelperConnection;->mBreakpadFd:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {p2}, Landroid/os/ParcelFileDescriptor;->close()V

    .line 114
    iget-object p2, p0, Lorg/mozilla/gecko/crashhelper/CrashHelper$1CrashHelperConnection;->mServerFd:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {p2}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2

    .line 117
    :goto_0
    goto :goto_1

    .line 115
    :catch_2
    move-exception p2

    .line 116
    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 118
    nop

    .line 119
    :goto_1
    return-void

    .line 113
    :goto_2
    :try_start_4
    iget-object v1, p0, Lorg/mozilla/gecko/crashhelper/CrashHelper$1CrashHelperConnection;->mBreakpadFd:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v1}, Landroid/os/ParcelFileDescriptor;->close()V

    .line 114
    iget-object v1, p0, Lorg/mozilla/gecko/crashhelper/CrashHelper$1CrashHelperConnection;->mServerFd:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v1}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_3

    .line 117
    goto :goto_3

    .line 115
    :catch_3
    move-exception v1

    .line 116
    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 118
    :goto_3
    throw p2
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 0

    .line 123
    const/4 p1, 0x1

    invoke-static {p1}, Lorg/mozilla/gecko/crashhelper/CrashHelper;->-$$Nest$sfputsDisconnected(Z)V

    .line 124
    return-void
.end method
