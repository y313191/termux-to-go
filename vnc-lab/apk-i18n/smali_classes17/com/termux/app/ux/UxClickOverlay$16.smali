.class Lcom/termux/app/ux/UxClickOverlay$16;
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


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxClickOverlay;)V
    .locals 0

    .line 1373
    iput-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$16;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 1376
    iget-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$16;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {p1}, Lcom/termux/app/ux/UxClickOverlay;->access$2400(Lcom/termux/app/ux/UxClickOverlay;)V

    .line 1377
    iget-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$16;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {p1}, Lcom/termux/app/ux/UxClickOverlay;->access$3600(Lcom/termux/app/ux/UxClickOverlay;)V

    .line 1378
    iget-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$16;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {p1}, Lcom/termux/app/ux/UxClickOverlay;->access$800(Lcom/termux/app/ux/UxClickOverlay;)Lcom/termux/app/ux/UxClickOverlay$Host;

    move-result-object p1

    invoke-interface {p1}, Lcom/termux/app/ux/UxClickOverlay$Host;->onToggleRun()V

    .line 1379
    return-void
.end method
