.class Lcom/termux/app/ux/ServicePanelView$15$1;
.super Ljava/lang/Object;
.source "ServicePanelView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/ServicePanelView$15;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/termux/app/ux/ServicePanelView$15;

.field final synthetic val$ok:Z


# direct methods
.method constructor <init>(Lcom/termux/app/ux/ServicePanelView$15;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 610
    iput-object p1, p0, Lcom/termux/app/ux/ServicePanelView$15$1;->this$1:Lcom/termux/app/ux/ServicePanelView$15;

    iput-boolean p2, p0, Lcom/termux/app/ux/ServicePanelView$15$1;->val$ok:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 612
    iget-boolean v0, p0, Lcom/termux/app/ux/ServicePanelView$15$1;->val$ok:Z

    if-nez v0, :cond_1

    .line 613
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView$15$1;->this$1:Lcom/termux/app/ux/ServicePanelView$15;

    iget-object v0, v0, Lcom/termux/app/ux/ServicePanelView$15;->this$0:Lcom/termux/app/ux/ServicePanelView;

    iget-object v1, p0, Lcom/termux/app/ux/ServicePanelView$15$1;->this$1:Lcom/termux/app/ux/ServicePanelView$15;

    iget-object v1, v1, Lcom/termux/app/ux/ServicePanelView$15;->this$0:Lcom/termux/app/ux/ServicePanelView;

    invoke-static {v1}, Lcom/termux/app/ux/ServicePanelView;->access$1800(Lcom/termux/app/ux/ServicePanelView;)Landroid/widget/Switch;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/termux/app/ux/ServicePanelView;->access$1600(Lcom/termux/app/ux/ServicePanelView;Landroid/widget/Switch;Z)V

    .line 614
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView$15$1;->this$1:Lcom/termux/app/ux/ServicePanelView$15;

    iget-object v0, v0, Lcom/termux/app/ux/ServicePanelView$15;->this$0:Lcom/termux/app/ux/ServicePanelView;

    invoke-static {v0}, Lcom/termux/app/ux/ServicePanelView;->access$1700(Lcom/termux/app/ux/ServicePanelView;)Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0, v2}, Lcom/termux/app/ux/FrpClient;->setAutoStart(Landroid/content/Context;Z)V

    .line 615
    invoke-static {}, Lcom/termux/app/ux/FrpClient;->detailText()Ljava/lang/String;

    move-result-object v0

    .line 616
    iget-object v1, p0, Lcom/termux/app/ux/ServicePanelView$15$1;->this$1:Lcom/termux/app/ux/ServicePanelView$15;

    iget-object v1, v1, Lcom/termux/app/ux/ServicePanelView$15;->this$0:Lcom/termux/app/ux/ServicePanelView;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-static {}, Lcom/termux/app/ux/FrpClient;->statusText()Ljava/lang/String;

    move-result-object v0

    :cond_0
    invoke-static {v1, v0}, Lcom/termux/app/ux/ServicePanelView;->access$1400(Lcom/termux/app/ux/ServicePanelView;Ljava/lang/String;)V

    .line 618
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView$15$1;->this$1:Lcom/termux/app/ux/ServicePanelView$15;

    iget-object v0, v0, Lcom/termux/app/ux/ServicePanelView$15;->this$0:Lcom/termux/app/ux/ServicePanelView;

    invoke-static {v0}, Lcom/termux/app/ux/ServicePanelView;->access$000(Lcom/termux/app/ux/ServicePanelView;)V

    return-void
.end method
