.class Lcom/termux/app/ux/UxLinuxActivity$21$1;
.super Ljava/lang/Object;
.source "UxLinuxActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxLinuxActivity$21;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/termux/app/ux/UxLinuxActivity$21;

.field final synthetic val$c:I


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxLinuxActivity$21;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1399
    iput-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$21$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$21;

    iput p2, p0, Lcom/termux/app/ux/UxLinuxActivity$21$1;->val$c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1402
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$21$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$21;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$21;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxLinuxActivity;->access$202(Lcom/termux/app/ux/UxLinuxActivity;Z)Z

    .line 1403
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$21$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$21;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$21;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$5600(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/widget/ProgressBar;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1404
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$21$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$21;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$21;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$5600(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/widget/ProgressBar;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 1406
    :cond_0
    iget v0, p0, Lcom/termux/app/ux/UxLinuxActivity$21$1;->val$c:I

    if-nez v0, :cond_2

    .line 1407
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$21$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$21;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$21;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxLinuxActivity;->access$902(Lcom/termux/app/ux/UxLinuxActivity;Z)Z

    .line 1408
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$21$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$21;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$21;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$5700(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1409
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$21$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$21;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$21;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$5700(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/widget/TextView;

    move-result-object v0

    const-string v1, "\u5b8c\u6210"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1410
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$21$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$21;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$21;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$5700(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/widget/TextView;

    move-result-object v0

    const v1, -0xd057b1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1412
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$21$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$21;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$21;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    const-string v1, "\u2714 \u8fdc\u7a0b\u684c\u9762\u5df2\u5c31\u7eea\uff0c\u70b9\u300c\u542f\u52a8 VNC \u670d\u52a1\u300d\u5373\u53ef\u8fde\u63a5\u3002"

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxLinuxActivity;->access$4700(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)V

    goto :goto_0

    .line 1414
    :cond_2
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$21$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$21;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$21;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$5700(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 1415
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$21$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$21;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$21;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$5700(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/widget/TextView;

    move-result-object v0

    const-string v1, "\u5931\u8d25"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1416
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$21$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$21;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$21;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$5700(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/widget/TextView;

    move-result-object v0

    const v1, -0x1ab7b3

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1418
    :cond_3
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$21$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$21;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$21;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u2718 \u684c\u9762\u5b89\u88c5\u7ed3\u675f\uff08\u9000\u51fa\u7801 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/termux/app/ux/UxLinuxActivity$21$1;->val$c:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\uff09\uff0c\u67e5\u770b\u4e0a\u9762\u7684\u65e5\u5fd7\u3002"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxLinuxActivity;->access$4700(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)V

    .line 1420
    :goto_0
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$21$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$21;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$21;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$5400(Lcom/termux/app/ux/UxLinuxActivity;)V

    .line 1421
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$21$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$21;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$21;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$1600(Lcom/termux/app/ux/UxLinuxActivity;)V

    .line 1422
    return-void
.end method
