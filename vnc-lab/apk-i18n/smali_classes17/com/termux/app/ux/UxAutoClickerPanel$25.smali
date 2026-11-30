.class Lcom/termux/app/ux/UxAutoClickerPanel$25;
.super Ljava/lang/Object;
.source "UxAutoClickerPanel.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxAutoClickerPanel;->scriptCard(Lcom/termux/app/ux/UxClickStore$Script;Z)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxAutoClickerPanel;

.field final synthetic val$s:Lcom/termux/app/ux/UxClickStore$Script;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxAutoClickerPanel;Lcom/termux/app/ux/UxClickStore$Script;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 955
    iput-object p1, p0, Lcom/termux/app/ux/UxAutoClickerPanel$25;->this$0:Lcom/termux/app/ux/UxAutoClickerPanel;

    iput-object p2, p0, Lcom/termux/app/ux/UxAutoClickerPanel$25;->val$s:Lcom/termux/app/ux/UxClickStore$Script;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 958
    iget-object p1, p0, Lcom/termux/app/ux/UxAutoClickerPanel$25;->this$0:Lcom/termux/app/ux/UxAutoClickerPanel;

    iget-object v0, p0, Lcom/termux/app/ux/UxAutoClickerPanel$25;->val$s:Lcom/termux/app/ux/UxClickStore$Script;

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Lcom/termux/app/ux/UxAutoClickerPanel;->access$1200(Lcom/termux/app/ux/UxAutoClickerPanel;Lcom/termux/app/ux/UxClickStore$Script;I)V

    .line 959
    return-void
.end method
