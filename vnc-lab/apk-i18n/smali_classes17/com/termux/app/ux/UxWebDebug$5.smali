.class Lcom/termux/app/ux/UxWebDebug$5;
.super Ljava/lang/Object;
.source "UxWebDebug.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxWebDebug;->handlePortMessage(Lcom/termux/app/ux/UxWebDebug$Channel;Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$fcb:Lcom/termux/app/ux/UxWebDebug$Reply;

.field final synthetic val$ok:Z

.field final synthetic val$value:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxWebDebug$Reply;ZLjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 331
    iput-object p1, p0, Lcom/termux/app/ux/UxWebDebug$5;->val$fcb:Lcom/termux/app/ux/UxWebDebug$Reply;

    iput-boolean p2, p0, Lcom/termux/app/ux/UxWebDebug$5;->val$ok:Z

    iput-object p3, p0, Lcom/termux/app/ux/UxWebDebug$5;->val$value:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 334
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxWebDebug$5;->val$fcb:Lcom/termux/app/ux/UxWebDebug$Reply;

    iget-boolean v1, p0, Lcom/termux/app/ux/UxWebDebug$5;->val$ok:Z

    iget-object v2, p0, Lcom/termux/app/ux/UxWebDebug$5;->val$value:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Lcom/termux/app/ux/UxWebDebug$Reply;->onReply(ZLjava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 337
    goto :goto_0

    .line 335
    :catchall_0
    move-exception v0

    .line 336
    const-string v1, "UXWEBDEBUG"

    const-string v2, "reply err"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 338
    :goto_0
    return-void
.end method
