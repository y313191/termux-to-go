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

    .line 305
    iput-object p1, p0, Lcom/termux/app/ux/BoreTunnel$2;->val$p:Ljava/lang/Process;

    iput-object p2, p0, Lcom/termux/app/ux/BoreTunnel$2;->val$c:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 308
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/BoreTunnel$2;->val$p:Ljava/lang/Process;

    invoke-virtual {v0}, Ljava/lang/Process;->waitFor()I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 310
    goto :goto_0

    .line 309
    :catchall_0
    move-exception v0

    .line 311
    :goto_0
    const-class v0, Lcom/termux/app/ux/BoreTunnel;

    monitor-enter v0

    .line 312
    :try_start_1
    invoke-static {}, Lcom/termux/app/ux/BoreTunnel;->access$600()Ljava/lang/Process;

    move-result-object v1

    iget-object v2, p0, Lcom/termux/app/ux/BoreTunnel$2;->val$p:Ljava/lang/Process;

    if-ne v1, v2, :cond_0

    .line 313
    const/4 v1, 0x0

    invoke-static {v1}, Lcom/termux/app/ux/BoreTunnel;->access$602(Ljava/lang/Process;)Ljava/lang/Process;

    .line 315
    :cond_0
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 316
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/termux/app/ux/BoreTunnel;->access$102(I)I

    .line 317
    invoke-static {}, Lcom/termux/app/ux/BoreTunnel;->access$700()Z

    move-result v0

    if-nez v0, :cond_1

    .line 318
    return-void

    .line 320
    :cond_1
    const-string v0, "\u5df2\u65ad\u5f00\uff0c\u91cd\u8fde\u4e2d\u2026"

    invoke-static {v0}, Lcom/termux/app/ux/BoreTunnel;->access$202(Ljava/lang/String;)Ljava/lang/String;

    .line 322
    const-wide/16 v0, 0xbb8

    :try_start_2
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_0

    .line 325
    nop

    .line 326
    invoke-static {}, Lcom/termux/app/ux/BoreTunnel;->access$700()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/termux/app/ux/BoreTunnel;->access$600()Ljava/lang/Process;

    move-result-object v0

    if-nez v0, :cond_2

    .line 327
    iget-object v0, p0, Lcom/termux/app/ux/BoreTunnel$2;->val$c:Landroid/content/Context;

    invoke-static {v0}, Lcom/termux/app/ux/BoreTunnel;->start(Landroid/content/Context;)Z

    .line 329
    :cond_2
    return-void

    .line 323
    :catch_0
    move-exception v0

    .line 324
    return-void

    .line 315
    :catchall_1
    move-exception v1

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v1
.end method
