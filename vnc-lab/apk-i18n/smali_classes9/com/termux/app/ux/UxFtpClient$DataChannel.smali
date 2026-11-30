.class final Lcom/termux/app/ux/UxFtpClient$DataChannel;
.super Ljava/lang/Object;
.source "UxFtpClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/UxFtpClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "DataChannel"
.end annotation


# instance fields
.field input:Ljava/io/InputStream;

.field output:Ljava/io/OutputStream;

.field socket:Ljava/net/Socket;

.field final synthetic this$0:Lcom/termux/app/ux/UxFtpClient;


# direct methods
.method private constructor <init>(Lcom/termux/app/ux/UxFtpClient;)V
    .locals 0

    .line 382
    iput-object p1, p0, Lcom/termux/app/ux/UxFtpClient$DataChannel;->this$0:Lcom/termux/app/ux/UxFtpClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/termux/app/ux/UxFtpClient;Lcom/termux/app/ux/UxFtpClient$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/termux/app/ux/UxFtpClient;
    .param p2, "x1"    # Lcom/termux/app/ux/UxFtpClient$1;

    .line 382
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxFtpClient$DataChannel;-><init>(Lcom/termux/app/ux/UxFtpClient;)V

    return-void
.end method


# virtual methods
.method close()V
    .locals 1

    .line 402
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpClient$DataChannel;->output:Ljava/io/OutputStream;

    invoke-static {v0}, Lcom/termux/app/ux/UxFtpClient;->access$200(Ljava/io/Closeable;)V

    .line 403
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpClient$DataChannel;->input:Ljava/io/InputStream;

    invoke-static {v0}, Lcom/termux/app/ux/UxFtpClient;->access$200(Ljava/io/Closeable;)V

    .line 404
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpClient$DataChannel;->socket:Ljava/net/Socket;

    invoke-static {v0}, Lcom/termux/app/ux/UxFtpClient;->access$200(Ljava/io/Closeable;)V

    .line 405
    return-void
.end method

.method closeOutput()V
    .locals 1

    .line 419
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpClient$DataChannel;->output:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 422
    goto :goto_0

    .line 420
    :catch_0
    move-exception v0

    .line 424
    :goto_0
    :try_start_1
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpClient$DataChannel;->socket:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->shutdownOutput()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 427
    goto :goto_1

    .line 425
    :catch_1
    move-exception v0

    .line 428
    :goto_1
    return-void
.end method

.method closeSocketOnly()V
    .locals 1

    .line 409
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpClient$DataChannel;->socket:Ljava/net/Socket;

    invoke-static {v0}, Lcom/termux/app/ux/UxFtpClient;->access$200(Ljava/io/Closeable;)V

    .line 410
    return-void
.end method

.method discard()V
    .locals 1

    .line 432
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpClient$DataChannel;->socket:Ljava/net/Socket;

    invoke-static {v0}, Lcom/termux/app/ux/UxFtpClient;->access$200(Ljava/io/Closeable;)V

    .line 433
    return-void
.end method

.method startTls()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 394
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpClient$DataChannel;->this$0:Lcom/termux/app/ux/UxFtpClient;

    invoke-static {v0}, Lcom/termux/app/ux/UxFtpClient;->access$000(Lcom/termux/app/ux/UxFtpClient;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 395
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpClient$DataChannel;->this$0:Lcom/termux/app/ux/UxFtpClient;

    iget-object v1, p0, Lcom/termux/app/ux/UxFtpClient$DataChannel;->socket:Ljava/net/Socket;

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxFtpClient;->access$100(Lcom/termux/app/ux/UxFtpClient;Ljava/net/Socket;)Ljava/net/Socket;

    move-result-object v0

    .line 396
    .local v0, "secure":Ljava/net/Socket;
    iput-object v0, p0, Lcom/termux/app/ux/UxFtpClient$DataChannel;->socket:Ljava/net/Socket;

    .line 397
    new-instance v1, Ljava/io/BufferedInputStream;

    invoke-virtual {v0}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    const/high16 v3, 0x10000

    invoke-direct {v1, v2, v3}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    iput-object v1, p0, Lcom/termux/app/ux/UxFtpClient$DataChannel;->input:Ljava/io/InputStream;

    .line 398
    new-instance v1, Ljava/io/BufferedOutputStream;

    invoke-virtual {v0}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v2

    invoke-direct {v1, v2, v3}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V

    iput-object v1, p0, Lcom/termux/app/ux/UxFtpClient$DataChannel;->output:Ljava/io/OutputStream;

    .line 399
    return-void
.end method
