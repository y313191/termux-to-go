.class Lcom/termux/app/ux/UxLinuxActivity$22;
.super Ljava/lang/Object;
.source "UxLinuxActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxLinuxActivity;->enterContainer(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$live:Lcom/termux/app/TermuxActivity;

.field final synthetic val$target:Lcom/termux/terminal/TerminalSession;


# direct methods
.method constructor <init>(Lcom/termux/app/TermuxActivity;Lcom/termux/terminal/TerminalSession;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1486
    iput-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$22;->val$live:Lcom/termux/app/TermuxActivity;

    iput-object p2, p0, Lcom/termux/app/ux/UxLinuxActivity$22;->val$target:Lcom/termux/terminal/TerminalSession;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1490
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$22;->val$live:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->getTermuxTerminalSessionClient()Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;

    move-result-object v0

    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity$22;->val$target:Lcom/termux/terminal/TerminalSession;

    invoke-virtual {v0, v1}, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->setCurrentSession(Lcom/termux/terminal/TerminalSession;)V

    .line 1491
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$22;->val$live:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->getTermuxTerminalSessionClient()Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;

    move-result-object v0

    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity$22;->val$target:Lcom/termux/terminal/TerminalSession;

    invoke-virtual {v0, v1}, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->checkAndScrollToSession(Lcom/termux/terminal/TerminalSession;)V

    .line 1492
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$22;->val$live:Lcom/termux/app/TermuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$5400(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1495
    goto :goto_0

    .line 1493
    :catchall_0
    move-exception v0

    .line 1494
    const-string v1, "UxLinux"

    const-string v2, "switch failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1496
    :goto_0
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$22;->val$live:Lcom/termux/app/TermuxActivity;

    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity$22;->val$target:Lcom/termux/terminal/TerminalSession;

    const-string v2, "switch"

    invoke-static {v0, v1, v2}, Lcom/termux/app/ux/UxLinuxActivity;->access$5500(Lcom/termux/app/TermuxActivity;Lcom/termux/terminal/TerminalSession;Ljava/lang/String;)V

    .line 1497
    return-void
.end method
