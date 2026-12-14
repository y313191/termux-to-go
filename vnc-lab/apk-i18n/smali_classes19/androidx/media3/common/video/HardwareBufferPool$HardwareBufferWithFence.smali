.class public final Landroidx/media3/common/video/HardwareBufferPool$HardwareBufferWithFence;
.super Ljava/lang/Object;
.source "HardwareBufferPool.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/common/video/HardwareBufferPool;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "HardwareBufferWithFence"
.end annotation


# instance fields
.field public final acquireFence:Landroidx/media3/common/video/SyncFenceWrapper;

.field public final hardwareBuffer:Landroid/hardware/HardwareBuffer;


# direct methods
.method public constructor <init>(Landroid/hardware/HardwareBuffer;Landroidx/media3/common/video/SyncFenceWrapper;)V
    .locals 0
    .param p1, "hardwareBuffer"    # Landroid/hardware/HardwareBuffer;
    .param p2, "acquireFence"    # Landroidx/media3/common/video/SyncFenceWrapper;

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    iput-object p1, p0, Landroidx/media3/common/video/HardwareBufferPool$HardwareBufferWithFence;->hardwareBuffer:Landroid/hardware/HardwareBuffer;

    .line 58
    iput-object p2, p0, Landroidx/media3/common/video/HardwareBufferPool$HardwareBufferWithFence;->acquireFence:Landroidx/media3/common/video/SyncFenceWrapper;

    .line 59
    return-void
.end method
