.class Lcom/termux/app/ux/UxSmartPanel$8;
.super Ljava/lang/Object;
.source "UxSmartPanel.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxSmartPanel;->rename(Lcom/termux/app/ux/UxSmartStore$Task;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxSmartPanel;

.field final synthetic val$input:Landroid/widget/EditText;

.field final synthetic val$t:Lcom/termux/app/ux/UxSmartStore$Task;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxSmartPanel;Landroid/widget/EditText;Lcom/termux/app/ux/UxSmartStore$Task;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 411
    iput-object p1, p0, Lcom/termux/app/ux/UxSmartPanel$8;->this$0:Lcom/termux/app/ux/UxSmartPanel;

    iput-object p2, p0, Lcom/termux/app/ux/UxSmartPanel$8;->val$input:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/termux/app/ux/UxSmartPanel$8;->val$t:Lcom/termux/app/ux/UxSmartStore$Task;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 414
    iget-object p1, p0, Lcom/termux/app/ux/UxSmartPanel$8;->val$input:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 415
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    if-nez p2, :cond_0

    .line 416
    return-void

    .line 418
    :cond_0
    iget-object p2, p0, Lcom/termux/app/ux/UxSmartPanel$8;->val$t:Lcom/termux/app/ux/UxSmartStore$Task;

    iput-object p1, p2, Lcom/termux/app/ux/UxSmartStore$Task;->name:Ljava/lang/String;

    .line 419
    iget-object p1, p0, Lcom/termux/app/ux/UxSmartPanel$8;->this$0:Lcom/termux/app/ux/UxSmartPanel;

    invoke-static {p1}, Lcom/termux/app/ux/UxSmartPanel;->access$300(Lcom/termux/app/ux/UxSmartPanel;)Lcom/termux/app/ux/UxShellActivity;

    move-result-object p1

    iget-object p2, p0, Lcom/termux/app/ux/UxSmartPanel$8;->val$t:Lcom/termux/app/ux/UxSmartStore$Task;

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxSmartStore;->update(Landroid/content/Context;Lcom/termux/app/ux/UxSmartStore$Task;)V

    .line 420
    iget-object p1, p0, Lcom/termux/app/ux/UxSmartPanel$8;->this$0:Lcom/termux/app/ux/UxSmartPanel;

    invoke-virtual {p1}, Lcom/termux/app/ux/UxSmartPanel;->reload()V

    .line 421
    return-void
.end method
