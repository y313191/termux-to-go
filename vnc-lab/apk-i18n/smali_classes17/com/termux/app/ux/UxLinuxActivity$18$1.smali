.class Lcom/termux/app/ux/UxLinuxActivity$18$1;
.super Ljava/lang/Object;
.source "UxLinuxActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxLinuxActivity$18;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/termux/app/ux/UxLinuxActivity$18;

.field final synthetic val$started:Z


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxLinuxActivity$18;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1215
    iput-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$18$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$18;

    iput-boolean p2, p0, Lcom/termux/app/ux/UxLinuxActivity$18$1;->val$started:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1218
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$18$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$18;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$18;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxLinuxActivity;->access$202(Lcom/termux/app/ux/UxLinuxActivity;Z)Z

    .line 1219
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$18$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$18;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$18;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$5000(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/widget/ProgressBar;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1220
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$18$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$18;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$18;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$5000(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/widget/ProgressBar;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 1222
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$18$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$18;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$18;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    iget-boolean v1, p0, Lcom/termux/app/ux/UxLinuxActivity$18$1;->val$started:Z

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxLinuxActivity;->access$1002(Lcom/termux/app/ux/UxLinuxActivity;Z)Z

    .line 1223
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$18$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$18;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$18;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$5100(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 1224
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$18$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$18;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$18;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$5100(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/widget/TextView;

    move-result-object v0

    iget-boolean v1, p0, Lcom/termux/app/ux/UxLinuxActivity$18$1;->val$started:Z

    if-eqz v1, :cond_1

    const-string v1, "\u684c\u9762\u5df2\u542f\u52a8"

    goto :goto_0

    :cond_1
    const-string v1, "\u542f\u52a8\u8d85\u65f6"

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1225
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$18$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$18;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$18;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$5100(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/widget/TextView;

    move-result-object v0

    iget-boolean v1, p0, Lcom/termux/app/ux/UxLinuxActivity$18$1;->val$started:Z

    if-eqz v1, :cond_2

    const v1, -0xd057b1

    goto :goto_1

    :cond_2
    const v1, -0x1ab7b3

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1227
    :cond_3
    iget-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity$18$1;->val$started:Z

    if-eqz v0, :cond_4

    .line 1228
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$18$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$18;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$18;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u2714 \u684c\u9762\u5df2\u542f\u52a8\uff0cVNC \u5730\u5740 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/termux/app/ux/UxLinuxActivity$18$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$18;

    iget-object v2, v2, Lcom/termux/app/ux/UxLinuxActivity$18;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v2}, Lcom/termux/app/ux/UxLinuxActivity;->access$1100(Lcom/termux/app/ux/UxLinuxActivity;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\uff08\u53ef\u4ece\u5e95\u90e8\u300cXFCE \u684c\u9762\u300d\u6807\u7b7e\u770b\u65e5\u5fd7\uff09"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxLinuxActivity;->access$4100(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)V

    goto :goto_2

    .line 1231
    :cond_4
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$18$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$18;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$18;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    const-string v1, "\u2718 15 \u79d2\u5185\u6ca1\u7b49\u5230 VNC \u5c31\u7eea\uff0c\u770b\u770b ~/.suroot/desktop.log"

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxLinuxActivity;->access$4100(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)V

    .line 1233
    :goto_2
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$18$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$18;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$18;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$4800(Lcom/termux/app/ux/UxLinuxActivity;)V

    .line 1234
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$18$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$18;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$18;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$1500(Lcom/termux/app/ux/UxLinuxActivity;)V

    .line 1235
    iget-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity$18$1;->val$started:Z

    if-nez v0, :cond_5

    .line 1236
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$18$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$18;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$18;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    const-string v1, "\u684c\u9762\u542f\u52a8\u5931\u8d25\uff0c\u67e5\u770b\u65e5\u5fd7"

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxLinuxActivity;->access$3600(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)V

    .line 1238
    :cond_5
    return-void
.end method
