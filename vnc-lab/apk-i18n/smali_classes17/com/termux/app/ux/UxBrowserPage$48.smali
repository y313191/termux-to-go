.class Lcom/termux/app/ux/UxBrowserPage$48;
.super Ljava/lang/Object;
.source "UxBrowserPage.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxBrowserPage;->showBookmarks()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxBrowserPage;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 1886
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$48;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 1889
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$48;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    const/4 p2, 0x0

    new-array v0, p2, [Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxBrowserPage;->access$3800(Lcom/termux/app/ux/UxBrowserPage;[Ljava/lang/String;)V

    .line 1890
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$48;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    iget-object p1, p1, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v0, "\u5df2\u6e05\u7a7a\u4e66\u7b7e"

    invoke-static {p1, v0, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1891
    return-void
.end method
