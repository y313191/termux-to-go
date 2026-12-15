.class Lcom/termux/app/ux/UxBrowserPages$22$1;
.super Ljava/lang/Object;
.source "UxBrowserPages.java"

# interfaces
.implements Lcom/termux/app/ux/UxDialog$RowClick;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxBrowserPages$22;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxBrowserPages$22;

.field final synthetic val$ids:[Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxBrowserPages$22;[Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 531
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$22$1;->this$0:Lcom/termux/app/ux/UxBrowserPages$22;

    iput-object p2, p0, Lcom/termux/app/ux/UxBrowserPages$22$1;->val$ids:[Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/app/Dialog;I)V
    .locals 11

    .line 533
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$22$1;->val$ids:[Ljava/lang/String;

    aget-object p1, p1, p2

    .line 534
    const-string p2, "custom"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    const/4 v0, 0x0

    if-eqz p2, :cond_0

    .line 535
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$22$1;->this$0:Lcom/termux/app/ux/UxBrowserPages$22;

    iget-object v1, p1, Lcom/termux/app/ux/UxBrowserPages$22;->val$act:Landroid/app/Activity;

    const-string p1, "\u641c\u7d22\u5730\u5740"

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object v4

    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$22$1;->this$0:Lcom/termux/app/ux/UxBrowserPages$22;

    iget-object p1, p1, Lcom/termux/app/ux/UxBrowserPages$22;->val$act:Landroid/app/Activity;

    .line 538
    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->searchTemplate(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object v5

    const/4 p1, 0x1

    new-array v6, p1, [Z

    aput-boolean v0, v6, v0

    new-instance v9, Lcom/termux/app/ux/UxBrowserPages$22$1$1;

    invoke-direct {v9, p0}, Lcom/termux/app/ux/UxBrowserPages$22$1$1;-><init>(Lcom/termux/app/ux/UxBrowserPages$22$1;)V

    .line 535
    const-string v2, "\u81ea\u5b9a\u4e49\u641c\u7d22\u5f15\u64ce"

    const-string v3, "\u641c\u7d22\u5730\u5740\u4e2d\u7528 %s \u4ee3\u8868\u5173\u952e\u8bcd\uff0c\u4f8b\u5982 https://example.com/search?q=%s"

    const-string v7, "\u4fdd\u5b58"

    const-string v8, "\u53d6\u6d88"

    const/4 v10, 0x0

    invoke-static/range {v1 .. v10}, Lcom/termux/app/ux/UxDialog;->inputs(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[ZLjava/lang/String;Ljava/lang/String;Lcom/termux/app/ux/UxDialog$InputsClick;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    .line 557
    return-void

    .line 559
    :cond_0
    iget-object p2, p0, Lcom/termux/app/ux/UxBrowserPages$22$1;->this$0:Lcom/termux/app/ux/UxBrowserPages$22;

    iget-object p2, p2, Lcom/termux/app/ux/UxBrowserPages$22;->val$act:Landroid/app/Activity;

    const/4 v1, 0x0

    invoke-static {p2, p1, v1}, Lcom/termux/app/ux/UxBrowserPage;->setSearchEngine(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 560
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$22$1;->this$0:Lcom/termux/app/ux/UxBrowserPages$22;

    iget-object p1, p1, Lcom/termux/app/ux/UxBrowserPages$22;->val$act:Landroid/app/Activity;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5df2\u5207\u6362\u641c\u7d22\u5f15\u64ce\uff1a"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPages$22$1;->this$0:Lcom/termux/app/ux/UxBrowserPages$22;

    iget-object v1, v1, Lcom/termux/app/ux/UxBrowserPages$22;->val$act:Landroid/app/Activity;

    .line 561
    invoke-static {v1}, Lcom/termux/app/ux/UxBrowserPage;->searchEngineName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 560
    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 562
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 563
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$22$1;->this$0:Lcom/termux/app/ux/UxBrowserPages$22;

    iget-object p1, p1, Lcom/termux/app/ux/UxBrowserPages$22;->val$close:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 564
    return-void
.end method
