.class Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;
.super Ljava/lang/Object;
.source "GeckoProcessManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/process/GeckoProcessManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "StartInfo"
.end annotation


# instance fields
.field final childId:I

.field final crashHandler:Ljava/lang/String;

.field final init:Lorg/mozilla/gecko/GeckoThread$InitInfo;

.field final pfds:[Landroid/os/ParcelFileDescriptor;

.field final type:Lorg/mozilla/gecko/process/GeckoProcessType;


# direct methods
.method static bridge synthetic -$$Nest$mcleanup(Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;->cleanup()V

    return-void
.end method

.method private constructor <init>(Lorg/mozilla/gecko/process/GeckoProcessType;ILorg/mozilla/gecko/GeckoThread$InitInfo;)V
    .locals 1

    .line 832
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 833
    iput-object p1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;->type:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 834
    iput p2, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;->childId:I

    .line 835
    iput-object p3, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;->init:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    .line 836
    nop

    .line 837
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getCrashHandlerService()Ljava/lang/Class;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 838
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getCrashHandlerService()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 839
    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;->crashHandler:Ljava/lang/String;

    .line 842
    iget-object p1, p3, Lorg/mozilla/gecko/GeckoThread$InitInfo;->fds:[I

    array-length p1, p1

    new-array p1, p1, [Landroid/os/ParcelFileDescriptor;

    iput-object p1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;->pfds:[Landroid/os/ParcelFileDescriptor;

    .line 843
    const/4 p1, 0x0

    :goto_1
    iget-object p2, p3, Lorg/mozilla/gecko/GeckoThread$InitInfo;->fds:[I

    array-length p2, p2

    if-ge p1, p2, :cond_1

    .line 845
    :try_start_0
    iget-object p2, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;->pfds:[Landroid/os/ParcelFileDescriptor;

    iget-object v0, p3, Lorg/mozilla/gecko/GeckoThread$InitInfo;->fds:[I

    aget v0, v0, p1

    invoke-static {v0}, Landroid/os/ParcelFileDescriptor;->fromFd(I)Landroid/os/ParcelFileDescriptor;

    move-result-object v0

    aput-object v0, p2, p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 848
    nop

    .line 843
    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    .line 846
    :catch_0
    move-exception p1

    .line 847
    new-instance p2, Ljava/lang/RuntimeException;

    invoke-direct {p2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p2

    .line 850
    :cond_1
    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/gecko/process/GeckoProcessType;ILorg/mozilla/gecko/GeckoThread$InitInfo;Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo-IA;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;-><init>(Lorg/mozilla/gecko/process/GeckoProcessType;ILorg/mozilla/gecko/GeckoThread$InitInfo;)V

    return-void
.end method

.method private cleanup()V
    .locals 6

    .line 853
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;->pfds:[Landroid/os/ParcelFileDescriptor;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 855
    :try_start_0
    invoke-virtual {v3}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 858
    goto :goto_1

    .line 856
    :catch_0
    move-exception v3

    .line 857
    const-string v4, "GeckoProcessManager"

    const-string v5, "Failed to close fd"

    invoke-static {v4, v5, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 853
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 860
    :cond_0
    return-void
.end method
