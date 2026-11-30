.class Lcom/termux/app/ux/UxClickOverlay$11;
.super Ljava/lang/Object;
.source "UxClickOverlay.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

.field final synthetic val$markerToggle:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxClickOverlay;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1270
    iput-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$11;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    iput-object p2, p0, Lcom/termux/app/ux/UxClickOverlay$11;->val$markerToggle:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 1273
    iget-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$11;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay$11;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickOverlay;->access$3000(Lcom/termux/app/ux/UxClickOverlay;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxClickOverlay;->access$3002(Lcom/termux/app/ux/UxClickOverlay;Z)Z

    .line 1274
    iget-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$11;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay$11;->val$markerToggle:Landroid/widget/TextView;

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxClickOverlay;->access$3100(Lcom/termux/app/ux/UxClickOverlay;Landroid/widget/TextView;)V

    .line 1275
    iget-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$11;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {p1}, Lcom/termux/app/ux/UxClickOverlay;->access$3200(Lcom/termux/app/ux/UxClickOverlay;)V

    .line 1276
    iget-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$11;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {p1}, Lcom/termux/app/ux/UxClickOverlay;->access$800(Lcom/termux/app/ux/UxClickOverlay;)Lcom/termux/app/ux/UxClickOverlay$Host;

    move-result-object p1

    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay$11;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickOverlay;->access$3000(Lcom/termux/app/ux/UxClickOverlay;)Z

    move-result v0

    invoke-interface {p1, v0}, Lcom/termux/app/ux/UxClickOverlay$Host;->onMarkerVisibilityChanged(Z)V

    .line 1277
    return-void
.end method
