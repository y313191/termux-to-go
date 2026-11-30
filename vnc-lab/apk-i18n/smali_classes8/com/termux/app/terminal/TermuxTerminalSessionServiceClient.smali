.class public Lcom/termux/app/terminal/TermuxTerminalSessionServiceClient;
.super Lcom/termux/shared/termux/terminal/TermuxTerminalSessionClientBase;
.source "TermuxTerminalSessionServiceClient.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "TermuxTerminalSessionServiceClient"


# instance fields
.field private final mService:Lcom/termux/app/TermuxService;


# direct methods
.method public constructor <init>(Lcom/termux/app/TermuxService;)V
    .locals 0
    .param p1, "service"    # Lcom/termux/app/TermuxService;

    .line 20
    invoke-direct {p0}, Lcom/termux/shared/termux/terminal/TermuxTerminalSessionClientBase;-><init>()V

    .line 21
    iput-object p1, p0, Lcom/termux/app/terminal/TermuxTerminalSessionServiceClient;->mService:Lcom/termux/app/TermuxService;

    .line 22
    return-void
.end method


# virtual methods
.method public setTerminalShellPid(Lcom/termux/terminal/TerminalSession;I)V
    .locals 2
    .param p1, "terminalSession"    # Lcom/termux/terminal/TerminalSession;
    .param p2, "pid"    # I

    .line 26
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalSessionServiceClient;->mService:Lcom/termux/app/TermuxService;

    invoke-virtual {v0, p1}, Lcom/termux/app/TermuxService;->getTermuxSessionForTerminalSession(Lcom/termux/terminal/TerminalSession;)Lcom/termux/shared/termux/shell/command/runner/terminal/TermuxSession;

    move-result-object v0

    .line 27
    .local v0, "termuxSession":Lcom/termux/shared/termux/shell/command/runner/terminal/TermuxSession;
    if-eqz v0, :cond_0

    .line 28
    invoke-virtual {v0}, Lcom/termux/shared/termux/shell/command/runner/terminal/TermuxSession;->getExecutionCommand()Lcom/termux/shared/shell/command/ExecutionCommand;

    move-result-object v1

    iput p2, v1, Lcom/termux/shared/shell/command/ExecutionCommand;->mPid:I

    .line 29
    :cond_0
    return-void
.end method
