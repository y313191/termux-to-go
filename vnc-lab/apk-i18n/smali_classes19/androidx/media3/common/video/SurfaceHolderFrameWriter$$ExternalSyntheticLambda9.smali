.class public final synthetic Landroidx/media3/common/video/SurfaceHolderFrameWriter$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroidx/media3/common/video/SurfaceHolderFrameWriter;

.field public final synthetic f$1:Landroidx/media3/common/video/DefaultHardwareBufferFrame;

.field public final synthetic f$2:J


# direct methods
.method public synthetic constructor <init>(Landroidx/media3/common/video/SurfaceHolderFrameWriter;Landroidx/media3/common/video/DefaultHardwareBufferFrame;J)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter$$ExternalSyntheticLambda9;->f$0:Landroidx/media3/common/video/SurfaceHolderFrameWriter;

    iput-object p2, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter$$ExternalSyntheticLambda9;->f$1:Landroidx/media3/common/video/DefaultHardwareBufferFrame;

    iput-wide p3, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter$$ExternalSyntheticLambda9;->f$2:J

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter$$ExternalSyntheticLambda9;->f$0:Landroidx/media3/common/video/SurfaceHolderFrameWriter;

    iget-object v1, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter$$ExternalSyntheticLambda9;->f$1:Landroidx/media3/common/video/DefaultHardwareBufferFrame;

    iget-wide v2, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter$$ExternalSyntheticLambda9;->f$2:J

    invoke-virtual {v0, v1, v2, v3}, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->lambda$queueInputFrame$9$androidx-media3-common-video-SurfaceHolderFrameWriter(Landroidx/media3/common/video/DefaultHardwareBufferFrame;J)V

    return-void
.end method
