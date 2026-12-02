.class Lcom/termux/app/ux/UxAutomationDrawer$5$1;
.super Ljava/lang/Object;
.source "UxAutomationDrawer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxAutomationDrawer$5;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/termux/app/ux/UxAutomationDrawer$5;

.field final synthetic val$up:Z


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxAutomationDrawer$5;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 374
    iput-object p1, p0, Lcom/termux/app/ux/UxAutomationDrawer$5$1;->this$1:Lcom/termux/app/ux/UxAutomationDrawer$5;

    iput-boolean p2, p0, Lcom/termux/app/ux/UxAutomationDrawer$5$1;->val$up:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 376
    iget-object v0, p0, Lcom/termux/app/ux/UxAutomationDrawer$5$1;->this$1:Lcom/termux/app/ux/UxAutomationDrawer$5;

    iget v0, v0, Lcom/termux/app/ux/UxAutomationDrawer$5;->val$token:I

    iget-object v1, p0, Lcom/termux/app/ux/UxAutomationDrawer$5$1;->this$1:Lcom/termux/app/ux/UxAutomationDrawer$5;

    iget-object v1, v1, Lcom/termux/app/ux/UxAutomationDrawer$5;->this$0:Lcom/termux/app/ux/UxAutomationDrawer;

    invoke-static {v1}, Lcom/termux/app/ux/UxAutomationDrawer;->access$400(Lcom/termux/app/ux/UxAutomationDrawer;)I

    move-result v1

    if-eq v0, v1, :cond_0

    .line 377
    return-void

    .line 379
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ql probe -> "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/termux/app/ux/UxAutomationDrawer$5$1;->val$up:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UxAutomationDrawer"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 380
    iget-object v0, p0, Lcom/termux/app/ux/UxAutomationDrawer$5$1;->this$1:Lcom/termux/app/ux/UxAutomationDrawer$5;

    iget-object v0, v0, Lcom/termux/app/ux/UxAutomationDrawer$5;->this$0:Lcom/termux/app/ux/UxAutomationDrawer;

    iget-boolean v1, p0, Lcom/termux/app/ux/UxAutomationDrawer$5$1;->val$up:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxAutomationDrawer;->access$502(Lcom/termux/app/ux/UxAutomationDrawer;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    .line 381
    iget-object v0, p0, Lcom/termux/app/ux/UxAutomationDrawer$5$1;->this$1:Lcom/termux/app/ux/UxAutomationDrawer$5;

    iget-object v0, v0, Lcom/termux/app/ux/UxAutomationDrawer$5;->this$0:Lcom/termux/app/ux/UxAutomationDrawer;

    iget-boolean v1, p0, Lcom/termux/app/ux/UxAutomationDrawer$5$1;->val$up:Z

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxAutomationDrawer;->access$600(Lcom/termux/app/ux/UxAutomationDrawer;Z)V

    .line 382
    return-void
.end method
