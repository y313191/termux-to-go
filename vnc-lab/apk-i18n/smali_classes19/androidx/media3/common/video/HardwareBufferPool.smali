.class public final Landroidx/media3/common/video/HardwareBufferPool;
.super Ljava/lang/Object;
.source "HardwareBufferPool.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/media3/common/video/HardwareBufferPool$HardwareBufferWithFence;
    }
.end annotation


# instance fields
.field private allocatedBufferCount:I

.field private final capacity:I

.field private isReleased:Z

.field private final lock:Ljava/lang/Object;

.field private final pool:Ljava/util/Queue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Queue<",
            "Landroidx/media3/common/video/HardwareBufferPool$HardwareBufferWithFence;",
            ">;"
        }
    .end annotation
.end field

.field private wakeupListener:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>(I)V
    .locals 1
    .param p1, "capacity"    # I

    .line 83
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroidx/media3/common/video/HardwareBufferPool;->lock:Ljava/lang/Object;

    .line 84
    iput p1, p0, Landroidx/media3/common/video/HardwareBufferPool;->capacity:I

    .line 85
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0, p1}, Ljava/util/ArrayDeque;-><init>(I)V

    iput-object v0, p0, Landroidx/media3/common/video/HardwareBufferPool;->pool:Ljava/util/Queue;

    .line 86
    return-void
.end method

.method private static adjustUsageFlags(J)J
    .locals 2
    .param p0, "requestedUsageFlags"    # J

    .line 227
    const-wide/16 v0, 0x100

    or-long/2addr v0, p0

    return-wide v0
.end method

.method private closeFence(Landroidx/media3/common/video/SyncFenceWrapper;)V
    .locals 0
    .param p1, "fence"    # Landroidx/media3/common/video/SyncFenceWrapper;

    .line 212
    if-eqz p1, :cond_0

    .line 213
    invoke-virtual {p1}, Landroidx/media3/common/video/SyncFenceWrapper;->close()V

    .line 215
    :cond_0
    return-void
.end method

.method private static createNewBufferWithFence(Landroidx/media3/common/Format;J)Landroidx/media3/common/video/HardwareBufferPool$HardwareBufferWithFence;
    .locals 6
    .param p0, "format"    # Landroidx/media3/common/Format;
    .param p1, "usageFlags"    # J

    .line 190
    iget v0, p0, Landroidx/media3/common/Format;->width:I

    iget v1, p0, Landroidx/media3/common/Format;->height:I

    .line 194
    invoke-static {p0}, Landroidx/media3/common/video/HardwareBufferPool;->getPixelFormat(Landroidx/media3/common/Format;)I

    move-result v2

    .line 196
    invoke-static {p1, p2}, Landroidx/media3/common/video/HardwareBufferPool;->adjustUsageFlags(J)J

    move-result-wide v4

    .line 191
    const/4 v3, 0x1

    invoke-static/range {v0 .. v5}, Landroid/hardware/HardwareBuffer;->create(IIIIJ)Landroid/hardware/HardwareBuffer;

    move-result-object v0

    .line 197
    .local v0, "buffer":Landroid/hardware/HardwareBuffer;
    invoke-virtual {v0}, Landroid/hardware/HardwareBuffer;->isClosed()Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    invoke-static {v1}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    .line 198
    new-instance v1, Landroidx/media3/common/video/HardwareBufferPool$HardwareBufferWithFence;

    const/4 v2, 0x0

    invoke-direct {v1, v0, v2}, Landroidx/media3/common/video/HardwareBufferPool$HardwareBufferWithFence;-><init>(Landroid/hardware/HardwareBuffer;Landroidx/media3/common/video/SyncFenceWrapper;)V

    return-object v1
.end method

.method private static getPixelFormat(Landroidx/media3/common/Format;)I
    .locals 2
    .param p0, "format"    # Landroidx/media3/common/Format;

    .line 231
    iget v0, p0, Landroidx/media3/common/Format;->pixelFormat:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 232
    iget v0, p0, Landroidx/media3/common/Format;->pixelFormat:I

    return v0

    .line 234
    :cond_0
    iget-object v0, p0, Landroidx/media3/common/Format;->colorInfo:Landroidx/media3/common/ColorInfo;

    invoke-static {v0}, Landroidx/media3/common/ColorInfo;->isTransferHdr(Landroidx/media3/common/ColorInfo;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 235
    const/16 v0, 0x2b

    goto :goto_0

    .line 236
    :cond_1
    const/4 v0, 0x1

    .line 234
    :goto_0
    return v0
.end method

.method private static isCompatible(Landroid/hardware/HardwareBuffer;Landroidx/media3/common/Format;J)Z
    .locals 4
    .param p0, "buffer"    # Landroid/hardware/HardwareBuffer;
    .param p1, "format"    # Landroidx/media3/common/Format;
    .param p2, "usageFlags"    # J

    .line 219
    invoke-virtual {p0}, Landroid/hardware/HardwareBuffer;->getWidth()I

    move-result v0

    iget v1, p1, Landroidx/media3/common/Format;->width:I

    if-ne v0, v1, :cond_0

    .line 220
    invoke-virtual {p0}, Landroid/hardware/HardwareBuffer;->getHeight()I

    move-result v0

    iget v1, p1, Landroidx/media3/common/Format;->height:I

    if-ne v0, v1, :cond_0

    .line 221
    invoke-virtual {p0}, Landroid/hardware/HardwareBuffer;->getFormat()I

    move-result v0

    invoke-static {p1}, Landroidx/media3/common/video/HardwareBufferPool;->getPixelFormat(Landroidx/media3/common/Format;)I

    move-result v1

    if-ne v0, v1, :cond_0

    .line 222
    invoke-virtual {p0}, Landroid/hardware/HardwareBuffer;->getUsage()J

    move-result-wide v0

    invoke-static {p2, p3}, Landroidx/media3/common/video/HardwareBufferPool;->adjustUsageFlags(J)J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 219
    :goto_0
    return v0
.end method

.method private poolContainsBuffer(Landroid/hardware/HardwareBuffer;)Z
    .locals 3
    .param p1, "target"    # Landroid/hardware/HardwareBuffer;

    .line 203
    iget-object v0, p0, Landroidx/media3/common/video/HardwareBufferPool;->pool:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/media3/common/video/HardwareBufferPool$HardwareBufferWithFence;

    .line 204
    .local v1, "hardwareBufferWithFence":Landroidx/media3/common/video/HardwareBufferPool$HardwareBufferWithFence;
    iget-object v2, v1, Landroidx/media3/common/video/HardwareBufferPool$HardwareBufferWithFence;->hardwareBuffer:Landroid/hardware/HardwareBuffer;

    if-ne v2, p1, :cond_0

    .line 205
    const/4 v0, 0x1

    return v0

    .line 207
    .end local v1    # "hardwareBufferWithFence":Landroidx/media3/common/video/HardwareBufferPool$HardwareBufferWithFence;
    :cond_0
    goto :goto_0

    .line 208
    :cond_1
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public get(Landroidx/media3/common/Format;JLjava/lang/Runnable;)Landroidx/media3/common/video/HardwareBufferPool$HardwareBufferWithFence;
    .locals 5
    .param p1, "format"    # Landroidx/media3/common/Format;
    .param p2, "usageFlags"    # J
    .param p4, "wakeupListener"    # Ljava/lang/Runnable;

    .line 107
    iget-object v0, p0, Landroidx/media3/common/video/HardwareBufferPool;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 108
    :try_start_0
    iget-boolean v1, p0, Landroidx/media3/common/video/HardwareBufferPool;->isReleased:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 109
    monitor-exit v0

    return-object v2

    .line 112
    :cond_0
    :goto_0
    iget-object v1, p0, Landroidx/media3/common/video/HardwareBufferPool;->pool:Ljava/util/Queue;

    invoke-interface {v1}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/media3/common/video/HardwareBufferPool$HardwareBufferWithFence;

    move-object v3, v1

    .local v3, "hardwareBufferWithFence":Landroidx/media3/common/video/HardwareBufferPool$HardwareBufferWithFence;
    if-eqz v1, :cond_2

    .line 113
    iget-object v1, v3, Landroidx/media3/common/video/HardwareBufferPool$HardwareBufferWithFence;->hardwareBuffer:Landroid/hardware/HardwareBuffer;

    .line 114
    .local v1, "buffer":Landroid/hardware/HardwareBuffer;
    invoke-static {v1, p1, p2, p3}, Landroidx/media3/common/video/HardwareBufferPool;->isCompatible(Landroid/hardware/HardwareBuffer;Landroidx/media3/common/Format;J)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 115
    monitor-exit v0

    return-object v3

    .line 117
    :cond_1
    invoke-virtual {v1}, Landroid/hardware/HardwareBuffer;->close()V

    .line 118
    iget-object v4, v3, Landroidx/media3/common/video/HardwareBufferPool$HardwareBufferWithFence;->acquireFence:Landroidx/media3/common/video/SyncFenceWrapper;

    invoke-direct {p0, v4}, Landroidx/media3/common/video/HardwareBufferPool;->closeFence(Landroidx/media3/common/video/SyncFenceWrapper;)V

    .line 119
    iget v4, p0, Landroidx/media3/common/video/HardwareBufferPool;->allocatedBufferCount:I

    add-int/lit8 v4, v4, -0x1

    iput v4, p0, Landroidx/media3/common/video/HardwareBufferPool;->allocatedBufferCount:I

    .line 121
    .end local v1    # "buffer":Landroid/hardware/HardwareBuffer;
    goto :goto_0

    .line 122
    :cond_2
    iget v1, p0, Landroidx/media3/common/video/HardwareBufferPool;->allocatedBufferCount:I

    iget v4, p0, Landroidx/media3/common/video/HardwareBufferPool;->capacity:I

    if-lt v1, v4, :cond_3

    .line 123
    iput-object p4, p0, Landroidx/media3/common/video/HardwareBufferPool;->wakeupListener:Ljava/lang/Runnable;

    .line 124
    monitor-exit v0

    return-object v2

    .line 126
    :cond_3
    iget v1, p0, Landroidx/media3/common/video/HardwareBufferPool;->allocatedBufferCount:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Landroidx/media3/common/video/HardwareBufferPool;->allocatedBufferCount:I

    .line 127
    .end local v3    # "hardwareBufferWithFence":Landroidx/media3/common/video/HardwareBufferPool$HardwareBufferWithFence;
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 128
    invoke-static {p1, p2, p3}, Landroidx/media3/common/video/HardwareBufferPool;->createNewBufferWithFence(Landroidx/media3/common/Format;J)Landroidx/media3/common/video/HardwareBufferPool$HardwareBufferWithFence;

    move-result-object v0

    return-object v0

    .line 127
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public recycle(Landroid/hardware/HardwareBuffer;Landroidx/media3/common/video/SyncFenceWrapper;)V
    .locals 5
    .param p1, "buffer"    # Landroid/hardware/HardwareBuffer;
    .param p2, "fence"    # Landroidx/media3/common/video/SyncFenceWrapper;

    .line 141
    invoke-virtual {p1}, Landroid/hardware/HardwareBuffer;->isClosed()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkArgument(Z)V

    .line 142
    const/4 v0, 0x0

    .line 145
    .local v0, "listenerToRun":Ljava/lang/Runnable;
    invoke-direct {p0, p2}, Landroidx/media3/common/video/HardwareBufferPool;->closeFence(Landroidx/media3/common/video/SyncFenceWrapper;)V

    .line 146
    iget-object v1, p0, Landroidx/media3/common/video/HardwareBufferPool;->lock:Ljava/lang/Object;

    monitor-enter v1

    .line 147
    :try_start_0
    iget-boolean v2, p0, Landroidx/media3/common/video/HardwareBufferPool;->isReleased:Z

    if-eqz v2, :cond_0

    .line 148
    invoke-virtual {p1}, Landroid/hardware/HardwareBuffer;->close()V

    .line 149
    invoke-direct {p0, p2}, Landroidx/media3/common/video/HardwareBufferPool;->closeFence(Landroidx/media3/common/video/SyncFenceWrapper;)V

    .line 150
    monitor-exit v1

    return-void

    .line 153
    :cond_0
    invoke-direct {p0, p1}, Landroidx/media3/common/video/HardwareBufferPool;->poolContainsBuffer(Landroid/hardware/HardwareBuffer;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 156
    iget-object v2, p0, Landroidx/media3/common/video/HardwareBufferPool;->pool:Ljava/util/Queue;

    new-instance v3, Landroidx/media3/common/video/HardwareBufferPool$HardwareBufferWithFence;

    const/4 v4, 0x0

    invoke-direct {v3, p1, v4}, Landroidx/media3/common/video/HardwareBufferPool$HardwareBufferWithFence;-><init>(Landroid/hardware/HardwareBuffer;Landroidx/media3/common/video/SyncFenceWrapper;)V

    invoke-interface {v2, v3}, Ljava/util/Queue;->add(Ljava/lang/Object;)Z

    .line 157
    iget-object v2, p0, Landroidx/media3/common/video/HardwareBufferPool;->wakeupListener:Ljava/lang/Runnable;

    if-eqz v2, :cond_1

    .line 158
    iget-object v2, p0, Landroidx/media3/common/video/HardwareBufferPool;->wakeupListener:Ljava/lang/Runnable;

    move-object v0, v2

    .line 159
    iput-object v4, p0, Landroidx/media3/common/video/HardwareBufferPool;->wakeupListener:Ljava/lang/Runnable;

    .line 162
    :cond_1
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 163
    if-eqz v0, :cond_2

    .line 164
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 166
    :cond_2
    return-void

    .line 162
    :catchall_0
    move-exception v2

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v2
.end method

.method public release()V
    .locals 3

    .line 175
    iget-object v0, p0, Landroidx/media3/common/video/HardwareBufferPool;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 176
    :try_start_0
    iget-boolean v1, p0, Landroidx/media3/common/video/HardwareBufferPool;->isReleased:Z

    if-eqz v1, :cond_0

    .line 177
    monitor-exit v0

    return-void

    .line 179
    :cond_0
    const/4 v1, 0x1

    iput-boolean v1, p0, Landroidx/media3/common/video/HardwareBufferPool;->isReleased:Z

    .line 181
    :goto_0
    iget-object v1, p0, Landroidx/media3/common/video/HardwareBufferPool;->pool:Ljava/util/Queue;

    invoke-interface {v1}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/media3/common/video/HardwareBufferPool$HardwareBufferWithFence;

    move-object v2, v1

    .local v2, "hardwareBufferWithFence":Landroidx/media3/common/video/HardwareBufferPool$HardwareBufferWithFence;
    if-eqz v1, :cond_1

    .line 182
    iget-object v1, v2, Landroidx/media3/common/video/HardwareBufferPool$HardwareBufferWithFence;->hardwareBuffer:Landroid/hardware/HardwareBuffer;

    invoke-virtual {v1}, Landroid/hardware/HardwareBuffer;->close()V

    .line 183
    iget-object v1, v2, Landroidx/media3/common/video/HardwareBufferPool$HardwareBufferWithFence;->acquireFence:Landroidx/media3/common/video/SyncFenceWrapper;

    invoke-direct {p0, v1}, Landroidx/media3/common/video/HardwareBufferPool;->closeFence(Landroidx/media3/common/video/SyncFenceWrapper;)V

    goto :goto_0

    .line 185
    .end local v2    # "hardwareBufferWithFence":Landroidx/media3/common/video/HardwareBufferPool$HardwareBufferWithFence;
    :cond_1
    monitor-exit v0

    .line 186
    return-void

    .line 185
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
