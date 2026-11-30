.class Lcom/termux/app/ux/ServicePanelView$11$1;
.super Ljava/lang/Object;
.source "ServicePanelView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/ServicePanelView$11;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/termux/app/ux/ServicePanelView$11;

.field final synthetic val$url:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/ServicePanelView$11;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 564
    iput-object p1, p0, Lcom/termux/app/ux/ServicePanelView$11$1;->this$1:Lcom/termux/app/ux/ServicePanelView$11;

    iput-object p2, p0, Lcom/termux/app/ux/ServicePanelView$11$1;->val$url:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 566
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView$11$1;->val$url:Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 567
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView$11$1;->this$1:Lcom/termux/app/ux/ServicePanelView$11;

    iget-object v0, v0, Lcom/termux/app/ux/ServicePanelView$11;->this$0:Lcom/termux/app/ux/ServicePanelView;

    iget-object v2, p0, Lcom/termux/app/ux/ServicePanelView$11$1;->this$1:Lcom/termux/app/ux/ServicePanelView$11;

    iget-object v2, v2, Lcom/termux/app/ux/ServicePanelView$11;->this$0:Lcom/termux/app/ux/ServicePanelView;

    invoke-static {v2}, Lcom/termux/app/ux/ServicePanelView;->access$1000(Lcom/termux/app/ux/ServicePanelView;)Landroid/widget/Switch;

    move-result-object v2

    const/4 v3, 0x1

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/termux/app/ux/ServicePanelView$11$1;->this$1:Lcom/termux/app/ux/ServicePanelView$11;

    iget-object v2, v2, Lcom/termux/app/ux/ServicePanelView$11;->this$0:Lcom/termux/app/ux/ServicePanelView;

    invoke-static {v2}, Lcom/termux/app/ux/ServicePanelView;->access$1000(Lcom/termux/app/ux/ServicePanelView;)Landroid/widget/Switch;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/Switch;->isChecked()Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    invoke-static {v0, v3, v1}, Lcom/termux/app/ux/ServicePanelView;->access$1100(Lcom/termux/app/ux/ServicePanelView;ZZ)V

    .line 568
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView$11$1;->this$1:Lcom/termux/app/ux/ServicePanelView$11;

    iget-object v0, v0, Lcom/termux/app/ux/ServicePanelView$11;->this$0:Lcom/termux/app/ux/ServicePanelView;

    const-string v1, "Web \u670d\u52a1\u5df2\u5f00\u542f"

    invoke-static {v0, v1}, Lcom/termux/app/ux/ServicePanelView;->access$1200(Lcom/termux/app/ux/ServicePanelView;Ljava/lang/String;)V

    goto :goto_0

    .line 570
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView$11$1;->this$1:Lcom/termux/app/ux/ServicePanelView$11;

    iget-object v0, v0, Lcom/termux/app/ux/ServicePanelView$11;->this$0:Lcom/termux/app/ux/ServicePanelView;

    iget-object v2, p0, Lcom/termux/app/ux/ServicePanelView$11$1;->this$1:Lcom/termux/app/ux/ServicePanelView$11;

    iget-object v2, v2, Lcom/termux/app/ux/ServicePanelView$11;->this$0:Lcom/termux/app/ux/ServicePanelView;

    invoke-static {v2}, Lcom/termux/app/ux/ServicePanelView;->access$1300(Lcom/termux/app/ux/ServicePanelView;)Landroid/widget/Switch;

    move-result-object v2

    invoke-static {v0, v2, v1}, Lcom/termux/app/ux/ServicePanelView;->access$1400(Lcom/termux/app/ux/ServicePanelView;Landroid/widget/Switch;Z)V

    .line 571
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView$11$1;->this$1:Lcom/termux/app/ux/ServicePanelView$11;

    iget-object v0, v0, Lcom/termux/app/ux/ServicePanelView$11;->this$0:Lcom/termux/app/ux/ServicePanelView;

    const-string v1, "Web \u670d\u52a1\u542f\u52a8\u5931\u8d25"

    invoke-static {v0, v1}, Lcom/termux/app/ux/ServicePanelView;->access$1200(Lcom/termux/app/ux/ServicePanelView;Ljava/lang/String;)V

    .line 573
    :goto_0
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView$11$1;->this$1:Lcom/termux/app/ux/ServicePanelView$11;

    iget-object v0, v0, Lcom/termux/app/ux/ServicePanelView$11;->this$0:Lcom/termux/app/ux/ServicePanelView;

    invoke-virtual {v0}, Lcom/termux/app/ux/ServicePanelView;->refresh()V

    .line 574
    return-void
.end method
