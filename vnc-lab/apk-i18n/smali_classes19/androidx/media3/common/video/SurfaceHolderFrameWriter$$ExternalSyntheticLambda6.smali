.class public final synthetic Landroidx/media3/common/video/SurfaceHolderFrameWriter$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroidx/media3/common/video/SurfaceHolderFrameWriter;

.field public final synthetic f$1:Ljava/io/IOException;


# direct methods
.method public synthetic constructor <init>(Landroidx/media3/common/video/SurfaceHolderFrameWriter;Ljava/io/IOException;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter$$ExternalSyntheticLambda6;->f$0:Landroidx/media3/common/video/SurfaceHolderFrameWriter;

    iput-object p2, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter$$ExternalSyntheticLambda6;->f$1:Ljava/io/IOException;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter$$ExternalSyntheticLambda6;->f$0:Landroidx/media3/common/video/SurfaceHolderFrameWriter;

    iget-object v1, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter$$ExternalSyntheticLambda6;->f$1:Ljava/io/IOException;

    invoke-virtual {v0, v1}, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->lambda$queueInputFrame$6$androidx-media3-common-video-SurfaceHolderFrameWriter(Ljava/io/IOException;)V

    return-void
.end method
