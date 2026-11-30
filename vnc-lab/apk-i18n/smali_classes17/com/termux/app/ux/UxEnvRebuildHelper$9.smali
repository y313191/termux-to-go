.class Lcom/termux/app/ux/UxEnvRebuildHelper$9;
.super Ljava/lang/Object;
.source "UxEnvRebuildHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxEnvRebuildHelper;->execute(Landroid/app/Activity;Lcom/termux/app/ux/UxEnvRebuildHelper$Task;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$task:Lcom/termux/app/ux/UxEnvRebuildHelper$Task;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxEnvRebuildHelper$Task;Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 445
    iput-object p1, p0, Lcom/termux/app/ux/UxEnvRebuildHelper$9;->val$task:Lcom/termux/app/ux/UxEnvRebuildHelper$Task;

    iput-object p2, p0, Lcom/termux/app/ux/UxEnvRebuildHelper$9;->val$act:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 449
    const-string v0, "UxEnvRebuild"

    :try_start_0
    iget-object v1, p0, Lcom/termux/app/ux/UxEnvRebuildHelper$9;->val$task:Lcom/termux/app/ux/UxEnvRebuildHelper$Task;

    iget-object v2, p0, Lcom/termux/app/ux/UxEnvRebuildHelper$9;->val$act:Landroid/app/Activity;

    invoke-interface {v1, v2}, Lcom/termux/app/ux/UxEnvRebuildHelper$Task;->work(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v1

    .line 450
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "work done: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 464
    nop

    .line 465
    iget-object v0, p0, Lcom/termux/app/ux/UxEnvRebuildHelper$9;->val$act:Landroid/app/Activity;

    new-instance v2, Lcom/termux/app/ux/UxEnvRebuildHelper$9$2;

    invoke-direct {v2, p0, v1}, Lcom/termux/app/ux/UxEnvRebuildHelper$9$2;-><init>(Lcom/termux/app/ux/UxEnvRebuildHelper$9;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 484
    return-void

    .line 451
    :catchall_0
    move-exception v1

    .line 452
    const-string v2, "work failed"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 453
    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 454
    iget-object v1, p0, Lcom/termux/app/ux/UxEnvRebuildHelper$9;->val$act:Landroid/app/Activity;

    new-instance v2, Lcom/termux/app/ux/UxEnvRebuildHelper$9$1;

    invoke-direct {v2, p0, v0}, Lcom/termux/app/ux/UxEnvRebuildHelper$9$1;-><init>(Lcom/termux/app/ux/UxEnvRebuildHelper$9;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 463
    return-void
.end method
