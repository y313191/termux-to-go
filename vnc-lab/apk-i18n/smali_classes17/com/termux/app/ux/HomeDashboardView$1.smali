.class Lcom/termux/app/ux/HomeDashboardView$1;
.super Ljava/lang/Object;
.source "HomeDashboardView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/HomeDashboardView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/HomeDashboardView;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/HomeDashboardView;)V
    .locals 0

    .line 38
    iput-object p1, p0, Lcom/termux/app/ux/HomeDashboardView$1;->this$0:Lcom/termux/app/ux/HomeDashboardView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 40
    iget-object v0, p0, Lcom/termux/app/ux/HomeDashboardView$1;->this$0:Lcom/termux/app/ux/HomeDashboardView;

    invoke-static {v0}, Lcom/termux/app/ux/HomeDashboardView;->access$000(Lcom/termux/app/ux/HomeDashboardView;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 41
    return-void

    .line 44
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/HomeDashboardView$1;->this$0:Lcom/termux/app/ux/HomeDashboardView;

    invoke-virtual {v0}, Lcom/termux/app/ux/HomeDashboardView;->isShown()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 45
    iget-object v0, p0, Lcom/termux/app/ux/HomeDashboardView$1;->this$0:Lcom/termux/app/ux/HomeDashboardView;

    invoke-static {v0}, Lcom/termux/app/ux/HomeDashboardView;->access$100(Lcom/termux/app/ux/HomeDashboardView;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 49
    :cond_1
    goto :goto_0

    .line 47
    :catchall_0
    move-exception v0

    .line 48
    iget-object v1, p0, Lcom/termux/app/ux/HomeDashboardView$1;->this$0:Lcom/termux/app/ux/HomeDashboardView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "sample error: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/termux/app/ux/HomeDashboardView;->access$200(Lcom/termux/app/ux/HomeDashboardView;Ljava/lang/String;)V

    .line 51
    :goto_0
    iget-object v0, p0, Lcom/termux/app/ux/HomeDashboardView$1;->this$0:Lcom/termux/app/ux/HomeDashboardView;

    invoke-static {v0}, Lcom/termux/app/ux/HomeDashboardView;->access$300(Lcom/termux/app/ux/HomeDashboardView;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 52
    return-void
.end method
