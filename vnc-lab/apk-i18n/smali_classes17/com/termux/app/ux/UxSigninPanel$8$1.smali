.class Lcom/termux/app/ux/UxSigninPanel$8$1;
.super Ljava/lang/Object;
.source "UxSigninPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxSigninPanel$8;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/termux/app/ux/UxSigninPanel$8;

.field final synthetic val$s:Lcom/termux/app/ux/UxSigninStore$Snap;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxSigninPanel$8;Lcom/termux/app/ux/UxSigninStore$Snap;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 384
    iput-object p1, p0, Lcom/termux/app/ux/UxSigninPanel$8$1;->this$1:Lcom/termux/app/ux/UxSigninPanel$8;

    iput-object p2, p0, Lcom/termux/app/ux/UxSigninPanel$8$1;->val$s:Lcom/termux/app/ux/UxSigninStore$Snap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 387
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel$8$1;->this$1:Lcom/termux/app/ux/UxSigninPanel$8;

    iget-object v0, v0, Lcom/termux/app/ux/UxSigninPanel$8;->this$0:Lcom/termux/app/ux/UxSigninPanel;

    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel$8$1;->val$s:Lcom/termux/app/ux/UxSigninStore$Snap;

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxSigninPanel;->access$1100(Lcom/termux/app/ux/UxSigninPanel;Lcom/termux/app/ux/UxSigninStore$Snap;)V

    .line 388
    return-void
.end method
