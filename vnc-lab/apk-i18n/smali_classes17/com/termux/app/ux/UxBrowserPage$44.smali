.class Lcom/termux/app/ux/UxBrowserPage$44;
.super Ljava/lang/Object;
.source "UxBrowserPage.java"

# interfaces
.implements Lcom/termux/app/ux/UxDialog$RowClick;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxBrowserPage;->showDownloadsLegacy()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxBrowserPage;

.field final synthetic val$snapshot:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxBrowserPage;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1913
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$44;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    iput-object p2, p0, Lcom/termux/app/ux/UxBrowserPage$44;->val$snapshot:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/app/Dialog;I)V
    .locals 2

    .line 1916
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$44;->val$snapshot:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/termux/app/ux/UxDownloader$Task;

    .line 1917
    iget p2, p1, Lcom/termux/app/ux/UxDownloader$Task;->state:I

    const/4 v0, 0x2

    const/4 v1, 0x1

    if-ne p2, v0, :cond_1

    .line 1918
    iget-object p2, p1, Lcom/termux/app/ux/UxDownloader$Task;->name:Ljava/lang/String;

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p2, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p2

    const-string v0, ".apk"

    invoke-virtual {p2, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 1919
    iget-object p2, p0, Lcom/termux/app/ux/UxBrowserPage$44;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    iget-object p2, p2, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    iget-object p1, p1, Lcom/termux/app/ux/UxDownloader$Task;->dest:Ljava/io/File;

    invoke-static {p2, p1}, Lcom/termux/app/ux/UxDownloader;->installApk(Landroid/content/Context;Ljava/io/File;)V

    goto :goto_2

    .line 1922
    :cond_0
    :try_start_0
    new-instance p2, Landroid/content/Intent;

    const-string v0, "android.intent.action.VIEW"

    invoke-direct {p2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1924
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$44;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    iget-object v0, v0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    iget-object p1, p1, Lcom/termux/app/ux/UxDownloader$Task;->dest:Ljava/io/File;

    invoke-static {v0, p1}, Lcom/termux/app/ux/UxFileProvider;->uriFor(Landroid/content/Context;Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    const-string v0, "*/*"

    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 1925
    invoke-virtual {p2, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1926
    const/high16 p1, 0x10000000

    invoke-virtual {p2, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1927
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$44;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    iget-object p1, p1, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {p1, p2}, Lcom/termux/app/ux/UxShellActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 1928
    :catchall_0
    move-exception p1

    .line 1929
    :goto_0
    goto :goto_2

    .line 1931
    :cond_1
    iget p2, p1, Lcom/termux/app/ux/UxDownloader$Task;->state:I

    if-eq p2, v1, :cond_3

    iget p2, p1, Lcom/termux/app/ux/UxDownloader$Task;->state:I

    if-nez p2, :cond_2

    goto :goto_1

    .line 1935
    :cond_2
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$44;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->access$2800(Lcom/termux/app/ux/UxBrowserPage;)V

    goto :goto_2

    .line 1932
    :cond_3
    :goto_1
    invoke-static {p1}, Lcom/termux/app/ux/UxDownloader;->cancel(Lcom/termux/app/ux/UxDownloader$Task;)V

    .line 1933
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$44;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    iget-object p1, p1, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string p2, "\u5df2\u53d6\u6d88\u4e0b\u8f7d"

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1937
    :goto_2
    return-void
.end method
