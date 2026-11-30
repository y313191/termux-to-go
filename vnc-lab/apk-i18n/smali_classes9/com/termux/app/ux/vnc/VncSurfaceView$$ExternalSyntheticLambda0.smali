.class public final synthetic Lcom/termux/app/ux/vnc/VncSurfaceView$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/termux/app/ux/vnc/VncSurfaceView;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/termux/app/ux/vnc/VncSurfaceView;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/termux/app/ux/vnc/VncSurfaceView$$ExternalSyntheticLambda0;->f$0:Lcom/termux/app/ux/vnc/VncSurfaceView;

    iput-object p2, p0, Lcom/termux/app/ux/vnc/VncSurfaceView$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/termux/app/ux/vnc/VncSurfaceView$$ExternalSyntheticLambda0;->f$0:Lcom/termux/app/ux/vnc/VncSurfaceView;

    iget-object v1, p0, Lcom/termux/app/ux/vnc/VncSurfaceView$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/vnc/VncSurfaceView;->lambda$notifyDisconnected$5$com-termux-app-ux-vnc-VncSurfaceView(Ljava/lang/String;)V

    return-void
.end method
