.class Lcom/termux/app/ux/UxRulePanel$2;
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

    .line 143
    iput-object p1, p0, Lcom/termux/app/ux/UxRulePanel$2;->this$0:Lcom/termux/app/ux/UxRulePanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 146
    iget-object p1, p0, Lcom/termux/app/ux/UxRulePanel$2;->this$0:Lcom/termux/app/ux/UxRulePanel;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxRulePanel;->access$100(Lcom/termux/app/ux/UxRulePanel;Lcom/termux/app/ux/UxRuleStore$Rule;)V

    .line 147
    return-void
.end method
