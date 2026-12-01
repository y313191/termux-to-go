.class Lcom/termux/app/ux/UxSigninPanel$10;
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

    .line 524
    iput-object p1, p0, Lcom/termux/app/ux/UxSigninPanel$10;->this$0:Lcom/termux/app/ux/UxSigninPanel;

    iput-object p2, p0, Lcom/termux/app/ux/UxSigninPanel$10;->val$t:Lcom/termux/app/ux/UxSigninStore$Task;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 527
    iget-object p1, p0, Lcom/termux/app/ux/UxSigninPanel$10;->this$0:Lcom/termux/app/ux/UxSigninPanel;

    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel$10;->val$t:Lcom/termux/app/ux/UxSigninStore$Task;

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxSigninPanel;->access$1400(Lcom/termux/app/ux/UxSigninPanel;Lcom/termux/app/ux/UxSigninStore$Task;)V

    .line 528
    return-void
.end method
