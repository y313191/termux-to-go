.class Lcom/termux/app/ux/UxBrowserPage$30;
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

    .line 1233
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$30;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    iput-object p2, p0, Lcom/termux/app/ux/UxBrowserPage$30;->val$pw:Landroid/widget/PopupWindow;

    iput-object p3, p0, Lcom/termux/app/ux/UxBrowserPage$30;->val$action:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 1236
    :try_start_0
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$30;->val$pw:Landroid/widget/PopupWindow;

    invoke-virtual {p1}, Landroid/widget/PopupWindow;->dismiss()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1238
    goto :goto_0

    .line 1237
    :catchall_0
    move-exception p1

    .line 1239
    :goto_0
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$30;->val$action:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    .line 1241
    :try_start_1
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$30;->val$action:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1243
    goto :goto_1

    .line 1242
    :catchall_1
    move-exception p1

    .line 1245
    :cond_0
    :goto_1
    return-void
.end method
