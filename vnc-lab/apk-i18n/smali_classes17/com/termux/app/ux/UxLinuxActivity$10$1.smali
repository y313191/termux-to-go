.class Lcom/termux/app/ux/UxLinuxActivity$10$1;
.super Ljava/lang/Object;
.source "UxLinuxActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxLinuxActivity$10;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/termux/app/ux/UxLinuxActivity$10;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxLinuxActivity$10;)V
    .locals 0

    .line 585
    iput-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$10$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$10;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 588
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$10$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$10;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$10;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxLinuxActivity;->access$2102(Lcom/termux/app/ux/UxLinuxActivity;Z)Z

    .line 589
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$10$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$10;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$10;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    const-string v2, ""

    invoke-static {v0, v2}, Lcom/termux/app/ux/UxLinuxActivity;->access$2202(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 590
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$10$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$10;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$10;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxLinuxActivity;->access$302(Lcom/termux/app/ux/UxLinuxActivity;I)I

    .line 591
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$10$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$10;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$10;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$400(Lcom/termux/app/ux/UxLinuxActivity;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 592
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$10$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$10;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$10;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$500(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 593
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$10$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$10;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$10;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$500(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 595
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$10$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$10;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$10;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$700(Lcom/termux/app/ux/UxLinuxActivity;)V

    .line 596
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$10$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$10;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$10;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    const-string v1, "\u5df2\u5220\u9664"

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxLinuxActivity;->access$2700(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)V

    .line 597
    return-void
.end method
