.class Lcom/termux/app/ux/UxClickOverlay$19;
.super Ljava/lang/Object;
.source "UxClickOverlay.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxClickOverlay;->showNamePrompt(Ljava/lang/String;Lcom/termux/app/ux/UxClickOverlay$NameListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxClickOverlay;

.field final synthetic val$l:Lcom/termux/app/ux/UxClickOverlay$NameListener;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxClickOverlay;Lcom/termux/app/ux/UxClickOverlay$NameListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1604
    iput-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$19;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    iput-object p2, p0, Lcom/termux/app/ux/UxClickOverlay$19;->val$l:Lcom/termux/app/ux/UxClickOverlay$NameListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 1607
    iget-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$19;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {p1}, Lcom/termux/app/ux/UxClickOverlay;->access$3900(Lcom/termux/app/ux/UxClickOverlay;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 1608
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay$19;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickOverlay;->access$3800(Lcom/termux/app/ux/UxClickOverlay;)V

    .line 1609
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay$19;->val$l:Lcom/termux/app/ux/UxClickOverlay$NameListener;

    invoke-interface {v0, p1}, Lcom/termux/app/ux/UxClickOverlay$NameListener;->onNameConfirmed(Ljava/lang/String;)V

    .line 1610
    return-void
.end method
