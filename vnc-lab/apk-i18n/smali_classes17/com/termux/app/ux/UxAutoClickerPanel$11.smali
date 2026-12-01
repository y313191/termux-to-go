.class Lcom/termux/app/ux/UxAutoClickerPanel$11;
.super Ljava/lang/Object;
.source "UxAutoClickerPanel.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxAutoClickerPanel;->scriptMenu(Lcom/termux/app/ux/UxClickStore$Script;)V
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

    .line 537
    iput-object p1, p0, Lcom/termux/app/ux/UxAutoClickerPanel$11;->this$0:Lcom/termux/app/ux/UxAutoClickerPanel;

    iput-object p2, p0, Lcom/termux/app/ux/UxAutoClickerPanel$11;->val$s:Lcom/termux/app/ux/UxClickStore$Script;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 540
    const/4 p1, 0x1

    if-nez p2, :cond_0

    .line 541
    iget-object p2, p0, Lcom/termux/app/ux/UxAutoClickerPanel$11;->this$0:Lcom/termux/app/ux/UxAutoClickerPanel;

    iget-object v0, p0, Lcom/termux/app/ux/UxAutoClickerPanel$11;->val$s:Lcom/termux/app/ux/UxClickStore$Script;

    invoke-static {p2, v0, p1}, Lcom/termux/app/ux/UxAutoClickerPanel;->access$800(Lcom/termux/app/ux/UxAutoClickerPanel;Lcom/termux/app/ux/UxClickStore$Script;I)V

    goto :goto_0

    .line 542
    :cond_0
    if-ne p2, p1, :cond_1

    .line 543
    iget-object p1, p0, Lcom/termux/app/ux/UxAutoClickerPanel$11;->this$0:Lcom/termux/app/ux/UxAutoClickerPanel;

    iget-object p2, p0, Lcom/termux/app/ux/UxAutoClickerPanel$11;->val$s:Lcom/termux/app/ux/UxClickStore$Script;

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Lcom/termux/app/ux/UxAutoClickerPanel;->access$800(Lcom/termux/app/ux/UxAutoClickerPanel;Lcom/termux/app/ux/UxClickStore$Script;I)V

    goto :goto_0

    .line 544
    :cond_1
    const/4 p1, 0x2

    if-ne p2, p1, :cond_2

    .line 545
    iget-object p1, p0, Lcom/termux/app/ux/UxAutoClickerPanel$11;->this$0:Lcom/termux/app/ux/UxAutoClickerPanel;

    iget-object p2, p0, Lcom/termux/app/ux/UxAutoClickerPanel$11;->val$s:Lcom/termux/app/ux/UxClickStore$Script;

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxAutoClickerPanel;->access$900(Lcom/termux/app/ux/UxAutoClickerPanel;Lcom/termux/app/ux/UxClickStore$Script;)V

    goto :goto_0

    .line 547
    :cond_2
    iget-object p1, p0, Lcom/termux/app/ux/UxAutoClickerPanel$11;->this$0:Lcom/termux/app/ux/UxAutoClickerPanel;

    iget-object p2, p0, Lcom/termux/app/ux/UxAutoClickerPanel$11;->val$s:Lcom/termux/app/ux/UxClickStore$Script;

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxAutoClickerPanel;->access$1000(Lcom/termux/app/ux/UxAutoClickerPanel;Lcom/termux/app/ux/UxClickStore$Script;)V

    .line 549
    :goto_0
    return-void
.end method
