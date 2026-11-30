.class Lcom/termux/app/ux/UxClickOverlay$17$1;
.super Ljava/lang/Object;
.source "UxClickOverlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxClickOverlay$17;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/termux/app/ux/UxClickOverlay$17;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxClickOverlay$17;)V
    .locals 0

    .line 1445
    iput-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$17$1;->this$1:Lcom/termux/app/ux/UxClickOverlay$17;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1448
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay$17$1;->this$1:Lcom/termux/app/ux/UxClickOverlay$17;

    iget-object v0, v0, Lcom/termux/app/ux/UxClickOverlay$17;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    iget-object v1, p0, Lcom/termux/app/ux/UxClickOverlay$17$1;->this$1:Lcom/termux/app/ux/UxClickOverlay$17;

    iget-object v1, v1, Lcom/termux/app/ux/UxClickOverlay$17;->val$field:Landroid/view/View;

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxClickOverlay;->access$3300(Lcom/termux/app/ux/UxClickOverlay;Landroid/view/View;)V

    .line 1449
    return-void
.end method
