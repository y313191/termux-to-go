.class Lcom/termux/app/ux/UxBrowserPages$22$1$1;
.super Ljava/lang/Object;
.source "UxBrowserPages.java"

# interfaces
.implements Lcom/termux/app/ux/UxDialog$InputsClick;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxBrowserPages$22$1;->onClick(Landroid/app/Dialog;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/termux/app/ux/UxBrowserPages$22$1;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxBrowserPages$22$1;)V
    .locals 0

    .line 540
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$22$1$1;->this$1:Lcom/termux/app/ux/UxBrowserPages$22$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onOk([Ljava/lang/String;)V
    .locals 3

    .line 542
    const/4 v0, 0x0

    aget-object v1, p1, v0

    if-nez v1, :cond_0

    const-string p1, ""

    goto :goto_0

    :cond_0
    aget-object p1, p1, v0

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 543
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    .line 544
    const-string v1, "http://"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 545
    const-string v1, "https://"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_1

    .line 551
    :cond_1
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPages$22$1$1;->this$1:Lcom/termux/app/ux/UxBrowserPages$22$1;

    iget-object v1, v1, Lcom/termux/app/ux/UxBrowserPages$22$1;->this$0:Lcom/termux/app/ux/UxBrowserPages$22;

    iget-object v1, v1, Lcom/termux/app/ux/UxBrowserPages$22;->val$act:Landroid/app/Activity;

    const-string v2, "custom"

    invoke-static {v1, v2, p1}, Lcom/termux/app/ux/UxBrowserPage;->setSearchEngine(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 552
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$22$1$1;->this$1:Lcom/termux/app/ux/UxBrowserPages$22$1;

    iget-object p1, p1, Lcom/termux/app/ux/UxBrowserPages$22$1;->this$0:Lcom/termux/app/ux/UxBrowserPages$22;

    iget-object p1, p1, Lcom/termux/app/ux/UxBrowserPages$22;->val$act:Landroid/app/Activity;

    const-string v1, "\u5df2\u5207\u6362\u641c\u7d22\u5f15\u64ce\uff1a\u81ea\u5b9a\u4e49"

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 553
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 554
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$22$1$1;->this$1:Lcom/termux/app/ux/UxBrowserPages$22$1;

    iget-object p1, p1, Lcom/termux/app/ux/UxBrowserPages$22$1;->this$0:Lcom/termux/app/ux/UxBrowserPages$22;

    iget-object p1, p1, Lcom/termux/app/ux/UxBrowserPages$22;->val$close:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 555
    return-void

    .line 546
    :cond_2
    :goto_1
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$22$1$1;->this$1:Lcom/termux/app/ux/UxBrowserPages$22$1;

    iget-object p1, p1, Lcom/termux/app/ux/UxBrowserPages$22$1;->this$0:Lcom/termux/app/ux/UxBrowserPages$22;

    iget-object p1, p1, Lcom/termux/app/ux/UxBrowserPages$22;->val$act:Landroid/app/Activity;

    const-string v1, "\u8bf7\u8f93\u5165 http(s) \u5f00\u5934\u7684\u641c\u7d22\u5730\u5740"

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 548
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 549
    return-void
.end method
