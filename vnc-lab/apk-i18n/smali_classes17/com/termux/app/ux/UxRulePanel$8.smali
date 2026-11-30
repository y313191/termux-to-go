.class Lcom/termux/app/ux/UxRulePanel$8;
.super Ljava/lang/Object;
.source "UxRulePanel.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxRulePanel;->editRule(Lcom/termux/app/ux/UxRuleStore$Rule;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxRulePanel;

.field final synthetic val$holder:[Landroid/app/AlertDialog;

.field final synthetic val$isNew:Z

.field final synthetic val$r:Lcom/termux/app/ux/UxRuleStore$Rule;

.field final synthetic val$readInputs:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxRulePanel;Ljava/lang/Runnable;[Landroid/app/AlertDialog;Lcom/termux/app/ux/UxRuleStore$Rule;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 378
    iput-object p1, p0, Lcom/termux/app/ux/UxRulePanel$8;->this$0:Lcom/termux/app/ux/UxRulePanel;

    iput-object p2, p0, Lcom/termux/app/ux/UxRulePanel$8;->val$readInputs:Ljava/lang/Runnable;

    iput-object p3, p0, Lcom/termux/app/ux/UxRulePanel$8;->val$holder:[Landroid/app/AlertDialog;

    iput-object p4, p0, Lcom/termux/app/ux/UxRulePanel$8;->val$r:Lcom/termux/app/ux/UxRuleStore$Rule;

    iput-boolean p5, p0, Lcom/termux/app/ux/UxRulePanel$8;->val$isNew:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 381
    iget-object p1, p0, Lcom/termux/app/ux/UxRulePanel$8;->val$readInputs:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 382
    iget-object p1, p0, Lcom/termux/app/ux/UxRulePanel$8;->val$holder:[Landroid/app/AlertDialog;

    const/4 v0, 0x0

    aget-object p1, p1, v0

    if-eqz p1, :cond_0

    .line 383
    iget-object p1, p0, Lcom/termux/app/ux/UxRulePanel$8;->val$holder:[Landroid/app/AlertDialog;

    aget-object p1, p1, v0

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    .line 385
    :cond_0
    invoke-static {}, Lcom/termux/app/ux/UxClickService;->get()Lcom/termux/app/ux/UxClickService;

    move-result-object p1

    .line 386
    if-nez p1, :cond_1

    .line 387
    iget-object p1, p0, Lcom/termux/app/ux/UxRulePanel$8;->this$0:Lcom/termux/app/ux/UxRulePanel;

    invoke-static {p1}, Lcom/termux/app/ux/UxRulePanel;->access$600(Lcom/termux/app/ux/UxRulePanel;)Lcom/termux/app/ux/UxShellActivity;

    move-result-object p1

    const-string v1, "\u8bf7\u5148\u5f00\u542f\u65e0\u969c\u788d\u670d\u52a1"

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 388
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 389
    iget-object p1, p0, Lcom/termux/app/ux/UxRulePanel$8;->this$0:Lcom/termux/app/ux/UxRulePanel;

    iget-object v0, p0, Lcom/termux/app/ux/UxRulePanel$8;->val$r:Lcom/termux/app/ux/UxRuleStore$Rule;

    iget-boolean v1, p0, Lcom/termux/app/ux/UxRulePanel$8;->val$isNew:Z

    invoke-static {p1, v0, v1}, Lcom/termux/app/ux/UxRulePanel;->access$100(Lcom/termux/app/ux/UxRulePanel;Lcom/termux/app/ux/UxRuleStore$Rule;Z)V

    .line 390
    return-void

    .line 392
    :cond_1
    new-instance v0, Lcom/termux/app/ux/UxRulePanel$8$1;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/UxRulePanel$8$1;-><init>(Lcom/termux/app/ux/UxRulePanel$8;)V

    invoke-virtual {p1, v0}, Lcom/termux/app/ux/UxClickService;->startRuleCapture(Lcom/termux/app/ux/UxClickService$RuleCaptureListener;)V

    .line 418
    return-void
.end method
