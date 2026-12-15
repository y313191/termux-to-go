.class Lcom/termux/app/ux/UxClickOverlay$17;
.super Ljava/lang/Object;
.source "UxClickOverlay.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxClickOverlay;->configChip(Lcom/termux/app/ux/UxClickStore$Script;)Landroid/widget/TextView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxClickOverlay;

.field final synthetic val$s:Lcom/termux/app/ux/UxClickStore$Script;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxClickOverlay;Lcom/termux/app/ux/UxClickStore$Script;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1508
    iput-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$17;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    iput-object p2, p0, Lcom/termux/app/ux/UxClickOverlay$17;->val$s:Lcom/termux/app/ux/UxClickStore$Script;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 1511
    iget-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$17;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay$17;->val$s:Lcom/termux/app/ux/UxClickStore$Script;

    iget-wide v0, v0, Lcom/termux/app/ux/UxClickStore$Script;->id:J

    invoke-static {p1, v0, v1}, Lcom/termux/app/ux/UxClickOverlay;->access$3702(Lcom/termux/app/ux/UxClickOverlay;J)J

    .line 1512
    iget-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$17;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {p1}, Lcom/termux/app/ux/UxClickOverlay;->access$800(Lcom/termux/app/ux/UxClickOverlay;)Lcom/termux/app/ux/UxClickOverlay$Host;

    move-result-object p1

    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay$17;->val$s:Lcom/termux/app/ux/UxClickStore$Script;

    iget-wide v0, v0, Lcom/termux/app/ux/UxClickStore$Script;->id:J

    invoke-interface {p1, v0, v1}, Lcom/termux/app/ux/UxClickOverlay$Host;->onConfigPicked(J)V

    .line 1513
    return-void
.end method
