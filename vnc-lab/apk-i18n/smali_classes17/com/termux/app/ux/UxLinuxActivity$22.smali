.class Lcom/termux/app/ux/UxLinuxActivity$22;
.super Ljava/lang/Object;
.source "UxLinuxActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxLinuxActivity;->startDesktopServe()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxLinuxActivity;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxLinuxActivity;)V
    .locals 0

    .line 1449
    iput-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$22;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 1452
    nop

    .line 1456
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity$22;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v1}, Lcom/termux/app/ux/UxLinuxActivity;->access$5300(Lcom/termux/app/ux/UxLinuxActivity;)Z

    .line 1457
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/termux/app/ux/UxLinuxActivity$22;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v2}, Lcom/termux/app/ux/UxLinuxActivity;->access$4400(Lcom/termux/app/ux/UxLinuxActivity;)Ljava/lang/String;

    move-result-object v2

    const-string v3, ".suroot/desktop-serve.sh"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 1461
    new-instance v2, Ljava/lang/ProcessBuilder;

    const-string v3, "/system/bin/setsid"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcom/termux/app/ux/UxLinuxActivity$22;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    .line 1462
    invoke-static {v5}, Lcom/termux/app/ux/UxLinuxActivity;->access$2600(Lcom/termux/app/ux/UxLinuxActivity;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/bin/bash"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v3, v4, v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    .line 1463
    new-instance v1, Ljava/io/File;

    iget-object v3, p0, Lcom/termux/app/ux/UxLinuxActivity$22;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v3}, Lcom/termux/app/ux/UxLinuxActivity;->access$4400(Lcom/termux/app/ux/UxLinuxActivity;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/ProcessBuilder;->directory(Ljava/io/File;)Ljava/lang/ProcessBuilder;

    .line 1464
    const/4 v1, 0x1

    invoke-virtual {v2, v1}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    .line 1465
    invoke-virtual {v2}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    .line 1466
    const/4 v2, 0x0

    :goto_0
    const/16 v3, 0x1e

    if-ge v2, v3, :cond_1

    .line 1467
    const-wide/16 v3, 0x1f4

    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1469
    :try_start_1
    iget-object v3, p0, Lcom/termux/app/ux/UxLinuxActivity$22;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v3}, Lcom/termux/app/ux/UxLinuxActivity;->access$5300(Lcom/termux/app/ux/UxLinuxActivity;)Z

    move-result v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v3, :cond_0

    .line 1470
    nop

    .line 1471
    const/4 v0, 0x1

    goto :goto_2

    .line 1474
    :cond_0
    goto :goto_1

    .line 1473
    :catchall_0
    move-exception v3

    .line 1466
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1478
    :cond_1
    :goto_2
    goto :goto_3

    .line 1476
    :catchall_1
    move-exception v1

    .line 1477
    iget-object v2, p0, Lcom/termux/app/ux/UxLinuxActivity$22;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "! "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ": "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/termux/app/ux/UxLinuxActivity;->access$4700(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)V

    .line 1479
    :goto_3
    nop

    .line 1480
    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity$22;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v1}, Lcom/termux/app/ux/UxLinuxActivity;->access$3500(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/termux/app/ux/UxLinuxActivity$22$1;

    invoke-direct {v2, p0, v0}, Lcom/termux/app/ux/UxLinuxActivity$22$1;-><init>(Lcom/termux/app/ux/UxLinuxActivity$22;Z)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1505
    return-void
.end method
