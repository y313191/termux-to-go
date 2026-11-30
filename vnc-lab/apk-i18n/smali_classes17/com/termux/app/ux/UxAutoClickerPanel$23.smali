.class Lcom/termux/app/ux/UxAutoClickerPanel$23;
.super Ljava/lang/Object;
.source "UxAutoClickerPanel.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxAutoClickerPanel;->renameScript(Lcom/termux/app/ux/UxClickStore$Script;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxAutoClickerPanel;

.field final synthetic val$et:Landroid/widget/EditText;

.field final synthetic val$s:Lcom/termux/app/ux/UxClickStore$Script;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxAutoClickerPanel;Landroid/widget/EditText;Lcom/termux/app/ux/UxClickStore$Script;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 857
    iput-object p1, p0, Lcom/termux/app/ux/UxAutoClickerPanel$23;->this$0:Lcom/termux/app/ux/UxAutoClickerPanel;

    iput-object p2, p0, Lcom/termux/app/ux/UxAutoClickerPanel$23;->val$et:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/termux/app/ux/UxAutoClickerPanel$23;->val$s:Lcom/termux/app/ux/UxClickStore$Script;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 860
    iget-object p1, p0, Lcom/termux/app/ux/UxAutoClickerPanel$23;->val$et:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 861
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    if-nez p2, :cond_0

    .line 862
    return-void

    .line 864
    :cond_0
    iget-object p2, p0, Lcom/termux/app/ux/UxAutoClickerPanel$23;->this$0:Lcom/termux/app/ux/UxAutoClickerPanel;

    invoke-static {p2}, Lcom/termux/app/ux/UxAutoClickerPanel;->access$800(Lcom/termux/app/ux/UxAutoClickerPanel;)Lcom/termux/app/ux/UxShellActivity;

    move-result-object p2

    iget-object v0, p0, Lcom/termux/app/ux/UxAutoClickerPanel$23;->val$s:Lcom/termux/app/ux/UxClickStore$Script;

    iget-wide v0, v0, Lcom/termux/app/ux/UxClickStore$Script;->id:J

    invoke-static {p2, v0, v1, p1}, Lcom/termux/app/ux/UxClickStore;->rename(Landroid/content/Context;JLjava/lang/String;)V

    .line 865
    iget-object p1, p0, Lcom/termux/app/ux/UxAutoClickerPanel$23;->this$0:Lcom/termux/app/ux/UxAutoClickerPanel;

    invoke-virtual {p1}, Lcom/termux/app/ux/UxAutoClickerPanel;->reload()V

    .line 866
    return-void
.end method
