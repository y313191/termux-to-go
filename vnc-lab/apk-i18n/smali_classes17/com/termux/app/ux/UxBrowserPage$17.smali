.class Lcom/termux/app/ux/UxBrowserPage$17;
.super Ljava/lang/Object;
.source "UxBrowserPage.java"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;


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

    .line 809
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$17;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCanGoBack(Lorg/mozilla/geckoview/GeckoSession;Z)V
    .locals 0

    .line 827
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$17;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxBrowserPage;->access$902(Lcom/termux/app/ux/UxBrowserPage;Z)Z

    .line 828
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$17;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->access$1900(Lcom/termux/app/ux/UxBrowserPage;)V

    .line 829
    return-void
.end method

.method public onCanGoForward(Lorg/mozilla/geckoview/GeckoSession;Z)V
    .locals 0

    .line 833
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$17;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxBrowserPage;->access$502(Lcom/termux/app/ux/UxBrowserPage;Z)Z

    .line 834
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$17;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->access$1900(Lcom/termux/app/ux/UxBrowserPage;)V

    .line 835
    return-void
.end method

.method public onLoadRequest(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSession;",
            "Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/AllowOrDeny;",
            ">;"
        }
    .end annotation

    .line 845
    if-eqz p2, :cond_0

    :try_start_0
    iget-object p1, p2, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;->uri:Ljava/lang/String;

    if-eqz p1, :cond_0

    iget-object p1, p2, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;->uri:Ljava/lang/String;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->access$2000(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 846
    iget-object p1, p2, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;->uri:Ljava/lang/String;

    invoke-static {p1}, Lcom/termux/app/ux/UxDownloader;->nameFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 847
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$17;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    iget-object v0, v0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxShellActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object p2, p2, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;->uri:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-static {v0, p2, p1, v1}, Lcom/termux/app/ux/UxDownloader;->enqueue(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Lcom/termux/app/ux/UxDownloader$Task;

    .line 848
    iget-object p2, p0, Lcom/termux/app/ux/UxBrowserPage$17;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5df2\u5f00\u59cb\u4e0b\u8f7d\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/termux/app/ux/UxBrowserPage;->access$2100(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;)V

    .line 849
    sget-object p1, Lorg/mozilla/geckoview/AllowOrDeny;->DENY:Lorg/mozilla/geckoview/AllowOrDeny;

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    .line 852
    :catchall_0
    move-exception p1

    goto :goto_0

    .line 853
    :cond_0
    nop

    .line 854
    :goto_0
    sget-object p1, Lorg/mozilla/geckoview/AllowOrDeny;->ALLOW:Lorg/mozilla/geckoview/AllowOrDeny;

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method public onLocationChange(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Ljava/util/List;Ljava/lang/Boolean;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSession;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;",
            ">;",
            "Ljava/lang/Boolean;",
            ")V"
        }
    .end annotation

    .line 814
    if-eqz p2, :cond_0

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_0

    .line 815
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$17;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxBrowserPage;->access$1602(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;)Ljava/lang/String;

    .line 817
    :cond_0
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$17;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->access$100(Lcom/termux/app/ux/UxBrowserPage;)V

    .line 818
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$17;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->access$1700(Lcom/termux/app/ux/UxBrowserPage;)V

    .line 819
    if-eqz p2, :cond_1

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_1

    const-string p1, "about:blank"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 820
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$17;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    const/4 p3, 0x0

    invoke-static {p1, p3}, Lcom/termux/app/ux/UxBrowserPage;->access$202(Lcom/termux/app/ux/UxBrowserPage;Z)Z

    .line 821
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$17;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    iget-object p3, p0, Lcom/termux/app/ux/UxBrowserPage$17;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p3}, Lcom/termux/app/ux/UxBrowserPage;->access$1300(Lcom/termux/app/ux/UxBrowserPage;)Ljava/lang/String;

    move-result-object p3

    invoke-static {p1, p2, p3}, Lcom/termux/app/ux/UxBrowserPage;->access$1800(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;Ljava/lang/String;)V

    .line 823
    :cond_1
    return-void
.end method
