.class Lcom/termux/app/ux/UxVpnService$4;
.super Ljava/lang/Object;
.source "UxVpnService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxVpnService;->engineFailure(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxVpnService;

.field final synthetic val$message:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxVpnService;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 246
    iput-object p1, p0, Lcom/termux/app/ux/UxVpnService$4;->this$0:Lcom/termux/app/ux/UxVpnService;

    iput-object p2, p0, Lcom/termux/app/ux/UxVpnService$4;->val$message:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 249
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnService$4;->this$0:Lcom/termux/app/ux/UxVpnService;

    invoke-static {v0}, Lcom/termux/app/ux/UxVpnService;->access$100(Lcom/termux/app/ux/UxVpnService;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 250
    return-void

    .line 252
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnService$4;->this$0:Lcom/termux/app/ux/UxVpnService;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxVpnService;->access$102(Lcom/termux/app/ux/UxVpnService;Z)Z

    .line 253
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnService$4;->this$0:Lcom/termux/app/ux/UxVpnService;

    invoke-static {v0}, Lcom/termux/app/ux/UxVpnService;->access$600(Lcom/termux/app/ux/UxVpnService;)V

    .line 254
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnService$4;->this$0:Lcom/termux/app/ux/UxVpnService;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "FAILURE: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/termux/app/ux/UxVpnService$4;->val$message:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/termux/app/ux/UxVpnState;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 255
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnService$4;->this$0:Lcom/termux/app/ux/UxVpnService;

    iget-object v2, p0, Lcom/termux/app/ux/UxVpnService$4;->val$message:Ljava/lang/String;

    iget-object v3, p0, Lcom/termux/app/ux/UxVpnService$4;->this$0:Lcom/termux/app/ux/UxVpnService;

    invoke-static {v3}, Lcom/termux/app/ux/UxVpnService;->access$200(Lcom/termux/app/ux/UxVpnService;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "error"

    invoke-static {v0, v4, v2, v3}, Lcom/termux/app/ux/UxVpnState;->set(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 256
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnService$4;->this$0:Lcom/termux/app/ux/UxVpnService;

    invoke-static {v0}, Lcom/termux/app/ux/UxVpnService;->access$700(Lcom/termux/app/ux/UxVpnService;)V

    .line 258
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnService$4;->this$0:Lcom/termux/app/ux/UxVpnService;

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxVpnService;->stopForeground(I)V

    .line 259
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnService$4;->this$0:Lcom/termux/app/ux/UxVpnService;

    const-string v1, "notification"

    .line 260
    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxVpnService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 261
    if-eqz v0, :cond_1

    .line 262
    iget-object v1, p0, Lcom/termux/app/ux/UxVpnService$4;->this$0:Lcom/termux/app/ux/UxVpnService;

    const-string v2, "\u8fde\u63a5\u5931\u8d25"

    iget-object v3, p0, Lcom/termux/app/ux/UxVpnService$4;->val$message:Ljava/lang/String;

    const/4 v4, 0x0

    invoke-static {v1, v2, v3, v4}, Lcom/termux/app/ux/UxVpnService;->access$800(Lcom/termux/app/ux/UxVpnService;Ljava/lang/String;Ljava/lang/String;Z)Landroid/app/Notification;

    move-result-object v1

    const/16 v2, 0x125d

    invoke-virtual {v0, v2, v1}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 265
    :cond_1
    goto :goto_0

    .line 264
    :catchall_0
    move-exception v0

    .line 266
    :goto_0
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnService$4;->this$0:Lcom/termux/app/ux/UxVpnService;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxVpnService;->stopSelf()V

    .line 267
    return-void
.end method
