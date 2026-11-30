.class Lcom/termux/app/ux/UxSshView$14$1;
.super Ljava/lang/Object;
.source "UxSshView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxSshView$14;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/termux/app/ux/UxSshView$14;

.field final synthetic val$err:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxSshView$14;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 595
    iput-object p1, p0, Lcom/termux/app/ux/UxSshView$14$1;->this$1:Lcom/termux/app/ux/UxSshView$14;

    iput-object p2, p0, Lcom/termux/app/ux/UxSshView$14$1;->val$err:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 597
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/termux/app/ux/UxSshView$14$1;->this$1:Lcom/termux/app/ux/UxSshView$14;

    iget-object v1, v1, Lcom/termux/app/ux/UxSshView$14;->this$0:Lcom/termux/app/ux/UxSshView;

    invoke-static {v1}, Lcom/termux/app/ux/UxSshView;->access$1600(Lcom/termux/app/ux/UxSshView;)Lcom/termux/app/ux/UxShellActivity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/termux/app/ux/UxSshView$14$1;->this$1:Lcom/termux/app/ux/UxSshView$14;

    iget-object v2, v2, Lcom/termux/app/ux/UxSshView$14;->val$h:Lcom/termux/app/ux/UxSshView$Host;

    iget-object v2, v2, Lcom/termux/app/ux/UxSshView$Host;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u00b7 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/termux/app/ux/UxSshView$14$1;->this$1:Lcom/termux/app/ux/UxSshView$14;

    iget-object v2, v2, Lcom/termux/app/ux/UxSshView$14;->val$h:Lcom/termux/app/ux/UxSshView$Host;

    iget-object v2, v2, Lcom/termux/app/ux/UxSshView$Host;->host:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/termux/app/ux/UxSshView$14$1;->this$1:Lcom/termux/app/ux/UxSshView$14;

    iget v2, v2, Lcom/termux/app/ux/UxSshView$14;->val$port:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 598
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 599
    iget-object v1, p0, Lcom/termux/app/ux/UxSshView$14$1;->val$err:Ljava/lang/String;

    if-nez v1, :cond_0

    .line 600
    const-string v1, "\u7aef\u53e3\u53ef\u8fbe\uff0cSSH \u670d\u52a1\u5728\u7ebf\u3002\n\u8fde\u63a5\u65f6\u4f1a\u81ea\u52a8\u5904\u7406\u9996\u6b21\u4e3b\u673a\u6307\u7eb9\u3002"

    goto :goto_0

    .line 601
    :cond_0
    iget-object v1, p0, Lcom/termux/app/ux/UxSshView$14$1;->val$err:Ljava/lang/String;

    .line 599
    :goto_0
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 602
    const-string v1, "\u77e5\u9053\u4e86"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 603
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 604
    return-void
.end method
