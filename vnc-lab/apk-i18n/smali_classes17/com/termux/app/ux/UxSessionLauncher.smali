.class public final Lcom/termux/app/ux/UxSessionLauncher;
.super Ljava/lang/Object;
.source "UxSessionLauncher.java"


# static fields
.field private static final BASH:Ljava/lang/String; = "/data/data/com.termux/files/usr/bin/bash"

.field private static final HOME:Ljava/lang/String; = "/data/data/com.termux/files/home"

.field private static final PREFIX:Ljava/lang/String; = "/data/data/com.termux/files/usr"

.field private static final TAG:Ljava/lang/String; = "UxSessionLauncher"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    return-void
.end method

.method public static start(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 8

    .line 32
    :try_start_0
    invoke-static {}, Lcom/termux/app/TermuxActivity;->getLastInstance()Lcom/termux/app/TermuxActivity;

    move-result-object v0

    .line 33
    if-nez v0, :cond_0

    .line 34
    const-string p0, "\u8bf7\u5148\u56de\u5230\u7ec8\u7aef\u9875\u518d\u8bd5"

    return-object p0

    .line 36
    :cond_0
    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->getTermuxService()Lcom/termux/app/TermuxService;

    move-result-object v1

    .line 37
    if-nez v1, :cond_1

    .line 38
    invoke-static {}, Lcom/termux/app/TermuxService;->getInstance()Lcom/termux/app/TermuxService;

    move-result-object v1

    .line 40
    :cond_1
    if-nez v1, :cond_2

    .line 41
    const-string p0, "\u7ec8\u7aef\u670d\u52a1\u8fd8\u6ca1\u5c31\u7eea\uff0c\u7a0d\u540e\u518d\u70b9\u4e00\u6b21"

    return-object p0

    .line 43
    :cond_2
    const-string v2, "/data/data/com.termux/files/usr/bin/bash"

    const-string v3, "-c"

    filled-new-array {v3, p1}, [Ljava/lang/String;

    move-result-object v3

    const-string v5, "/data/data/com.termux/files/home"

    const/4 v6, 0x0

    const/4 v4, 0x0

    move-object v7, p0

    invoke-virtual/range {v1 .. v7}, Lcom/termux/app/TermuxService;->createTermuxSession(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)Lcom/termux/shared/termux/shell/command/runner/terminal/TermuxSession;

    move-result-object p0

    .line 50
    if-nez p0, :cond_3

    .line 51
    const-string p0, "\u65e0\u6cd5\u521b\u5efa\u7ec8\u7aef\u4f1a\u8bdd"

    return-object p0

    .line 53
    :cond_3
    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->getTermuxTerminalSessionClient()Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 54
    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->getTermuxTerminalSessionClient()Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;

    move-result-object p1

    invoke-virtual {p0}, Lcom/termux/shared/termux/shell/command/runner/terminal/TermuxSession;->getTerminalSession()Lcom/termux/terminal/TerminalSession;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->setCurrentSession(Lcom/termux/terminal/TerminalSession;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 56
    :cond_4
    const/4 p0, 0x0

    return-object p0

    .line 57
    :catchall_0
    move-exception v0

    move-object p0, v0

    .line 58
    const-string p1, "UxSessionLauncher"

    const-string v0, "start failed"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 59
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u542f\u52a8\u5931\u8d25\uff1a"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
