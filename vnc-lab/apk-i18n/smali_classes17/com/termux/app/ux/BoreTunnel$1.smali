.class Lcom/termux/app/ux/BoreTunnel$1;
.super Ljava/lang/Object;
.source "BoreTunnel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/BoreTunnel;->readLoop(Ljava/lang/Process;)V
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

    .line 256
    iput-object p1, p0, Lcom/termux/app/ux/BoreTunnel$1;->val$p:Ljava/lang/Process;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 259
    :try_start_0
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    iget-object v2, p0, Lcom/termux/app/ux/BoreTunnel$1;->val$p:Ljava/lang/Process;

    invoke-virtual {v2}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    const-string v3, "UTF-8"

    invoke-direct {v1, v2, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 261
    :cond_0
    :goto_0
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_5

    .line 262
    invoke-static {v1}, Lcom/termux/app/ux/BoreTunnel;->access$000(Ljava/lang/String;)V

    .line 263
    const-string v2, "listening at "

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 264
    const/16 v2, 0x3a

    invoke-virtual {v1, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 265
    if-lez v2, :cond_1

    .line 267
    add-int/lit8 v2, v2, 0x1

    :try_start_1
    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-static {v1}, Lcom/termux/app/ux/BoreTunnel;->access$102(I)I

    .line 268
    const-string v1, "\u5df2\u8fde\u63a5"

    invoke-static {v1}, Lcom/termux/app/ux/BoreTunnel;->access$202(Ljava/lang/String;)Ljava/lang/String;

    .line 269
    const-string v1, ""

    invoke-static {v1}, Lcom/termux/app/ux/BoreTunnel;->access$302(Ljava/lang/String;)Ljava/lang/String;

    .line 270
    invoke-static {}, Lcom/termux/app/ux/BoreTunnel;->access$100()I

    move-result v1

    invoke-static {v1}, Lcom/termux/app/ux/BoreTunnel;->access$400(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 272
    goto :goto_1

    .line 271
    :catchall_0
    move-exception v1

    .line 274
    :cond_1
    :goto_1
    goto :goto_0

    :cond_2
    :try_start_2
    const-string v2, "port already in use"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 277
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/termux/app/ux/BoreTunnel;->access$400(I)V

    .line 278
    const-string v0, "\u7aef\u53e3\u88ab\u522b\u4eba\u5360\u4e86\uff0c\u6362\u968f\u673a\u7aef\u53e3"

    invoke-static {v0}, Lcom/termux/app/ux/BoreTunnel;->access$302(Ljava/lang/String;)Ljava/lang/String;

    .line 279
    iget-object v0, p0, Lcom/termux/app/ux/BoreTunnel$1;->val$p:Ljava/lang/Process;

    .line 280
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/termux/app/ux/BoreTunnel$1$1;

    invoke-direct {v2, p0, v0}, Lcom/termux/app/ux/BoreTunnel$1$1;-><init>(Lcom/termux/app/ux/BoreTunnel$1;Ljava/lang/Process;)V

    const-string v0, "bore-port"

    invoke-direct {v1, v2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 288
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 289
    return-void

    .line 290
    :cond_3
    const-string v2, "connected to server"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 291
    const-string v1, "\u5df2\u8fde\u63a5\u4e2d\u7ee7\uff0c\u7533\u8bf7\u7aef\u53e3\u2026"

    invoke-static {v1}, Lcom/termux/app/ux/BoreTunnel;->access$202(Ljava/lang/String;)Ljava/lang/String;

    goto :goto_0

    .line 292
    :cond_4
    const-string v2, "Error"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 293
    invoke-static {v1}, Lcom/termux/app/ux/BoreTunnel;->access$500(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/termux/app/ux/BoreTunnel;->access$302(Ljava/lang/String;)Ljava/lang/String;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    .line 297
    :cond_5
    goto :goto_2

    .line 296
    :catchall_1
    move-exception v0

    .line 298
    :goto_2
    return-void
.end method
