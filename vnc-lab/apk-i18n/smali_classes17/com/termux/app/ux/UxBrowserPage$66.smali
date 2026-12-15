.class Lcom/termux/app/ux/UxBrowserPage$66;
.super Ljava/lang/Object;
.source "UxBrowserPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxBrowserPage;->hideDevTools()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxBrowserPage;

.field final synthetic val$p:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxBrowserPage;Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3628
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$66;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    iput-object p2, p0, Lcom/termux/app/ux/UxBrowserPage$66;->val$p:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 3631
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$66;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {v0}, Lcom/termux/app/ux/UxBrowserPage;->access$7000(Lcom/termux/app/ux/UxBrowserPage;)Landroid/widget/FrameLayout;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 3632
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$66;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {v0}, Lcom/termux/app/ux/UxBrowserPage;->access$7000(Lcom/termux/app/ux/UxBrowserPage;)Landroid/widget/FrameLayout;

    move-result-object v0

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage$66;->val$p:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3635
    :cond_0
    goto :goto_0

    .line 3634
    :catchall_0
    move-exception v0

    .line 3636
    :goto_0
    return-void
.end method
