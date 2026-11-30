.class Lcom/termux/app/ux/UxLinuxActivity$11;
.super Ljava/lang/Object;
.source "UxLinuxActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxLinuxActivity;->startInstall(ZZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxLinuxActivity;

.field final synthetic val$configOnly:Z

.field final synthetic val$d:Ljava/lang/String;

.field final synthetic val$force:Z

.field final synthetic val$lock:Ljava/lang/Object;

.field final synthetic val$s:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 622
    iput-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$11;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    iput-object p2, p0, Lcom/termux/app/ux/UxLinuxActivity$11;->val$d:Ljava/lang/String;

    iput-object p3, p0, Lcom/termux/app/ux/UxLinuxActivity$11;->val$s:Ljava/lang/String;

    iput-boolean p4, p0, Lcom/termux/app/ux/UxLinuxActivity$11;->val$configOnly:Z

    iput-boolean p5, p0, Lcom/termux/app/ux/UxLinuxActivity$11;->val$force:Z

    iput-object p6, p0, Lcom/termux/app/ux/UxLinuxActivity$11;->val$lock:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 625
    nop

    .line 627
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$11;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$2800(Lcom/termux/app/ux/UxLinuxActivity;)Ljava/io/File;

    move-result-object v0

    .line 628
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/termux/app/ux/UxLinuxActivity$11;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v2}, Lcom/termux/app/ux/UxLinuxActivity;->access$1400(Lcom/termux/app/ux/UxLinuxActivity;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/bin/bash"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 629
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 633
    const-string v3, "/system/bin/setsid"

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 634
    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 635
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 636
    const-string v0, "--distro"

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 637
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$11;->val$d:Ljava/lang/String;

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 638
    const-string v0, "--suite"

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 639
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$11;->val$s:Ljava/lang/String;

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 640
    iget-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity$11;->val$configOnly:Z

    if-eqz v0, :cond_0

    .line 642
    const-string v0, "--config-only"

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 643
    :cond_0
    iget-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity$11;->val$force:Z

    if-eqz v0, :cond_1

    .line 644
    const-string v0, "--force"

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 646
    :cond_1
    :goto_0
    new-instance v0, Ljava/lang/ProcessBuilder;

    invoke-direct {v0, v2}, Ljava/lang/ProcessBuilder;-><init>(Ljava/util/List;)V

    .line 647
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/termux/app/ux/UxLinuxActivity$11;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v2}, Lcom/termux/app/ux/UxLinuxActivity;->access$2900(Lcom/termux/app/ux/UxLinuxActivity;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/ProcessBuilder;->directory(Ljava/io/File;)Ljava/lang/ProcessBuilder;

    .line 648
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    .line 649
    invoke-virtual {v0}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v0

    .line 650
    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity$11;->val$lock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 651
    :try_start_1
    iget-object v2, p0, Lcom/termux/app/ux/UxLinuxActivity$11;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v2}, Lcom/termux/app/ux/UxLinuxActivity;->access$3000(Lcom/termux/app/ux/UxLinuxActivity;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 652
    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V

    .line 654
    :cond_2
    iget-object v2, p0, Lcom/termux/app/ux/UxLinuxActivity$11;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v2, v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$102(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/Process;)Ljava/lang/Process;

    .line 655
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 656
    :try_start_2
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    .line 657
    invoke-virtual {v0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    const/16 v3, 0x1000

    invoke-direct {v1, v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    .line 659
    :goto_1
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 660
    iget-object v3, p0, Lcom/termux/app/ux/UxLinuxActivity$11;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v3, v2}, Lcom/termux/app/ux/UxLinuxActivity;->access$3100(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)V

    goto :goto_1

    .line 662
    :cond_3
    invoke-virtual {v0}, Ljava/lang/Process;->waitFor()I

    move-result v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 666
    nop

    .line 667
    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity$11;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v1}, Lcom/termux/app/ux/UxLinuxActivity;->access$2300(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/termux/app/ux/UxLinuxActivity$11$1;

    invoke-direct {v2, p0, v0}, Lcom/termux/app/ux/UxLinuxActivity$11$1;-><init>(Lcom/termux/app/ux/UxLinuxActivity$11;I)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_2

    .line 655
    :catchall_0
    move-exception v0

    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 663
    :catchall_1
    move-exception v0

    .line 664
    const/4 v1, -0x1

    :try_start_5
    iget-object v2, p0, Lcom/termux/app/ux/UxLinuxActivity$11;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "! "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ": "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$3200(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 666
    nop

    .line 667
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$11;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$2300(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v2, Lcom/termux/app/ux/UxLinuxActivity$11$1;

    invoke-direct {v2, p0, v1}, Lcom/termux/app/ux/UxLinuxActivity$11$1;-><init>(Lcom/termux/app/ux/UxLinuxActivity$11;I)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 673
    :goto_2
    nop

    .line 674
    return-void

    .line 666
    :catchall_2
    move-exception v0

    .line 667
    iget-object v2, p0, Lcom/termux/app/ux/UxLinuxActivity$11;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v2}, Lcom/termux/app/ux/UxLinuxActivity;->access$2300(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lcom/termux/app/ux/UxLinuxActivity$11$1;

    invoke-direct {v3, p0, v1}, Lcom/termux/app/ux/UxLinuxActivity$11$1;-><init>(Lcom/termux/app/ux/UxLinuxActivity$11;I)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 673
    throw v0
.end method
