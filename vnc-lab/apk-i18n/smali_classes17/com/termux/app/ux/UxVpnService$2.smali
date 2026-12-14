.class Lcom/termux/app/ux/UxVpnService$2;
.super Ljava/lang/Object;
.source "UxVpnService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxVpnService;->engineStage(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxVpnService;

.field final synthetic val$detail:Ljava/lang/String;

.field final synthetic val$stage:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxVpnService;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 201
    iput-object p1, p0, Lcom/termux/app/ux/UxVpnService$2;->this$0:Lcom/termux/app/ux/UxVpnService;

    iput-object p2, p0, Lcom/termux/app/ux/UxVpnService$2;->val$stage:Ljava/lang/String;

    iput-object p3, p0, Lcom/termux/app/ux/UxVpnService$2;->val$detail:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 204
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnService$2;->this$0:Lcom/termux/app/ux/UxVpnService;

    invoke-static {v0}, Lcom/termux/app/ux/UxVpnService;->access$100(Lcom/termux/app/ux/UxVpnService;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 205
    return-void

    .line 207
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnService$2;->this$0:Lcom/termux/app/ux/UxVpnService;

    invoke-static {v0}, Lcom/termux/app/ux/UxVpnState;->state(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "on"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 208
    return-void

    .line 210
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnService$2;->this$0:Lcom/termux/app/ux/UxVpnService;

    iget-object v2, p0, Lcom/termux/app/ux/UxVpnService$2;->val$stage:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/termux/app/ux/UxVpnService;->access$500(Lcom/termux/app/ux/UxVpnService;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnService$2;->val$detail:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v1, ""

    goto :goto_0

    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " \u00b7 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/termux/app/ux/UxVpnService$2;->val$detail:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 211
    iget-object v1, p0, Lcom/termux/app/ux/UxVpnService$2;->this$0:Lcom/termux/app/ux/UxVpnService;

    iget-object v2, p0, Lcom/termux/app/ux/UxVpnService$2;->this$0:Lcom/termux/app/ux/UxVpnService;

    invoke-static {v2}, Lcom/termux/app/ux/UxVpnService;->access$200(Lcom/termux/app/ux/UxVpnService;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "connecting"

    invoke-static {v1, v3, v0, v2}, Lcom/termux/app/ux/UxVpnState;->set(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 212
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnService$2;->this$0:Lcom/termux/app/ux/UxVpnService;

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnService$2;->this$0:Lcom/termux/app/ux/UxVpnService;

    iget-object v2, p0, Lcom/termux/app/ux/UxVpnService$2;->val$stage:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/termux/app/ux/UxVpnService;->access$500(Lcom/termux/app/ux/UxVpnService;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u8fde\u63a5\u4e2d\u2026"

    invoke-static {v0, v2, v1}, Lcom/termux/app/ux/UxVpnService;->access$300(Lcom/termux/app/ux/UxVpnService;Ljava/lang/String;Ljava/lang/String;)V

    .line 213
    return-void
.end method
