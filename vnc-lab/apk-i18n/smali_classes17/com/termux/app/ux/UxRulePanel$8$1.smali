.class Lcom/termux/app/ux/UxRulePanel$8$1;
.super Ljava/lang/Object;
.source "UxRulePanel.java"

# interfaces
.implements Lcom/termux/app/ux/UxClickService$RuleCaptureListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxRulePanel$8;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/termux/app/ux/UxRulePanel$8;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxRulePanel$8;)V
    .locals 0

    .line 392
    iput-object p1, p0, Lcom/termux/app/ux/UxRulePanel$8$1;->this$1:Lcom/termux/app/ux/UxRulePanel$8;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancelled()V
    .locals 3

    .line 413
    iget-object v0, p0, Lcom/termux/app/ux/UxRulePanel$8$1;->this$1:Lcom/termux/app/ux/UxRulePanel$8;

    iget-object v0, v0, Lcom/termux/app/ux/UxRulePanel$8;->this$0:Lcom/termux/app/ux/UxRulePanel;

    invoke-static {v0}, Lcom/termux/app/ux/UxRulePanel;->access$600(Lcom/termux/app/ux/UxRulePanel;)Lcom/termux/app/ux/UxShellActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/termux/app/ux/UxShellActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 414
    iget-object v0, p0, Lcom/termux/app/ux/UxRulePanel$8$1;->this$1:Lcom/termux/app/ux/UxRulePanel$8;

    iget-object v0, v0, Lcom/termux/app/ux/UxRulePanel$8;->this$0:Lcom/termux/app/ux/UxRulePanel;

    iget-object v1, p0, Lcom/termux/app/ux/UxRulePanel$8$1;->this$1:Lcom/termux/app/ux/UxRulePanel$8;

    iget-object v1, v1, Lcom/termux/app/ux/UxRulePanel$8;->val$r:Lcom/termux/app/ux/UxRuleStore$Rule;

    iget-object v2, p0, Lcom/termux/app/ux/UxRulePanel$8$1;->this$1:Lcom/termux/app/ux/UxRulePanel$8;

    iget-boolean v2, v2, Lcom/termux/app/ux/UxRulePanel$8;->val$isNew:Z

    invoke-static {v0, v1, v2}, Lcom/termux/app/ux/UxRulePanel;->access$100(Lcom/termux/app/ux/UxRulePanel;Lcom/termux/app/ux/UxRuleStore$Rule;Z)V

    .line 416
    :cond_0
    return-void
.end method

.method public onCaptured(Ljava/lang/String;IIIIII)V
    .locals 1

    .line 396
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    .line 397
    const-string v0, "com.termux"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 398
    iget-object v0, p0, Lcom/termux/app/ux/UxRulePanel$8$1;->this$1:Lcom/termux/app/ux/UxRulePanel$8;

    iget-object v0, v0, Lcom/termux/app/ux/UxRulePanel$8;->val$r:Lcom/termux/app/ux/UxRuleStore$Rule;

    iput-object p1, v0, Lcom/termux/app/ux/UxRuleStore$Rule;->pkg:Ljava/lang/String;

    .line 400
    :cond_0
    iget-object p1, p0, Lcom/termux/app/ux/UxRulePanel$8$1;->this$1:Lcom/termux/app/ux/UxRulePanel$8;

    iget-object p1, p1, Lcom/termux/app/ux/UxRulePanel$8;->val$r:Lcom/termux/app/ux/UxRuleStore$Rule;

    iput p2, p1, Lcom/termux/app/ux/UxRuleStore$Rule;->action:I

    .line 401
    iget-object p1, p0, Lcom/termux/app/ux/UxRulePanel$8$1;->this$1:Lcom/termux/app/ux/UxRulePanel$8;

    iget-object p1, p1, Lcom/termux/app/ux/UxRulePanel$8;->val$r:Lcom/termux/app/ux/UxRuleStore$Rule;

    iput p3, p1, Lcom/termux/app/ux/UxRuleStore$Rule;->x1:I

    .line 402
    iget-object p1, p0, Lcom/termux/app/ux/UxRulePanel$8$1;->this$1:Lcom/termux/app/ux/UxRulePanel$8;

    iget-object p1, p1, Lcom/termux/app/ux/UxRulePanel$8;->val$r:Lcom/termux/app/ux/UxRuleStore$Rule;

    iput p4, p1, Lcom/termux/app/ux/UxRuleStore$Rule;->y1:I

    .line 403
    iget-object p1, p0, Lcom/termux/app/ux/UxRulePanel$8$1;->this$1:Lcom/termux/app/ux/UxRulePanel$8;

    iget-object p1, p1, Lcom/termux/app/ux/UxRulePanel$8;->val$r:Lcom/termux/app/ux/UxRuleStore$Rule;

    iput p5, p1, Lcom/termux/app/ux/UxRuleStore$Rule;->x2:I

    .line 404
    iget-object p1, p0, Lcom/termux/app/ux/UxRulePanel$8$1;->this$1:Lcom/termux/app/ux/UxRulePanel$8;

    iget-object p1, p1, Lcom/termux/app/ux/UxRulePanel$8;->val$r:Lcom/termux/app/ux/UxRuleStore$Rule;

    iput p6, p1, Lcom/termux/app/ux/UxRuleStore$Rule;->y2:I

    .line 405
    iget-object p1, p0, Lcom/termux/app/ux/UxRulePanel$8$1;->this$1:Lcom/termux/app/ux/UxRulePanel$8;

    iget-object p1, p1, Lcom/termux/app/ux/UxRulePanel$8;->val$r:Lcom/termux/app/ux/UxRuleStore$Rule;

    iput p7, p1, Lcom/termux/app/ux/UxRuleStore$Rule;->durationMs:I

    .line 406
    iget-object p1, p0, Lcom/termux/app/ux/UxRulePanel$8$1;->this$1:Lcom/termux/app/ux/UxRulePanel$8;

    iget-object p1, p1, Lcom/termux/app/ux/UxRulePanel$8;->this$0:Lcom/termux/app/ux/UxRulePanel;

    invoke-static {p1}, Lcom/termux/app/ux/UxRulePanel;->access$600(Lcom/termux/app/ux/UxRulePanel;)Lcom/termux/app/ux/UxShellActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/termux/app/ux/UxShellActivity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_1

    .line 407
    iget-object p1, p0, Lcom/termux/app/ux/UxRulePanel$8$1;->this$1:Lcom/termux/app/ux/UxRulePanel$8;

    iget-object p1, p1, Lcom/termux/app/ux/UxRulePanel$8;->this$0:Lcom/termux/app/ux/UxRulePanel;

    iget-object p2, p0, Lcom/termux/app/ux/UxRulePanel$8$1;->this$1:Lcom/termux/app/ux/UxRulePanel$8;

    iget-object p2, p2, Lcom/termux/app/ux/UxRulePanel$8;->val$r:Lcom/termux/app/ux/UxRuleStore$Rule;

    iget-object p3, p0, Lcom/termux/app/ux/UxRulePanel$8$1;->this$1:Lcom/termux/app/ux/UxRulePanel$8;

    iget-boolean p3, p3, Lcom/termux/app/ux/UxRulePanel$8;->val$isNew:Z

    invoke-static {p1, p2, p3}, Lcom/termux/app/ux/UxRulePanel;->access$100(Lcom/termux/app/ux/UxRulePanel;Lcom/termux/app/ux/UxRuleStore$Rule;Z)V

    .line 409
    :cond_1
    return-void
.end method
