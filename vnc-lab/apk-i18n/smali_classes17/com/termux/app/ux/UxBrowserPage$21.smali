.class Lcom/termux/app/ux/UxBrowserPage$21;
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

    .line 1295
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$21;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCanGoBack(Lorg/mozilla/geckoview/GeckoSession;Z)V
    .locals 1

    .line 1334
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$21;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {v0}, Lcom/termux/app/ux/UxBrowserPage;->access$600(Lcom/termux/app/ux/UxBrowserPage;)Lorg/mozilla/geckoview/GeckoSession;

    move-result-object v0

    if-eq p1, v0, :cond_0

    .line 1335
    return-void

    .line 1337
    :cond_0
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$21;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxBrowserPage;->access$1302(Lcom/termux/app/ux/UxBrowserPage;Z)Z

    .line 1338
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$21;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->access$3100(Lcom/termux/app/ux/UxBrowserPage;)V

    .line 1339
    return-void
.end method

.method public onCanGoForward(Lorg/mozilla/geckoview/GeckoSession;Z)V
    .locals 1

    .line 1343
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$21;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {v0}, Lcom/termux/app/ux/UxBrowserPage;->access$600(Lcom/termux/app/ux/UxBrowserPage;)Lorg/mozilla/geckoview/GeckoSession;

    move-result-object v0

    if-eq p1, v0, :cond_0

    .line 1344
    return-void

    .line 1346
    :cond_0
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$21;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxBrowserPage;->access$702(Lcom/termux/app/ux/UxBrowserPage;Z)Z

    .line 1347
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$21;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->access$3100(Lcom/termux/app/ux/UxBrowserPage;)V

    .line 1348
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

    .line 1358
    if-eqz p2, :cond_0

    :try_start_0
    iget-object p1, p2, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;->uri:Ljava/lang/String;

    if-eqz p1, :cond_0

    iget-object p1, p2, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;->uri:Ljava/lang/String;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->access$3200(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 1359
    iget-object p1, p2, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;->uri:Ljava/lang/String;

    .line 1360
    invoke-static {p1}, Lcom/termux/app/ux/UxDownloader;->nameFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 1363
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$21;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {v0}, Lcom/termux/app/ux/UxBrowserPage;->access$3400(Lcom/termux/app/ux/UxBrowserPage;)Lorg/mozilla/geckoview/GeckoView;

    move-result-object v0

    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$21$1;

    invoke-direct {v1, p0, p1, p2}, Lcom/termux/app/ux/UxBrowserPage$21$1;-><init>(Lcom/termux/app/ux/UxBrowserPage$21;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoView;->post(Ljava/lang/Runnable;)Z

    .line 1368
    sget-object p1, Lorg/mozilla/geckoview/AllowOrDeny;->DENY:Lorg/mozilla/geckoview/AllowOrDeny;

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    .line 1371
    :catchall_0
    move-exception p1

    goto :goto_0

    .line 1372
    :cond_0
    nop

    .line 1373
    :goto_0
    sget-object p1, Lorg/mozilla/geckoview/AllowOrDeny;->ALLOW:Lorg/mozilla/geckoview/AllowOrDeny;

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method public onLocationChange(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Ljava/util/List;Ljava/lang/Boolean;)V
    .locals 4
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

    .line 1300
    iget-object p3, p0, Lcom/termux/app/ux/UxBrowserPage$21;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p3}, Lcom/termux/app/ux/UxBrowserPage;->access$2200(Lcom/termux/app/ux/UxBrowserPage;)Ljava/util/List;

    move-result-object p3

    invoke-interface {p3, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p3

    .line 1301
    const/4 v0, 0x0

    if-eqz p4, :cond_0

    invoke-virtual {p4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p4

    if-eqz p4, :cond_0

    const/4 p4, 0x1

    goto :goto_0

    :cond_0
    move p4, v0

    .line 1302
    :goto_0
    const-string v1, "about:blank"

    if-eqz p2, :cond_4

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_4

    .line 1303
    if-ltz p3, :cond_1

    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage$21;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {v2}, Lcom/termux/app/ux/UxBrowserPage;->access$2300(Lcom/termux/app/ux/UxBrowserPage;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge p3, v2, :cond_1

    .line 1304
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage$21;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {v2}, Lcom/termux/app/ux/UxBrowserPage;->access$2300(Lcom/termux/app/ux/UxBrowserPage;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, p3, p2}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 1306
    :cond_1
    if-nez p4, :cond_3

    if-ltz p3, :cond_3

    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage$21;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {v2}, Lcom/termux/app/ux/UxBrowserPage;->access$2400(Lcom/termux/app/ux/UxBrowserPage;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge p3, v2, :cond_3

    .line 1307
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage$21;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {v2}, Lcom/termux/app/ux/UxBrowserPage;->access$2400(Lcom/termux/app/ux/UxBrowserPage;)Ljava/util/List;

    move-result-object v2

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    const-string v3, "\u65b0\u6807\u7b7e"

    goto :goto_1

    :cond_2
    invoke-static {p2}, Lcom/termux/app/ux/UxBrowserPage;->access$2500(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :goto_1
    invoke-interface {v2, p3, v3}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 1309
    :cond_3
    if-ltz p3, :cond_4

    .line 1310
    iget-object p3, p0, Lcom/termux/app/ux/UxBrowserPage$21;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p3}, Lcom/termux/app/ux/UxBrowserPage;->access$2600(Lcom/termux/app/ux/UxBrowserPage;)V

    .line 1313
    :cond_4
    iget-object p3, p0, Lcom/termux/app/ux/UxBrowserPage$21;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p3}, Lcom/termux/app/ux/UxBrowserPage;->access$600(Lcom/termux/app/ux/UxBrowserPage;)Lorg/mozilla/geckoview/GeckoSession;

    move-result-object p3

    if-eq p1, p3, :cond_5

    .line 1314
    return-void

    .line 1316
    :cond_5
    if-eqz p2, :cond_6

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_6

    .line 1317
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$21;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxBrowserPage;->access$2702(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;)Ljava/lang/String;

    .line 1319
    :cond_6
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$21;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->access$300(Lcom/termux/app/ux/UxBrowserPage;)V

    .line 1320
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$21;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->access$2800(Lcom/termux/app/ux/UxBrowserPage;)V

    .line 1321
    if-eqz p2, :cond_8

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_8

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_8

    .line 1322
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$21;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxBrowserPage;->access$402(Lcom/termux/app/ux/UxBrowserPage;Z)Z

    .line 1325
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$21;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    if-eqz p4, :cond_7

    iget-object p3, p0, Lcom/termux/app/ux/UxBrowserPage$21;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p3}, Lcom/termux/app/ux/UxBrowserPage;->access$1900(Lcom/termux/app/ux/UxBrowserPage;)Ljava/lang/String;

    move-result-object p3

    goto :goto_2

    :cond_7
    const-string p3, ""

    :goto_2
    invoke-static {p1, p2, p3}, Lcom/termux/app/ux/UxBrowserPage;->access$2900(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;Ljava/lang/String;)V

    .line 1327
    :cond_8
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$21;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->access$1500(Lcom/termux/app/ux/UxBrowserPage;)Z

    move-result p1

    if-eqz p1, :cond_9

    .line 1328
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$21;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->access$3000(Lcom/termux/app/ux/UxBrowserPage;)V

    .line 1330
    :cond_9
    return-void
.end method

.method public onNewSession(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSession;",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/GeckoSession;",
            ">;"
        }
    .end annotation

    .line 1381
    if-eqz p2, :cond_0

    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$21;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->access$3400(Lcom/termux/app/ux/UxBrowserPage;)Lorg/mozilla/geckoview/GeckoView;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 1382
    nop

    .line 1383
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$21;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->access$3400(Lcom/termux/app/ux/UxBrowserPage;)Lorg/mozilla/geckoview/GeckoView;

    move-result-object p1

    new-instance v0, Lcom/termux/app/ux/UxBrowserPage$21$2;

    invoke-direct {v0, p0, p2}, Lcom/termux/app/ux/UxBrowserPage$21$2;-><init>(Lcom/termux/app/ux/UxBrowserPage$21;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoView;->post(Ljava/lang/Runnable;)Z

    .line 1389
    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method
