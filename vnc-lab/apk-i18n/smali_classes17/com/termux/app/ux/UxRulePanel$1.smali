.class Lcom/termux/app/ux/UxRulePanel$1;
.super Ljava/lang/Object;
.source "UxRulePanel.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxRulePanel;->build()V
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

    .line 102
    iput-object p1, p0, Lcom/termux/app/ux/UxRulePanel$1;->this$0:Lcom/termux/app/ux/UxRulePanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 105
    iget-object p1, p0, Lcom/termux/app/ux/UxRulePanel$1;->this$0:Lcom/termux/app/ux/UxRulePanel;

    invoke-static {p1}, Lcom/termux/app/ux/UxRulePanel;->access$000(Lcom/termux/app/ux/UxRulePanel;)Ljava/lang/Runnable;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 106
    iget-object p1, p0, Lcom/termux/app/ux/UxRulePanel$1;->this$0:Lcom/termux/app/ux/UxRulePanel;

    invoke-static {p1}, Lcom/termux/app/ux/UxRulePanel;->access$000(Lcom/termux/app/ux/UxRulePanel;)Ljava/lang/Runnable;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 108
    :cond_0
    return-void
.end method
