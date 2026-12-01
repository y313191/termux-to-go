.class Lcom/termux/app/ux/UxSigninPanel$17$1;
.super Ljava/lang/Object;
.source "UxSigninPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxSigninPanel$17;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/termux/app/ux/UxSigninPanel$17;

.field final synthetic val$t:Lcom/termux/app/ux/UxSigninStore$Task;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxSigninPanel$17;Lcom/termux/app/ux/UxSigninStore$Task;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 864
    iput-object p1, p0, Lcom/termux/app/ux/UxSigninPanel$17$1;->this$1:Lcom/termux/app/ux/UxSigninPanel$17;

    iput-object p2, p0, Lcom/termux/app/ux/UxSigninPanel$17$1;->val$t:Lcom/termux/app/ux/UxSigninStore$Task;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 867
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel$17$1;->this$1:Lcom/termux/app/ux/UxSigninPanel$17;

    iget-object v0, v0, Lcom/termux/app/ux/UxSigninPanel$17;->this$0:Lcom/termux/app/ux/UxSigninPanel;

    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel$17$1;->val$t:Lcom/termux/app/ux/UxSigninStore$Task;

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxSigninPanel;->access$2000(Lcom/termux/app/ux/UxSigninPanel;Lcom/termux/app/ux/UxSigninStore$Task;)V

    .line 868
    return-void
.end method
