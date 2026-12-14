.class Lcom/termux/app/ux/FrpClient$1;
.super Ljava/lang/Object;
.source "FrpClient.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/FrpClient;->readLoop(Ljava/lang/Process;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$p:Ljava/lang/Process;


# direct methods
.method constructor <init>(Ljava/lang/Process;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 297
    iput-object p1, p0, Lcom/termux/app/ux/FrpClient$1;->val$p:Ljava/lang/Process;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 300
    :try_start_0
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    iget-object v2, p0, Lcom/termux/app/ux/FrpClient$1;->val$p:Ljava/lang/Process;

    invoke-virtual {v2}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    const-string v3, "UTF-8"

    invoke-direct {v1, v2, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 302
    :cond_0
    :goto_0
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 303
    invoke-static {v1}, Lcom/termux/app/ux/FrpClient;->access$000(Ljava/lang/String;)V

    .line 304
    const-string v2, "start proxy success"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 305
    const/4 v1, 0x1

    invoke-static {v1}, Lcom/termux/app/ux/FrpClient;->access$102(Z)Z

    .line 306
    const-string v1, "\u5df2\u8fde\u63a5"

    invoke-static {v1}, Lcom/termux/app/ux/FrpClient;->access$202(Ljava/lang/String;)Ljava/lang/String;

    .line 307
    const-string v1, ""

    invoke-static {v1}, Lcom/termux/app/ux/FrpClient;->access$302(Ljava/lang/String;)Ljava/lang/String;

    goto :goto_0

    .line 308
    :cond_1
    const-string v2, "login to server success"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 309
    const-string v1, "\u5df2\u767b\u5f55\uff0c\u5efa\u7acb\u96a7\u9053\u2026"

    invoke-static {v1}, Lcom/termux/app/ux/FrpClient;->access$202(Ljava/lang/String;)Ljava/lang/String;

    goto :goto_0

    .line 310
    :cond_2
    const-string v2, "login to server failed"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 311
    const-string v2, "\u767b\u5f55\u88ab\u62d2\u7edd"

    invoke-static {v2}, Lcom/termux/app/ux/FrpClient;->access$202(Ljava/lang/String;)Ljava/lang/String;

    .line 312
    invoke-static {v1}, Lcom/termux/app/ux/FrpClient;->access$400(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/termux/app/ux/FrpClient;->access$302(Ljava/lang/String;)Ljava/lang/String;

    goto :goto_0

    .line 313
    :cond_3
    const-string v2, "connect to server error"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 314
    const-string v2, "\u65e0\u6cd5\u8fde\u63a5\u670d\u52a1\u5668"

    invoke-static {v2}, Lcom/termux/app/ux/FrpClient;->access$202(Ljava/lang/String;)Ljava/lang/String;

    .line 315
    invoke-static {v1}, Lcom/termux/app/ux/FrpClient;->access$400(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/termux/app/ux/FrpClient;->access$302(Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 319
    :cond_4
    goto :goto_1

    .line 318
    :catchall_0
    move-exception v0

    .line 320
    :goto_1
    return-void
.end method
