.class Lcom/termux/app/ux/UxWebDebug$4;
.super Ljava/lang/Object;
.source "UxWebDebug.java"

# interfaces
.implements Lorg/mozilla/geckoview/WebExtension$PortDelegate;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxWebDebug;->handleConnect(Lorg/mozilla/geckoview/WebExtension$Port;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ch:Lcom/termux/app/ux/UxWebDebug$Channel;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxWebDebug$Channel;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 250
    iput-object p1, p0, Lcom/termux/app/ux/UxWebDebug$4;->val$ch:Lcom/termux/app/ux/UxWebDebug$Channel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDisconnect(Lorg/mozilla/geckoview/WebExtension$Port;)V
    .locals 3

    .line 258
    invoke-static {}, Lcom/termux/app/ux/UxWebDebug;->access$500()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 259
    :try_start_0
    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$4;->val$ch:Lcom/termux/app/ux/UxWebDebug$Channel;

    iget-object v1, v1, Lcom/termux/app/ux/UxWebDebug$Channel;->port:Lorg/mozilla/geckoview/WebExtension$Port;

    if-ne v1, p1, :cond_0

    .line 260
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$4;->val$ch:Lcom/termux/app/ux/UxWebDebug$Channel;

    const/4 v1, 0x0

    iput-object v1, p1, Lcom/termux/app/ux/UxWebDebug$Channel;->port:Lorg/mozilla/geckoview/WebExtension$Port;

    .line 262
    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 263
    const-string p1, "UXWEBDEBUG"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "disconnect "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$4;->val$ch:Lcom/termux/app/ux/UxWebDebug$Channel;

    iget-object v1, v1, Lcom/termux/app/ux/UxWebDebug$Channel;->url:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 264
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$4;->val$ch:Lcom/termux/app/ux/UxWebDebug$Channel;

    new-instance v0, Lcom/termux/app/ux/UxWebDebug$Entry;

    const-string v1, "system"

    const-string v2, "\u8c03\u8bd5\u901a\u9053\u5df2\u65ad\u5f00\uff08\u9875\u9762\u8df3\u8f6c\u6216\u5173\u95ed\uff09"

    invoke-direct {v0, v1, v2}, Lcom/termux/app/ux/UxWebDebug$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Lcom/termux/app/ux/UxWebDebug;->access$600(Lcom/termux/app/ux/UxWebDebug$Channel;Lcom/termux/app/ux/UxWebDebug$Entry;Z)V

    .line 265
    return-void

    .line 262
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public onPortMessage(Ljava/lang/Object;Lorg/mozilla/geckoview/WebExtension$Port;)V
    .locals 0

    .line 253
    iget-object p2, p0, Lcom/termux/app/ux/UxWebDebug$4;->val$ch:Lcom/termux/app/ux/UxWebDebug$Channel;

    invoke-static {p2, p1}, Lcom/termux/app/ux/UxWebDebug;->access$400(Lcom/termux/app/ux/UxWebDebug$Channel;Ljava/lang/Object;)V

    .line 254
    return-void
.end method
