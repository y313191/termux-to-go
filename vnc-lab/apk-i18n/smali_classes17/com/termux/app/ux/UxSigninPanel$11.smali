.class Lcom/termux/app/ux/UxSigninPanel$11;
.super Ljava/lang/Object;
.source "UxSigninPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxSigninPanel;->fixSchedule()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxSigninPanel;

.field final synthetic val$cron:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxSigninPanel;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 602
    iput-object p1, p0, Lcom/termux/app/ux/UxSigninPanel$11;->this$0:Lcom/termux/app/ux/UxSigninPanel;

    iput-object p2, p0, Lcom/termux/app/ux/UxSigninPanel$11;->val$cron:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 607
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxSigninPanel$11;->val$cron:Ljava/lang/String;

    invoke-static {v0}, Lcom/termux/app/ux/UxSigninStore;->applySchedule(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 610
    goto :goto_0

    .line 608
    :catchall_0
    move-exception v0

    .line 609
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5931\u8d25\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 611
    :goto_0
    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel$11;->this$0:Lcom/termux/app/ux/UxSigninPanel;

    invoke-static {v1, v0}, Lcom/termux/app/ux/UxSigninPanel;->access$1500(Lcom/termux/app/ux/UxSigninPanel;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 612
    iget-object v1, p0, Lcom/termux/app/ux/UxSigninPanel$11;->this$0:Lcom/termux/app/ux/UxSigninPanel;

    invoke-static {v1}, Lcom/termux/app/ux/UxSigninPanel;->access$1200(Lcom/termux/app/ux/UxSigninPanel;)Lcom/termux/app/ux/UxShellActivity;

    move-result-object v1

    new-instance v2, Lcom/termux/app/ux/UxSigninPanel$11$1;

    invoke-direct {v2, p0, v0}, Lcom/termux/app/ux/UxSigninPanel$11$1;-><init>(Lcom/termux/app/ux/UxSigninPanel$11;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lcom/termux/app/ux/UxShellActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 619
    return-void
.end method
