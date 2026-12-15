.class Lcom/termux/app/ux/UxBrowserPage$22;
.super Ljava/lang/Object;
.source "UxBrowserPage.java"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxBrowserPage;->bindDelegates()V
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

    .line 1393
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$22;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onContextMenu(Lorg/mozilla/geckoview/GeckoSession;IILorg/mozilla/geckoview/GeckoSession$ContentDelegate$ContextElement;)V
    .locals 0

    .line 1418
    iget-object p2, p0, Lcom/termux/app/ux/UxBrowserPage$22;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p2}, Lcom/termux/app/ux/UxBrowserPage;->access$600(Lcom/termux/app/ux/UxBrowserPage;)Lorg/mozilla/geckoview/GeckoSession;

    move-result-object p2

    if-ne p1, p2, :cond_1

    if-nez p4, :cond_0

    goto :goto_0

    .line 1421
    :cond_0
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$22;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1, p4}, Lcom/termux/app/ux/UxBrowserPage;->access$3600(Lcom/termux/app/ux/UxBrowserPage;Lorg/mozilla/geckoview/GeckoSession$ContentDelegate$ContextElement;)V

    .line 1422
    return-void

    .line 1419
    :cond_1
    :goto_0
    return-void
.end method

.method public onCrash(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 2

    .line 1427
    :try_start_0
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$22;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    iget-object p1, p1, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v0, "\u6d4f\u89c8\u5668\u5185\u6838\u5d29\u6e83\uff0c\u8bf7\u91cd\u8bd5"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1429
    goto :goto_0

    .line 1428
    :catchall_0
    move-exception p1

    .line 1430
    :goto_0
    return-void
.end method

.method public onTitleChange(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;)V
    .locals 2

    .line 1396
    if-eqz p2, :cond_1

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 1397
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$22;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {v0}, Lcom/termux/app/ux/UxBrowserPage;->access$2200(Lcom/termux/app/ux/UxBrowserPage;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v0

    .line 1398
    if-ltz v0, :cond_0

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage$22;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {v1}, Lcom/termux/app/ux/UxBrowserPage;->access$2400(Lcom/termux/app/ux/UxBrowserPage;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 1399
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage$22;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {v1}, Lcom/termux/app/ux/UxBrowserPage;->access$2400(Lcom/termux/app/ux/UxBrowserPage;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v0, p2}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 1401
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$22;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {v0}, Lcom/termux/app/ux/UxBrowserPage;->access$600(Lcom/termux/app/ux/UxBrowserPage;)Lorg/mozilla/geckoview/GeckoSession;

    move-result-object v0

    if-ne p1, v0, :cond_1

    .line 1402
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$22;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {v0, p2}, Lcom/termux/app/ux/UxBrowserPage;->access$1902(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;)Ljava/lang/String;

    .line 1404
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$22;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage$22;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {v1}, Lcom/termux/app/ux/UxBrowserPage;->access$2700(Lcom/termux/app/ux/UxBrowserPage;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, p2}, Lcom/termux/app/ux/UxBrowserPage;->access$2900(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;Ljava/lang/String;)V

    .line 1407
    :cond_1
    iget-object p2, p0, Lcom/termux/app/ux/UxBrowserPage$22;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p2}, Lcom/termux/app/ux/UxBrowserPage;->access$600(Lcom/termux/app/ux/UxBrowserPage;)Lorg/mozilla/geckoview/GeckoSession;

    move-result-object p2

    if-ne p1, p2, :cond_2

    .line 1408
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$22;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->access$300(Lcom/termux/app/ux/UxBrowserPage;)V

    .line 1410
    :cond_2
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$22;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->access$1500(Lcom/termux/app/ux/UxBrowserPage;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 1411
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$22;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->access$3000(Lcom/termux/app/ux/UxBrowserPage;)V

    .line 1413
    :cond_3
    return-void
.end method
