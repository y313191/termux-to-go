.class Lcom/termux/app/ux/UxRulePanel$9;
.super Ljava/lang/Object;
.source "UxRulePanel.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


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

.field final synthetic val$isNew:Z

.field final synthetic val$r:Lcom/termux/app/ux/UxRuleStore$Rule;

.field final synthetic val$readInputs:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxRulePanel;Ljava/lang/Runnable;Lcom/termux/app/ux/UxRuleStore$Rule;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 425
    iput-object p1, p0, Lcom/termux/app/ux/UxRulePanel$9;->this$0:Lcom/termux/app/ux/UxRulePanel;

    iput-object p2, p0, Lcom/termux/app/ux/UxRulePanel$9;->val$readInputs:Ljava/lang/Runnable;

    iput-object p3, p0, Lcom/termux/app/ux/UxRulePanel$9;->val$r:Lcom/termux/app/ux/UxRuleStore$Rule;

    iput-boolean p4, p0, Lcom/termux/app/ux/UxRulePanel$9;->val$isNew:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 428
    iget-object p1, p0, Lcom/termux/app/ux/UxRulePanel$9;->val$readInputs:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 429
    iget-object p1, p0, Lcom/termux/app/ux/UxRulePanel$9;->val$r:Lcom/termux/app/ux/UxRuleStore$Rule;

    iget-object p1, p1, Lcom/termux/app/ux/UxRuleStore$Rule;->pkg:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/termux/app/ux/UxRulePanel$9;->val$r:Lcom/termux/app/ux/UxRuleStore$Rule;

    iget-object p1, p1, Lcom/termux/app/ux/UxRuleStore$Rule;->keyword:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 432
    :cond_0
    iget-boolean p1, p0, Lcom/termux/app/ux/UxRulePanel$9;->val$isNew:Z

    if-eqz p1, :cond_1

    .line 433
    iget-object p1, p0, Lcom/termux/app/ux/UxRulePanel$9;->val$r:Lcom/termux/app/ux/UxRuleStore$Rule;

    iget-object p2, p0, Lcom/termux/app/ux/UxRulePanel$9;->this$0:Lcom/termux/app/ux/UxRulePanel;

    invoke-static {p2}, Lcom/termux/app/ux/UxRulePanel;->access$200(Lcom/termux/app/ux/UxRulePanel;)Lcom/termux/app/ux/UxRuleStore$Config;

    move-result-object p2

    invoke-static {p2}, Lcom/termux/app/ux/UxRuleStore;->nextId(Lcom/termux/app/ux/UxRuleStore$Config;)I

    move-result p2

    iput p2, p1, Lcom/termux/app/ux/UxRuleStore$Rule;->id:I

    .line 434
    iget-object p1, p0, Lcom/termux/app/ux/UxRulePanel$9;->val$r:Lcom/termux/app/ux/UxRuleStore$Rule;

    const/4 p2, 0x1

    iput-boolean p2, p1, Lcom/termux/app/ux/UxRuleStore$Rule;->enabled:Z

    .line 435
    iget-object p1, p0, Lcom/termux/app/ux/UxRulePanel$9;->this$0:Lcom/termux/app/ux/UxRulePanel;

    invoke-static {p1}, Lcom/termux/app/ux/UxRulePanel;->access$200(Lcom/termux/app/ux/UxRulePanel;)Lcom/termux/app/ux/UxRuleStore$Config;

    move-result-object p1

    iget-object p1, p1, Lcom/termux/app/ux/UxRuleStore$Config;->rules:Ljava/util/ArrayList;

    iget-object p2, p0, Lcom/termux/app/ux/UxRulePanel$9;->val$r:Lcom/termux/app/ux/UxRuleStore$Rule;

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 437
    :cond_1
    iget-object p1, p0, Lcom/termux/app/ux/UxRulePanel$9;->this$0:Lcom/termux/app/ux/UxRulePanel;

    invoke-static {p1}, Lcom/termux/app/ux/UxRulePanel;->access$300(Lcom/termux/app/ux/UxRulePanel;)V

    .line 438
    iget-object p1, p0, Lcom/termux/app/ux/UxRulePanel$9;->this$0:Lcom/termux/app/ux/UxRulePanel;

    invoke-static {p1}, Lcom/termux/app/ux/UxRulePanel;->access$400(Lcom/termux/app/ux/UxRulePanel;)V

    .line 439
    return-void

    .line 430
    :cond_2
    :goto_0
    return-void
.end method
