.class Lcom/termux/app/ux/UxSigninPanel$14$1;
.super Ljava/lang/Object;
.source "UxSigninPanel.java"

# interfaces
.implements Lcom/termux/app/ux/UxSigninStore$Sink;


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

.field final synthetic val$all:Ljava/lang/StringBuilder;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxSigninPanel$14;Ljava/lang/StringBuilder;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 714
    iput-object p1, p0, Lcom/termux/app/ux/UxSigninPanel$14$1;->this$1:Lcom/termux/app/ux/UxSigninPanel$14;

    iput-object p2, p0, Lcom/termux/app/ux/UxSigninPanel$14$1;->val$all:Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public line(Ljava/lang/String;)V
    .locals 1

    .line 717
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel$14$1;->val$all:Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const/16 v0, 0xa

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 718
    iget-object p1, p0, Lcom/termux/app/ux/UxSigninPanel$14$1;->this$1:Lcom/termux/app/ux/UxSigninPanel$14;

    iget-object p1, p1, Lcom/termux/app/ux/UxSigninPanel$14;->this$0:Lcom/termux/app/ux/UxSigninPanel;

    invoke-static {p1}, Lcom/termux/app/ux/UxSigninPanel;->access$1200(Lcom/termux/app/ux/UxSigninPanel;)Lcom/termux/app/ux/UxShellActivity;

    move-result-object p1

    new-instance v0, Lcom/termux/app/ux/UxSigninPanel$14$1$1;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/UxSigninPanel$14$1$1;-><init>(Lcom/termux/app/ux/UxSigninPanel$14$1;)V

    invoke-virtual {p1, v0}, Lcom/termux/app/ux/UxShellActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 743
    return-void
.end method
