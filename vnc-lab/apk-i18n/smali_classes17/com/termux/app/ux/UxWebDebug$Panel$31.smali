.class Lcom/termux/app/ux/UxWebDebug$Panel$31;
.super Ljava/lang/Object;
.source "UxWebDebug.java"

# interfaces
.implements Lcom/termux/app/ux/UxWebDebug$Reply;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxWebDebug$Panel;->loadStorage()V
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

    .line 2418
    iput-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$31;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onReply(ZLjava/lang/String;)V
    .locals 2

    .line 2420
    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 2421
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$31;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxWebDebug$Panel;->access$3400(Lcom/termux/app/ux/UxWebDebug$Panel;Lorg/json/JSONObject;)V

    .line 2422
    return-void

    .line 2425
    :cond_0
    :try_start_0
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$31;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-static {p1, v1}, Lcom/termux/app/ux/UxWebDebug$Panel;->access$3400(Lcom/termux/app/ux/UxWebDebug$Panel;Lorg/json/JSONObject;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2428
    goto :goto_0

    .line 2426
    :catchall_0
    move-exception p1

    .line 2427
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Panel$31;->this$0:Lcom/termux/app/ux/UxWebDebug$Panel;

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxWebDebug$Panel;->access$3400(Lcom/termux/app/ux/UxWebDebug$Panel;Lorg/json/JSONObject;)V

    .line 2429
    :goto_0
    return-void
.end method
