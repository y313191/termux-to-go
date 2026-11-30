.class Lcom/termux/app/ux/UxRulePanel$7;
.super Ljava/lang/Object;
.source "UxRulePanel.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxRulePanel;->editRule(Lcom/termux/app/ux/UxRuleStore$Rule;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxRulePanel;

.field final synthetic val$action:Landroid/widget/Spinner;

.field final synthetic val$cooldown:Landroid/widget/EditText;

.field final synthetic val$duration:Landroid/widget/EditText;

.field final synthetic val$exact:Landroid/widget/CheckBox;

.field final synthetic val$field:Landroid/widget/Spinner;

.field final synthetic val$isNew:Z

.field final synthetic val$keyword:Landroid/widget/EditText;

.field final synthetic val$pkg:Landroid/widget/EditText;

.field final synthetic val$r:Lcom/termux/app/ux/UxRuleStore$Rule;

.field final synthetic val$x1:Landroid/widget/EditText;

.field final synthetic val$x2:Landroid/widget/EditText;

.field final synthetic val$y1:Landroid/widget/EditText;

.field final synthetic val$y2:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxRulePanel;Lcom/termux/app/ux/UxRuleStore$Rule;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/Spinner;Landroid/widget/CheckBox;Landroid/widget/Spinner;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 358
    iput-object p1, p0, Lcom/termux/app/ux/UxRulePanel$7;->this$0:Lcom/termux/app/ux/UxRulePanel;

    iput-object p2, p0, Lcom/termux/app/ux/UxRulePanel$7;->val$r:Lcom/termux/app/ux/UxRuleStore$Rule;

    iput-object p3, p0, Lcom/termux/app/ux/UxRulePanel$7;->val$pkg:Landroid/widget/EditText;

    iput-object p4, p0, Lcom/termux/app/ux/UxRulePanel$7;->val$keyword:Landroid/widget/EditText;

    iput-object p5, p0, Lcom/termux/app/ux/UxRulePanel$7;->val$field:Landroid/widget/Spinner;

    iput-object p6, p0, Lcom/termux/app/ux/UxRulePanel$7;->val$exact:Landroid/widget/CheckBox;

    iput-object p7, p0, Lcom/termux/app/ux/UxRulePanel$7;->val$action:Landroid/widget/Spinner;

    iput-object p8, p0, Lcom/termux/app/ux/UxRulePanel$7;->val$x1:Landroid/widget/EditText;

    iput-object p9, p0, Lcom/termux/app/ux/UxRulePanel$7;->val$y1:Landroid/widget/EditText;

    iput-object p10, p0, Lcom/termux/app/ux/UxRulePanel$7;->val$x2:Landroid/widget/EditText;

    iput-object p11, p0, Lcom/termux/app/ux/UxRulePanel$7;->val$y2:Landroid/widget/EditText;

    iput-object p12, p0, Lcom/termux/app/ux/UxRulePanel$7;->val$duration:Landroid/widget/EditText;

    iput-object p13, p0, Lcom/termux/app/ux/UxRulePanel$7;->val$cooldown:Landroid/widget/EditText;

    iput-boolean p14, p0, Lcom/termux/app/ux/UxRulePanel$7;->val$isNew:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 361
    iget-object p1, p0, Lcom/termux/app/ux/UxRulePanel$7;->val$r:Lcom/termux/app/ux/UxRuleStore$Rule;

    iget-object p2, p0, Lcom/termux/app/ux/UxRulePanel$7;->val$pkg:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Lcom/termux/app/ux/UxRuleStore$Rule;->pkg:Ljava/lang/String;

    .line 362
    iget-object p1, p0, Lcom/termux/app/ux/UxRulePanel$7;->val$r:Lcom/termux/app/ux/UxRuleStore$Rule;

    iget-object p2, p0, Lcom/termux/app/ux/UxRulePanel$7;->val$keyword:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Lcom/termux/app/ux/UxRuleStore$Rule;->keyword:Ljava/lang/String;

    .line 363
    iget-object p1, p0, Lcom/termux/app/ux/UxRulePanel$7;->val$r:Lcom/termux/app/ux/UxRuleStore$Rule;

    iget-object p2, p0, Lcom/termux/app/ux/UxRulePanel$7;->val$field:Landroid/widget/Spinner;

    invoke-virtual {p2}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p2

    iput p2, p1, Lcom/termux/app/ux/UxRuleStore$Rule;->field:I

    .line 364
    iget-object p1, p0, Lcom/termux/app/ux/UxRulePanel$7;->val$r:Lcom/termux/app/ux/UxRuleStore$Rule;

    iget-object p2, p0, Lcom/termux/app/ux/UxRulePanel$7;->val$exact:Landroid/widget/CheckBox;

    invoke-virtual {p2}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p2

    iput-boolean p2, p1, Lcom/termux/app/ux/UxRuleStore$Rule;->exact:Z

    .line 365
    iget-object p1, p0, Lcom/termux/app/ux/UxRulePanel$7;->val$r:Lcom/termux/app/ux/UxRuleStore$Rule;

    iget-object p2, p0, Lcom/termux/app/ux/UxRulePanel$7;->val$action:Landroid/widget/Spinner;

    invoke-virtual {p2}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p2

    iput p2, p1, Lcom/termux/app/ux/UxRuleStore$Rule;->action:I

    .line 366
    iget-object p1, p0, Lcom/termux/app/ux/UxRulePanel$7;->val$r:Lcom/termux/app/ux/UxRuleStore$Rule;

    iget-object p2, p0, Lcom/termux/app/ux/UxRulePanel$7;->val$x1:Landroid/widget/EditText;

    iget-object v0, p0, Lcom/termux/app/ux/UxRulePanel$7;->val$r:Lcom/termux/app/ux/UxRuleStore$Rule;

    iget v0, v0, Lcom/termux/app/ux/UxRuleStore$Rule;->x1:I

    invoke-static {p2, v0}, Lcom/termux/app/ux/UxRulePanel;->access$500(Landroid/widget/EditText;I)I

    move-result p2

    iput p2, p1, Lcom/termux/app/ux/UxRuleStore$Rule;->x1:I

    .line 367
    iget-object p1, p0, Lcom/termux/app/ux/UxRulePanel$7;->val$r:Lcom/termux/app/ux/UxRuleStore$Rule;

    iget-object p2, p0, Lcom/termux/app/ux/UxRulePanel$7;->val$y1:Landroid/widget/EditText;

    iget-object v0, p0, Lcom/termux/app/ux/UxRulePanel$7;->val$r:Lcom/termux/app/ux/UxRuleStore$Rule;

    iget v0, v0, Lcom/termux/app/ux/UxRuleStore$Rule;->y1:I

    invoke-static {p2, v0}, Lcom/termux/app/ux/UxRulePanel;->access$500(Landroid/widget/EditText;I)I

    move-result p2

    iput p2, p1, Lcom/termux/app/ux/UxRuleStore$Rule;->y1:I

    .line 368
    iget-object p1, p0, Lcom/termux/app/ux/UxRulePanel$7;->val$r:Lcom/termux/app/ux/UxRuleStore$Rule;

    iget-object p2, p0, Lcom/termux/app/ux/UxRulePanel$7;->val$x2:Landroid/widget/EditText;

    iget-object v0, p0, Lcom/termux/app/ux/UxRulePanel$7;->val$r:Lcom/termux/app/ux/UxRuleStore$Rule;

    iget v0, v0, Lcom/termux/app/ux/UxRuleStore$Rule;->x2:I

    invoke-static {p2, v0}, Lcom/termux/app/ux/UxRulePanel;->access$500(Landroid/widget/EditText;I)I

    move-result p2

    iput p2, p1, Lcom/termux/app/ux/UxRuleStore$Rule;->x2:I

    .line 369
    iget-object p1, p0, Lcom/termux/app/ux/UxRulePanel$7;->val$r:Lcom/termux/app/ux/UxRuleStore$Rule;

    iget-object p2, p0, Lcom/termux/app/ux/UxRulePanel$7;->val$y2:Landroid/widget/EditText;

    iget-object v0, p0, Lcom/termux/app/ux/UxRulePanel$7;->val$r:Lcom/termux/app/ux/UxRuleStore$Rule;

    iget v0, v0, Lcom/termux/app/ux/UxRuleStore$Rule;->y2:I

    invoke-static {p2, v0}, Lcom/termux/app/ux/UxRulePanel;->access$500(Landroid/widget/EditText;I)I

    move-result p2

    iput p2, p1, Lcom/termux/app/ux/UxRuleStore$Rule;->y2:I

    .line 370
    iget-object p1, p0, Lcom/termux/app/ux/UxRulePanel$7;->val$r:Lcom/termux/app/ux/UxRuleStore$Rule;

    iget-object p2, p0, Lcom/termux/app/ux/UxRulePanel$7;->val$duration:Landroid/widget/EditText;

    iget-object v0, p0, Lcom/termux/app/ux/UxRulePanel$7;->val$r:Lcom/termux/app/ux/UxRuleStore$Rule;

    iget v0, v0, Lcom/termux/app/ux/UxRuleStore$Rule;->durationMs:I

    invoke-static {p2, v0}, Lcom/termux/app/ux/UxRulePanel;->access$500(Landroid/widget/EditText;I)I

    move-result p2

    iput p2, p1, Lcom/termux/app/ux/UxRuleStore$Rule;->durationMs:I

    .line 371
    iget-object p1, p0, Lcom/termux/app/ux/UxRulePanel$7;->val$r:Lcom/termux/app/ux/UxRuleStore$Rule;

    iget-object p2, p0, Lcom/termux/app/ux/UxRulePanel$7;->val$cooldown:Landroid/widget/EditText;

    iget-object v0, p0, Lcom/termux/app/ux/UxRulePanel$7;->val$r:Lcom/termux/app/ux/UxRuleStore$Rule;

    iget v0, v0, Lcom/termux/app/ux/UxRuleStore$Rule;->cooldownMs:I

    invoke-static {p2, v0}, Lcom/termux/app/ux/UxRulePanel;->access$500(Landroid/widget/EditText;I)I

    move-result p2

    iput p2, p1, Lcom/termux/app/ux/UxRuleStore$Rule;->cooldownMs:I

    .line 372
    iget-object p1, p0, Lcom/termux/app/ux/UxRulePanel$7;->val$r:Lcom/termux/app/ux/UxRuleStore$Rule;

    iget-object p1, p1, Lcom/termux/app/ux/UxRuleStore$Rule;->pkg:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/termux/app/ux/UxRulePanel$7;->val$r:Lcom/termux/app/ux/UxRuleStore$Rule;

    iget-object p1, p1, Lcom/termux/app/ux/UxRuleStore$Rule;->keyword:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 375
    :cond_0
    iget-boolean p1, p0, Lcom/termux/app/ux/UxRulePanel$7;->val$isNew:Z

    if-eqz p1, :cond_1

    .line 376
    iget-object p1, p0, Lcom/termux/app/ux/UxRulePanel$7;->val$r:Lcom/termux/app/ux/UxRuleStore$Rule;

    iget-object p2, p0, Lcom/termux/app/ux/UxRulePanel$7;->this$0:Lcom/termux/app/ux/UxRulePanel;

    invoke-static {p2}, Lcom/termux/app/ux/UxRulePanel;->access$200(Lcom/termux/app/ux/UxRulePanel;)Lcom/termux/app/ux/UxRuleStore$Config;

    move-result-object p2

    invoke-static {p2}, Lcom/termux/app/ux/UxRuleStore;->nextId(Lcom/termux/app/ux/UxRuleStore$Config;)I

    move-result p2

    iput p2, p1, Lcom/termux/app/ux/UxRuleStore$Rule;->id:I

    .line 377
    iget-object p1, p0, Lcom/termux/app/ux/UxRulePanel$7;->val$r:Lcom/termux/app/ux/UxRuleStore$Rule;

    const/4 p2, 0x1

    iput-boolean p2, p1, Lcom/termux/app/ux/UxRuleStore$Rule;->enabled:Z

    .line 378
    iget-object p1, p0, Lcom/termux/app/ux/UxRulePanel$7;->this$0:Lcom/termux/app/ux/UxRulePanel;

    invoke-static {p1}, Lcom/termux/app/ux/UxRulePanel;->access$200(Lcom/termux/app/ux/UxRulePanel;)Lcom/termux/app/ux/UxRuleStore$Config;

    move-result-object p1

    iget-object p1, p1, Lcom/termux/app/ux/UxRuleStore$Config;->rules:Ljava/util/ArrayList;

    iget-object p2, p0, Lcom/termux/app/ux/UxRulePanel$7;->val$r:Lcom/termux/app/ux/UxRuleStore$Rule;

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 380
    :cond_1
    iget-object p1, p0, Lcom/termux/app/ux/UxRulePanel$7;->this$0:Lcom/termux/app/ux/UxRulePanel;

    invoke-static {p1}, Lcom/termux/app/ux/UxRulePanel;->access$300(Lcom/termux/app/ux/UxRulePanel;)V

    .line 381
    iget-object p1, p0, Lcom/termux/app/ux/UxRulePanel$7;->this$0:Lcom/termux/app/ux/UxRulePanel;

    invoke-static {p1}, Lcom/termux/app/ux/UxRulePanel;->access$400(Lcom/termux/app/ux/UxRulePanel;)V

    .line 382
    return-void

    .line 373
    :cond_2
    :goto_0
    return-void
.end method
