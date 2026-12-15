.class Lcom/termux/app/ux/UxClickOverlay$21;
.super Ljava/lang/Object;
.source "UxClickOverlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxClickOverlay;->requestKeyboard(Landroid/view/View;)V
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

    .line 1693
    iput-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$21;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    iput-object p2, p0, Lcom/termux/app/ux/UxClickOverlay$21;->val$field:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 1696
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay$21;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickOverlay;->access$1300(Lcom/termux/app/ux/UxClickOverlay;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay$21;->val$field:Landroid/view/View;

    if-nez v0, :cond_0

    goto :goto_0

    .line 1699
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay$21;->val$field:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    .line 1700
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay$21;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickOverlay;->access$4100(Lcom/termux/app/ux/UxClickOverlay;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/termux/app/ux/UxClickOverlay$21$1;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxClickOverlay$21$1;-><init>(Lcom/termux/app/ux/UxClickOverlay$21;)V

    const-wide/16 v2, 0x78

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1706
    return-void

    .line 1697
    :cond_1
    :goto_0
    return-void
.end method
