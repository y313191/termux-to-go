.class Lcom/termux/app/ux/ServicePanelView$5$1;
.super Ljava/lang/Object;
.source "ServicePanelView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/ServicePanelView$5;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/termux/app/ux/ServicePanelView$5;

.field final synthetic val$url:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/ServicePanelView$5;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 405
    iput-object p1, p0, Lcom/termux/app/ux/ServicePanelView$5$1;->this$1:Lcom/termux/app/ux/ServicePanelView$5;

    iput-object p2, p0, Lcom/termux/app/ux/ServicePanelView$5$1;->val$url:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 407
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView$5$1;->val$url:Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_30

    .line 408
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView$5$1;->this$1:Lcom/termux/app/ux/ServicePanelView$5;

    iget-object v0, v0, Lcom/termux/app/ux/ServicePanelView$5;->this$0:Lcom/termux/app/ux/ServicePanelView;

    iget-object v2, p0, Lcom/termux/app/ux/ServicePanelView$5$1;->this$1:Lcom/termux/app/ux/ServicePanelView$5;

    iget-object v2, v2, Lcom/termux/app/ux/ServicePanelView$5;->this$0:Lcom/termux/app/ux/ServicePanelView;

    # getter for: Lcom/termux/app/ux/ServicePanelView;->ftpSwitch:Landroid/widget/Switch;
    invoke-static {v2}, Lcom/termux/app/ux/ServicePanelView;->access$400(Lcom/termux/app/ux/ServicePanelView;)Landroid/widget/Switch;

    move-result-object v2

    const/4 v3, 0x1

    if-eqz v2, :cond_23

    iget-object v2, p0, Lcom/termux/app/ux/ServicePanelView$5$1;->this$1:Lcom/termux/app/ux/ServicePanelView$5;

    iget-object v2, v2, Lcom/termux/app/ux/ServicePanelView$5;->this$0:Lcom/termux/app/ux/ServicePanelView;

    # getter for: Lcom/termux/app/ux/ServicePanelView;->ftpSwitch:Landroid/widget/Switch;
    invoke-static {v2}, Lcom/termux/app/ux/ServicePanelView;->access$400(Lcom/termux/app/ux/ServicePanelView;)Landroid/widget/Switch;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/Switch;->isChecked()Z

    move-result v2

    if-eqz v2, :cond_23

    const/4 v1, 0x1

    :cond_23
    # invokes: Lcom/termux/app/ux/ServicePanelView;->prefs(ZZ)V
    invoke-static {v0, v3, v1}, Lcom/termux/app/ux/ServicePanelView;->access$500(Lcom/termux/app/ux/ServicePanelView;ZZ)V

    .line 409
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView$5$1;->this$1:Lcom/termux/app/ux/ServicePanelView$5;

    iget-object v0, v0, Lcom/termux/app/ux/ServicePanelView$5;->this$0:Lcom/termux/app/ux/ServicePanelView;

    const-string v1, "Web \u670d\u52a1\u5df2\u5f00\u542f"

    # invokes: Lcom/termux/app/ux/ServicePanelView;->toast(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/termux/app/ux/ServicePanelView;->access$600(Lcom/termux/app/ux/ServicePanelView;Ljava/lang/String;)V

    goto :goto_48

    .line 411
    :cond_30
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView$5$1;->this$1:Lcom/termux/app/ux/ServicePanelView$5;

    iget-object v0, v0, Lcom/termux/app/ux/ServicePanelView$5;->this$0:Lcom/termux/app/ux/ServicePanelView;

    iget-object v2, p0, Lcom/termux/app/ux/ServicePanelView$5$1;->this$1:Lcom/termux/app/ux/ServicePanelView$5;

    iget-object v2, v2, Lcom/termux/app/ux/ServicePanelView$5;->this$0:Lcom/termux/app/ux/ServicePanelView;

    # getter for: Lcom/termux/app/ux/ServicePanelView;->webSwitch:Landroid/widget/Switch;
    invoke-static {v2}, Lcom/termux/app/ux/ServicePanelView;->access$700(Lcom/termux/app/ux/ServicePanelView;)Landroid/widget/Switch;

    move-result-object v2

    # invokes: Lcom/termux/app/ux/ServicePanelView;->setSilent(Landroid/widget/Switch;Z)V
    invoke-static {v0, v2, v1}, Lcom/termux/app/ux/ServicePanelView;->access$800(Lcom/termux/app/ux/ServicePanelView;Landroid/widget/Switch;Z)V

    .line 412
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView$5$1;->this$1:Lcom/termux/app/ux/ServicePanelView$5;

    iget-object v0, v0, Lcom/termux/app/ux/ServicePanelView$5;->this$0:Lcom/termux/app/ux/ServicePanelView;

    const-string v1, "Web \u670d\u52a1\u542f\u52a8\u5931\u8d25"

    # invokes: Lcom/termux/app/ux/ServicePanelView;->toast(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/termux/app/ux/ServicePanelView;->access$600(Lcom/termux/app/ux/ServicePanelView;Ljava/lang/String;)V

    .line 414
    :goto_48
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView$5$1;->this$1:Lcom/termux/app/ux/ServicePanelView$5;

    iget-object v0, v0, Lcom/termux/app/ux/ServicePanelView$5;->this$0:Lcom/termux/app/ux/ServicePanelView;

    invoke-virtual {v0}, Lcom/termux/app/ux/ServicePanelView;->refresh()V

    .line 415
    return-void
.end method
