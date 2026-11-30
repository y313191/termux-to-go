.class Lcom/termux/app/ux/UxLinuxActivity$12$1;
.super Ljava/lang/Object;
.source "UxLinuxActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxLinuxActivity$12;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/termux/app/ux/UxLinuxActivity$12;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxLinuxActivity$12;)V
    .locals 0

    .line 687
    iput-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$12$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$12;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 690
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$12$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$12;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$12;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxLinuxActivity;->access$3002(Lcom/termux/app/ux/UxLinuxActivity;Z)Z

    .line 691
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$12$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$12;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$12;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    const-string v2, ""

    invoke-static {v0, v2}, Lcom/termux/app/ux/UxLinuxActivity;->access$3102(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 692
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$12$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$12;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$12;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxLinuxActivity;->access$902(Lcom/termux/app/ux/UxLinuxActivity;Z)Z

    .line 693
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$12$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$12;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$12;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxLinuxActivity;->access$1002(Lcom/termux/app/ux/UxLinuxActivity;Z)Z

    .line 694
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$12$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$12;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$12;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0, v2}, Lcom/termux/app/ux/UxLinuxActivity;->access$1102(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 695
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$12$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$12;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$12;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxLinuxActivity;->access$602(Lcom/termux/app/ux/UxLinuxActivity;I)I

    .line 696
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$12$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$12;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$12;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$700(Lcom/termux/app/ux/UxLinuxActivity;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 697
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$12$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$12;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$12;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$800(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 698
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$12$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$12;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$12;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$800(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 700
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$12$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$12;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$12;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$1300(Lcom/termux/app/ux/UxLinuxActivity;)V

    .line 701
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$12$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$12;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$12;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    const-string v1, "\u5df2\u5220\u9664"

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxLinuxActivity;->access$3600(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)V

    .line 702
    return-void
.end method
