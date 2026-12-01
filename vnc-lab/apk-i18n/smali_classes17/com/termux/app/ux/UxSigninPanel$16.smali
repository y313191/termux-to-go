.class Lcom/termux/app/ux/UxSigninPanel$16;
.super Ljava/lang/Object;
.source "UxSigninPanel.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxSigninPanel;->confirmDelete(Lcom/termux/app/ux/UxSigninStore$Task;)V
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

    .line 815
    iput-object p1, p0, Lcom/termux/app/ux/UxSigninPanel$16;->this$0:Lcom/termux/app/ux/UxSigninPanel;

    iput-object p2, p0, Lcom/termux/app/ux/UxSigninPanel$16;->val$t:Lcom/termux/app/ux/UxSigninStore$Task;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 818
    iget-object p1, p0, Lcom/termux/app/ux/UxSigninPanel$16;->val$t:Lcom/termux/app/ux/UxSigninStore$Task;

    iget-object p1, p1, Lcom/termux/app/ux/UxSigninStore$Task;->name:Ljava/lang/String;

    invoke-static {p1}, Lcom/termux/app/ux/UxSigninStore;->remove(Ljava/lang/String;)V

    .line 819
    iget-object p1, p0, Lcom/termux/app/ux/UxSigninPanel$16;->this$0:Lcom/termux/app/ux/UxSigninPanel;

    const-string p2, "\u5df2\u5220\u9664"

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxSigninPanel;->access$800(Lcom/termux/app/ux/UxSigninPanel;Ljava/lang/String;)V

    .line 820
    iget-object p1, p0, Lcom/termux/app/ux/UxSigninPanel$16;->this$0:Lcom/termux/app/ux/UxSigninPanel;

    invoke-static {p1}, Lcom/termux/app/ux/UxSigninPanel;->access$000(Lcom/termux/app/ux/UxSigninPanel;)V

    .line 821
    return-void
.end method
