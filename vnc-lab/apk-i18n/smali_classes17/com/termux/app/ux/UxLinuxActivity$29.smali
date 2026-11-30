.class Lcom/termux/app/ux/UxLinuxActivity$29;
.super Ljava/lang/Object;
.source "UxLinuxActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxLinuxActivity;->watchContainerSession(Landroid/content/Context;Lcom/termux/app/TermuxService;Lcom/termux/terminal/TerminalSession;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$h:Landroid/os/Handler;

.field final synthetic val$svc:Lcom/termux/app/TermuxService;

.field final synthetic val$ts:Lcom/termux/terminal/TerminalSession;


# direct methods
.method constructor <init>(Lcom/termux/terminal/TerminalSession;Landroid/os/Handler;Landroid/content/Context;Lcom/termux/app/TermuxService;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1944
    iput-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity$29;->val$ts:Lcom/termux/terminal/TerminalSession;

    iput-object p2, p0, Lcom/termux/app/ux/UxLinuxActivity$29;->val$h:Landroid/os/Handler;

    iput-object p3, p0, Lcom/termux/app/ux/UxLinuxActivity$29;->val$ctx:Landroid/content/Context;

    iput-object p4, p0, Lcom/termux/app/ux/UxLinuxActivity$29;->val$svc:Lcom/termux/app/TermuxService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 1947
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 1950
    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    const/16 v4, 0x14

    if-ge v3, v4, :cond_0

    :try_start_0
    iget-object v4, p0, Lcom/termux/app/ux/UxLinuxActivity$29;->val$ts:Lcom/termux/terminal/TerminalSession;

    invoke-virtual {v4}, Lcom/termux/terminal/TerminalSession;->isRunning()Z

    move-result v4

    if-nez v4, :cond_0

    .line 1951
    const-wide/16 v4, 0x96

    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V

    .line 1950
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1953
    :cond_0
    :goto_1
    iget-object v3, p0, Lcom/termux/app/ux/UxLinuxActivity$29;->val$ts:Lcom/termux/terminal/TerminalSession;

    invoke-virtual {v3}, Lcom/termux/terminal/TerminalSession;->isRunning()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 1954
    const-wide/16 v3, 0x320

    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V

    goto :goto_1

    .line 1957
    :cond_1
    const-wide/16 v3, 0x5dc

    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1960
    nop

    .line 1964
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    sub-long/2addr v3, v0

    const-wide/16 v0, 0xbb8

    cmp-long v5, v3, v0

    if-gez v5, :cond_2

    const/4 v2, 0x1

    .line 1965
    :cond_2
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity$29;->val$h:Landroid/os/Handler;

    new-instance v1, Lcom/termux/app/ux/UxLinuxActivity$29$1;

    invoke-direct {v1, p0, v2}, Lcom/termux/app/ux/UxLinuxActivity$29$1;-><init>(Lcom/termux/app/ux/UxLinuxActivity$29;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1985
    return-void

    .line 1958
    :catch_0
    move-exception v0

    .line 1959
    return-void
.end method
