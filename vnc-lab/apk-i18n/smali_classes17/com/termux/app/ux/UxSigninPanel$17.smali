.class Lcom/termux/app/ux/UxSigninPanel$17;
.super Ljava/lang/Object;
.source "UxSigninPanel.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxSigninPanel;->askNewTask()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxSigninPanel;

.field final synthetic val$input:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxSigninPanel;Landroid/widget/EditText;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 854
    iput-object p1, p0, Lcom/termux/app/ux/UxSigninPanel$17;->this$0:Lcom/termux/app/ux/UxSigninPanel;

    iput-object p2, p0, Lcom/termux/app/ux/UxSigninPanel$17;->val$input:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 857
    iget-object p1, p0, Lcom/termux/app/ux/UxSigninPanel$17;->val$input:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 859
    :try_start_0
    invoke-static {p1}, Lcom/termux/app/ux/UxSigninStore;->createTask(Ljava/lang/String;)Ljava/io/File;

    .line 860
    iget-object p2, p0, Lcom/termux/app/ux/UxSigninPanel$17;->this$0:Lcom/termux/app/ux/UxSigninPanel;

    invoke-static {p2}, Lcom/termux/app/ux/UxSigninPanel;->access$000(Lcom/termux/app/ux/UxSigninPanel;)V

    .line 861
    new-instance p2, Lcom/termux/app/ux/UxSigninStore$Task;

    invoke-direct {p2}, Lcom/termux/app/ux/UxSigninStore$Task;-><init>()V

    .line 862
    iput-object p1, p2, Lcom/termux/app/ux/UxSigninStore$Task;->name:Ljava/lang/String;

    .line 864
    iget-object p1, p0, Lcom/termux/app/ux/UxSigninPanel$17;->this$0:Lcom/termux/app/ux/UxSigninPanel;

    invoke-static {p1}, Lcom/termux/app/ux/UxSigninPanel;->access$100(Lcom/termux/app/ux/UxSigninPanel;)Landroid/widget/ScrollView;

    move-result-object p1

    new-instance v0, Lcom/termux/app/ux/UxSigninPanel$17$1;

    invoke-direct {v0, p0, p2}, Lcom/termux/app/ux/UxSigninPanel$17$1;-><init>(Lcom/termux/app/ux/UxSigninPanel$17;Lcom/termux/app/ux/UxSigninStore$Task;)V

    invoke-virtual {p1, v0}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 872
    goto :goto_1

    .line 870
    :catchall_0
    move-exception p1

    .line 871
    iget-object p2, p0, Lcom/termux/app/ux/UxSigninPanel$17;->this$0:Lcom/termux/app/ux/UxSigninPanel;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const-string p1, "\u521b\u5efa\u5931\u8d25"

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-static {p2, p1}, Lcom/termux/app/ux/UxSigninPanel;->access$800(Lcom/termux/app/ux/UxSigninPanel;Ljava/lang/String;)V

    .line 873
    :goto_1
    return-void
.end method
