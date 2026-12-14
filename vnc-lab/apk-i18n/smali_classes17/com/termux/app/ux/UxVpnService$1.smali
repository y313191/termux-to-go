.class Lcom/termux/app/ux/UxVpnService$1;
.super Ljava/lang/Object;
.source "UxVpnService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxVpnService;->engineConnected()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxVpnService;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxVpnService;)V
    .locals 0

    .line 182
    iput-object p1, p0, Lcom/termux/app/ux/UxVpnService$1;->this$0:Lcom/termux/app/ux/UxVpnService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 185
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnService$1;->this$0:Lcom/termux/app/ux/UxVpnService;

    invoke-static {v0}, Lcom/termux/app/ux/UxVpnService;->access$100(Lcom/termux/app/ux/UxVpnService;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 186
    return-void

    .line 188
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnService$1;->this$0:Lcom/termux/app/ux/UxVpnService;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnService$1;->this$0:Lcom/termux/app/ux/UxVpnService;

    invoke-static {v1}, Lcom/termux/app/ux/UxVpnService;->access$200(Lcom/termux/app/ux/UxVpnService;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "on"

    const-string v3, "\u96a7\u9053\u5df2\u8fde\u63a5"

    invoke-static {v0, v2, v3, v1}, Lcom/termux/app/ux/UxVpnState;->set(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 189
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnService$1;->this$0:Lcom/termux/app/ux/UxVpnService;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/termux/app/ux/UxVpnService$1;->this$0:Lcom/termux/app/ux/UxVpnService;

    invoke-static {v2}, Lcom/termux/app/ux/UxVpnService;->access$200(Lcom/termux/app/ux/UxVpnService;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u00b7 \u5168\u5c40\u6d41\u91cf\u5df2\u8d70\u96a7\u9053"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u5df2\u8fde\u63a5"

    invoke-static {v0, v2, v1}, Lcom/termux/app/ux/UxVpnService;->access$300(Lcom/termux/app/ux/UxVpnService;Ljava/lang/String;Ljava/lang/String;)V

    .line 190
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnService$1;->this$0:Lcom/termux/app/ux/UxVpnService;

    invoke-static {v0}, Lcom/termux/app/ux/UxVpnService;->access$400(Lcom/termux/app/ux/UxVpnService;)Lcom/termux/app/ux/UxVpnService$TrafficThread;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/termux/app/ux/UxVpnService$1;->this$0:Lcom/termux/app/ux/UxVpnService;

    invoke-static {v0}, Lcom/termux/app/ux/UxVpnService;->access$400(Lcom/termux/app/ux/UxVpnService;)Lcom/termux/app/ux/UxVpnService$TrafficThread;

    move-result-object v0

    invoke-virtual {v0}, Lcom/termux/app/ux/UxVpnService$TrafficThread;->isAlive()Z

    move-result v0

    if-nez v0, :cond_2

    .line 191
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnService$1;->this$0:Lcom/termux/app/ux/UxVpnService;

    new-instance v1, Lcom/termux/app/ux/UxVpnService$TrafficThread;

    iget-object v2, p0, Lcom/termux/app/ux/UxVpnService$1;->this$0:Lcom/termux/app/ux/UxVpnService;

    invoke-direct {v1, v2}, Lcom/termux/app/ux/UxVpnService$TrafficThread;-><init>(Lcom/termux/app/ux/UxVpnService;)V

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxVpnService;->access$402(Lcom/termux/app/ux/UxVpnService;Lcom/termux/app/ux/UxVpnService$TrafficThread;)Lcom/termux/app/ux/UxVpnService$TrafficThread;

    .line 192
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnService$1;->this$0:Lcom/termux/app/ux/UxVpnService;

    invoke-static {v0}, Lcom/termux/app/ux/UxVpnService;->access$400(Lcom/termux/app/ux/UxVpnService;)Lcom/termux/app/ux/UxVpnService$TrafficThread;

    move-result-object v0

    invoke-virtual {v0}, Lcom/termux/app/ux/UxVpnService$TrafficThread;->start()V

    .line 194
    :cond_2
    return-void
.end method
