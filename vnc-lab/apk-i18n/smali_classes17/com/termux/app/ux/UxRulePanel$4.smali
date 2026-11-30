.class Lcom/termux/app/ux/UxRulePanel$4;
.super Ljava/lang/Object;
.source "UxRulePanel.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxRulePanel;->ruleCard(Lcom/termux/app/ux/UxRuleStore$Rule;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxRulePanel;

.field final synthetic val$r:Lcom/termux/app/ux/UxRuleStore$Rule;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxRulePanel;Lcom/termux/app/ux/UxRuleStore$Rule;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 256
    iput-object p1, p0, Lcom/termux/app/ux/UxRulePanel$4;->this$0:Lcom/termux/app/ux/UxRulePanel;

    iput-object p2, p0, Lcom/termux/app/ux/UxRulePanel$4;->val$r:Lcom/termux/app/ux/UxRuleStore$Rule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 259
    iget-object p1, p0, Lcom/termux/app/ux/UxRulePanel$4;->val$r:Lcom/termux/app/ux/UxRuleStore$Rule;

    iget-object v0, p0, Lcom/termux/app/ux/UxRulePanel$4;->val$r:Lcom/termux/app/ux/UxRuleStore$Rule;

    iget-boolean v0, v0, Lcom/termux/app/ux/UxRuleStore$Rule;->enabled:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p1, Lcom/termux/app/ux/UxRuleStore$Rule;->enabled:Z

    .line 260
    iget-object p1, p0, Lcom/termux/app/ux/UxRulePanel$4;->this$0:Lcom/termux/app/ux/UxRulePanel;

    invoke-static {p1}, Lcom/termux/app/ux/UxRulePanel;->access$300(Lcom/termux/app/ux/UxRulePanel;)V

    .line 261
    iget-object p1, p0, Lcom/termux/app/ux/UxRulePanel$4;->this$0:Lcom/termux/app/ux/UxRulePanel;

    invoke-static {p1}, Lcom/termux/app/ux/UxRulePanel;->access$400(Lcom/termux/app/ux/UxRulePanel;)V

    .line 262
    return-void
.end method
