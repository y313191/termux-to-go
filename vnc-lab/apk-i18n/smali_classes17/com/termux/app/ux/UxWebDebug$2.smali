.class Lcom/termux/app/ux/UxWebDebug$2;
.super Ljava/lang/Object;
.source "UxWebDebug.java"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$Consumer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxWebDebug;->install(Lorg/mozilla/geckoview/GeckoRuntime;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lorg/mozilla/geckoview/GeckoResult$Consumer<",
        "Lorg/mozilla/geckoview/WebExtension;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 137
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic accept(Ljava/lang/Object;)V
    .locals 0

    .line 137
    check-cast p1, Lorg/mozilla/geckoview/WebExtension;

    invoke-virtual {p0, p1}, Lcom/termux/app/ux/UxWebDebug$2;->accept(Lorg/mozilla/geckoview/WebExtension;)V

    return-void
.end method

.method public accept(Lorg/mozilla/geckoview/WebExtension;)V
    .locals 3

    .line 139
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "installed "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p1, Lorg/mozilla/geckoview/WebExtension;->location:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UXWEBDEBUG"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 140
    invoke-static {p1}, Lcom/termux/app/ux/UxWebDebug;->access$102(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/WebExtension;

    .line 143
    :try_start_0
    invoke-static {}, Lcom/termux/app/ux/UxWebDebug;->access$200()Lorg/mozilla/geckoview/WebExtension$MessageDelegate;

    move-result-object v0

    const-string v2, "webdebug"

    invoke-virtual {p1, v0, v2}, Lorg/mozilla/geckoview/WebExtension;->setMessageDelegate(Lorg/mozilla/geckoview/WebExtension$MessageDelegate;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 146
    goto :goto_0

    .line 144
    :catchall_0
    move-exception p1

    .line 145
    const-string v0, "delegate err"

    invoke-static {v1, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 147
    :goto_0
    invoke-static {}, Lcom/termux/app/ux/UxWebDebug;->access$300()V

    .line 148
    return-void
.end method
