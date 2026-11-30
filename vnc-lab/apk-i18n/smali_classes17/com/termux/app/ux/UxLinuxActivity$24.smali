.class Lcom/termux/app/ux/UxLinuxActivity$24;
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
.field final synthetic val$command:Ljava/lang/String;

.field final synthetic val$session:Lcom/termux/terminal/TerminalSession;


# direct methods
.method constructor <init>(Lcom/termux/terminal/TerminalSession;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1516
    iput-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$24;->val$session:Lcom/termux/terminal/TerminalSession;

    iput-object p2, p0, Lcom/termux/app/ux/UxLinuxActivity$24;->val$command:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1519
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$24;->val$session:Lcom/termux/terminal/TerminalSession;

    invoke-virtual {v0}, Lcom/termux/terminal/TerminalSession;->getPid()I

    move-result v0

    if-gtz v0, :cond_0

    .line 1520
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$24;->val$session:Lcom/termux/terminal/TerminalSession;

    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity$24;->val$command:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/termux/app/ux/UxLinuxActivity;->access$5600(Lcom/termux/terminal/TerminalSession;Ljava/lang/String;I)V

    .line 1522
    :cond_0
    return-void
.end method
