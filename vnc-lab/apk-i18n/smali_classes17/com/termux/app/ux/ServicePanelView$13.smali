.class Lcom/termux/app/ux/ServicePanelView$13;
.super Ljava/lang/Object;
.source "ServicePanelView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/ServicePanelView;->onToggleTunnel(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/ServicePanelView;

.field final synthetic val$e:I


# direct methods
.method constructor <init>(Lcom/termux/app/ux/ServicePanelView;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 698
    iput-object p1, p0, Lcom/termux/app/ux/ServicePanelView$13;->this$0:Lcom/termux/app/ux/ServicePanelView;

    iput p2, p0, Lcom/termux/app/ux/ServicePanelView$13;->val$e:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 700
    iget v0, p0, Lcom/termux/app/ux/ServicePanelView$13;->val$e:I

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView$13;->this$0:Lcom/termux/app/ux/ServicePanelView;

    invoke-static {v0}, Lcom/termux/app/ux/ServicePanelView;->access$1500(Lcom/termux/app/ux/ServicePanelView;)Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0}, Lcom/termux/app/ux/BoreTunnel;->start(Landroid/content/Context;)Z

    move-result v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView$13;->this$0:Lcom/termux/app/ux/ServicePanelView;

    invoke-static {v0}, Lcom/termux/app/ux/ServicePanelView;->access$1500(Lcom/termux/app/ux/ServicePanelView;)Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0}, Lcom/termux/app/ux/FrpClient;->start(Landroid/content/Context;)Z

    move-result v0

    .line 701
    :goto_0
    invoke-static {}, Lcom/termux/app/ux/ServicePanelView;->access$100()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/termux/app/ux/ServicePanelView$13$1;

    invoke-direct {v2, p0, v0}, Lcom/termux/app/ux/ServicePanelView$13$1;-><init>(Lcom/termux/app/ux/ServicePanelView$13;Z)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 713
    return-void
.end method
