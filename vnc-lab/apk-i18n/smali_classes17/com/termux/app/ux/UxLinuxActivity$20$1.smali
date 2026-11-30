.class Lcom/termux/app/ux/UxLinuxActivity$20$1;
.super Ljava/lang/Object;
.source "UxLinuxActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxLinuxActivity$20;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/termux/app/ux/UxLinuxActivity$20;

.field final synthetic val$pkgs:Z

.field final synthetic val$run:Z


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxLinuxActivity$20;ZZ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1275
    iput-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$20$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$20;

    iput-boolean p2, p0, Lcom/termux/app/ux/UxLinuxActivity$20$1;->val$pkgs:Z

    iput-boolean p3, p0, Lcom/termux/app/ux/UxLinuxActivity$20$1;->val$run:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1278
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$20$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$20;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$20;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    iget-boolean v1, p0, Lcom/termux/app/ux/UxLinuxActivity$20$1;->val$pkgs:Z

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxLinuxActivity;->access$902(Lcom/termux/app/ux/UxLinuxActivity;Z)Z

    .line 1279
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$20$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$20;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$20;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    iget-boolean v1, p0, Lcom/termux/app/ux/UxLinuxActivity$20$1;->val$run:Z

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxLinuxActivity;->access$1002(Lcom/termux/app/ux/UxLinuxActivity;Z)Z

    .line 1280
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$20$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$20;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$20;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/termux/app/ux/UxLinuxActivity;->localIp()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0x170d

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxLinuxActivity;->access$1102(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 1281
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$20$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$20;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$20;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$5400(Lcom/termux/app/ux/UxLinuxActivity;)V

    .line 1282
    return-void
.end method
