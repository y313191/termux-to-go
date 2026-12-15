.class Lcom/termux/app/ux/UxBrowserPages$13;
.super Ljava/lang/Object;
.source "UxBrowserPages.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxBrowserPages;->showDownloads(Landroid/app/Activity;Lcom/termux/app/ux/UxBrowserPages$Host;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$close:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Ljava/lang/Runnable;Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 328
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$13;->val$close:Ljava/lang/Runnable;

    iput-object p2, p0, Lcom/termux/app/ux/UxBrowserPages$13;->val$act:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 330
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$13;->val$close:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 331
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$13;->val$act:Landroid/app/Activity;

    const-string v0, "\u70b9\u7f51\u9875\u91cc\u7684\u6587\u4ef6\u94fe\u63a5\u5373\u53ef\u4e0b\u8f7d"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 332
    return-void
.end method
