.class Lcom/termux/app/ux/UxAutoClickerPanel$20;
.super Ljava/lang/Object;
.source "UxAutoClickerPanel.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxAutoClickerPanel;->openMultiSettings()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxAutoClickerPanel;

.field final synthetic val$count:Landroid/widget/EditText;

.field final synthetic val$forever:[Z


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxAutoClickerPanel;Landroid/widget/EditText;[Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 748
    iput-object p1, p0, Lcom/termux/app/ux/UxAutoClickerPanel$20;->this$0:Lcom/termux/app/ux/UxAutoClickerPanel;

    iput-object p2, p0, Lcom/termux/app/ux/UxAutoClickerPanel$20;->val$count:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/termux/app/ux/UxAutoClickerPanel$20;->val$forever:[Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 751
    nop

    .line 753
    const/4 p1, 0x1

    :try_start_0
    iget-object p2, p0, Lcom/termux/app/ux/UxAutoClickerPanel$20;->val$count:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 755
    goto :goto_0

    .line 754
    :catchall_0
    move-exception p2

    const/4 p2, 0x1

    .line 756
    :goto_0
    if-gtz p2, :cond_0

    .line 757
    goto :goto_1

    .line 756
    :cond_0
    move p1, p2

    .line 759
    :goto_1
    const p2, 0x1869f

    if-le p1, p2, :cond_1

    .line 760
    const p1, 0x1869f

    .line 762
    :cond_1
    iget-object p2, p0, Lcom/termux/app/ux/UxAutoClickerPanel$20;->this$0:Lcom/termux/app/ux/UxAutoClickerPanel;

    invoke-static {p2}, Lcom/termux/app/ux/UxAutoClickerPanel;->access$800(Lcom/termux/app/ux/UxAutoClickerPanel;)Lcom/termux/app/ux/UxShellActivity;

    move-result-object p2

    invoke-static {p2}, Lcom/termux/app/ux/UxClickStore;->loadSettings(Landroid/content/Context;)Lcom/termux/app/ux/UxClickStore$Settings;

    move-result-object p2

    .line 763
    iget-object v0, p0, Lcom/termux/app/ux/UxAutoClickerPanel$20;->val$forever:[Z

    const/4 v1, 0x0

    aget-boolean v0, v0, v1

    iput-boolean v0, p2, Lcom/termux/app/ux/UxClickStore$Settings;->loopForever:Z

    .line 764
    iput p1, p2, Lcom/termux/app/ux/UxClickStore$Settings;->loopCount:I

    .line 765
    iget-object v0, p0, Lcom/termux/app/ux/UxAutoClickerPanel$20;->this$0:Lcom/termux/app/ux/UxAutoClickerPanel;

    invoke-static {v0}, Lcom/termux/app/ux/UxAutoClickerPanel;->access$800(Lcom/termux/app/ux/UxAutoClickerPanel;)Lcom/termux/app/ux/UxShellActivity;

    move-result-object v0

    invoke-static {v0, p2}, Lcom/termux/app/ux/UxClickStore;->saveSettings(Landroid/content/Context;Lcom/termux/app/ux/UxClickStore$Settings;)V

    .line 766
    invoke-static {}, Lcom/termux/app/ux/UxClickService;->get()Lcom/termux/app/ux/UxClickService;

    move-result-object p2

    .line 767
    if-eqz p2, :cond_2

    .line 768
    iget-object v0, p0, Lcom/termux/app/ux/UxAutoClickerPanel$20;->val$forever:[Z

    aget-boolean v0, v0, v1

    invoke-virtual {p2, v0, p1}, Lcom/termux/app/ux/UxClickService;->applyLoop(ZI)V

    .line 770
    :cond_2
    iget-object p1, p0, Lcom/termux/app/ux/UxAutoClickerPanel$20;->this$0:Lcom/termux/app/ux/UxAutoClickerPanel;

    invoke-static {p1}, Lcom/termux/app/ux/UxAutoClickerPanel;->access$000(Lcom/termux/app/ux/UxAutoClickerPanel;)V

    .line 771
    return-void
.end method
