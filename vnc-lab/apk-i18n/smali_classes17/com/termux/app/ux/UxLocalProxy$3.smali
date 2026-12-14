.class Lcom/termux/app/ux/UxLocalProxy$3;
.super Ljava/lang/Object;
.source "UxLocalProxy.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxLocalProxy;->pump(Ljava/net/Socket;Ljava/net/Socket;)Ljava/lang/Thread;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxLocalProxy;

.field final synthetic val$from:Ljava/net/Socket;

.field final synthetic val$to:Ljava/net/Socket;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxLocalProxy;Ljava/net/Socket;Ljava/net/Socket;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 401
    iput-object p1, p0, Lcom/termux/app/ux/UxLocalProxy$3;->this$0:Lcom/termux/app/ux/UxLocalProxy;

    iput-object p2, p0, Lcom/termux/app/ux/UxLocalProxy$3;->val$from:Ljava/net/Socket;

    iput-object p3, p0, Lcom/termux/app/ux/UxLocalProxy$3;->val$to:Ljava/net/Socket;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 405
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxLocalProxy$3;->val$from:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    .line 406
    iget-object v1, p0, Lcom/termux/app/ux/UxLocalProxy$3;->val$to:Ljava/net/Socket;

    invoke-virtual {v1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    .line 407
    const/16 v2, 0x4000

    new-array v2, v2, [B

    .line 409
    :goto_0
    invoke-virtual {v0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_0

    .line 410
    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4, v3}, Ljava/io/OutputStream;->write([BII)V

    .line 411
    invoke-virtual {v1}, Ljava/io/OutputStream;->flush()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 413
    :catchall_0
    move-exception v0

    .line 415
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxLocalProxy$3;->val$from:Ljava/net/Socket;

    invoke-static {v0}, Lcom/termux/app/ux/UxLocalProxy;->access$200(Ljava/net/Socket;)V

    .line 416
    iget-object v0, p0, Lcom/termux/app/ux/UxLocalProxy$3;->val$to:Ljava/net/Socket;

    invoke-static {v0}, Lcom/termux/app/ux/UxLocalProxy;->access$200(Ljava/net/Socket;)V

    .line 417
    nop

    .line 418
    return-void
.end method
