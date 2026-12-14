.class Lcom/termux/app/ux/UxVpnService$5;
.super Ljava/lang/Object;
.source "UxVpnService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxVpnService;->engineFinished()V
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

    .line 272
    iput-object p1, p0, Lcom/termux/app/ux/UxVpnService$5;->this$0:Lcom/termux/app/ux/UxVpnService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 275
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnService$5;->this$0:Lcom/termux/app/ux/UxVpnService;

    invoke-static {v0}, Lcom/termux/app/ux/UxVpnService;->access$100(Lcom/termux/app/ux/UxVpnService;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 276
    return-void

    .line 278
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnService$5;->this$0:Lcom/termux/app/ux/UxVpnService;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxVpnService;->access$102(Lcom/termux/app/ux/UxVpnService;Z)Z

    .line 279
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnService$5;->this$0:Lcom/termux/app/ux/UxVpnService;

    invoke-static {v0}, Lcom/termux/app/ux/UxVpnService;->access$600(Lcom/termux/app/ux/UxVpnService;)V

    .line 280
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnService$5;->this$0:Lcom/termux/app/ux/UxVpnService;

    iget-object v2, p0, Lcom/termux/app/ux/UxVpnService$5;->this$0:Lcom/termux/app/ux/UxVpnService;

    .line 281
    invoke-static {v2}, Lcom/termux/app/ux/UxVpnService;->access$200(Lcom/termux/app/ux/UxVpnService;)Ljava/lang/String;

    move-result-object v2

    .line 280
    const-string v3, "off"

    const-string v4, "\u4f1a\u8bdd\u5df2\u7531\u5f15\u64ce\u5173\u95ed"

    invoke-static {v0, v3, v4, v2}, Lcom/termux/app/ux/UxVpnState;->set(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 283
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnService$5;->this$0:Lcom/termux/app/ux/UxVpnService;

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxVpnService;->stopForeground(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 285
    goto :goto_0

    .line 284
    :catchall_0
    move-exception v0

    .line 286
    :goto_0
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnService$5;->this$0:Lcom/termux/app/ux/UxVpnService;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxVpnService;->stopSelf()V

    .line 287
    return-void
.end method
