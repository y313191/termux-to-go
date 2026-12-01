.class Lcom/termux/app/ux/UxSigninPanel$18;
.super Ljava/lang/Object;
.source "UxSigninPanel.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxSigninPanel;->showEditor(Lcom/termux/app/ux/UxSigninStore$Task;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxSigninPanel;

.field final synthetic val$et:Landroid/widget/EditText;

.field final synthetic val$t:Lcom/termux/app/ux/UxSigninStore$Task;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxSigninPanel;Lcom/termux/app/ux/UxSigninStore$Task;Landroid/widget/EditText;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 912
    iput-object p1, p0, Lcom/termux/app/ux/UxSigninPanel$18;->this$0:Lcom/termux/app/ux/UxSigninPanel;

    iput-object p2, p0, Lcom/termux/app/ux/UxSigninPanel$18;->val$t:Lcom/termux/app/ux/UxSigninStore$Task;

    iput-object p3, p0, Lcom/termux/app/ux/UxSigninPanel$18;->val$et:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 916
    :try_start_0
    iget-object p1, p0, Lcom/termux/app/ux/UxSigninPanel$18;->val$t:Lcom/termux/app/ux/UxSigninStore$Task;

    invoke-virtual {p1}, Lcom/termux/app/ux/UxSigninStore$Task;->file()Ljava/io/File;

    move-result-object p1

    iget-object p2, p0, Lcom/termux/app/ux/UxSigninPanel$18;->val$et:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxSigninStore;->write(Ljava/io/File;Ljava/lang/String;)V

    .line 917
    iget-object p1, p0, Lcom/termux/app/ux/UxSigninPanel$18;->this$0:Lcom/termux/app/ux/UxSigninPanel;

    const-string p2, "\u5df2\u4fdd\u5b58"

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxSigninPanel;->access$800(Lcom/termux/app/ux/UxSigninPanel;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 920
    goto :goto_0

    .line 918
    :catchall_0
    move-exception p1

    .line 919
    iget-object p2, p0, Lcom/termux/app/ux/UxSigninPanel$18;->this$0:Lcom/termux/app/ux/UxSigninPanel;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u4fdd\u5b58\u5931\u8d25\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/termux/app/ux/UxSigninPanel;->access$800(Lcom/termux/app/ux/UxSigninPanel;Ljava/lang/String;)V

    .line 921
    :goto_0
    return-void
.end method
