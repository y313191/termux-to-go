.class Lcom/termux/app/ux/UxBrowserPage$19;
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

    .line 1183
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$19;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCanGoBack(Lorg/mozilla/geckoview/GeckoSession;Z)V
    .locals 1

    .line 1222
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$19;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {v0}, Lcom/termux/app/ux/UxBrowserPage;->access$500(Lcom/termux/app/ux/UxBrowserPage;)Lorg/mozilla/geckoview/GeckoSession;

    move-result-object v0

    if-eq p1, v0, :cond_0

    .line 1223
    return-void

    .line 1225
    :cond_0
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$19;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxBrowserPage;->access$1102(Lcom/termux/app/ux/UxBrowserPage;Z)Z

    .line 1226
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$19;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->access$2900(Lcom/termux/app/ux/UxBrowserPage;)V

    .line 1227
    return-void
.end method

.method public onCanGoForward(Lorg/mozilla/geckoview/GeckoSession;Z)V
    .locals 1

    .line 1231
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$19;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {v0}, Lcom/termux/app/ux/UxBrowserPage;->access$500(Lcom/termux/app/ux/UxBrowserPage;)Lorg/mozilla/geckoview/GeckoSession;

    move-result-object v0

    if-eq p1, v0, :cond_0

    .line 1232
    return-void

    .line 1234
    :cond_0
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$19;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxBrowserPage;->access$602(Lcom/termux/app/ux/UxBrowserPage;Z)Z

    .line 1235
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$19;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->access$2900(Lcom/termux/app/ux/UxBrowserPage;)V

    .line 1236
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

    .line 1246
    if-eqz p2, :cond_0

    :try_start_0
    iget-object p1, p2, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;->uri:Ljava/lang/String;

    if-eqz p1, :cond_0

    iget-object p1, p2, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;->uri:Ljava/lang/String;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->access$3000(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 1247
    iget-object p1, p2, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;->uri:Ljava/lang/String;

    .line 1248
    invoke-static {p1}, Lcom/termux/app/ux/UxDownloader;->nameFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 1251
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$19;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {v0}, Lcom/termux/app/ux/UxBrowserPage;->access$3200(Lcom/termux/app/ux/UxBrowserPage;)Lorg/mozilla/geckoview/GeckoView;

    move-result-object v0

    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$19$1;

    invoke-direct {v1, p0, p1, p2}, Lcom/termux/app/ux/UxBrowserPage$19$1;-><init>(Lcom/termux/app/ux/UxBrowserPage$19;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoView;->post(Ljava/lang/Runnable;)Z

    .line 1256
    sget-object p1, Lorg/mozilla/geckoview/AllowOrDeny;->DENY:Lorg/mozilla/geckoview/AllowOrDeny;

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    .line 1259
    :catchall_0
    move-exception p1

    goto :goto_0

    .line 1260
    :cond_0
    nop

    .line 1261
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

    .line 1188
    iget-object p3, p0, Lcom/termux/app/ux/UxBrowserPage$19;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p3}, Lcom/termux/app/ux/UxBrowserPage;->access$2000(Lcom/termux/app/ux/UxBrowserPage;)Ljava/util/List;

    move-result-object p3

    invoke-interface {p3, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p3

    .line 1189
    const/4 v0, 0x0

    if-eqz p4, :cond_0

    invoke-virtual {p4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p4

    if-eqz p4, :cond_0

    const/4 p4, 0x1

    goto :goto_0

    :cond_0
    move p4, v0

    .line 1190
    :goto_0
    const-string v1, "about:blank"

    if-eqz p2, :cond_4

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_4

    .line 1191
    if-ltz p3, :cond_1

    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage$19;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {v2}, Lcom/termux/app/ux/UxBrowserPage;->access$2100(Lcom/termux/app/ux/UxBrowserPage;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge p3, v2, :cond_1

    .line 1192
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage$19;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {v2}, Lcom/termux/app/ux/UxBrowserPage;->access$2100(Lcom/termux/app/ux/UxBrowserPage;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, p3, p2}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 1194
    :cond_1
    if-nez p4, :cond_3

    if-ltz p3, :cond_3

    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage$19;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {v2}, Lcom/termux/app/ux/UxBrowserPage;->access$2200(Lcom/termux/app/ux/UxBrowserPage;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge p3, v2, :cond_3

    .line 1195
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage$19;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {v2}, Lcom/termux/app/ux/UxBrowserPage;->access$2200(Lcom/termux/app/ux/UxBrowserPage;)Ljava/util/List;

    move-result-object v2

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    const-string v3, "\u65b0\u6807\u7b7e"

    goto :goto_1

    :cond_2
    invoke-static {p2}, Lcom/termux/app/ux/UxBrowserPage;->access$2300(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :goto_1
    invoke-interface {v2, p3, v3}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 1197
    :cond_3
    if-ltz p3, :cond_4

    .line 1198
    iget-object p3, p0, Lcom/termux/app/ux/UxBrowserPage$19;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p3}, Lcom/termux/app/ux/UxBrowserPage;->access$2400(Lcom/termux/app/ux/UxBrowserPage;)V

    .line 1201
    :cond_4
    iget-object p3, p0, Lcom/termux/app/ux/UxBrowserPage$19;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p3}, Lcom/termux/app/ux/UxBrowserPage;->access$500(Lcom/termux/app/ux/UxBrowserPage;)Lorg/mozilla/geckoview/GeckoSession;

    move-result-object p3

    if-eq p1, p3, :cond_5

    .line 1202
    return-void

    .line 1204
    :cond_5
    if-eqz p2, :cond_6

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_6

    .line 1205
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$19;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxBrowserPage;->access$2502(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;)Ljava/lang/String;

    .line 1207
    :cond_6
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$19;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->access$200(Lcom/termux/app/ux/UxBrowserPage;)V

    .line 1208
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$19;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->access$2600(Lcom/termux/app/ux/UxBrowserPage;)V

    .line 1209
    if-eqz p2, :cond_8

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_8

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_8

    .line 1210
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$19;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxBrowserPage;->access$302(Lcom/termux/app/ux/UxBrowserPage;Z)Z

    .line 1213
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$19;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    if-eqz p4, :cond_7

    iget-object p3, p0, Lcom/termux/app/ux/UxBrowserPage$19;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p3}, Lcom/termux/app/ux/UxBrowserPage;->access$1700(Lcom/termux/app/ux/UxBrowserPage;)Ljava/lang/String;

    move-result-object p3

    goto :goto_2

    :cond_7
    const-string p3, ""

    :goto_2
    invoke-static {p1, p2, p3}, Lcom/termux/app/ux/UxBrowserPage;->access$2700(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;Ljava/lang/String;)V

    .line 1215
    :cond_8
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$19;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->access$1300(Lcom/termux/app/ux/UxBrowserPage;)Z

    move-result p1

    if-eqz p1, :cond_9

    .line 1216
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$19;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->access$2800(Lcom/termux/app/ux/UxBrowserPage;)V

    .line 1218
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

    .line 1269
    if-eqz p2, :cond_0

    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$19;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->access$3200(Lcom/termux/app/ux/UxBrowserPage;)Lorg/mozilla/geckoview/GeckoView;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 1270
    nop

    .line 1271
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$19;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->access$3200(Lcom/termux/app/ux/UxBrowserPage;)Lorg/mozilla/geckoview/GeckoView;

    move-result-object p1

    new-instance v0, Lcom/termux/app/ux/UxBrowserPage$19$2;

    invoke-direct {v0, p0, p2}, Lcom/termux/app/ux/UxBrowserPage$19$2;-><init>(Lcom/termux/app/ux/UxBrowserPage$19;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoView;->post(Ljava/lang/Runnable;)Z

    .line 1277
    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method
