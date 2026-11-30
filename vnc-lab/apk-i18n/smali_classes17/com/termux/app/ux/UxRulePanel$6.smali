.class Lcom/termux/app/ux/UxRulePanel$6;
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

    .line 282
    iput-object p1, p0, Lcom/termux/app/ux/UxRulePanel$6;->this$0:Lcom/termux/app/ux/UxRulePanel;

    iput-object p2, p0, Lcom/termux/app/ux/UxRulePanel$6;->val$r:Lcom/termux/app/ux/UxRuleStore$Rule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 285
    iget-object p1, p0, Lcom/termux/app/ux/UxRulePanel$6;->this$0:Lcom/termux/app/ux/UxRulePanel;

    invoke-static {p1}, Lcom/termux/app/ux/UxRulePanel;->access$200(Lcom/termux/app/ux/UxRulePanel;)Lcom/termux/app/ux/UxRuleStore$Config;

    move-result-object p1

    iget-object p1, p1, Lcom/termux/app/ux/UxRuleStore$Config;->rules:Ljava/util/ArrayList;

    iget-object v0, p0, Lcom/termux/app/ux/UxRulePanel$6;->val$r:Lcom/termux/app/ux/UxRuleStore$Rule;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 286
    iget-object p1, p0, Lcom/termux/app/ux/UxRulePanel$6;->this$0:Lcom/termux/app/ux/UxRulePanel;

    invoke-static {p1}, Lcom/termux/app/ux/UxRulePanel;->access$300(Lcom/termux/app/ux/UxRulePanel;)V

    .line 287
    iget-object p1, p0, Lcom/termux/app/ux/UxRulePanel$6;->this$0:Lcom/termux/app/ux/UxRulePanel;

    invoke-static {p1}, Lcom/termux/app/ux/UxRulePanel;->access$400(Lcom/termux/app/ux/UxRulePanel;)V

    .line 288
    return-void
.end method
