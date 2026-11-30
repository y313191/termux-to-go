.class Lcom/termux/app/ux/ServicePanelView$17$1;
.super Ljava/lang/Object;
.source "ServicePanelView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/ServicePanelView$17;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/termux/app/ux/ServicePanelView$17;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/ServicePanelView$17;)V
    .locals 0

    .line 919
    iput-object p1, p0, Lcom/termux/app/ux/ServicePanelView$17$1;->this$1:Lcom/termux/app/ux/ServicePanelView$17;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 921
    invoke-static {}, Lcom/termux/app/ux/BoreTunnel;->stop()V

    .line 922
    invoke-static {}, Lcom/termux/app/ux/FrpClient;->stop()V

    const-wide/16 v0, 0x190

    .line 924
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    nop

    .line 927
    :goto_0
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView$17$1;->this$1:Lcom/termux/app/ux/ServicePanelView$17;

    iget-object v0, v0, Lcom/termux/app/ux/ServicePanelView$17;->val$eng:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    if-nez v0, :cond_0

    .line 928
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView$17$1;->this$1:Lcom/termux/app/ux/ServicePanelView$17;

    iget-object v0, v0, Lcom/termux/app/ux/ServicePanelView$17;->this$0:Lcom/termux/app/ux/ServicePanelView;

    invoke-static {v0}, Lcom/termux/app/ux/ServicePanelView;->access$1400(Lcom/termux/app/ux/ServicePanelView;)Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0}, Lcom/termux/app/ux/BoreTunnel;->start(Landroid/content/Context;)Z

    goto :goto_1

    .line 930
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView$17$1;->this$1:Lcom/termux/app/ux/ServicePanelView$17;

    iget-object v0, v0, Lcom/termux/app/ux/ServicePanelView$17;->this$0:Lcom/termux/app/ux/ServicePanelView;

    invoke-static {v0}, Lcom/termux/app/ux/ServicePanelView;->access$1400(Lcom/termux/app/ux/ServicePanelView;)Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0}, Lcom/termux/app/ux/FrpClient;->start(Landroid/content/Context;)Z

    .line 932
    :goto_1
    invoke-static {}, Lcom/termux/app/ux/ServicePanelView;->access$100()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/termux/app/ux/ServicePanelView$17$1$1;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/ServicePanelView$17$1$1;-><init>(Lcom/termux/app/ux/ServicePanelView$17$1;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
