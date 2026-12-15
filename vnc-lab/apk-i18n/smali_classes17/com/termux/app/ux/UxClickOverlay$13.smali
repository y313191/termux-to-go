.class Lcom/termux/app/ux/UxClickOverlay$13;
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

    .line 1324
    iput-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$13;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 1327
    iget-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$13;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay$13;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickOverlay;->access$3300(Lcom/termux/app/ux/UxClickOverlay;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxClickOverlay;->access$3302(Lcom/termux/app/ux/UxClickOverlay;Z)Z

    .line 1328
    iget-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$13;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {p1}, Lcom/termux/app/ux/UxClickOverlay;->access$3400(Lcom/termux/app/ux/UxClickOverlay;)V

    .line 1329
    iget-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$13;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {p1}, Lcom/termux/app/ux/UxClickOverlay;->access$800(Lcom/termux/app/ux/UxClickOverlay;)Lcom/termux/app/ux/UxClickOverlay$Host;

    move-result-object p1

    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay$13;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {v0}, Lcom/termux/app/ux/UxClickOverlay;->access$3300(Lcom/termux/app/ux/UxClickOverlay;)Z

    move-result v0

    iget-object v1, p0, Lcom/termux/app/ux/UxClickOverlay$13;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {v1}, Lcom/termux/app/ux/UxClickOverlay;->access$3500(Lcom/termux/app/ux/UxClickOverlay;)I

    move-result v1

    invoke-interface {p1, v0, v1}, Lcom/termux/app/ux/UxClickOverlay$Host;->onLoopChanged(ZI)V

    .line 1330
    return-void
.end method
