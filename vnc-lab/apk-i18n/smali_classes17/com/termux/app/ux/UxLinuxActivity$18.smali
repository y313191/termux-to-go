.class Lcom/termux/app/ux/UxLinuxActivity$18;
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

    .line 1184
    iput-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$18;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 11

    .line 1187
    nop

    .line 1191
    const/4 v1, 0x0

    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$18;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$4700(Lcom/termux/app/ux/UxLinuxActivity;)Z

    .line 1192
    new-instance v0, Ljava/io/File;

    iget-object v2, p0, Lcom/termux/app/ux/UxLinuxActivity$18;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v2}, Lcom/termux/app/ux/UxLinuxActivity;->access$3800(Lcom/termux/app/ux/UxLinuxActivity;)Ljava/lang/String;

    move-result-object v2

    const-string v3, ".suroot/desktop-serve.sh"

    invoke-direct {v0, v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 1193
    invoke-static {}, Lcom/termux/app/TermuxService;->getInstance()Lcom/termux/app/TermuxService;

    move-result-object v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1194
    const-string v2, "/bin/bash"

    const/4 v3, 0x1

    if-eqz v4, :cond_0

    .line 1195
    :try_start_1
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, p0, Lcom/termux/app/ux/UxLinuxActivity$18;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v6}, Lcom/termux/app/ux/UxLinuxActivity;->access$2300(Lcom/termux/app/ux/UxLinuxActivity;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1196
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v6

    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$18;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$3800(Lcom/termux/app/ux/UxLinuxActivity;)Ljava/lang/String;

    move-result-object v8

    const-string v10, "XFCE \u684c\u9762"

    .line 1195
    const/4 v7, 0x0

    const/4 v9, 0x0

    invoke-virtual/range {v4 .. v10}, Lcom/termux/app/TermuxService;->createTermuxSession(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)Lcom/termux/shared/termux/shell/command/runner/terminal/TermuxSession;

    goto :goto_0

    .line 1199
    :cond_0
    new-instance v4, Ljava/lang/ProcessBuilder;

    const-string v5, "/system/bin/setsid"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, p0, Lcom/termux/app/ux/UxLinuxActivity$18;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    .line 1200
    invoke-static {v7}, Lcom/termux/app/ux/UxLinuxActivity;->access$2300(Lcom/termux/app/ux/UxLinuxActivity;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v5, v2, v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-direct {v4, v0}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    .line 1201
    new-instance v0, Ljava/io/File;

    iget-object v2, p0, Lcom/termux/app/ux/UxLinuxActivity$18;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v2}, Lcom/termux/app/ux/UxLinuxActivity;->access$3800(Lcom/termux/app/ux/UxLinuxActivity;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/ProcessBuilder;->directory(Ljava/io/File;)Ljava/lang/ProcessBuilder;

    .line 1202
    invoke-virtual {v4, v3}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    .line 1203
    invoke-virtual {v4}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    .line 1205
    :goto_0
    const/4 v2, 0x0

    :goto_1
    const/16 v0, 0x1e

    if-ge v2, v0, :cond_2

    .line 1206
    const-wide/16 v4, 0x1f4

    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1208
    :try_start_2
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$18;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$4700(Lcom/termux/app/ux/UxLinuxActivity;)Z

    move-result v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v0, :cond_1

    .line 1209
    nop

    .line 1210
    const/4 v1, 0x1

    goto :goto_3

    .line 1213
    :cond_1
    goto :goto_2

    .line 1212
    :catchall_0
    move-exception v0

    .line 1205
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 1217
    :cond_2
    :goto_3
    goto :goto_4

    .line 1215
    :catchall_1
    move-exception v0

    .line 1216
    iget-object v2, p0, Lcom/termux/app/ux/UxLinuxActivity$18;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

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

    invoke-static {v2, v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$4100(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)V

    .line 1218
    :goto_4
    nop

    .line 1219
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$18;->this$0:Lcom/termux/app/ux/UxLinuxActivity;

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->access$3200(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v2, Lcom/termux/app/ux/UxLinuxActivity$18$1;

    invoke-direct {v2, p0, v1}, Lcom/termux/app/ux/UxLinuxActivity$18$1;-><init>(Lcom/termux/app/ux/UxLinuxActivity$18;Z)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1244
    return-void
.end method
