.class Lcom/termux/app/ux/ServicePanelView$19$1;
.super Ljava/lang/Object;
.source "ServicePanelView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/ServicePanelView$19;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/termux/app/ux/ServicePanelView$19;

.field final synthetic val$ctx:Landroid/app/Activity;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/ServicePanelView$19;Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 945
    iput-object p1, p0, Lcom/termux/app/ux/ServicePanelView$19$1;->this$1:Lcom/termux/app/ux/ServicePanelView$19;

    iput-object p2, p0, Lcom/termux/app/ux/ServicePanelView$19$1;->val$ctx:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    const-wide/16 v0, 0x190

    .line 948
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 951
    :catch_0
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView$19$1;->val$ctx:Landroid/app/Activity;

    invoke-static {v0}, Lcom/termux/app/ux/FrpClient;->start(Landroid/content/Context;)Z

    .line 952
    invoke-static {}, Lcom/termux/app/ux/ServicePanelView;->access$200()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/termux/app/ux/ServicePanelView$19$1$1;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/ServicePanelView$19$1$1;-><init>(Lcom/termux/app/ux/ServicePanelView$19$1;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
