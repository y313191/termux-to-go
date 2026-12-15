.class Lcom/termux/app/ux/UxBrowserPages$20;
.super Ljava/lang/Object;
.source "UxBrowserPages.java"

# interfaces
.implements Lcom/termux/app/ux/UxDialog$RowClick;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxBrowserPages;->downloadActions(Landroid/app/Activity;Landroid/widget/LinearLayout;Lcom/termux/app/ux/UxBrowserPages$Host;Lcom/termux/app/ux/UxDownloader$Task;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$browserHost:Lcom/termux/app/ux/UxBrowserPages$Host;

.field final synthetic val$host:Landroid/widget/LinearLayout;

.field final synthetic val$kinds:Ljava/util/List;

.field final synthetic val$t:Lcom/termux/app/ux/UxDownloader$Task;


# direct methods
.method constructor <init>(Ljava/util/List;Lcom/termux/app/ux/UxDownloader$Task;Landroid/app/Activity;Landroid/widget/LinearLayout;Lcom/termux/app/ux/UxBrowserPages$Host;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 459
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$20;->val$kinds:Ljava/util/List;

    iput-object p2, p0, Lcom/termux/app/ux/UxBrowserPages$20;->val$t:Lcom/termux/app/ux/UxDownloader$Task;

    iput-object p3, p0, Lcom/termux/app/ux/UxBrowserPages$20;->val$act:Landroid/app/Activity;

    iput-object p4, p0, Lcom/termux/app/ux/UxBrowserPages$20;->val$host:Landroid/widget/LinearLayout;

    iput-object p5, p0, Lcom/termux/app/ux/UxBrowserPages$20;->val$browserHost:Lcom/termux/app/ux/UxBrowserPages$Host;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/app/Dialog;I)V
    .locals 2

    .line 461
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$20;->val$kinds:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 462
    if-nez p1, :cond_1

    .line 463
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$20;->val$t:Lcom/termux/app/ux/UxDownloader$Task;

    iget-object p1, p1, Lcom/termux/app/ux/UxDownloader$Task;->name:Ljava/lang/String;

    sget-object p2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, p2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string p2, ".apk"

    invoke-virtual {p1, p2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 464
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$20;->val$act:Landroid/app/Activity;

    iget-object p2, p0, Lcom/termux/app/ux/UxBrowserPages$20;->val$t:Lcom/termux/app/ux/UxDownloader$Task;

    iget-object p2, p2, Lcom/termux/app/ux/UxDownloader$Task;->dest:Ljava/io/File;

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxDownloader;->installApk(Landroid/content/Context;Ljava/io/File;)V

    goto/16 :goto_1

    .line 466
    :cond_0
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$20;->val$act:Landroid/app/Activity;

    iget-object p2, p0, Lcom/termux/app/ux/UxBrowserPages$20;->val$t:Lcom/termux/app/ux/UxDownloader$Task;

    iget-object p2, p2, Lcom/termux/app/ux/UxDownloader$Task;->dest:Ljava/io/File;

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxDownloader;->openFile(Landroid/content/Context;Ljava/io/File;)V

    goto/16 :goto_1

    .line 468
    :cond_1
    const/4 p2, 0x1

    if-ne p1, p2, :cond_2

    .line 469
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$20;->val$act:Landroid/app/Activity;

    iget-object p2, p0, Lcom/termux/app/ux/UxBrowserPages$20;->val$t:Lcom/termux/app/ux/UxDownloader$Task;

    iget-object p2, p2, Lcom/termux/app/ux/UxDownloader$Task;->dest:Ljava/io/File;

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxDownloader;->shareFile(Landroid/content/Context;Ljava/io/File;)V

    goto/16 :goto_1

    .line 470
    :cond_2
    const/4 p2, 0x2

    const/4 v0, 0x0

    if-ne p1, p2, :cond_3

    .line 471
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$20;->val$t:Lcom/termux/app/ux/UxDownloader$Task;

    invoke-static {p1}, Lcom/termux/app/ux/UxDownloader;->cancel(Lcom/termux/app/ux/UxDownloader$Task;)V

    .line 472
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$20;->val$act:Landroid/app/Activity;

    iget-object p2, p0, Lcom/termux/app/ux/UxBrowserPages$20;->val$host:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPages$20;->val$browserHost:Lcom/termux/app/ux/UxBrowserPages$Host;

    invoke-static {p1, p2, v1}, Lcom/termux/app/ux/UxBrowserPages;->access$1300(Landroid/app/Activity;Landroid/widget/LinearLayout;Lcom/termux/app/ux/UxBrowserPages$Host;)V

    .line 473
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$20;->val$act:Landroid/app/Activity;

    const-string p2, "\u5df2\u53d6\u6d88\u4e0b\u8f7d"

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto/16 :goto_1

    .line 474
    :cond_3
    const/4 p2, 0x3

    if-ne p1, p2, :cond_4

    .line 475
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$20;->val$t:Lcom/termux/app/ux/UxDownloader$Task;

    invoke-static {p1}, Lcom/termux/app/ux/UxDownloader;->remove(Lcom/termux/app/ux/UxDownloader$Task;)V

    .line 476
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$20;->val$act:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iget-object p2, p0, Lcom/termux/app/ux/UxBrowserPages$20;->val$t:Lcom/termux/app/ux/UxDownloader$Task;

    iget-object p2, p2, Lcom/termux/app/ux/UxDownloader$Task;->url:Ljava/lang/String;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPages$20;->val$t:Lcom/termux/app/ux/UxDownloader$Task;

    iget-object v1, v1, Lcom/termux/app/ux/UxDownloader$Task;->name:Ljava/lang/String;

    invoke-static {p1, p2, v1, v0}, Lcom/termux/app/ux/UxDownloader;->enqueue(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Lcom/termux/app/ux/UxDownloader$Task;

    .line 477
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$20;->val$act:Landroid/app/Activity;

    iget-object p2, p0, Lcom/termux/app/ux/UxBrowserPages$20;->val$host:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPages$20;->val$browserHost:Lcom/termux/app/ux/UxBrowserPages$Host;

    invoke-static {p1, p2, v1}, Lcom/termux/app/ux/UxBrowserPages;->access$1300(Landroid/app/Activity;Landroid/widget/LinearLayout;Lcom/termux/app/ux/UxBrowserPages$Host;)V

    .line 478
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$20;->val$act:Landroid/app/Activity;

    const-string p2, "\u91cd\u65b0\u5f00\u59cb\u4e0b\u8f7d"

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_1

    .line 479
    :cond_4
    const/4 p2, 0x4

    if-ne p1, p2, :cond_6

    .line 481
    :try_start_0
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$20;->val$act:Landroid/app/Activity;

    const-string p2, "clipboard"

    .line 482
    invoke-virtual {p1, p2}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/ClipboardManager;

    .line 484
    if-eqz p1, :cond_5

    .line 485
    const-string p2, "\u4e0b\u8f7d\u94fe\u63a5"

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPages$20;->val$t:Lcom/termux/app/ux/UxDownloader$Task;

    iget-object v1, v1, Lcom/termux/app/ux/UxDownloader$Task;->url:Ljava/lang/String;

    invoke-static {p2, v1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 487
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$20;->val$act:Landroid/app/Activity;

    const-string p2, "\u5df2\u590d\u5236\u94fe\u63a5"

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 489
    :catchall_0
    move-exception p1

    .line 490
    :cond_5
    :goto_0
    goto :goto_1

    .line 491
    :cond_6
    const/4 p2, 0x5

    if-ne p1, p2, :cond_7

    .line 492
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$20;->val$t:Lcom/termux/app/ux/UxDownloader$Task;

    invoke-static {p1}, Lcom/termux/app/ux/UxDownloader;->remove(Lcom/termux/app/ux/UxDownloader$Task;)V

    .line 493
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$20;->val$act:Landroid/app/Activity;

    iget-object p2, p0, Lcom/termux/app/ux/UxBrowserPages$20;->val$host:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPages$20;->val$browserHost:Lcom/termux/app/ux/UxBrowserPages$Host;

    invoke-static {p1, p2, v1}, Lcom/termux/app/ux/UxBrowserPages;->access$1300(Landroid/app/Activity;Landroid/widget/LinearLayout;Lcom/termux/app/ux/UxBrowserPages$Host;)V

    .line 494
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$20;->val$act:Landroid/app/Activity;

    const-string p2, "\u5df2\u5220\u9664"

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 496
    :cond_7
    :goto_1
    return-void
.end method
