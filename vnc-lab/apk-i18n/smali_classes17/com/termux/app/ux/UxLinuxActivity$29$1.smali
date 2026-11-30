.class Lcom/termux/app/ux/UxLinuxActivity$29$1;
.super Ljava/lang/Object;
.source "UxLinuxActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxLinuxActivity$29;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxLinuxActivity$29;

.field final synthetic val$failedFast:Z


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxLinuxActivity$29;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1965
    iput-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$29$1;->this$0:Lcom/termux/app/ux/UxLinuxActivity$29;

    iput-boolean p2, p0, Lcom/termux/app/ux/UxLinuxActivity$29$1;->val$failedFast:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1969
    :try_start_0
    invoke-static {}, Lcom/termux/app/TermuxActivity;->getLastInstance()Lcom/termux/app/TermuxActivity;

    move-result-object v0

    .line 1970
    if-eqz v0, :cond_0

    .line 1971
    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->getTermuxTerminalSessionClient()Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;

    move-result-object v0

    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity$29$1;->this$0:Lcom/termux/app/ux/UxLinuxActivity$29;

    iget-object v1, v1, Lcom/termux/app/ux/UxLinuxActivity$29;->val$ts:Lcom/termux/terminal/TerminalSession;

    invoke-virtual {v0, v1}, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->removeFinishedSession(Lcom/termux/terminal/TerminalSession;)V

    .line 1972
    iget-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity$29$1;->val$failedFast:Z

    if-eqz v0, :cond_1

    .line 1973
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$29$1;->this$0:Lcom/termux/app/ux/UxLinuxActivity$29;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$29;->val$ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "\u5bb9\u5668\u6ca1\u80fd\u542f\u52a8\uff08\u51e0\u79d2\u5185\u5c31\u9000\u51fa\u4e86\uff09\uff0c\u6362\u4e00\u4e2a\u53d1\u884c\u7248\u8bd5\u8bd5"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 1975
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 1978
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$29$1;->this$0:Lcom/termux/app/ux/UxLinuxActivity$29;

    iget-object v0, v0, Lcom/termux/app/ux/UxLinuxActivity$29;->val$svc:Lcom/termux/app/TermuxService;

    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity$29$1;->this$0:Lcom/termux/app/ux/UxLinuxActivity$29;

    iget-object v1, v1, Lcom/termux/app/ux/UxLinuxActivity$29;->val$ts:Lcom/termux/terminal/TerminalSession;

    invoke-virtual {v0, v1}, Lcom/termux/app/TermuxService;->removeTermuxSession(Lcom/termux/terminal/TerminalSession;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1982
    :cond_1
    :goto_0
    goto :goto_1

    .line 1980
    :catchall_0
    move-exception v0

    .line 1981
    const-string v1, "UxLinux"

    const-string v2, "close container tab failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1983
    :goto_1
    return-void
.end method
