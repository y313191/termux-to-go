.class Lcom/termux/app/ux/ServicePanelView$12;
.super Ljava/lang/Object;
.source "ServicePanelView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/ServicePanelView;->onToggleFtp(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/ServicePanelView;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/ServicePanelView;)V
    .locals 0

    .line 599
    iput-object p1, p0, Lcom/termux/app/ux/ServicePanelView$12;->this$0:Lcom/termux/app/ux/ServicePanelView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 601
    invoke-static {}, Lcom/termux/app/ux/FtpServer;->startServer()I

    move-result v0

    .line 602
    invoke-static {}, Lcom/termux/app/ux/ServicePanelView;->access$100()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/termux/app/ux/ServicePanelView$12$1;

    invoke-direct {v2, p0, v0}, Lcom/termux/app/ux/ServicePanelView$12$1;-><init>(Lcom/termux/app/ux/ServicePanelView$12;I)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 614
    return-void
.end method
