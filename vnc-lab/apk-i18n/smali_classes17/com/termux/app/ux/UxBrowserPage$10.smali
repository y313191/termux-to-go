.class Lcom/termux/app/ux/UxBrowserPage$10;
.super Ljava/lang/Object;
.source "UxBrowserPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxBrowserPage;->hideOverlay()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxBrowserPage;

.field final synthetic val$page:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxBrowserPage;Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 689
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$10;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    iput-object p2, p0, Lcom/termux/app/ux/UxBrowserPage$10;->val$page:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 691
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$10;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {v0}, Lcom/termux/app/ux/UxBrowserPage;->access$1100(Lcom/termux/app/ux/UxBrowserPage;)Landroid/widget/FrameLayout;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$10;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {v0}, Lcom/termux/app/ux/UxBrowserPage;->access$1100(Lcom/termux/app/ux/UxBrowserPage;)Landroid/widget/FrameLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v0

    if-lez v0, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$10;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    .line 692
    invoke-static {v0}, Lcom/termux/app/ux/UxBrowserPage;->access$1100(Lcom/termux/app/ux/UxBrowserPage;)Landroid/widget/FrameLayout;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage$10;->val$page:Landroid/view/View;

    if-ne v0, v1, :cond_0

    .line 693
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$10;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {v0}, Lcom/termux/app/ux/UxBrowserPage;->access$1100(Lcom/termux/app/ux/UxBrowserPage;)Landroid/widget/FrameLayout;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 694
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$10;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {v0}, Lcom/termux/app/ux/UxBrowserPage;->access$1100(Lcom/termux/app/ux/UxBrowserPage;)Landroid/widget/FrameLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 696
    :cond_0
    return-void
.end method
