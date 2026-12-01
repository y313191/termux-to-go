.class Lcom/termux/app/ux/UxAutoClickerPanel$13;
.super Ljava/lang/Object;
.source "UxAutoClickerPanel.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxAutoClickerPanel;->confirmDelete(Lcom/termux/app/ux/UxClickStore$Script;)V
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

    .line 582
    iput-object p1, p0, Lcom/termux/app/ux/UxAutoClickerPanel$13;->this$0:Lcom/termux/app/ux/UxAutoClickerPanel;

    iput-object p2, p0, Lcom/termux/app/ux/UxAutoClickerPanel$13;->val$s:Lcom/termux/app/ux/UxClickStore$Script;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 585
    iget-object p1, p0, Lcom/termux/app/ux/UxAutoClickerPanel$13;->this$0:Lcom/termux/app/ux/UxAutoClickerPanel;

    invoke-static {p1}, Lcom/termux/app/ux/UxAutoClickerPanel;->access$300(Lcom/termux/app/ux/UxAutoClickerPanel;)Lcom/termux/app/ux/UxShellActivity;

    move-result-object p1

    iget-object p2, p0, Lcom/termux/app/ux/UxAutoClickerPanel$13;->val$s:Lcom/termux/app/ux/UxClickStore$Script;

    iget-wide v0, p2, Lcom/termux/app/ux/UxClickStore$Script;->id:J

    invoke-static {p1, v0, v1}, Lcom/termux/app/ux/UxClickStore;->remove(Landroid/content/Context;J)V

    .line 586
    iget-object p1, p0, Lcom/termux/app/ux/UxAutoClickerPanel$13;->this$0:Lcom/termux/app/ux/UxAutoClickerPanel;

    invoke-virtual {p1}, Lcom/termux/app/ux/UxAutoClickerPanel;->reload()V

    .line 587
    return-void
.end method
