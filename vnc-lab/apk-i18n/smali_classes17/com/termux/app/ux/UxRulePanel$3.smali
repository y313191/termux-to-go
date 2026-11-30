.class Lcom/termux/app/ux/UxRulePanel$3;
.super Ljava/lang/Object;
.source "UxRulePanel.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxRulePanel;->buildSwitchCard()Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxRulePanel;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxRulePanel;)V
    .locals 0

    .line 177
    iput-object p1, p0, Lcom/termux/app/ux/UxRulePanel$3;->this$0:Lcom/termux/app/ux/UxRulePanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 180
    iget-object p1, p0, Lcom/termux/app/ux/UxRulePanel$3;->this$0:Lcom/termux/app/ux/UxRulePanel;

    invoke-static {p1}, Lcom/termux/app/ux/UxRulePanel;->access$200(Lcom/termux/app/ux/UxRulePanel;)Lcom/termux/app/ux/UxRuleStore$Config;

    move-result-object p1

    iget-object v0, p0, Lcom/termux/app/ux/UxRulePanel$3;->this$0:Lcom/termux/app/ux/UxRulePanel;

    invoke-static {v0}, Lcom/termux/app/ux/UxRulePanel;->access$200(Lcom/termux/app/ux/UxRulePanel;)Lcom/termux/app/ux/UxRuleStore$Config;

    move-result-object v0

    iget-boolean v0, v0, Lcom/termux/app/ux/UxRuleStore$Config;->enabled:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p1, Lcom/termux/app/ux/UxRuleStore$Config;->enabled:Z

    .line 181
    iget-object p1, p0, Lcom/termux/app/ux/UxRulePanel$3;->this$0:Lcom/termux/app/ux/UxRulePanel;

    invoke-static {p1}, Lcom/termux/app/ux/UxRulePanel;->access$300(Lcom/termux/app/ux/UxRulePanel;)V

    .line 182
    iget-object p1, p0, Lcom/termux/app/ux/UxRulePanel$3;->this$0:Lcom/termux/app/ux/UxRulePanel;

    invoke-static {p1}, Lcom/termux/app/ux/UxRulePanel;->access$400(Lcom/termux/app/ux/UxRulePanel;)V

    .line 183
    return-void
.end method
