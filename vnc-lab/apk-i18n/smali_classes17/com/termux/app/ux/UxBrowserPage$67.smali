.class Lcom/termux/app/ux/UxBrowserPage$67;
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

    .line 3649
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$67;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    iput-object p2, p0, Lcom/termux/app/ux/UxBrowserPage$67;->val$p:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 3652
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$67;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {v0}, Lcom/termux/app/ux/UxBrowserPage;->access$7000(Lcom/termux/app/ux/UxBrowserPage;)Landroid/widget/FrameLayout;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 3653
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$67;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {v0}, Lcom/termux/app/ux/UxBrowserPage;->access$7000(Lcom/termux/app/ux/UxBrowserPage;)Landroid/widget/FrameLayout;

    move-result-object v0

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage$67;->val$p:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3656
    :cond_0
    goto :goto_0

    .line 3655
    :catchall_0
    move-exception v0

    .line 3657
    :goto_0
    return-void
.end method
