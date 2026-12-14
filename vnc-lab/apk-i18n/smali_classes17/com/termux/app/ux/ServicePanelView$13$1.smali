.class Lcom/termux/app/ux/ServicePanelView$13$1;
.super Ljava/lang/Object;
.source "ServicePanelView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/ServicePanelView$13;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/termux/app/ux/ServicePanelView$13;

.field final synthetic val$ok:Z


# direct methods
.method constructor <init>(Lcom/termux/app/ux/ServicePanelView$13;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 714
    iput-object p1, p0, Lcom/termux/app/ux/ServicePanelView$13$1;->this$1:Lcom/termux/app/ux/ServicePanelView$13;

    iput-boolean p2, p0, Lcom/termux/app/ux/ServicePanelView$13$1;->val$ok:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 716
    iget-boolean v0, p0, Lcom/termux/app/ux/ServicePanelView$13$1;->val$ok:Z

    if-nez v0, :cond_1

    .line 717
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView$13$1;->this$1:Lcom/termux/app/ux/ServicePanelView$13;

    iget-object v0, v0, Lcom/termux/app/ux/ServicePanelView$13;->this$0:Lcom/termux/app/ux/ServicePanelView;

    iget-object v1, p0, Lcom/termux/app/ux/ServicePanelView$13$1;->this$1:Lcom/termux/app/ux/ServicePanelView$13;

    iget-object v1, v1, Lcom/termux/app/ux/ServicePanelView$13;->this$0:Lcom/termux/app/ux/ServicePanelView;

    invoke-static {v1}, Lcom/termux/app/ux/ServicePanelView;->access$1600(Lcom/termux/app/ux/ServicePanelView;)Landroid/widget/Switch;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/termux/app/ux/ServicePanelView;->access$1400(Lcom/termux/app/ux/ServicePanelView;Landroid/widget/Switch;Z)V

    .line 718
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView$13$1;->this$1:Lcom/termux/app/ux/ServicePanelView$13;

    iget-object v0, v0, Lcom/termux/app/ux/ServicePanelView$13;->this$0:Lcom/termux/app/ux/ServicePanelView;

    invoke-static {v0, v2}, Lcom/termux/app/ux/ServicePanelView;->access$1700(Lcom/termux/app/ux/ServicePanelView;Z)V

    .line 719
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView$13$1;->this$1:Lcom/termux/app/ux/ServicePanelView$13;

    iget-object v0, v0, Lcom/termux/app/ux/ServicePanelView$13;->this$0:Lcom/termux/app/ux/ServicePanelView;

    iget-object v1, p0, Lcom/termux/app/ux/ServicePanelView$13$1;->this$1:Lcom/termux/app/ux/ServicePanelView$13;

    iget v1, v1, Lcom/termux/app/ux/ServicePanelView$13;->val$e:I

    invoke-static {v0, v1}, Lcom/termux/app/ux/ServicePanelView;->access$1800(Lcom/termux/app/ux/ServicePanelView;I)Ljava/lang/String;

    move-result-object v0

    .line 720
    iget-object v1, p0, Lcom/termux/app/ux/ServicePanelView$13$1;->this$1:Lcom/termux/app/ux/ServicePanelView$13;

    iget-object v1, v1, Lcom/termux/app/ux/ServicePanelView$13;->this$0:Lcom/termux/app/ux/ServicePanelView;

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lcom/termux/app/ux/ServicePanelView;->access$1902(Lcom/termux/app/ux/ServicePanelView;Z)Z

    .line 721
    iget-object v1, p0, Lcom/termux/app/ux/ServicePanelView$13$1;->this$1:Lcom/termux/app/ux/ServicePanelView$13;

    iget-object v1, v1, Lcom/termux/app/ux/ServicePanelView$13;->this$0:Lcom/termux/app/ux/ServicePanelView;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView$13$1;->this$1:Lcom/termux/app/ux/ServicePanelView$13;

    iget-object v0, v0, Lcom/termux/app/ux/ServicePanelView$13;->this$0:Lcom/termux/app/ux/ServicePanelView;

    iget-object v2, p0, Lcom/termux/app/ux/ServicePanelView$13$1;->this$1:Lcom/termux/app/ux/ServicePanelView$13;

    iget v2, v2, Lcom/termux/app/ux/ServicePanelView$13;->val$e:I

    invoke-static {v0, v2}, Lcom/termux/app/ux/ServicePanelView;->access$2000(Lcom/termux/app/ux/ServicePanelView;I)Ljava/lang/String;

    move-result-object v0

    :cond_0
    invoke-static {v1, v0}, Lcom/termux/app/ux/ServicePanelView;->access$1200(Lcom/termux/app/ux/ServicePanelView;Ljava/lang/String;)V

    .line 723
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView$13$1;->this$1:Lcom/termux/app/ux/ServicePanelView$13;

    iget-object v0, v0, Lcom/termux/app/ux/ServicePanelView$13;->this$0:Lcom/termux/app/ux/ServicePanelView;

    invoke-static {v0}, Lcom/termux/app/ux/ServicePanelView;->access$000(Lcom/termux/app/ux/ServicePanelView;)V

    .line 724
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView$13$1;->this$1:Lcom/termux/app/ux/ServicePanelView$13;

    iget-object v0, v0, Lcom/termux/app/ux/ServicePanelView$13;->this$0:Lcom/termux/app/ux/ServicePanelView;

    invoke-virtual {v0}, Lcom/termux/app/ux/ServicePanelView;->refresh()V

    .line 725
    return-void
.end method
