.class Lcom/termux/app/ux/UxClickOverlay$18;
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

    .line 1583
    iput-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$18;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    iput-object p2, p0, Lcom/termux/app/ux/UxClickOverlay$18;->val$l:Lcom/termux/app/ux/UxClickOverlay$NameListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 1586
    iget-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$18;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {p1}, Lcom/termux/app/ux/UxClickOverlay;->access$3800(Lcom/termux/app/ux/UxClickOverlay;)V

    .line 1587
    iget-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$18;->val$l:Lcom/termux/app/ux/UxClickOverlay$NameListener;

    invoke-interface {p1}, Lcom/termux/app/ux/UxClickOverlay$NameListener;->onNameCancelled()V

    .line 1588
    return-void
.end method
