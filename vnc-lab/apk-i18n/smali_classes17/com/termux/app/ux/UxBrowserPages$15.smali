.class Lcom/termux/app/ux/UxBrowserPages$15;
.super Ljava/lang/Object;
.source "UxBrowserPages.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxBrowserPages;->fillDownloads(Landroid/app/Activity;Landroid/widget/LinearLayout;Lcom/termux/app/ux/UxBrowserPages$Host;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$t:Lcom/termux/app/ux/UxDownloader$Task;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxDownloader$Task;Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 352
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$15;->val$t:Lcom/termux/app/ux/UxDownloader$Task;

    iput-object p2, p0, Lcom/termux/app/ux/UxBrowserPages$15;->val$act:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 354
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$15;->val$t:Lcom/termux/app/ux/UxDownloader$Task;

    iget p1, p1, Lcom/termux/app/ux/UxDownloader$Task;->state:I

    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    .line 355
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$15;->val$t:Lcom/termux/app/ux/UxDownloader$Task;

    iget-object p1, p1, Lcom/termux/app/ux/UxDownloader$Task;->name:Ljava/lang/String;

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string v0, ".apk"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 356
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$15;->val$act:Landroid/app/Activity;

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPages$15;->val$t:Lcom/termux/app/ux/UxDownloader$Task;

    iget-object v0, v0, Lcom/termux/app/ux/UxDownloader$Task;->dest:Ljava/io/File;

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxDownloader;->installApk(Landroid/content/Context;Ljava/io/File;)V

    goto :goto_0

    .line 358
    :cond_0
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$15;->val$act:Landroid/app/Activity;

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPages$15;->val$t:Lcom/termux/app/ux/UxDownloader$Task;

    iget-object v0, v0, Lcom/termux/app/ux/UxDownloader$Task;->dest:Ljava/io/File;

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxDownloader;->openFile(Landroid/content/Context;Ljava/io/File;)V

    goto :goto_0

    .line 360
    :cond_1
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$15;->val$t:Lcom/termux/app/ux/UxDownloader$Task;

    iget p1, p1, Lcom/termux/app/ux/UxDownloader$Task;->state:I

    const/4 v0, 0x3

    if-ne p1, v0, :cond_2

    .line 361
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$15;->val$act:Landroid/app/Activity;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u4e0b\u8f7d\u5931\u8d25\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPages$15;->val$t:Lcom/termux/app/ux/UxDownloader$Task;

    iget-object v1, v1, Lcom/termux/app/ux/UxDownloader$Task;->error:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 363
    :cond_2
    :goto_0
    return-void
.end method
