.class Lcom/termux/app/ux/ServicePanelView$7;
.super Ljava/lang/Object;
.source "ServicePanelView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/ServicePanelView;->onPickRoot(II[Landroid/widget/TextView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/ServicePanelView;

.field final synthetic val$svc:I


# direct methods
.method constructor <init>(Lcom/termux/app/ux/ServicePanelView;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 474
    iput-object p1, p0, Lcom/termux/app/ux/ServicePanelView$7;->this$0:Lcom/termux/app/ux/ServicePanelView;

    iput p2, p0, Lcom/termux/app/ux/ServicePanelView$7;->val$svc:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 476
    iget v0, p0, Lcom/termux/app/ux/ServicePanelView$7;->val$svc:I

    if-nez v0, :cond_0

    .line 477
    invoke-static {}, Lcom/termux/app/ux/HttpFileServer;->stopServer()V

    goto :goto_0

    .line 479
    :cond_0
    invoke-static {}, Lcom/termux/app/ux/FtpServer;->stopServer()V

    .line 482
    :goto_0
    const-wide/16 v0, 0x12c

    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 484
    goto :goto_1

    .line 483
    :catch_0
    move-exception v0

    .line 485
    :goto_1
    iget v0, p0, Lcom/termux/app/ux/ServicePanelView$7;->val$svc:I

    if-nez v0, :cond_1

    .line 486
    invoke-static {}, Lcom/termux/app/ux/HttpFileServer;->startServer()Ljava/lang/String;

    goto :goto_2

    .line 488
    :cond_1
    invoke-static {}, Lcom/termux/app/ux/FtpServer;->startServer()I

    .line 490
    :goto_2
    invoke-static {}, Lcom/termux/app/ux/ServicePanelView;->access$100()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/termux/app/ux/ServicePanelView$7$1;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/ServicePanelView$7$1;-><init>(Lcom/termux/app/ux/ServicePanelView$7;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 495
    return-void
.end method
