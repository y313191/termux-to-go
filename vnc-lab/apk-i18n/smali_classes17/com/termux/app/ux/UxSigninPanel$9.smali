.class Lcom/termux/app/ux/UxSigninPanel$9;
.super Ljava/lang/Object;
.source "UxSigninPanel.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxSigninPanel;->taskCard(Lcom/termux/app/ux/UxSigninStore$Task;Z)Landroid/view/View;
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

    .line 512
    iput-object p1, p0, Lcom/termux/app/ux/UxSigninPanel$9;->this$0:Lcom/termux/app/ux/UxSigninPanel;

    iput-object p2, p0, Lcom/termux/app/ux/UxSigninPanel$9;->val$t:Lcom/termux/app/ux/UxSigninStore$Task;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 515
    iget-object p1, p0, Lcom/termux/app/ux/UxSigninPanel$9;->this$0:Lcom/termux/app/ux/UxSigninPanel;

    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel$9;->val$t:Lcom/termux/app/ux/UxSigninStore$Task;

    iget-object v0, v0, Lcom/termux/app/ux/UxSigninStore$Task;->name:Ljava/lang/String;

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel$9;->val$t:Lcom/termux/app/ux/UxSigninStore$Task;

    iget-object v1, v1, Lcom/termux/app/ux/UxSigninStore$Task;->name:Ljava/lang/String;

    invoke-static {p1, v0, v1}, Lcom/termux/app/ux/UxSigninPanel;->access$1300(Lcom/termux/app/ux/UxSigninPanel;[Ljava/lang/String;Ljava/lang/String;)V

    .line 516
    return-void
.end method
