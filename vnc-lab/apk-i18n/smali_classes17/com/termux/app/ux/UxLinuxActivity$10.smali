.class Lcom/termux/app/ux/UxLinuxActivity$10;
.super Ljava/lang/Object;
.source "UxLinuxActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxLinuxActivity;->refreshEnvAsync()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxLinuxActivity;

.field final synthetic val$path:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 564
    iput-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$10;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    iput-object p2, p0, Lcom/termux/app/ux/UxLinuxActivity$10;->val$path:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    .line 567
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$10;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    const-string v1, "uname -m"

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxLinuxActivity;->access$2400(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 568
    invoke-static {v3}, Lcom/termux/app/ux/UxLinuxActivity;->access$2500(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 569
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/termux/app/ux/UxLinuxActivity$10;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v2}, Lcom/termux/app/ux/UxLinuxActivity;->access$2600(Lcom/termux/app/ux/UxLinuxActivity;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/bin/proot"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v5

    .line 570
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$10;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$2700(Lcom/termux/app/ux/UxLinuxActivity;)J

    move-result-wide v6

    .line 571
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity$10;->val$path:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 572
    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->hasRootfs(Ljava/io/File;)Z

    move-result v8

    .line 573
    nop

    .line 574
    if-eqz v8, :cond_0

    .line 575
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$10;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity$10;->val$path:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxLinuxActivity;->access$2800(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v9, v0

    goto :goto_0

    .line 574
    :cond_0
    const-string v0, ""

    move-object v9, v0

    .line 577
    :goto_0
    nop

    .line 578
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$10;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$3500(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/termux/app/ux/UxLinuxActivity$10$1;

    move-object v2, p0

    invoke-direct/range {v1 .. v9}, Lcom/termux/app/ux/UxLinuxActivity$10$1;-><init>(Lcom/termux/app/ux/UxLinuxActivity$10;Ljava/lang/String;Ljava/lang/String;ZJZLjava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 590
    return-void
.end method
