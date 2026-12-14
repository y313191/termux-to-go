.class public final synthetic Landroidx/media3/common/video/SurfaceHolderFrameWriter$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/view/SurfaceHolder;


# direct methods
.method public synthetic constructor <init>(Landroid/view/SurfaceHolder;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter$$ExternalSyntheticLambda0;->f$0:Landroid/view/SurfaceHolder;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter$$ExternalSyntheticLambda0;->f$0:Landroid/view/SurfaceHolder;

    invoke-static {v0}, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->lambda$setSurfaceHolder$0(Landroid/view/SurfaceHolder;)V

    return-void
.end method
