.class Lcom/termux/app/ux/UxLinuxActivity$13$1;
.super Ljava/lang/Object;
.source "UxLinuxActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxLinuxActivity$13;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/termux/app/ux/UxLinuxActivity$13;

.field final synthetic val$left:Z


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxLinuxActivity$13;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 864
    iput-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$13$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$13;

    iput-boolean p2, p0, Lcom/termux/app/ux/UxLinuxActivity$13$1;->val$left:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 867
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$13$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$13;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$13;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    iget-boolean v1, p0, Lcom/termux/app/ux/UxLinuxActivity$13$1;->val$left:Z

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxLinuxActivity;->access$1202(Lcom/termux/app/ux/UxLinuxActivity;Z)Z

    .line 868
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$13$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$13;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$13;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    iget-boolean v1, p0, Lcom/termux/app/ux/UxLinuxActivity$13$1;->val$left:Z

    if-eqz v1, :cond_0

    const-string v1, "\u8fd8\u6709\u8fdb\u7a0b\u6ca1\u9000\u51fa\uff0c\u8bf7\u518d\u70b9\u4e00\u6b21\u300c\u505c\u6b62\u5bb9\u5668\u300d"

    goto :goto_0

    :cond_0
    const-string v1, "\u5bb9\u5668\u5df2\u505c\u6b62"

    :goto_0
    invoke-static {v0, v1}, Lcom/termux/app/ux/UxLinuxActivity;->access$3900(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)V

    .line 869
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$13$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$13;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$13;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$1400(Lcom/termux/app/ux/UxLinuxActivity;)V

    .line 870
    return-void
.end method
