.class public final Lorg/mozilla/gecko/gfx/RemoteSurfaceAllocator;
.super Lorg/mozilla/gecko/gfx/ISurfaceAllocator$Stub;
.source "RemoteSurfaceAllocator.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# static fields
.field private static final LOGTAG:Ljava/lang/String; = "RemoteSurfaceAllocator"

.field private static sNextHandle:Ljava/util/concurrent/atomic/AtomicInteger;


# instance fields
.field private final mAllocatorId:I

.field private mClientConnected:Z

.field private final mOwnedHandles:Landroid/util/LongSparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LongSparseArray<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 25
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    sput-object v0, Lorg/mozilla/gecko/gfx/RemoteSurfaceAllocator;->sNextHandle:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method

.method private constructor <init>(ILandroid/os/IBinder;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 51
    invoke-direct {p0}, Lorg/mozilla/gecko/gfx/ISurfaceAllocator$Stub;-><init>()V

    .line 28
    new-instance v0, Landroid/util/LongSparseArray;

    invoke-direct {v0}, Landroid/util/LongSparseArray;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/gfx/RemoteSurfaceAllocator;->mOwnedHandles:Landroid/util/LongSparseArray;

    .line 31
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/gecko/gfx/RemoteSurfaceAllocator;->mClientConnected:Z

    .line 52
    iput p1, p0, Lorg/mozilla/gecko/gfx/RemoteSurfaceAllocator;->mAllocatorId:I

    .line 53
    const/4 p1, 0x0

    invoke-interface {p2, p0, p1}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V

    .line 54
    return-void
.end method

.method public static create(ILandroid/os/IBinder;)Lorg/mozilla/gecko/gfx/RemoteSurfaceAllocator;
    .locals 1

    .line 41
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->JNI_READY:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {v0}, Lorg/mozilla/gecko/GeckoThread;->isStateAtLeast(Lorg/mozilla/gecko/GeckoThread$State;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 43
    :try_start_0
    new-instance v0, Lorg/mozilla/gecko/gfx/RemoteSurfaceAllocator;

    invoke-direct {v0, p0, p1}, Lorg/mozilla/gecko/gfx/RemoteSurfaceAllocator;-><init>(ILandroid/os/IBinder;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 44
    :catch_0
    move-exception p0

    .line 47
    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private ensureOwned(J)V
    .locals 1

    .line 102
    iget-object v0, p0, Lorg/mozilla/gecko/gfx/RemoteSurfaceAllocator;->mOwnedHandles:Landroid/util/LongSparseArray;

    invoke-virtual {v0, p1, p2}, Landroid/util/LongSparseArray;->indexOfKey(J)I

    move-result p1

    if-ltz p1, :cond_0

    .line 105
    return-void

    .line 103
    :cond_0
    new-instance p1, Ljava/lang/SecurityException;

    const-string p2, "Surface handle is not owned by this allocator session"

    invoke-direct {p1, p2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public declared-synchronized acquireSurface(IIZ)Lorg/mozilla/gecko/gfx/GeckoSurface;
    .locals 6

    monitor-enter p0

    .line 59
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/gecko/gfx/RemoteSurfaceAllocator;->mClientConnected:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 60
    monitor-exit p0

    return-object v1

    .line 63
    :cond_0
    :try_start_1
    iget v0, p0, Lorg/mozilla/gecko/gfx/RemoteSurfaceAllocator;->mAllocatorId:I

    int-to-long v2, v0

    const/16 v0, 0x20

    shl-long/2addr v2, v0

    sget-object v0, Lorg/mozilla/gecko/gfx/RemoteSurfaceAllocator;->sNextHandle:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    move-result v0

    int-to-long v4, v0

    or-long/2addr v2, v4

    .line 64
    invoke-static {p3, v2, v3}, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->acquire(ZJ)Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;

    move-result-object p3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 66
    if-nez p3, :cond_1

    .line 67
    monitor-exit p0

    return-object v1

    .line 70
    :cond_1
    if-lez p1, :cond_2

    if-lez p2, :cond_2

    .line 71
    :try_start_2
    invoke-virtual {p3, p1, p2}, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->setDefaultBufferSize(II)V

    .line 74
    :cond_2
    iget-object p1, p0, Lorg/mozilla/gecko/gfx/RemoteSurfaceAllocator;->mOwnedHandles:Landroid/util/LongSparseArray;

    const/4 p2, 0x1

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-virtual {p1, v2, v3, p2}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    .line 75
    new-instance p1, Lorg/mozilla/gecko/gfx/GeckoSurface;

    invoke-direct {p1, p3}, Lorg/mozilla/gecko/gfx/GeckoSurface;-><init>(Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-object p1

    .line 58
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized binderDied()V
    .locals 3

    monitor-enter p0

    .line 91
    const/4 v0, 0x0

    :try_start_0
    iput-boolean v0, p0, Lorg/mozilla/gecko/gfx/RemoteSurfaceAllocator;->mClientConnected:Z

    .line 92
    nop

    :goto_0
    iget-object v1, p0, Lorg/mozilla/gecko/gfx/RemoteSurfaceAllocator;->mOwnedHandles:Landroid/util/LongSparseArray;

    invoke-virtual {v1}, Landroid/util/LongSparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 93
    iget-object v1, p0, Lorg/mozilla/gecko/gfx/RemoteSurfaceAllocator;->mOwnedHandles:Landroid/util/LongSparseArray;

    invoke-virtual {v1, v0}, Landroid/util/LongSparseArray;->keyAt(I)J

    move-result-wide v1

    invoke-static {v1, v2}, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->lookup(J)Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;

    move-result-object v1

    .line 94
    if-eqz v1, :cond_0

    .line 95
    invoke-virtual {v1}, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->decrementUse()V

    .line 92
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 98
    :cond_1
    iget-object v0, p0, Lorg/mozilla/gecko/gfx/RemoteSurfaceAllocator;->mOwnedHandles:Landroid/util/LongSparseArray;

    invoke-virtual {v0}, Landroid/util/LongSparseArray;->clear()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 99
    monitor-exit p0

    return-void

    .line 90
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized releaseSurface(J)V
    .locals 1

    monitor-enter p0

    .line 80
    :try_start_0
    invoke-direct {p0, p1, p2}, Lorg/mozilla/gecko/gfx/RemoteSurfaceAllocator;->ensureOwned(J)V

    .line 81
    iget-object v0, p0, Lorg/mozilla/gecko/gfx/RemoteSurfaceAllocator;->mOwnedHandles:Landroid/util/LongSparseArray;

    invoke-virtual {v0, p1, p2}, Landroid/util/LongSparseArray;->remove(J)V

    .line 83
    invoke-static {p1, p2}, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->lookup(J)Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;

    move-result-object p1

    .line 84
    if-eqz p1, :cond_0

    .line 85
    invoke-virtual {p1}, Lorg/mozilla/gecko/gfx/GeckoSurfaceTexture;->decrementUse()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 87
    :cond_0
    monitor-exit p0

    return-void

    .line 79
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
