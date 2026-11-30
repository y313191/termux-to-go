.class public final synthetic Lcom/termux/app/ux/vnc/VncSurfaceView$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/termux/app/ux/vnc/VncSurfaceView;

.field public final synthetic f$1:I

.field public final synthetic f$2:I

.field public final synthetic f$3:Z


# direct methods
.method public synthetic constructor <init>(Lcom/termux/app/ux/vnc/VncSurfaceView;IIZ)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/termux/app/ux/vnc/VncSurfaceView$$ExternalSyntheticLambda8;->f$0:Lcom/termux/app/ux/vnc/VncSurfaceView;

    iput p2, p0, Lcom/termux/app/ux/vnc/VncSurfaceView$$ExternalSyntheticLambda8;->f$1:I

    iput p3, p0, Lcom/termux/app/ux/vnc/VncSurfaceView$$ExternalSyntheticLambda8;->f$2:I

    iput-boolean p4, p0, Lcom/termux/app/ux/vnc/VncSurfaceView$$ExternalSyntheticLambda8;->f$3:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView$$ExternalSyntheticLambda8;->f$0:Lcom/termux/app/ux/vnc/VncSurfaceView;

    iget v1, p0, Lcom/termux/app/ux/vnc/VncSurfaceView$$ExternalSyntheticLambda8;->f$1:I

    iget v2, p0, Lcom/termux/app/ux/vnc/VncSurfaceView$$ExternalSyntheticLambda8;->f$2:I

    iget-boolean v3, p0, Lcom/termux/app/ux/vnc/VncSurfaceView$$ExternalSyntheticLambda8;->f$3:Z

    invoke-virtual {v0, v1, v2, v3}, Lcom/termux/app/ux/vnc/VncSurfaceView;->lambda$injectKeyEvent$2$com-termux-app-ux-vnc-VncSurfaceView(IIZ)V

    return-void
.end method
