.class Lcom/termux/app/ux/ServicePanelView$1;
.super Ljava/lang/Object;
.source "ServicePanelView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/ServicePanelView;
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

    .line 71
    iput-object p1, p0, Lcom/termux/app/ux/ServicePanelView$1;->this$0:Lcom/termux/app/ux/ServicePanelView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 73
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView$1;->this$0:Lcom/termux/app/ux/ServicePanelView;

    invoke-static {v0}, Lcom/termux/app/ux/ServicePanelView;->access$000(Lcom/termux/app/ux/ServicePanelView;)V

    .line 74
    iget-object v0, p0, Lcom/termux/app/ux/ServicePanelView$1;->this$0:Lcom/termux/app/ux/ServicePanelView;

    invoke-virtual {v0}, Lcom/termux/app/ux/ServicePanelView;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 75
    invoke-static {}, Lcom/termux/app/ux/ServicePanelView;->access$100()Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x4b0

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 77
    :cond_0
    return-void
.end method
