.class Lcom/termux/app/ux/UxBrowserPage$19;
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

    .line 850
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$19;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCrash(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 2

    .line 866
    :try_start_0
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$19;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    iget-object p1, p1, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v0, "\u6d4f\u89c8\u5668\u5185\u6838\u5d29\u6e83\uff0c\u8bf7\u91cd\u8bd5"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 868
    goto :goto_0

    .line 867
    :catchall_0
    move-exception p1

    .line 869
    :goto_0
    return-void
.end method

.method public onTitleChange(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;)V
    .locals 1

    .line 853
    if-eqz p2, :cond_0

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 854
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$19;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {v0, p2}, Lcom/termux/app/ux/UxBrowserPage;->access$1602(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;)Ljava/lang/String;

    .line 855
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$19;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {v0}, Lcom/termux/app/ux/UxBrowserPage;->access$2300(Lcom/termux/app/ux/UxBrowserPage;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p1

    .line 856
    if-ltz p1, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$19;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {v0}, Lcom/termux/app/ux/UxBrowserPage;->access$2400(Lcom/termux/app/ux/UxBrowserPage;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 857
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$19;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {v0}, Lcom/termux/app/ux/UxBrowserPage;->access$2400(Lcom/termux/app/ux/UxBrowserPage;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 860
    :cond_0
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$19;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->access$100(Lcom/termux/app/ux/UxBrowserPage;)V

    .line 861
    return-void
.end method
