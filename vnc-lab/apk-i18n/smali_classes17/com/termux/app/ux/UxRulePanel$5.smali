.class Lcom/termux/app/ux/UxRulePanel$5;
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

    .line 270
    iput-object p1, p0, Lcom/termux/app/ux/UxRulePanel$5;->this$0:Lcom/termux/app/ux/UxRulePanel;

    iput-object p2, p0, Lcom/termux/app/ux/UxRulePanel$5;->val$r:Lcom/termux/app/ux/UxRuleStore$Rule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 273
    iget-object p1, p0, Lcom/termux/app/ux/UxRulePanel$5;->this$0:Lcom/termux/app/ux/UxRulePanel;

    iget-object v0, p0, Lcom/termux/app/ux/UxRulePanel$5;->val$r:Lcom/termux/app/ux/UxRuleStore$Rule;

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxRulePanel;->access$100(Lcom/termux/app/ux/UxRulePanel;Lcom/termux/app/ux/UxRuleStore$Rule;)V

    .line 274
    return-void
.end method
