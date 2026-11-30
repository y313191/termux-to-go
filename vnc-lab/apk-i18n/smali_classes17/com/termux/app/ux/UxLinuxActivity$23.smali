.class Lcom/termux/app/ux/UxLinuxActivity$23;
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

    .line 1500
    iput-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$23;->val$live:Lcom/termux/app/TermuxActivity;

    iput-object p2, p0, Lcom/termux/app/ux/UxLinuxActivity$23;->val$target:Lcom/termux/terminal/TerminalSession;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1503
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$23;->val$live:Lcom/termux/app/TermuxActivity;

    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity$23;->val$target:Lcom/termux/terminal/TerminalSession;

    const-string v2, "2.5s"

    invoke-static {v0, v1, v2}, Lcom/termux/app/ux/UxLinuxActivity;->access$5500(Lcom/termux/app/TermuxActivity;Lcom/termux/terminal/TerminalSession;Ljava/lang/String;)V

    .line 1504
    return-void
.end method
