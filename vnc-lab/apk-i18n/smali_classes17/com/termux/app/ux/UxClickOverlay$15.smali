.class Lcom/termux/app/ux/UxClickOverlay$15;
.super Ljava/lang/Object;
.source "UxClickOverlay.java"

# interfaces
.implements Landroid/view/View$OnFocusChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxClickOverlay;->buildPanel()Landroid/widget/LinearLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxClickOverlay;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxClickOverlay;)V
    .locals 0

    .line 1350
    iput-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$15;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFocusChange(Landroid/view/View;Z)V
    .locals 0

    .line 1353
    if-nez p2, :cond_0

    .line 1354
    iget-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$15;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {p1}, Lcom/termux/app/ux/UxClickOverlay;->access$3600(Lcom/termux/app/ux/UxClickOverlay;)V

    .line 1355
    iget-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$15;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {p1}, Lcom/termux/app/ux/UxClickOverlay;->access$2500(Lcom/termux/app/ux/UxClickOverlay;)Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$15;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {p1}, Lcom/termux/app/ux/UxClickOverlay;->access$2600(Lcom/termux/app/ux/UxClickOverlay;)Landroid/view/View;

    move-result-object p1

    iget-object p2, p0, Lcom/termux/app/ux/UxClickOverlay$15;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {p2}, Lcom/termux/app/ux/UxClickOverlay;->access$2700(Lcom/termux/app/ux/UxClickOverlay;)Landroid/widget/EditText;

    move-result-object p2

    if-eq p1, p2, :cond_0

    iget-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$15;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {p1}, Lcom/termux/app/ux/UxClickOverlay;->access$2200(Lcom/termux/app/ux/UxClickOverlay;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->hasFocus()Z

    move-result p1

    if-nez p1, :cond_0

    .line 1356
    iget-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$15;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {p1}, Lcom/termux/app/ux/UxClickOverlay;->access$2800(Lcom/termux/app/ux/UxClickOverlay;)V

    .line 1359
    :cond_0
    return-void
.end method
