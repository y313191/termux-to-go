.class Lcom/termux/app/ux/UxLinuxActivity$23$1;
.super Ljava/lang/Object;
.source "UxLinuxActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxLinuxActivity$23;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/termux/app/ux/UxLinuxActivity$23;

.field final synthetic val$c:I


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxLinuxActivity$23;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1535
    iput-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$23$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$23;

    iput p2, p0, Lcom/termux/app/ux/UxLinuxActivity$23$1;->val$c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1538
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$23$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$23;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$23;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxLinuxActivity;->access$202(Lcom/termux/app/ux/UxLinuxActivity;Z)Z

    .line 1539
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$23$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$23;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$23;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$5600(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/widget/ProgressBar;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1540
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$23$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$23;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$23;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$5600(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/widget/ProgressBar;

    move-result-object v0

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 1542
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$23$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$23;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$23;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$5700(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 1543
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$23$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$23;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$23;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$5700(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/widget/TextView;

    move-result-object v0

    iget v2, p0, Lcom/termux/app/ux/UxLinuxActivity$23$1;->val$c:I

    if-nez v2, :cond_1

    const-string v2, "\u5b8c\u6210"

    goto :goto_0

    :cond_1
    const-string v2, "\u5931\u8d25"

    :goto_0
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1544
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$23$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$23;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$23;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$5700(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/widget/TextView;

    move-result-object v0

    iget v2, p0, Lcom/termux/app/ux/UxLinuxActivity$23$1;->val$c:I

    if-nez v2, :cond_2

    const v2, -0xd057b1

    goto :goto_1

    :cond_2
    const v2, -0x1ab7b3

    :goto_1
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1546
    :cond_3
    iget v0, p0, Lcom/termux/app/ux/UxLinuxActivity$23$1;->val$c:I

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$23$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$23;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$23;->val$action:Ljava/lang/String;

    const-string v2, "stop"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 1547
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$23$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$23;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$23;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxLinuxActivity;->access$1002(Lcom/termux/app/ux/UxLinuxActivity;Z)Z

    .line 1549
    :cond_4
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$23$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$23;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$23;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$5400(Lcom/termux/app/ux/UxLinuxActivity;)V

    .line 1550
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$23$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$23;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$23;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$1600(Lcom/termux/app/ux/UxLinuxActivity;)V

    .line 1551
    iget v0, p0, Lcom/termux/app/ux/UxLinuxActivity$23$1;->val$c:I

    if-eqz v0, :cond_5

    .line 1552
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$23$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$23;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$23;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    const-string v1, "\u64cd\u4f5c\u5931\u8d25\uff0c\u67e5\u770b\u65e5\u5fd7"

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxLinuxActivity;->access$3900(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)V

    .line 1554
    :cond_5
    return-void
.end method
