.class Lcom/termux/app/ux/UxLinuxActivity$19$1;
.super Ljava/lang/Object;
.source "UxLinuxActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxLinuxActivity$19;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/termux/app/ux/UxLinuxActivity$19;

.field final synthetic val$c:I


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxLinuxActivity$19;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1274
    iput-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$19$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$19;

    iput p2, p0, Lcom/termux/app/ux/UxLinuxActivity$19$1;->val$c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1277
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$19$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$19;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$19;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxLinuxActivity;->access$202(Lcom/termux/app/ux/UxLinuxActivity;Z)Z

    .line 1278
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$19$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$19;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$19;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$5000(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/widget/ProgressBar;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1279
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$19$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$19;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$19;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$5000(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/widget/ProgressBar;

    move-result-object v0

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 1281
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$19$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$19;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$19;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$5100(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 1282
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$19$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$19;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$19;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$5100(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/widget/TextView;

    move-result-object v0

    iget v2, p0, Lcom/termux/app/ux/UxLinuxActivity$19$1;->val$c:I

    if-nez v2, :cond_1

    const-string v2, "\u5b8c\u6210"

    goto :goto_0

    :cond_1
    const-string v2, "\u5931\u8d25"

    :goto_0
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1283
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$19$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$19;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$19;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$5100(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/widget/TextView;

    move-result-object v0

    iget v2, p0, Lcom/termux/app/ux/UxLinuxActivity$19$1;->val$c:I

    if-nez v2, :cond_2

    const v2, -0xd057b1

    goto :goto_1

    :cond_2
    const v2, -0x1ab7b3

    :goto_1
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1285
    :cond_3
    iget v0, p0, Lcom/termux/app/ux/UxLinuxActivity$19$1;->val$c:I

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$19$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$19;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$19;->val$action:Ljava/lang/String;

    const-string v2, "stop"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 1286
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$19$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$19;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$19;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxLinuxActivity;->access$1002(Lcom/termux/app/ux/UxLinuxActivity;Z)Z

    .line 1288
    :cond_4
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$19$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$19;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$19;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$4800(Lcom/termux/app/ux/UxLinuxActivity;)V

    .line 1289
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$19$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$19;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$19;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$1500(Lcom/termux/app/ux/UxLinuxActivity;)V

    .line 1290
    iget v0, p0, Lcom/termux/app/ux/UxLinuxActivity$19$1;->val$c:I

    if-eqz v0, :cond_5

    .line 1291
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$19$1;->this$1:Lcom/termux/app/ux/UxLinuxActivity$19;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$19;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    const-string v1, "\u64cd\u4f5c\u5931\u8d25\uff0c\u67e5\u770b\u65e5\u5fd7"

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxLinuxActivity;->access$3600(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)V

    .line 1293
    :cond_5
    return-void
.end method
