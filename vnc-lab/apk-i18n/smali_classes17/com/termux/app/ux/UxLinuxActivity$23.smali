.class Lcom/termux/app/ux/UxLinuxActivity$23;
.super Ljava/lang/Object;
.source "UxLinuxActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxLinuxActivity;->runDesktopToggle(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxLinuxActivity;

.field final synthetic val$action:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1525
    iput-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$23;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    iput-object p2, p0, Lcom/termux/app/ux/UxLinuxActivity$23;->val$action:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 1528
    nop

    .line 1530
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$23;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity$23;->val$action:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxLinuxActivity;->access$5500(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1533
    goto :goto_0

    .line 1531
    :catchall_0
    move-exception v0

    .line 1532
    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity$23;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "! "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ": "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$4700(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)V

    const/4 v0, -0x1

    .line 1534
    :goto_0
    nop

    .line 1535
    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity$23;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v1}, Lcom/termux/app/ux/UxLinuxActivity;->access$3500(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/termux/app/ux/UxLinuxActivity$23$1;

    invoke-direct {v2, p0, v0}, Lcom/termux/app/ux/UxLinuxActivity$23$1;-><init>(Lcom/termux/app/ux/UxLinuxActivity$23;I)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1556
    return-void
.end method
