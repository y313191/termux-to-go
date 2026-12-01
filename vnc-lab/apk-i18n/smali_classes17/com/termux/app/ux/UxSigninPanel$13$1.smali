.class Lcom/termux/app/ux/UxSigninPanel$13$1;
.super Ljava/lang/Object;
.source "UxSigninPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxSigninPanel$13;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/termux/app/ux/UxSigninPanel$13;

.field final synthetic val$msg:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxSigninPanel$13;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 657
    iput-object p1, p0, Lcom/termux/app/ux/UxSigninPanel$13$1;->this$1:Lcom/termux/app/ux/UxSigninPanel$13;

    iput-object p2, p0, Lcom/termux/app/ux/UxSigninPanel$13$1;->val$msg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 660
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel$13$1;->this$1:Lcom/termux/app/ux/UxSigninPanel$13;

    iget-object v0, v0, Lcom/termux/app/ux/UxSigninPanel$13;->val$progress:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    .line 661
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel$13$1;->this$1:Lcom/termux/app/ux/UxSigninPanel$13;

    iget-object v0, v0, Lcom/termux/app/ux/UxSigninPanel$13;->this$0:Lcom/termux/app/ux/UxSigninPanel;

    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel$13$1;->val$msg:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxSigninPanel;->access$800(Lcom/termux/app/ux/UxSigninPanel;Ljava/lang/String;)V

    .line 662
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel$13$1;->this$1:Lcom/termux/app/ux/UxSigninPanel$13;

    iget-object v0, v0, Lcom/termux/app/ux/UxSigninPanel$13;->this$0:Lcom/termux/app/ux/UxSigninPanel;

    invoke-static {v0}, Lcom/termux/app/ux/UxSigninPanel;->access$000(Lcom/termux/app/ux/UxSigninPanel;)V

    .line 663
    return-void
.end method
