.class Lcom/termux/app/ux/BoreTunnel$2;
.super Ljava/lang/Object;
.source "BoreTunnel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/BoreTunnel;->watch(Ljava/lang/Process;Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$c:Landroid/content/Context;

.field final synthetic val$p:Ljava/lang/Process;


# direct methods
.method constructor <init>(Ljava/lang/Process;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 341
    iput-object p1, p0, Lcom/termux/app/ux/BoreTunnel$2;->val$p:Ljava/lang/Process;

    iput-object p2, p0, Lcom/termux/app/ux/BoreTunnel$2;->val$c:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 344
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/BoreTunnel$2;->val$p:Ljava/lang/Process;

    invoke-virtual {v0}, Ljava/lang/Process;->waitFor()I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 346
    goto :goto_0

    .line 345
    :catchall_0
    move-exception v0

    .line 347
    :goto_0
    const-class v0, Lcom/termux/app/ux/BoreTunnel;

    monitor-enter v0

    .line 348
    :try_start_1
    invoke-static {}, Lcom/termux/app/ux/BoreTunnel;->access$800()Ljava/lang/Process;

    move-result-object v1

    iget-object v2, p0, Lcom/termux/app/ux/BoreTunnel$2;->val$p:Ljava/lang/Process;

    if-ne v1, v2, :cond_0

    .line 349
    const/4 v1, 0x0

    invoke-static {v1}, Lcom/termux/app/ux/BoreTunnel;->access$802(Ljava/lang/Process;)Ljava/lang/Process;

    .line 351
    :cond_0
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 352
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/termux/app/ux/BoreTunnel;->access$102(I)I

    .line 353
    invoke-static {}, Lcom/termux/app/ux/BoreTunnel;->access$900()Z

    move-result v0

    if-nez v0, :cond_1

    .line 354
    return-void

    .line 356
    :cond_1
    invoke-static {}, Lcom/termux/app/ux/BoreTunnel;->access$400()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "\u8fde\u63a5\u5931\u8d25\uff0c\u81ea\u52a8\u91cd\u8bd5\u4e2d\u2026"

    goto :goto_1

    :cond_2
    const-string v0, "\u5df2\u65ad\u5f00\uff0c\u91cd\u8fde\u4e2d\u2026"

    :goto_1
    invoke-static {v0}, Lcom/termux/app/ux/BoreTunnel;->access$202(Ljava/lang/String;)Ljava/lang/String;

    .line 358
    const-wide/16 v0, 0xbb8

    :try_start_2
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_0

    .line 361
    nop

    .line 362
    invoke-static {}, Lcom/termux/app/ux/BoreTunnel;->access$900()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 363
    const-class v0, Lcom/termux/app/ux/BoreTunnel;

    monitor-enter v0

    .line 364
    :try_start_3
    invoke-static {}, Lcom/termux/app/ux/BoreTunnel;->access$900()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-static {}, Lcom/termux/app/ux/BoreTunnel;->access$800()Ljava/lang/Process;

    move-result-object v1

    if-nez v1, :cond_3

    .line 365
    iget-object v1, p0, Lcom/termux/app/ux/BoreTunnel$2;->val$c:Landroid/content/Context;

    invoke-static {v1}, Lcom/termux/app/ux/BoreTunnel;->access$1000(Landroid/content/Context;)Z

    .line 367
    :cond_3
    monitor-exit v0

    goto :goto_2

    :catchall_1
    move-exception v1

    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v1

    .line 369
    :cond_4
    :goto_2
    return-void

    .line 359
    :catch_0
    move-exception v0

    .line 360
    return-void

    .line 351
    :catchall_2
    move-exception v1

    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    throw v1
.end method
