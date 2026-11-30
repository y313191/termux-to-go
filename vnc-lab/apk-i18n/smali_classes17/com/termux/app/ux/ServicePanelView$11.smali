.class Lcom/termux/app/ux/ServicePanelView$11;
.super Ljava/lang/Object;
.source "ServicePanelView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/ServicePanelView;->onToggleWeb(Z)V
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

    .line 561
    iput-object p1, p0, Lcom/termux/app/ux/ServicePanelView$11;->this$0:Lcom/termux/app/ux/ServicePanelView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 563
    invoke-static {}, Lcom/termux/app/ux/HttpFileServer;->startServer()Ljava/lang/String;

    move-result-object v0

    .line 564
    invoke-static {}, Lcom/termux/app/ux/ServicePanelView;->access$100()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/termux/app/ux/ServicePanelView$11$1;

    invoke-direct {v2, p0, v0}, Lcom/termux/app/ux/ServicePanelView$11$1;-><init>(Lcom/termux/app/ux/ServicePanelView$11;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 576
    return-void
.end method
