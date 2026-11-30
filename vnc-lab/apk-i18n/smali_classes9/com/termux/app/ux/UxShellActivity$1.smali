.class Lcom/termux/app/ux/UxShellActivity$1;
.super Ljava/lang/Object;
.source "UxShellActivity.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/UxShellActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxShellActivity;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxShellActivity;)V
    .locals 0
    .param p1, "this$0"    # Lcom/termux/app/ux/UxShellActivity;

    .line 494
    iput-object p1, p0, Lcom/termux/app/ux/UxShellActivity$1;->this$0:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 3
    .param p1, "name"    # Landroid/content/ComponentName;
    .param p2, "binder"    # Landroid/os/IBinder;

    .line 497
    iget-object v0, p0, Lcom/termux/app/ux/UxShellActivity$1;->this$0:Lcom/termux/app/ux/UxShellActivity;

    move-object v1, p2

    check-cast v1, Lcom/termux/app/TermuxService$LocalBinder;

    invoke-virtual {v1}, Lcom/termux/app/TermuxService$LocalBinder;->getService()Lcom/termux/app/TermuxService;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxShellActivity;->access$002(Lcom/termux/app/ux/UxShellActivity;Lcom/termux/app/TermuxService;)Lcom/termux/app/TermuxService;

    .line 499
    iget-object v0, p0, Lcom/termux/app/ux/UxShellActivity$1;->this$0:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxShellActivity;->access$100(Lcom/termux/app/ux/UxShellActivity;)Lcom/termux/terminal/TerminalSession;

    move-result-object v0

    .line 500
    .local v0, "pending":Lcom/termux/terminal/TerminalSession;
    if-eqz v0, :cond_0

    .line 501
    iget-object v1, p0, Lcom/termux/app/ux/UxShellActivity$1;->this$0:Lcom/termux/app/ux/UxShellActivity;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/termux/app/ux/UxShellActivity;->access$102(Lcom/termux/app/ux/UxShellActivity;Lcom/termux/terminal/TerminalSession;)Lcom/termux/terminal/TerminalSession;

    .line 502
    iget-object v1, p0, Lcom/termux/app/ux/UxShellActivity$1;->this$0:Lcom/termux/app/ux/UxShellActivity;

    iget-object v2, p0, Lcom/termux/app/ux/UxShellActivity$1;->this$0:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v2}, Lcom/termux/app/ux/UxShellActivity;->access$000(Lcom/termux/app/ux/UxShellActivity;)Lcom/termux/app/TermuxService;

    move-result-object v2

    invoke-static {v1, v2, v0}, Lcom/termux/app/ux/UxShellActivity;->access$200(Lcom/termux/app/ux/UxShellActivity;Lcom/termux/app/TermuxService;Lcom/termux/terminal/TerminalSession;)V

    .line 504
    :cond_0
    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 2
    .param p1, "name"    # Landroid/content/ComponentName;

    .line 508
    iget-object v0, p0, Lcom/termux/app/ux/UxShellActivity$1;->this$0:Lcom/termux/app/ux/UxShellActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxShellActivity;->access$002(Lcom/termux/app/ux/UxShellActivity;Lcom/termux/app/TermuxService;)Lcom/termux/app/TermuxService;

    .line 509
    return-void
.end method
