.class Lcom/termux/app/ux/ServicePanelView$12$1;
.super Ljava/lang/Object;
.source "ServicePanelView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/ServicePanelView$12;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/termux/app/ux/ServicePanelView$12;

.field final synthetic val$port:I


# direct methods
.method constructor <init>(Lcom/termux/app/ux/ServicePanelView$12;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 598
    iput-object p1, p0, Lcom/termux/app/ux/ServicePanelView$12$1;->this$1:Lcom/termux/app/ux/ServicePanelView$12;

    iput p2, p0, Lcom/termux/app/ux/ServicePanelView$12$1;->val$port:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 600
    iget v0, p0, Lcom/termux/app/ux/ServicePanelView$12$1;->val$port:I

    const/4 v1, 0x0

    if-lez v0, :cond_1

    .line 601
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView$12$1;->this$1:Lcom/termux/app/ux/ServicePanelView$12;

    iget-object v0, v0, Lcom/termux/app/ux/ServicePanelView$12;->this$0:Lcom/termux/app/ux/ServicePanelView;

    iget-object v2, p0, Lcom/termux/app/ux/ServicePanelView$12$1;->this$1:Lcom/termux/app/ux/ServicePanelView$12;

    iget-object v2, v2, Lcom/termux/app/ux/ServicePanelView$12;->this$0:Lcom/termux/app/ux/ServicePanelView;

    invoke-static {v2}, Lcom/termux/app/ux/ServicePanelView;->access$1300(Lcom/termux/app/ux/ServicePanelView;)Landroid/widget/Switch;

    move-result-object v2

    const/4 v3, 0x1

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/termux/app/ux/ServicePanelView$12$1;->this$1:Lcom/termux/app/ux/ServicePanelView$12;

    iget-object v2, v2, Lcom/termux/app/ux/ServicePanelView$12;->this$0:Lcom/termux/app/ux/ServicePanelView;

    invoke-static {v2}, Lcom/termux/app/ux/ServicePanelView;->access$1300(Lcom/termux/app/ux/ServicePanelView;)Landroid/widget/Switch;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/Switch;->isChecked()Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    invoke-static {v0, v1, v3}, Lcom/termux/app/ux/ServicePanelView;->access$1100(Lcom/termux/app/ux/ServicePanelView;ZZ)V

    .line 602
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView$12$1;->this$1:Lcom/termux/app/ux/ServicePanelView$12;

    iget-object v0, v0, Lcom/termux/app/ux/ServicePanelView$12;->this$0:Lcom/termux/app/ux/ServicePanelView;

    const-string v1, "FTP \u670d\u52a1\u5df2\u5f00\u542f"

    invoke-static {v0, v1}, Lcom/termux/app/ux/ServicePanelView;->access$1200(Lcom/termux/app/ux/ServicePanelView;Ljava/lang/String;)V

    goto :goto_0

    .line 604
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView$12$1;->this$1:Lcom/termux/app/ux/ServicePanelView$12;

    iget-object v0, v0, Lcom/termux/app/ux/ServicePanelView$12;->this$0:Lcom/termux/app/ux/ServicePanelView;

    iget-object v2, p0, Lcom/termux/app/ux/ServicePanelView$12$1;->this$1:Lcom/termux/app/ux/ServicePanelView$12;

    iget-object v2, v2, Lcom/termux/app/ux/ServicePanelView$12;->this$0:Lcom/termux/app/ux/ServicePanelView;

    invoke-static {v2}, Lcom/termux/app/ux/ServicePanelView;->access$1000(Lcom/termux/app/ux/ServicePanelView;)Landroid/widget/Switch;

    move-result-object v2

    invoke-static {v0, v2, v1}, Lcom/termux/app/ux/ServicePanelView;->access$1400(Lcom/termux/app/ux/ServicePanelView;Landroid/widget/Switch;Z)V

    .line 605
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView$12$1;->this$1:Lcom/termux/app/ux/ServicePanelView$12;

    iget-object v0, v0, Lcom/termux/app/ux/ServicePanelView$12;->this$0:Lcom/termux/app/ux/ServicePanelView;

    const-string v1, "FTP \u670d\u52a1\u542f\u52a8\u5931\u8d25"

    invoke-static {v0, v1}, Lcom/termux/app/ux/ServicePanelView;->access$1200(Lcom/termux/app/ux/ServicePanelView;Ljava/lang/String;)V

    .line 607
    :goto_0
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView$12$1;->this$1:Lcom/termux/app/ux/ServicePanelView$12;

    iget-object v0, v0, Lcom/termux/app/ux/ServicePanelView$12;->this$0:Lcom/termux/app/ux/ServicePanelView;

    invoke-virtual {v0}, Lcom/termux/app/ux/ServicePanelView;->refresh()V

    .line 608
    return-void
.end method
