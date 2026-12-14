.class Lcom/termux/app/ux/UxVpnService$3;
.super Ljava/lang/Object;
.source "UxVpnService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxVpnService;->engineHint(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxVpnService;

.field final synthetic val$text:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxVpnService;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 225
    iput-object p1, p0, Lcom/termux/app/ux/UxVpnService$3;->this$0:Lcom/termux/app/ux/UxVpnService;

    iput-object p2, p0, Lcom/termux/app/ux/UxVpnService$3;->val$text:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 228
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnService$3;->this$0:Lcom/termux/app/ux/UxVpnService;

    invoke-static {v0}, Lcom/termux/app/ux/UxVpnService;->access$100(Lcom/termux/app/ux/UxVpnService;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/termux/app/ux/UxVpnService$3;->this$0:Lcom/termux/app/ux/UxVpnService;

    invoke-static {v0}, Lcom/termux/app/ux/UxVpnState;->state(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "on"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/termux/app/ux/UxVpnService$3;->val$text:Ljava/lang/String;

    .line 229
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 232
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnService$3;->this$0:Lcom/termux/app/ux/UxVpnService;

    .line 233
    iget-object v1, p0, Lcom/termux/app/ux/UxVpnService$3;->val$text:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0xdc

    if-le v1, v2, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/termux/app/ux/UxVpnService$3;->val$text:Ljava/lang/String;

    const/4 v4, 0x0

    invoke-virtual {v3, v4, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u2026"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lcom/termux/app/ux/UxVpnService$3;->val$text:Ljava/lang/String;

    :goto_0
    iget-object v2, p0, Lcom/termux/app/ux/UxVpnService$3;->this$0:Lcom/termux/app/ux/UxVpnService;

    invoke-static {v2}, Lcom/termux/app/ux/UxVpnService;->access$200(Lcom/termux/app/ux/UxVpnService;)Ljava/lang/String;

    move-result-object v2

    .line 232
    const-string v3, "connecting"

    invoke-static {v0, v3, v1, v2}, Lcom/termux/app/ux/UxVpnState;->set(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 234
    return-void

    .line 230
    :cond_2
    :goto_1
    return-void
.end method
