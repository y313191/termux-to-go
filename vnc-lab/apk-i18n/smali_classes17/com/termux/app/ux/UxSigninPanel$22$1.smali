.class Lcom/termux/app/ux/UxSigninPanel$22$1;
.super Ljava/lang/Object;
.source "UxSigninPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxSigninPanel$22;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/termux/app/ux/UxSigninPanel$22;

.field final synthetic val$msg:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxSigninPanel$22;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1043
    iput-object p1, p0, Lcom/termux/app/ux/UxSigninPanel$22$1;->this$1:Lcom/termux/app/ux/UxSigninPanel$22;

    iput-object p2, p0, Lcom/termux/app/ux/UxSigninPanel$22$1;->val$msg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1046
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel$22$1;->this$1:Lcom/termux/app/ux/UxSigninPanel$22;

    iget-object v0, v0, Lcom/termux/app/ux/UxSigninPanel$22;->this$0:Lcom/termux/app/ux/UxSigninPanel;

    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel$22$1;->val$msg:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxSigninPanel;->access$800(Lcom/termux/app/ux/UxSigninPanel;Ljava/lang/String;)V

    .line 1047
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel$22$1;->this$1:Lcom/termux/app/ux/UxSigninPanel$22;

    iget-object v0, v0, Lcom/termux/app/ux/UxSigninPanel$22;->this$0:Lcom/termux/app/ux/UxSigninPanel;

    invoke-static {v0}, Lcom/termux/app/ux/UxSigninPanel;->access$000(Lcom/termux/app/ux/UxSigninPanel;)V

    .line 1048
    return-void
.end method
