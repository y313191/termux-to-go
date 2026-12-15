.class Lcom/termux/app/ux/UxWebDebug$Panel$28;
.super Ljava/lang/Object;
.source "UxWebDebug.java"

# interfaces
.implements Lcom/termux/app/ux/UxWebDebug$Reply;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxWebDebug$Panel;->loadSources()V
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

    .line 2281
    iput-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$28;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onReply(ZLjava/lang/String;)V
    .locals 2

    .line 2283
    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 2284
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$28;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxWebDebug$Panel;->access$3200(Lcom/termux/app/ux/UxWebDebug$Panel;Lorg/json/JSONArray;)V

    .line 2285
    return-void

    .line 2288
    :cond_0
    :try_start_0
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$28;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p2, "items"

    invoke-virtual {v1, p2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxWebDebug$Panel;->access$3200(Lcom/termux/app/ux/UxWebDebug$Panel;Lorg/json/JSONArray;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2291
    goto :goto_0

    .line 2289
    :catchall_0
    move-exception p1

    .line 2290
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$28;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxWebDebug$Panel;->access$3200(Lcom/termux/app/ux/UxWebDebug$Panel;Lorg/json/JSONArray;)V

    .line 2292
    :goto_0
    return-void
.end method
