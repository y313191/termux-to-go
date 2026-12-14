.class public final Lorg/mozilla/gecko/process/GeckoProcessManager;
.super Ljava/lang/Object;
.source "GeckoProcessManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;,
        Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;,
        Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;,
        Lorg/mozilla/gecko/process/GeckoProcessManager$GpuProcessConnection;,
        Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;,
        Lorg/mozilla/gecko/process/GeckoProcessManager$StartException;,
        Lorg/mozilla/gecko/process/GeckoProcessManager$UnbindException;,
        Lorg/mozilla/gecko/process/GeckoProcessManager$ProcessManagerProxy;,
        Lorg/mozilla/gecko/process/GeckoProcessManager$ContentConnection;,
        Lorg/mozilla/gecko/process/GeckoProcessManager$NonContentConnection;,
        Lorg/mozilla/gecko/process/GeckoProcessManager$IncompleteChildConnectionException;
    }
.end annotation


# static fields
.field private static final INSTANCE:Lorg/mozilla/gecko/process/GeckoProcessManager;

.field private static final INVALID_PID:I = 0x0

.field private static final LOGTAG:Ljava/lang/String; = "GeckoProcessManager"

.field private static final MAX_RETRIES:I = 0x3

.field private static final PRELOAD_CHILD_ID:I = -0x1


# instance fields
.field private mAppZygote:Z

.field private final mConnections:Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;

.field private final mInstanceId:Ljava/lang/String;

.field private volatile mIsolatedGmp:Z

.field private mIsolatedProcess:Z

.field private final mPreloadQueue:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$0sjAMsO_3YlRUcKOka8dJSnKO80(Lorg/mozilla/gecko/process/GeckoProcessManager;Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/mozilla/gecko/process/GeckoProcessManager;->lambda$startInternal$1(Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$5udHP0WVNtG63DI5KKsCtkRZdYU(Lorg/mozilla/gecko/process/GeckoProcessManager;[Lorg/mozilla/gecko/process/GeckoProcessType;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager;->lambda$preload$0([Lorg/mozilla/gecko/process/GeckoProcessType;)V

    return-void
.end method

.method public static synthetic $r8$lambda$IERVLlznqDVe5tcYweVp1AZDVlk(Lorg/mozilla/gecko/process/GeckoProcessManager;Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager;->lambda$crashChild$0(Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;)V

    return-void
.end method

.method public static synthetic $r8$lambda$NAJ1E0t8d278wUiQ5rjPH3hG_YM(Lorg/mozilla/gecko/process/GeckoProcessManager;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/gecko/process/GeckoProcessManager;->onPreloadComplete()V

    return-void
.end method

.method public static synthetic $r8$lambda$S9gnY5T9awxcsiZy_AR_s5dYSwU(Lorg/mozilla/gecko/process/GeckoProcessManager;Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;Lorg/mozilla/gecko/process/IChildProcess;)Ljava/lang/Integer;
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/gecko/process/GeckoProcessManager;->lambda$startInternal$0(Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;Lorg/mozilla/gecko/process/IChildProcess;)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$fWrsn8ITTUkpUyE-tfTX1sjK2UU(Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;)V
    .locals 0

    invoke-static {p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;->-$$Nest$mcleanup(Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ykElu-YM5ecT_e_WuoIjKbzAH98(Lorg/mozilla/gecko/process/GeckoProcessManager;Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;Ljava/util/List;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/gecko/process/GeckoProcessManager;->lambda$start$2(Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;Ljava/util/List;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmConnections(Lorg/mozilla/gecko/process/GeckoProcessManager;)Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager;->mConnections:Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$sfgetINSTANCE()Lorg/mozilla/gecko/process/GeckoProcessManager;
    .locals 1

    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessManager;->INSTANCE:Lorg/mozilla/gecko/process/GeckoProcessManager;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smnativeGetEditableParent(Lorg/mozilla/gecko/IGeckoEditableChild;IJ)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lorg/mozilla/gecko/process/GeckoProcessManager;->nativeGetEditableParent(Lorg/mozilla/gecko/IGeckoEditableChild;IJ)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 37
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessManager;

    invoke-direct {v0}, Lorg/mozilla/gecko/process/GeckoProcessManager;-><init>()V

    sput-object v0, Lorg/mozilla/gecko/process/GeckoProcessManager;->INSTANCE:Lorg/mozilla/gecko/process/GeckoProcessManager;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 668
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager;->mIsolatedProcess:Z

    .line 47
    iput-boolean v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager;->mAppZygote:Z

    .line 48
    iput-boolean v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager;->mIsolatedGmp:Z

    .line 666
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager;->mPreloadQueue:Ljava/util/ArrayDeque;

    .line 669
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;

    invoke-direct {v0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager;->mConnections:Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;

    .line 670
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager;->mInstanceId:Ljava/lang/String;

    .line 671
    return-void
.end method

.method private static filterFlagsForChild(IZ)I
    .locals 0

    .line 819
    and-int/lit8 p0, p0, 0x4

    .line 820
    if-eqz p1, :cond_0

    const/16 p1, 0x10

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    or-int/2addr p0, p1

    .line 819
    return p0
.end method

.method private fromRetryLog(Ljava/util/List;)Ljava/lang/RuntimeException;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Throwable;",
            ">;)",
            "Ljava/lang/RuntimeException;"
        }
    .end annotation

    .line 923
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager;->serializeLog(Ljava/util/List;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Throwable;

    invoke-direct {v0, v1, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-object v0
.end method

.method public static getCompositorSurfaceManager()Lorg/mozilla/gecko/gfx/CompositorSurfaceManager;
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 133
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;

    sget-object v1, Lorg/mozilla/gecko/process/GeckoProcessType;->GPU:Lorg/mozilla/gecko/process/GeckoProcessType;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;-><init>(Lorg/mozilla/gecko/process/GeckoProcessType;Lorg/mozilla/gecko/process/GeckoProcessManager$Selector-IA;)V

    .line 134
    sget-object v1, Lorg/mozilla/gecko/process/GeckoProcessManager;->INSTANCE:Lorg/mozilla/gecko/process/GeckoProcessManager;

    iget-object v1, v1, Lorg/mozilla/gecko/process/GeckoProcessManager;->mConnections:Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;

    .line 135
    invoke-virtual {v1, v0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->getExistingConnection(Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;)Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;

    move-result-object v0

    check-cast v0, Lorg/mozilla/gecko/process/GeckoProcessManager$GpuProcessConnection;

    .line 136
    if-nez v0, :cond_0

    .line 137
    return-object v2

    .line 139
    :cond_0
    invoke-virtual {v0}, Lorg/mozilla/gecko/process/GeckoProcessManager$GpuProcessConnection;->getCompositorSurfaceManager()Lorg/mozilla/gecko/gfx/CompositorSurfaceManager;

    move-result-object v0

    return-object v0
.end method

.method public static getInstance()Lorg/mozilla/gecko/process/GeckoProcessManager;
    .locals 1

    .line 51
    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessManager;->INSTANCE:Lorg/mozilla/gecko/process/GeckoProcessManager;

    return-object v0
.end method

.method private handleBindError(Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;",
            "Ljava/lang/Throwable;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 970
    nop

    .line 971
    invoke-virtual {p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->unbind()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda8;

    invoke-direct {v0, p2}, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda8;-><init>(Ljava/lang/Throwable;)V

    new-instance p2, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda9;

    invoke-direct {p2}, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda9;-><init>()V

    .line 972
    invoke-virtual {p1, v0, p2}, Lorg/mozilla/geckoview/GeckoResult;->then(Lorg/mozilla/geckoview/GeckoResult$OnValueListener;Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 970
    return-object p1
.end method

.method static isContent(Lorg/mozilla/gecko/process/GeckoProcessType;)Z
    .locals 1

    .line 358
    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->CONTENT:Lorg/mozilla/gecko/process/GeckoProcessType;

    if-eq p0, v0, :cond_1

    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->CONTENT_ISOLATED:Lorg/mozilla/gecko/process/GeckoProcessType;

    if-eq p0, v0, :cond_1

    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->CONTENT_ISOLATED_WITH_ZYGOTE:Lorg/mozilla/gecko/process/GeckoProcessType;

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method private synthetic lambda$crashChild$0(Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;)V
    .locals 1

    .line 739
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager;->mConnections:Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;

    invoke-virtual {v0, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->getExistingConnection(Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;)Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;

    move-result-object p1

    .line 740
    if-nez p1, :cond_0

    .line 741
    return-void

    .line 744
    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->bind()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda1;-><init>()V

    .line 745
    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 752
    return-void
.end method

.method static synthetic lambda$crashChild$1(Lorg/mozilla/gecko/process/IChildProcess;)V
    .locals 0

    .line 748
    :try_start_0
    invoke-interface {p0}, Lorg/mozilla/gecko/process/IChildProcess;->crash()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 750
    goto :goto_0

    .line 749
    :catch_0
    move-exception p0

    .line 751
    :goto_0
    return-void
.end method

.method static synthetic lambda$getSurfaceAllocator$0(Lorg/mozilla/geckoview/GeckoResult;Landroid/os/IBinder;)V
    .locals 3

    .line 106
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;

    sget-object v1, Lorg/mozilla/gecko/process/GeckoProcessType;->GPU:Lorg/mozilla/gecko/process/GeckoProcessType;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;-><init>(Lorg/mozilla/gecko/process/GeckoProcessType;Lorg/mozilla/gecko/process/GeckoProcessManager$Selector-IA;)V

    .line 107
    sget-object v1, Lorg/mozilla/gecko/process/GeckoProcessManager;->INSTANCE:Lorg/mozilla/gecko/process/GeckoProcessManager;

    iget-object v1, v1, Lorg/mozilla/gecko/process/GeckoProcessManager;->mConnections:Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;

    .line 108
    invoke-virtual {v1, v0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->getExistingConnection(Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;)Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;

    move-result-object v0

    check-cast v0, Lorg/mozilla/gecko/process/GeckoProcessManager$GpuProcessConnection;

    .line 109
    if-eqz v0, :cond_0

    .line 110
    invoke-virtual {v0, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$GpuProcessConnection;->getSurfaceAllocator(Landroid/os/IBinder;)Lorg/mozilla/gecko/gfx/ISurfaceAllocator;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    goto :goto_0

    .line 117
    :cond_0
    invoke-virtual {p0, v2}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 119
    :goto_0
    return-void
.end method

.method static synthetic lambda$handleBindError$0(Ljava/lang/Throwable;Ljava/lang/Void;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 973
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$handleBindError$1(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 974
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessManager$UnbindException;

    invoke-direct {v0, p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$UnbindException;-><init>(Ljava/lang/Throwable;)V

    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$preload$0([Lorg/mozilla/gecko/process/GeckoProcessType;)V
    .locals 5

    .line 677
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p1, v1

    .line 678
    iget-object v3, p0, Lorg/mozilla/gecko/process/GeckoProcessManager;->mConnections:Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;

    invoke-virtual {v3, v2}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->getConnectionForPreload(Lorg/mozilla/gecko/process/GeckoProcessType;)Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;

    move-result-object v2

    .line 679
    iget-object v3, p0, Lorg/mozilla/gecko/process/GeckoProcessManager;->mPreloadQueue:Ljava/util/ArrayDeque;

    invoke-virtual {v3, v2}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    .line 680
    iget-object v3, p0, Lorg/mozilla/gecko/process/GeckoProcessManager;->mPreloadQueue:Ljava/util/ArrayDeque;

    invoke-virtual {v3}, Ljava/util/ArrayDeque;->size()I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_0

    .line 681
    invoke-virtual {v2}, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->bind()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v2

    new-instance v3, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda6;

    invoke-direct {v3, p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda6;-><init>(Lorg/mozilla/gecko/process/GeckoProcessManager;)V

    invoke-virtual {v2, v3}, Lorg/mozilla/geckoview/GeckoResult;->finally_(Ljava/lang/Runnable;)Lorg/mozilla/geckoview/GeckoResult;

    .line 677
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 684
    :cond_1
    return-void
.end method

.method static synthetic lambda$setProcessPriority$0(Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;I)V
    .locals 1

    .line 773
    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessManager;->INSTANCE:Lorg/mozilla/gecko/process/GeckoProcessManager;

    iget-object v0, v0, Lorg/mozilla/gecko/process/GeckoProcessManager;->mConnections:Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;

    invoke-virtual {v0, p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->getExistingConnection(Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;)Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;

    move-result-object p0

    .line 774
    if-nez p0, :cond_0

    .line 775
    return-void

    .line 778
    :cond_0
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->setPriorityLevel(Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;I)Z

    .line 779
    return-void
.end method

.method static synthetic lambda$start$0(Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/gecko/process/GeckoProcessType;)V
    .locals 3

    .line 802
    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessManager;->INSTANCE:Lorg/mozilla/gecko/process/GeckoProcessManager;

    .line 803
    invoke-direct {v0, p0}, Lorg/mozilla/gecko/process/GeckoProcessManager;->start(Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    .line 805
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda12;

    invoke-direct {v1, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda12;-><init>(Lorg/mozilla/geckoview/GeckoResult;)V

    new-instance v2, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda13;

    invoke-direct {v2, p2, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda13;-><init>(Lorg/mozilla/gecko/process/GeckoProcessType;Lorg/mozilla/geckoview/GeckoResult;)V

    .line 804
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 812
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p2, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda14;

    invoke-direct {p2, p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda14;-><init>(Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;)V

    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->finally_(Ljava/lang/Runnable;)Lorg/mozilla/geckoview/GeckoResult;

    .line 813
    return-void
.end method

.method static synthetic lambda$start$1(Lorg/mozilla/gecko/process/GeckoProcessType;Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Throwable;)V
    .locals 1

    .line 807
    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->GPU:Lorg/mozilla/gecko/process/GeckoProcessType;

    if-ne p0, v0, :cond_0

    .line 808
    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lorg/mozilla/gecko/GeckoAppShell;->logGpuProcessLaunchFailure(Ljava/lang/String;)V

    .line 810
    :cond_0
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 811
    return-void
.end method

.method private synthetic lambda$start$2(Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;Ljava/util/List;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 927
    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/gecko/process/GeckoProcessManager;->retry(Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;Ljava/util/List;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method private synthetic lambda$startInternal$0(Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;Lorg/mozilla/gecko/process/IChildProcess;)Ljava/lang/Integer;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 949
    nop

    .line 951
    invoke-virtual {p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->createProcessManagerProxy()Lorg/mozilla/gecko/process/GeckoProcessManager$ProcessManagerProxy;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/gecko/process/GeckoProcessManager;->mInstanceId:Ljava/lang/String;

    iget-object v0, p2, Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;->init:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget-object v3, v0, Lorg/mozilla/gecko/GeckoThread$InitInfo;->args:[Ljava/lang/String;

    iget-object v0, p2, Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;->init:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget-object v4, v0, Lorg/mozilla/gecko/GeckoThread$InitInfo;->extras:Landroid/os/Bundle;

    iget-object v0, p2, Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;->init:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget v5, v0, Lorg/mozilla/gecko/GeckoThread$InitInfo;->flags:I

    iget-object v0, p2, Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;->init:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget-object v6, v0, Lorg/mozilla/gecko/GeckoThread$InitInfo;->userSerialNumber:Ljava/lang/String;

    iget-object v7, p2, Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;->crashHandler:Ljava/lang/String;

    iget-object v8, p2, Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;->pfds:[Landroid/os/ParcelFileDescriptor;

    .line 950
    move-object v0, p3

    invoke-interface/range {v0 .. v8}, Lorg/mozilla/gecko/process/IChildProcess;->start(Lorg/mozilla/gecko/process/IProcessManager;Ljava/lang/String;[Ljava/lang/String;Landroid/os/Bundle;ILjava/lang/String;Ljava/lang/String;[Landroid/os/ParcelFileDescriptor;)I

    move-result p2

    .line 959
    if-nez p2, :cond_0

    .line 960
    invoke-virtual {p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->getPid()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    .line 962
    :cond_0
    new-instance p3, Lorg/mozilla/gecko/process/GeckoProcessManager$StartException;

    invoke-virtual {p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->getPid()I

    move-result p1

    invoke-direct {p3, p2, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$StartException;-><init>(II)V

    throw p3
.end method

.method private synthetic lambda$startInternal$1(Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 965
    invoke-direct {p0, p1, p2}, Lorg/mozilla/gecko/process/GeckoProcessManager;->handleBindError(Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method private static native nativeGetEditableParent(Lorg/mozilla/gecko/IGeckoEditableChild;IJ)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
        stubName = "GetEditableParent"
    .end annotation
.end method

.method private onPreloadComplete()V
    .locals 2

    .line 688
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 689
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager;->mPreloadQueue:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    .line 690
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager;->mPreloadQueue:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->peekFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;

    .line 691
    if-eqz v0, :cond_0

    .line 692
    invoke-virtual {v0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->bind()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    new-instance v1, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda6;-><init>(Lorg/mozilla/gecko/process/GeckoProcessManager;)V

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->finally_(Ljava/lang/Runnable;)Lorg/mozilla/geckoview/GeckoResult;

    .line 694
    :cond_0
    return-void
.end method

.method private retry(Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;Ljava/util/List;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;",
            "Ljava/util/List<",
            "Ljava/lang/Throwable;",
            ">;",
            "Ljava/lang/Throwable;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 871
    invoke-interface {p2, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 873
    instance-of v0, p3, Lorg/mozilla/gecko/process/GeckoProcessManager$StartException;

    if-eqz v0, :cond_0

    .line 874
    move-object v0, p3

    check-cast v0, Lorg/mozilla/gecko/process/GeckoProcessManager$StartException;

    .line 875
    iget-object v1, p1, Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;->type:Lorg/mozilla/gecko/process/GeckoProcessType;

    invoke-static {v1}, Lorg/mozilla/gecko/process/GeckoProcessManager;->isContent(Lorg/mozilla/gecko/process/GeckoProcessType;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget v0, v0, Lorg/mozilla/gecko/process/GeckoProcessManager$StartException;->errorCode:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 887
    invoke-direct {p0, p1, p2}, Lorg/mozilla/gecko/process/GeckoProcessManager;->start(Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;Ljava/util/List;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1

    .line 893
    :cond_0
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x3

    if-ge v0, v1, :cond_2

    instance-of p3, p3, Lorg/mozilla/gecko/process/GeckoProcessManager$UnbindException;

    if-eqz p3, :cond_1

    goto :goto_0

    .line 897
    :cond_1
    invoke-direct {p0, p1, p2}, Lorg/mozilla/gecko/process/GeckoProcessManager;->start(Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;Ljava/util/List;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1

    .line 894
    :cond_2
    :goto_0
    invoke-direct {p0, p2}, Lorg/mozilla/gecko/process/GeckoProcessManager;->fromRetryLog(Ljava/util/List;)Ljava/lang/RuntimeException;

    move-result-object p1

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method private serializeLog(Ljava/util/List;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Throwable;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 901
    if-eqz p1, :cond_4

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_2

    .line 905
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 907
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Throwable;

    .line 908
    instance-of v2, v1, Lorg/mozilla/gecko/process/GeckoProcessManager$UnbindException;

    if-eqz v2, :cond_1

    .line 909
    const-string v2, "Could not unbind: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 910
    :cond_1
    instance-of v2, v1, Lorg/mozilla/gecko/process/GeckoProcessManager$StartException;

    if-eqz v2, :cond_2

    .line 911
    const-string v2, "Cannot restart child: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 913
    :cond_2
    const-string v2, "Error while binding: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 915
    :goto_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 916
    const-string v1, ";"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 917
    goto :goto_0

    .line 919
    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 902
    :cond_4
    :goto_2
    const-string p1, "Empty log."

    return-object p1
.end method

.method private static setEditableChildParent(Lorg/mozilla/gecko/IGeckoEditableChild;Lorg/mozilla/gecko/IGeckoEditableParent;)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 58
    :try_start_0
    invoke-interface {p0, p1}, Lorg/mozilla/gecko/IGeckoEditableChild;->transferParent(Lorg/mozilla/gecko/IGeckoEditableParent;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 61
    goto :goto_0

    .line 59
    :catch_0
    move-exception p0

    .line 60
    const-string p1, "GeckoProcessManager"

    const-string v0, "Cannot set parent"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 62
    :goto_0
    return-void
.end method

.method private static setIsolatedGmpEnabled(Z)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "any"
    .end annotation

    .line 727
    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessManager;->INSTANCE:Lorg/mozilla/gecko/process/GeckoProcessManager;

    iput-boolean p0, v0, Lorg/mozilla/gecko/process/GeckoProcessManager;->mIsolatedGmp:Z

    .line 728
    return-void
.end method

.method private static setProcessPriority(Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;I)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 771
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0, p1, p2}, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda7;-><init>(Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;I)V

    invoke-static {v0}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->runOnLauncherThread(Ljava/lang/Runnable;)V

    .line 780
    return-void
.end method

.method private static shutdownProcess(Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 757
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 758
    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessManager;->INSTANCE:Lorg/mozilla/gecko/process/GeckoProcessManager;

    iget-object v0, v0, Lorg/mozilla/gecko/process/GeckoProcessManager;->mConnections:Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;

    invoke-virtual {v0, p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->getExistingConnection(Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;)Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;

    move-result-object p0

    .line 759
    if-nez p0, :cond_0

    .line 760
    return-void

    .line 763
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->unbind()Lorg/mozilla/geckoview/GeckoResult;

    .line 764
    return-void
.end method

.method private start(Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 866
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-direct {p0, p1, v0}, Lorg/mozilla/gecko/process/GeckoProcessManager;->start(Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;Ljava/util/List;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method private start(Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;Ljava/util/List;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;",
            "Ljava/util/List<",
            "Ljava/lang/Throwable;",
            ">;)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 927
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager;->startInternal(Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    new-instance v1, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda3;

    invoke-direct {v1}, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda3;-><init>()V

    new-instance v2, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0, p1, p2}, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda4;-><init>(Lorg/mozilla/gecko/process/GeckoProcessManager;Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;Ljava/util/List;)V

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/geckoview/GeckoResult;->then(Lorg/mozilla/geckoview/GeckoResult$OnValueListener;Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method private static start(Lorg/mozilla/gecko/process/GeckoProcessType;I[Ljava/lang/String;[I)Lorg/mozilla/geckoview/GeckoResult;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/gecko/process/GeckoProcessType;",
            "I[",
            "Ljava/lang/String;",
            "[I)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 785
    new-instance v0, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 786
    new-instance v1, Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;

    .line 790
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread$InitInfo;->builder()Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;

    move-result-object v2

    .line 791
    invoke-virtual {v2, p2}, Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;->args([Ljava/lang/String;)Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;

    move-result-object p2

    .line 792
    const-string v2, "MOZ_ANDROID_USER_SERIAL_NUMBER"

    invoke-static {v2}, Ljava/lang/System;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;->userSerialNumber(Ljava/lang/String;)Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;

    move-result-object p2

    .line 793
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->getActiveExtras()Landroid/os/Bundle;

    move-result-object v2

    invoke-virtual {p2, v2}, Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;->extras(Landroid/os/Bundle;)Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;

    move-result-object p2

    .line 796
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->getActiveFlags()I

    move-result v2

    sget-object v3, Lorg/mozilla/gecko/process/GeckoProcessType;->PARENT:Lorg/mozilla/gecko/process/GeckoProcessType;

    if-eq p0, v3, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    .line 795
    :goto_0
    invoke-static {v2, v3}, Lorg/mozilla/gecko/process/GeckoProcessManager;->filterFlagsForChild(IZ)I

    move-result v2

    .line 794
    invoke-virtual {p2, v2}, Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;->flags(I)Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;

    move-result-object p2

    .line 797
    invoke-virtual {p2, p3}, Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;->fds([I)Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;

    move-result-object p2

    .line 798
    invoke-virtual {p2}, Lorg/mozilla/gecko/GeckoThread$InitInfo$Builder;->build()Lorg/mozilla/gecko/GeckoThread$InitInfo;

    move-result-object p2

    const/4 p3, 0x0

    invoke-direct {v1, p0, p1, p2, p3}, Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;-><init>(Lorg/mozilla/gecko/process/GeckoProcessType;ILorg/mozilla/gecko/GeckoThread$InitInfo;Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo-IA;)V

    .line 800
    new-instance p1, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda0;

    invoke-direct {p1, v1, v0, p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/gecko/process/GeckoProcessType;)V

    invoke-static {p1}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->runOnLauncherThread(Ljava/lang/Runnable;)V

    .line 815
    return-object v0
.end method

.method private startInternal(Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 942
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 944
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager;->mConnections:Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;

    iget-object v1, p1, Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;->type:Lorg/mozilla/gecko/process/GeckoProcessType;

    iget v2, p1, Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;->childId:I

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->getConnectionForStart(Lorg/mozilla/gecko/process/GeckoProcessType;I)Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;

    move-result-object v0

    .line 945
    nop

    .line 946
    invoke-virtual {v0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->bind()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v1

    new-instance v2, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda10;

    invoke-direct {v2, p0, v0, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda10;-><init>(Lorg/mozilla/gecko/process/GeckoProcessManager;Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;Lorg/mozilla/gecko/process/GeckoProcessManager$StartInfo;)V

    .line 947
    invoke-virtual {v1, v2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance v1, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda3;

    invoke-direct {v1}, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda3;-><init>()V

    new-instance v2, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda11;

    invoke-direct {v2, p0, v0}, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda11;-><init>(Lorg/mozilla/gecko/process/GeckoProcessManager;Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;)V

    .line 965
    invoke-virtual {p1, v1, v2}, Lorg/mozilla/geckoview/GeckoResult;->then(Lorg/mozilla/geckoview/GeckoResult$OnValueListener;Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 945
    return-object p1
.end method


# virtual methods
.method public crashChild(Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;)V
    .locals 2

    .line 736
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->launcherThread()Lorg/mozilla/gecko/util/IXPCOMEventTarget;

    move-result-object v0

    new-instance v1, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda2;-><init>(Lorg/mozilla/gecko/process/GeckoProcessManager;Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;)V

    .line 737
    invoke-interface {v0, v1}, Lorg/mozilla/gecko/util/IXPCOMEventTarget;->execute(Ljava/lang/Runnable;)V

    .line 753
    return-void
.end method

.method public getSurfaceAllocator(Landroid/os/IBinder;)Lorg/mozilla/gecko/gfx/ISurfaceAllocator;
    .locals 4

    .line 98
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->isGpuProcessEnabled()Z

    move-result v0

    .line 101
    :try_start_0
    new-instance v1, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {v1}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 102
    if-eqz v0, :cond_0

    .line 104
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda5;

    invoke-direct {v0, v1, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda5;-><init>(Lorg/mozilla/geckoview/GeckoResult;Landroid/os/IBinder;)V

    invoke-static {v0}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->runOnLauncherThread(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 122
    :cond_0
    const/4 v0, 0x0

    invoke-static {v0, p1}, Lorg/mozilla/gecko/gfx/RemoteSurfaceAllocator;->create(ILandroid/os/IBinder;)Lorg/mozilla/gecko/gfx/RemoteSurfaceAllocator;

    move-result-object p1

    invoke-virtual {v1, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 124
    :goto_0
    const-wide/16 v2, 0x64

    invoke-virtual {v1, v2, v3}, Lorg/mozilla/geckoview/GeckoResult;->poll(J)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/gecko/gfx/ISurfaceAllocator;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    .line 125
    :catchall_0
    move-exception p1

    .line 126
    const-string v0, "GeckoProcessManager"

    const-string v1, "Error in getSurfaceAllocator"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 127
    const/4 p1, 0x0

    return-object p1
.end method

.method public isAppZygoteEnabled()Z
    .locals 1

    .line 721
    iget-boolean v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager;->mAppZygote:Z

    return v0
.end method

.method public isIsolatedGmpEnabled()Z
    .locals 1

    .line 732
    iget-boolean v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager;->mIsolatedGmp:Z

    return v0
.end method

.method public isIsolatedProcessEnabled()Z
    .locals 1

    .line 716
    iget-boolean v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager;->mIsolatedProcess:Z

    return v0
.end method

.method public varargs preload([Lorg/mozilla/gecko/process/GeckoProcessType;)V
    .locals 2

    .line 674
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->launcherThread()Lorg/mozilla/gecko/util/IXPCOMEventTarget;

    move-result-object v0

    new-instance v1, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda15;

    invoke-direct {v1, p0, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$$ExternalSyntheticLambda15;-><init>(Lorg/mozilla/gecko/process/GeckoProcessManager;[Lorg/mozilla/gecko/process/GeckoProcessType;)V

    .line 675
    invoke-interface {v0, v1}, Lorg/mozilla/gecko/util/IXPCOMEventTarget;->execute(Ljava/lang/Runnable;)V

    .line 685
    return-void
.end method

.method public setAppZygoteEnabled(Z)V
    .locals 0

    .line 711
    iput-boolean p1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager;->mAppZygote:Z

    .line 712
    return-void
.end method

.method public setIsolatedProcessEnabled(Z)V
    .locals 0

    .line 702
    iput-boolean p1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager;->mIsolatedProcess:Z

    .line 703
    return-void
.end method
