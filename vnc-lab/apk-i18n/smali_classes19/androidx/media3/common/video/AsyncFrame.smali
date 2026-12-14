.class public final Landroidx/media3/common/video/AsyncFrame;
.super Ljava/lang/Object;
.source "AsyncFrame.java"


# instance fields
.field public final acquireFence:Landroidx/media3/common/video/SyncFenceWrapper;

.field public final frame:Landroidx/media3/common/video/Frame;


# direct methods
.method public constructor <init>(Landroidx/media3/common/video/Frame;Landroidx/media3/common/video/SyncFenceWrapper;)V
    .locals 0
    .param p1, "frame"    # Landroidx/media3/common/video/Frame;
    .param p2, "acquireFence"    # Landroidx/media3/common/video/SyncFenceWrapper;

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    iput-object p1, p0, Landroidx/media3/common/video/AsyncFrame;->frame:Landroidx/media3/common/video/Frame;

    .line 48
    iput-object p2, p0, Landroidx/media3/common/video/AsyncFrame;->acquireFence:Landroidx/media3/common/video/SyncFenceWrapper;

    .line 49
    return-void
.end method
