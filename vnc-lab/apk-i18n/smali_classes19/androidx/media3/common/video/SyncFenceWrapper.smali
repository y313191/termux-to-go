.class public final Landroidx/media3/common/video/SyncFenceWrapper;
.super Ljava/lang/Object;
.source "SyncFenceWrapper.java"


# instance fields
.field private final syncFence:Landroid/hardware/SyncFence;


# direct methods
.method private constructor <init>(Landroid/hardware/SyncFence;)V
    .locals 0
    .param p1, "syncFence"    # Landroid/hardware/SyncFence;

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput-object p1, p0, Landroidx/media3/common/video/SyncFenceWrapper;->syncFence:Landroid/hardware/SyncFence;

    .line 34
    return-void
.end method

.method public static of(Landroid/hardware/SyncFence;)Landroidx/media3/common/video/SyncFenceWrapper;
    .locals 1
    .param p0, "syncFence"    # Landroid/hardware/SyncFence;

    .line 39
    new-instance v0, Landroidx/media3/common/video/SyncFenceWrapper;

    invoke-direct {v0, p0}, Landroidx/media3/common/video/SyncFenceWrapper;-><init>(Landroid/hardware/SyncFence;)V

    return-object v0
.end method


# virtual methods
.method public asSyncFence()Landroid/hardware/SyncFence;
    .locals 1

    .line 49
    iget-object v0, p0, Landroidx/media3/common/video/SyncFenceWrapper;->syncFence:Landroid/hardware/SyncFence;

    return-object v0
.end method

.method public await(Ljava/time/Duration;)Z
    .locals 2
    .param p1, "timeout"    # Ljava/time/Duration;

    .line 55
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_0

    .line 56
    iget-object v0, p0, Landroidx/media3/common/video/SyncFenceWrapper;->syncFence:Landroid/hardware/SyncFence;

    invoke-virtual {v0, p1}, Landroid/hardware/SyncFence;->await(Ljava/time/Duration;)Z

    move-result v0

    return v0

    .line 58
    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method public awaitForever()V
    .locals 2

    .line 71
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_0

    .line 72
    iget-object v0, p0, Landroidx/media3/common/video/SyncFenceWrapper;->syncFence:Landroid/hardware/SyncFence;

    invoke-virtual {v0}, Landroid/hardware/SyncFence;->awaitForever()Z

    .line 74
    :cond_0
    return-void
.end method

.method public awaitMs(J)Z
    .locals 2
    .param p1, "timeoutMs"    # J

    .line 63
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_0

    .line 64
    iget-object v0, p0, Landroidx/media3/common/video/SyncFenceWrapper;->syncFence:Landroid/hardware/SyncFence;

    invoke-static {p1, p2}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/hardware/SyncFence;->await(Ljava/time/Duration;)Z

    move-result v0

    return v0

    .line 66
    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method public close()V
    .locals 2

    .line 78
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_0

    .line 79
    iget-object v0, p0, Landroidx/media3/common/video/SyncFenceWrapper;->syncFence:Landroid/hardware/SyncFence;

    invoke-virtual {v0}, Landroid/hardware/SyncFence;->close()V

    .line 81
    :cond_0
    return-void
.end method
