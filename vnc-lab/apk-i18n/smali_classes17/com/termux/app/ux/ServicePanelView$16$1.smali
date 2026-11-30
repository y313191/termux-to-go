.class Lcom/termux/app/ux/ServicePanelView$16$1;
.super Ljava/lang/Object;
.source "ServicePanelView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/ServicePanelView$16;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/termux/app/ux/ServicePanelView$16;

.field final synthetic val$ok:Z


# direct methods
.method constructor <init>(Lcom/termux/app/ux/ServicePanelView$16;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 678
    iput-object p1, p0, Lcom/termux/app/ux/ServicePanelView$16$1;->this$1:Lcom/termux/app/ux/ServicePanelView$16;

    iput-boolean p2, p0, Lcom/termux/app/ux/ServicePanelView$16$1;->val$ok:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 680
    iget-boolean v0, p0, Lcom/termux/app/ux/ServicePanelView$16$1;->val$ok:Z

    if-nez v0, :cond_1

    .line 681
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView$16$1;->this$1:Lcom/termux/app/ux/ServicePanelView$16;

    iget-object v0, v0, Lcom/termux/app/ux/ServicePanelView$16;->this$0:Lcom/termux/app/ux/ServicePanelView;

    iget-object v1, p0, Lcom/termux/app/ux/ServicePanelView$16$1;->this$1:Lcom/termux/app/ux/ServicePanelView$16;

    iget-object v1, v1, Lcom/termux/app/ux/ServicePanelView$16;->this$0:Lcom/termux/app/ux/ServicePanelView;

    invoke-static {v1}, Lcom/termux/app/ux/ServicePanelView;->access$1900(Lcom/termux/app/ux/ServicePanelView;)Landroid/widget/Switch;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/termux/app/ux/ServicePanelView;->access$1600(Lcom/termux/app/ux/ServicePanelView;Landroid/widget/Switch;Z)V

    .line 682
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView$16$1;->this$1:Lcom/termux/app/ux/ServicePanelView$16;

    iget-object v0, v0, Lcom/termux/app/ux/ServicePanelView$16;->this$0:Lcom/termux/app/ux/ServicePanelView;

    invoke-static {v0}, Lcom/termux/app/ux/ServicePanelView;->access$1700(Lcom/termux/app/ux/ServicePanelView;)Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0, v2}, Lcom/termux/app/ux/BoreTunnel;->setAutoStart(Landroid/content/Context;Z)V

    .line 683
    invoke-static {}, Lcom/termux/app/ux/BoreTunnel;->detailText()Ljava/lang/String;

    move-result-object v0

    .line 684
    iget-object v1, p0, Lcom/termux/app/ux/ServicePanelView$16$1;->this$1:Lcom/termux/app/ux/ServicePanelView$16;

    iget-object v1, v1, Lcom/termux/app/ux/ServicePanelView$16;->this$0:Lcom/termux/app/ux/ServicePanelView;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-static {}, Lcom/termux/app/ux/BoreTunnel;->statusText()Ljava/lang/String;

    move-result-object v0

    :cond_0
    invoke-static {v1, v0}, Lcom/termux/app/ux/ServicePanelView;->access$1400(Lcom/termux/app/ux/ServicePanelView;Ljava/lang/String;)V

    .line 686
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView$16$1;->this$1:Lcom/termux/app/ux/ServicePanelView$16;

    iget-object v0, v0, Lcom/termux/app/ux/ServicePanelView$16;->this$0:Lcom/termux/app/ux/ServicePanelView;

    invoke-static {v0}, Lcom/termux/app/ux/ServicePanelView;->access$100(Lcom/termux/app/ux/ServicePanelView;)V

    .line 687
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView$16$1;->this$1:Lcom/termux/app/ux/ServicePanelView$16;

    iget-object v0, v0, Lcom/termux/app/ux/ServicePanelView$16;->this$0:Lcom/termux/app/ux/ServicePanelView;

    invoke-virtual {v0}, Lcom/termux/app/ux/ServicePanelView;->refresh()V

    return-void
.end method
