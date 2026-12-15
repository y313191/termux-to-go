.class Lcom/termux/app/ux/UxWebDebug$Panel$23;
.super Ljava/lang/Object;
.source "UxWebDebug.java"

# interfaces
.implements Lcom/termux/app/ux/UxWebDebug$Reply;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxWebDebug$Panel;->requestNetRefresh()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxWebDebug$Panel;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxWebDebug$Panel;)V
    .locals 0

    .line 2010
    iput-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$23;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onReply(ZLjava/lang/String;)V
    .locals 2

    .line 2012
    if-nez p1, :cond_0

    .line 2013
    return-void

    .line 2016
    :cond_0
    :try_start_0
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 2017
    const-string p2, "entries"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    .line 2018
    if-eqz p1, :cond_4

    .line 2019
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 2020
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v0, v1, :cond_2

    const/16 v1, 0xc8

    if-ge v0, v1, :cond_2

    .line 2021
    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    .line 2022
    if-eqz v1, :cond_1

    .line 2023
    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2020
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 2026
    :cond_2
    invoke-static {}, Lcom/termux/app/ux/UxWebDebug;->access$500()Ljava/lang/Object;

    move-result-object p1

    monitor-enter p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 2027
    :try_start_1
    invoke-static {}, Lcom/termux/app/ux/UxWebDebug;->access$2600()Ljava/util/IdentityHashMap;

    move-result-object v0

    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$23;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    iget-object v1, v1, Lcom/termux/app/ux/UxWebDebug$Panel;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0, v1}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/termux/app/ux/UxWebDebug$Channel;

    .line 2028
    if-eqz v0, :cond_3

    .line 2029
    iget-object v1, v0, Lcom/termux/app/ux/UxWebDebug$Channel;->net:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 2030
    iget-object v0, v0, Lcom/termux/app/ux/UxWebDebug$Channel;->net:Ljava/util/ArrayList;

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 2032
    :cond_3
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2033
    :try_start_2
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$23;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    invoke-static {p1}, Lcom/termux/app/ux/UxWebDebug$Panel;->access$2700(Lcom/termux/app/ux/UxWebDebug$Panel;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_1

    .line 2032
    :catchall_0
    move-exception p2

    :try_start_3
    monitor-exit p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw p2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 2036
    :cond_4
    :goto_1
    goto :goto_2

    .line 2035
    :catchall_1
    move-exception p1

    .line 2037
    :goto_2
    return-void
.end method
