.class Lcom/termux/app/ux/UxBrowserPage$31;
.super Ljava/lang/Object;
.source "UxBrowserPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxBrowserPage;->menuRow(Landroid/widget/LinearLayout;Landroid/widget/PopupWindow;Ljava/lang/String;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxBrowserPage;

.field final synthetic val$action:Ljava/lang/Runnable;

.field final synthetic val$pw:Landroid/widget/PopupWindow;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxBrowserPage;Landroid/widget/PopupWindow;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1407
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$31;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    iput-object p2, p0, Lcom/termux/app/ux/UxBrowserPage$31;->val$pw:Landroid/widget/PopupWindow;

    iput-object p3, p0, Lcom/termux/app/ux/UxBrowserPage$31;->val$action:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 1410
    :try_start_0
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$31;->val$pw:Landroid/widget/PopupWindow;

    invoke-virtual {p1}, Landroid/widget/PopupWindow;->dismiss()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1412
    goto :goto_0

    .line 1411
    :catchall_0
    move-exception p1

    .line 1413
    :goto_0
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$31;->val$action:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    .line 1415
    :try_start_1
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$31;->val$action:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1417
    goto :goto_1

    .line 1416
    :catchall_1
    move-exception p1

    .line 1419
    :cond_0
    :goto_1
    return-void
.end method
