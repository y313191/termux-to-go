.class Lcom/termux/app/ux/UxSigninPanel$14$2;
.super Ljava/lang/Object;
.source "UxSigninPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxSigninPanel$14;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/termux/app/ux/UxSigninPanel$14;

.field final synthetic val$code:I


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxSigninPanel$14;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 746
    iput-object p1, p0, Lcom/termux/app/ux/UxSigninPanel$14$2;->this$1:Lcom/termux/app/ux/UxSigninPanel$14;

    iput p2, p0, Lcom/termux/app/ux/UxSigninPanel$14$2;->val$code:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 749
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel$14$2;->this$1:Lcom/termux/app/ux/UxSigninPanel$14;

    iget v0, v0, Lcom/termux/app/ux/UxSigninPanel$14;->val$token:I

    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel$14$2;->this$1:Lcom/termux/app/ux/UxSigninPanel$14;

    iget-object v1, v1, Lcom/termux/app/ux/UxSigninPanel$14;->this$0:Lcom/termux/app/ux/UxSigninPanel;

    invoke-static {v1}, Lcom/termux/app/ux/UxSigninPanel;->access$1700(Lcom/termux/app/ux/UxSigninPanel;)I

    move-result v1

    if-ne v0, v1, :cond_4

    .line 750
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel$14$2;->this$1:Lcom/termux/app/ux/UxSigninPanel$14;

    iget-object v0, v0, Lcom/termux/app/ux/UxSigninPanel$14;->val$state:Landroid/widget/TextView;

    iget v1, p0, Lcom/termux/app/ux/UxSigninPanel$14$2;->val$code:I

    if-nez v1, :cond_0

    const v1, -0xd057b1

    goto :goto_0

    :cond_0
    const v1, -0x1fcecf

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 751
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel$14$2;->this$1:Lcom/termux/app/ux/UxSigninPanel$14;

    iget-object v0, v0, Lcom/termux/app/ux/UxSigninPanel$14;->val$state:Landroid/widget/TextView;

    iget v1, p0, Lcom/termux/app/ux/UxSigninPanel$14$2;->val$code:I

    if-nez v1, :cond_2

    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel$14$2;->this$1:Lcom/termux/app/ux/UxSigninPanel$14;

    iget-boolean v1, v1, Lcom/termux/app/ux/UxSigninPanel$14;->val$single:Z

    if-eqz v1, :cond_1

    const-string v1, "\u2714 \u6210\u529f"

    goto :goto_1

    :cond_1
    const-string v1, "\u2714 \u5168\u90e8\u6210\u529f"

    goto :goto_1

    .line 752
    :cond_2
    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel$14$2;->this$1:Lcom/termux/app/ux/UxSigninPanel$14;

    iget-boolean v1, v1, Lcom/termux/app/ux/UxSigninPanel$14;->val$single:Z

    if-eqz v1, :cond_3

    const-string v1, "\u2718 \u5931\u8d25\uff08\u770b\u65e5\u5fd7\uff09"

    goto :goto_1

    :cond_3
    const-string v1, "\u2718 \u6709\u5931\u8d25\uff08\u770b\u65e5\u5fd7\uff09"

    .line 751
    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 753
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel$14$2;->this$1:Lcom/termux/app/ux/UxSigninPanel$14;

    iget-object v0, v0, Lcom/termux/app/ux/UxSigninPanel$14;->val$dlg:Landroid/app/AlertDialog;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 754
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel$14$2;->this$1:Lcom/termux/app/ux/UxSigninPanel$14;

    iget-object v0, v0, Lcom/termux/app/ux/UxSigninPanel$14;->val$dlg:Landroid/app/AlertDialog;

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    .line 755
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setEnabled(Z)V

    .line 756
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel$14$2;->this$1:Lcom/termux/app/ux/UxSigninPanel$14;

    iget-object v0, v0, Lcom/termux/app/ux/UxSigninPanel$14;->val$dlg:Landroid/app/AlertDialog;

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    .line 757
    const-string v1, "\u5173\u95ed"

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 760
    :cond_4
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel$14$2;->this$1:Lcom/termux/app/ux/UxSigninPanel$14;

    iget-object v0, v0, Lcom/termux/app/ux/UxSigninPanel$14;->this$0:Lcom/termux/app/ux/UxSigninPanel;

    invoke-static {v0}, Lcom/termux/app/ux/UxSigninPanel;->access$000(Lcom/termux/app/ux/UxSigninPanel;)V

    .line 761
    return-void
.end method
