.class Lcom/termux/app/ux/UxClickOverlay$23;
.super Ljava/lang/Object;
.source "UxClickOverlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxClickOverlay;->onMenuWindowFocused()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxClickOverlay;

.field final synthetic val$field:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxClickOverlay;Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1999
    iput-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$23;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    iput-object p2, p0, Lcom/termux/app/ux/UxClickOverlay$23;->val$field:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 2002
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay$23;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickOverlay;->access$2600(Lcom/termux/app/ux/UxClickOverlay;)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/termux/app/ux/UxClickOverlay$23;->val$field:Landroid/view/View;

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay$23;->val$field:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->hasFocus()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2003
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay$23;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    iget-object v1, p0, Lcom/termux/app/ux/UxClickOverlay$23;->val$field:Landroid/view/View;

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxClickOverlay;->access$4000(Lcom/termux/app/ux/UxClickOverlay;Landroid/view/View;)V

    .line 2005
    :cond_0
    return-void
.end method
