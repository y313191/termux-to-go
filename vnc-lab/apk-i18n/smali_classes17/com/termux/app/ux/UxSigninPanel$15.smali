.class Lcom/termux/app/ux/UxSigninPanel$15;
.super Ljava/lang/Object;
.source "UxSigninPanel.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxSigninPanel;->taskMenu(Lcom/termux/app/ux/UxSigninStore$Task;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxSigninPanel;

.field final synthetic val$t:Lcom/termux/app/ux/UxSigninStore$Task;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxSigninPanel;Lcom/termux/app/ux/UxSigninStore$Task;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 773
    iput-object p1, p0, Lcom/termux/app/ux/UxSigninPanel$15;->this$0:Lcom/termux/app/ux/UxSigninPanel;

    iput-object p2, p0, Lcom/termux/app/ux/UxSigninPanel$15;->val$t:Lcom/termux/app/ux/UxSigninStore$Task;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 776
    if-nez p2, :cond_0

    .line 777
    iget-object p1, p0, Lcom/termux/app/ux/UxSigninPanel$15;->this$0:Lcom/termux/app/ux/UxSigninPanel;

    iget-object p2, p0, Lcom/termux/app/ux/UxSigninPanel$15;->val$t:Lcom/termux/app/ux/UxSigninStore$Task;

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxSigninPanel;->access$1900(Lcom/termux/app/ux/UxSigninPanel;Lcom/termux/app/ux/UxSigninStore$Task;)V

    goto :goto_1

    .line 778
    :cond_0
    const/4 p1, 0x1

    if-ne p2, p1, :cond_1

    .line 779
    iget-object p1, p0, Lcom/termux/app/ux/UxSigninPanel$15;->this$0:Lcom/termux/app/ux/UxSigninPanel;

    iget-object p2, p0, Lcom/termux/app/ux/UxSigninPanel$15;->val$t:Lcom/termux/app/ux/UxSigninStore$Task;

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxSigninPanel;->access$2000(Lcom/termux/app/ux/UxSigninPanel;Lcom/termux/app/ux/UxSigninStore$Task;)V

    goto :goto_1

    .line 780
    :cond_1
    const/4 v0, 0x2

    if-ne p2, v0, :cond_3

    .line 781
    iget-object p2, p0, Lcom/termux/app/ux/UxSigninPanel$15;->val$t:Lcom/termux/app/ux/UxSigninStore$Task;

    iget-object p2, p2, Lcom/termux/app/ux/UxSigninStore$Task;->name:Ljava/lang/String;

    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel$15;->val$t:Lcom/termux/app/ux/UxSigninStore$Task;

    iget-boolean v0, v0, Lcom/termux/app/ux/UxSigninStore$Task;->disabled:Z

    xor-int/2addr p1, v0

    invoke-static {p2, p1}, Lcom/termux/app/ux/UxSigninStore;->setDisabled(Ljava/lang/String;Z)V

    .line 782
    iget-object p1, p0, Lcom/termux/app/ux/UxSigninPanel$15;->this$0:Lcom/termux/app/ux/UxSigninPanel;

    iget-object p2, p0, Lcom/termux/app/ux/UxSigninPanel$15;->val$t:Lcom/termux/app/ux/UxSigninStore$Task;

    iget-boolean p2, p2, Lcom/termux/app/ux/UxSigninStore$Task;->disabled:Z

    if-eqz p2, :cond_2

    const-string p2, "\u5df2\u542f\u7528"

    goto :goto_0

    :cond_2
    const-string p2, "\u5df2\u505c\u7528"

    :goto_0
    invoke-static {p1, p2}, Lcom/termux/app/ux/UxSigninPanel;->access$800(Lcom/termux/app/ux/UxSigninPanel;Ljava/lang/String;)V

    .line 783
    iget-object p1, p0, Lcom/termux/app/ux/UxSigninPanel$15;->this$0:Lcom/termux/app/ux/UxSigninPanel;

    invoke-static {p1}, Lcom/termux/app/ux/UxSigninPanel;->access$000(Lcom/termux/app/ux/UxSigninPanel;)V

    goto :goto_1

    .line 785
    :cond_3
    iget-object p1, p0, Lcom/termux/app/ux/UxSigninPanel$15;->this$0:Lcom/termux/app/ux/UxSigninPanel;

    iget-object p2, p0, Lcom/termux/app/ux/UxSigninPanel$15;->val$t:Lcom/termux/app/ux/UxSigninStore$Task;

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxSigninPanel;->access$2100(Lcom/termux/app/ux/UxSigninPanel;Lcom/termux/app/ux/UxSigninStore$Task;)V

    .line 787
    :goto_1
    return-void
.end method
