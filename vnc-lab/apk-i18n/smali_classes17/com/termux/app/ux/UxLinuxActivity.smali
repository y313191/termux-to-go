.class public Lcom/termux/app/ux/UxLinuxActivity;
.super Landroid/app/Activity;
.source "UxLinuxActivity.java"


# static fields
.field private static final DISTROS:[[Ljava/lang/String;

.field private static final KEY_SEL:Ljava/lang/String; = "selected"

.field private static final PREFS:Ljava/lang/String; = "ux_linux"

.field private static final VNC_GEOMETRY:Ljava/lang/String; = "1280x720"

.field private static final VNC_PORT:I = 0x170d


# instance fields
.field private accent:I

.field private arch:Ljava/lang/String;

.field private busy:Z

.field private volatile cancelRequested:Z

.field private cardBg:I

.field private final chips:[Landroid/widget/TextView;

.field private content:Landroid/widget/LinearLayout;

.field private deleteBtn:Landroid/widget/TextView;

.field private desktopAddr:Ljava/lang/String;

.field private desktopBusy:Z

.field private desktopCard:Landroid/widget/LinearLayout;

.field private desktopCopy:Landroid/widget/TextView;

.field private volatile desktopInstalled:Z

.field private desktopPill:Landroid/widget/TextView;

.field private desktopPrimary:Landroid/widget/TextView;

.field private desktopProc:Ljava/lang/Process;

.field private volatile desktopRunning:Z

.field private desktopSub:Landroid/widget/TextView;

.field private envLine:Landroid/widget/TextView;

.field private freeMb:J

.field private installed:Z

.field private installedSize:Ljava/lang/String;

.field private final logBuf:Ljava/lang/StringBuilder;

.field private logCard:Landroid/widget/LinearLayout;

.field private logLines:I

.field private logScroll:Landroid/widget/ScrollView;

.field private logText:Landroid/widget/TextView;

.field private pageBg:I

.field private primaryBtn:Landroid/widget/TextView;

.field private proc:Ljava/lang/Process;

.field private progress:Landroid/widget/ProgressBar;

.field private prootReady:Z

.field private rawArch:Ljava/lang/String;

.field private rebuildBtn:Landroid/widget/TextView;

.field private scroll:Landroid/widget/ScrollView;

.field private secondaryRow:Landroid/widget/LinearLayout;

.field private selected:I

.field private stageText:Landroid/widget/TextView;

.field private statePill:Landroid/widget/TextView;

.field private stateSub:Landroid/widget/TextView;

.field private stateTitle:Landroid/widget/TextView;

.field private stroke:I

.field private textDim:I

.field private textMain:I

.field private final ui:Landroid/os/Handler;

.field private worker:Ljava/lang/Thread;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 66
    const/4 v0, 0x3

    new-array v0, v0, [[Ljava/lang/String;

    const-string v1, "Debian 12"

    const-string v2, "bookworm \u00b7 \u7a33\u5b9a"

    const-string v3, "debian"

    const-string v4, "bookworm"

    filled-new-array {v3, v4, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "Debian 13"

    const-string v2, "trixie \u00b7 \u6d4b\u8bd5"

    const-string v4, "trixie"

    filled-new-array {v3, v4, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const-string v1, "Alpine"

    const-string v2, "latest-stable \u00b7 \u7cbe\u7b80"

    const-string v3, "alpine"

    const-string v4, "latest-stable"

    filled-new-array {v3, v4, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    sput-object v0, Lcom/termux/app/ux/UxLinuxActivity;->DISTROS:[[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 63
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 90
    const/4 v0, 0x3

    new-array v0, v0, [Landroid/widget/TextView;

    iput-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->chips:[Landroid/widget/TextView;

    .line 105
    const-string v0, "arm64"

    iput-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->arch:Ljava/lang/String;

    .line 106
    const-string v0, ""

    iput-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->rawArch:Ljava/lang/String;

    .line 110
    iput-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->installedSize:Ljava/lang/String;

    .line 131
    iput-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopAddr:Ljava/lang/String;

    .line 133
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->ui:Landroid/os/Handler;

    .line 134
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->logBuf:Ljava/lang/StringBuilder;

    return-void
.end method

.method static synthetic access$000(Lcom/termux/app/ux/UxLinuxActivity;)Z
    .locals 0

    .line 63
    iget-boolean p0, p0, Lcom/termux/app/ux/UxLinuxActivity;->busy:Z

    return p0
.end method

.method static synthetic access$100(Lcom/termux/app/ux/UxLinuxActivity;Z)V
    .locals 0

    .line 63
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxLinuxActivity;->stopInstall(Z)V

    return-void
.end method

.method static synthetic access$1002(Lcom/termux/app/ux/UxLinuxActivity;Z)Z
    .locals 0

    .line 63
    iput-boolean p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopRunning:Z

    return p1
.end method

.method static synthetic access$1100(Lcom/termux/app/ux/UxLinuxActivity;)Ljava/lang/String;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopAddr:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1102(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 63
    iput-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopAddr:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1200(Lcom/termux/app/ux/UxLinuxActivity;)V
    .locals 0

    .line 63
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->refreshChips()V

    return-void
.end method

.method static synthetic access$1300(Lcom/termux/app/ux/UxLinuxActivity;)V
    .locals 0

    .line 63
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->refreshState()V

    return-void
.end method

.method static synthetic access$1400(Lcom/termux/app/ux/UxLinuxActivity;)V
    .locals 0

    .line 63
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->refreshEnvAsync()V

    return-void
.end method

.method static synthetic access$1500(Lcom/termux/app/ux/UxLinuxActivity;)V
    .locals 0

    .line 63
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->refreshDesktopAsync()V

    return-void
.end method

.method static synthetic access$1600(Lcom/termux/app/ux/UxLinuxActivity;)V
    .locals 0

    .line 63
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->onPrimary()V

    return-void
.end method

.method static synthetic access$1700(Lcom/termux/app/ux/UxLinuxActivity;)V
    .locals 0

    .line 63
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->confirmRebuild()V

    return-void
.end method

.method static synthetic access$1800(Lcom/termux/app/ux/UxLinuxActivity;)V
    .locals 0

    .line 63
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->confirmDelete()V

    return-void
.end method

.method static synthetic access$1900(Lcom/termux/app/ux/UxLinuxActivity;)V
    .locals 0

    .line 63
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->onDesktopPrimary()V

    return-void
.end method

.method static synthetic access$200(Lcom/termux/app/ux/UxLinuxActivity;)Z
    .locals 0

    .line 63
    iget-boolean p0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopBusy:Z

    return p0
.end method

.method static synthetic access$2000(Lcom/termux/app/ux/UxLinuxActivity;)V
    .locals 0

    .line 63
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->copyDesktopAddr()V

    return-void
.end method

.method static synthetic access$202(Lcom/termux/app/ux/UxLinuxActivity;Z)Z
    .locals 0

    .line 63
    iput-boolean p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopBusy:Z

    return p1
.end method

.method static synthetic access$2100(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 63
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxLinuxActivity;->execForOutput(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2200(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 63
    invoke-static {p0}, Lcom/termux/app/ux/UxLinuxActivity;->mapArch(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2300(Lcom/termux/app/ux/UxLinuxActivity;)Ljava/lang/String;
    .locals 0

    .line 63
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->prefix()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2400(Lcom/termux/app/ux/UxLinuxActivity;)J
    .locals 2

    .line 63
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->freeMb()J

    move-result-wide v0

    return-wide v0
.end method

.method static synthetic access$2500(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 63
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxLinuxActivity;->duSize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2602(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 63
    iput-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->rawArch:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$2702(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 63
    iput-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->arch:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$2802(Lcom/termux/app/ux/UxLinuxActivity;Z)Z
    .locals 0

    .line 63
    iput-boolean p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->prootReady:Z

    return p1
.end method

.method static synthetic access$2902(Lcom/termux/app/ux/UxLinuxActivity;J)J
    .locals 0

    .line 63
    iput-wide p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->freeMb:J

    return-wide p1
.end method

.method static synthetic access$300(Lcom/termux/app/ux/UxLinuxActivity;)V
    .locals 0

    .line 63
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->stopDesktopWork()V

    return-void
.end method

.method static synthetic access$3002(Lcom/termux/app/ux/UxLinuxActivity;Z)Z
    .locals 0

    .line 63
    iput-boolean p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->installed:Z

    return p1
.end method

.method static synthetic access$3102(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 63
    iput-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->installedSize:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$3200(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/os/Handler;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/termux/app/ux/UxLinuxActivity;->ui:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$3300(Lcom/termux/app/ux/UxLinuxActivity;ZZ)V
    .locals 0

    .line 63
    invoke-direct {p0, p1, p2}, Lcom/termux/app/ux/UxLinuxActivity;->startInstall(ZZ)V

    return-void
.end method

.method static synthetic access$3400(Lcom/termux/app/ux/UxLinuxActivity;)V
    .locals 0

    .line 63
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->deleteRootfs()V

    return-void
.end method

.method static synthetic access$3500(Lcom/termux/app/ux/UxLinuxActivity;Ljava/io/File;)V
    .locals 0

    .line 63
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxLinuxActivity;->deleteTree(Ljava/io/File;)V

    return-void
.end method

.method static synthetic access$3600(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)V
    .locals 0

    .line 63
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxLinuxActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$3700(Lcom/termux/app/ux/UxLinuxActivity;)Ljava/io/File;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 63
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->unpackInstaller()Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$3800(Lcom/termux/app/ux/UxLinuxActivity;)Ljava/lang/String;
    .locals 0

    .line 63
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->home()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$3900(Lcom/termux/app/ux/UxLinuxActivity;)Z
    .locals 0

    .line 63
    iget-boolean p0, p0, Lcom/termux/app/ux/UxLinuxActivity;->cancelRequested:Z

    return p0
.end method

.method static synthetic access$400(Lcom/termux/app/ux/UxLinuxActivity;)Ljava/lang/Process;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/termux/app/ux/UxLinuxActivity;->proc:Ljava/lang/Process;

    return-object p0
.end method

.method static synthetic access$4000(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)V
    .locals 0

    .line 63
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxLinuxActivity;->handleLine(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$402(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/Process;)Ljava/lang/Process;
    .locals 0

    .line 63
    iput-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->proc:Ljava/lang/Process;

    return-object p1
.end method

.method static synthetic access$4100(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)V
    .locals 0

    .line 63
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxLinuxActivity;->appendLog(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$4200(Lcom/termux/app/ux/UxLinuxActivity;I)V
    .locals 0

    .line 63
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxLinuxActivity;->onInstallFinished(I)V

    return-void
.end method

.method static synthetic access$4300(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/termux/app/ux/UxLinuxActivity;->logCard:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$4400(Lcom/termux/app/ux/UxLinuxActivity;F)I
    .locals 0

    .line 63
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result p0

    return p0
.end method

.method static synthetic access$4500(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/widget/ScrollView;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/termux/app/ux/UxLinuxActivity;->scroll:Landroid/widget/ScrollView;

    return-object p0
.end method

.method static synthetic access$4600(Lcom/termux/app/ux/UxLinuxActivity;)Z
    .locals 0

    .line 63
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->desktopPackagesReady()Z

    move-result p0

    return p0
.end method

.method static synthetic access$4700(Lcom/termux/app/ux/UxLinuxActivity;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 63
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->runDesktopQuiet()Z

    move-result p0

    return p0
.end method

.method static synthetic access$4800(Lcom/termux/app/ux/UxLinuxActivity;)V
    .locals 0

    .line 63
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->refreshDesktopUi()V

    return-void
.end method

.method static synthetic access$4900(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 63
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxLinuxActivity;->runDesktop(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static synthetic access$500(Lcom/termux/app/ux/UxLinuxActivity;)I
    .locals 0

    .line 63
    iget p0, p0, Lcom/termux/app/ux/UxLinuxActivity;->selected:I

    return p0
.end method

.method static synthetic access$5000(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/widget/ProgressBar;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/termux/app/ux/UxLinuxActivity;->progress:Landroid/widget/ProgressBar;

    return-object p0
.end method

.method static synthetic access$502(Lcom/termux/app/ux/UxLinuxActivity;I)I
    .locals 0

    .line 63
    iput p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->selected:I

    return p1
.end method

.method static synthetic access$5100(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/widget/TextView;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$5200(Lcom/termux/app/ux/UxLinuxActivity;)I
    .locals 0

    .line 63
    iget p0, p0, Lcom/termux/app/ux/UxLinuxActivity;->accent:I

    return p0
.end method

.method static synthetic access$5300(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/widget/ScrollView;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/termux/app/ux/UxLinuxActivity;->logScroll:Landroid/widget/ScrollView;

    return-object p0
.end method

.method static synthetic access$5400(Ljava/lang/Object;)V
    .locals 0

    .line 63
    invoke-static {p0}, Lcom/termux/app/ux/UxLinuxActivity;->closeDrawer(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$5500(Lcom/termux/app/TermuxActivity;Lcom/termux/terminal/TerminalSession;Ljava/lang/String;)V
    .locals 0

    .line 63
    invoke-static {p0, p1, p2}, Lcom/termux/app/ux/UxLinuxActivity;->logCurrent(Lcom/termux/app/TermuxActivity;Lcom/termux/terminal/TerminalSession;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$5600(Lcom/termux/terminal/TerminalSession;Ljava/lang/String;I)V
    .locals 0

    .line 63
    invoke-static {p0, p1, p2}, Lcom/termux/app/ux/UxLinuxActivity;->writeWhenReady(Lcom/termux/terminal/TerminalSession;Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic access$602(Lcom/termux/app/ux/UxLinuxActivity;I)I
    .locals 0

    .line 63
    iput p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->logLines:I

    return p1
.end method

.method static synthetic access$608(Lcom/termux/app/ux/UxLinuxActivity;)I
    .locals 2

    .line 63
    iget v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->logLines:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->logLines:I

    return v0
.end method

.method static synthetic access$700(Lcom/termux/app/ux/UxLinuxActivity;)Ljava/lang/StringBuilder;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/termux/app/ux/UxLinuxActivity;->logBuf:Ljava/lang/StringBuilder;

    return-object p0
.end method

.method static synthetic access$800(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/widget/TextView;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/termux/app/ux/UxLinuxActivity;->logText:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$902(Lcom/termux/app/ux/UxLinuxActivity;Z)Z
    .locals 0

    .line 63
    iput-boolean p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopInstalled:Z

    return p1
.end method

.method private appendLog(Ljava/lang/String;)V
    .locals 2

    .line 1409
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/termux/app/ux/UxLinuxActivity$21;

    invoke-direct {v1, p0, p1}, Lcom/termux/app/ux/UxLinuxActivity$21;-><init>(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1433
    return-void
.end method

.method private build()V
    .locals 18

    .line 187
    move-object/from16 v0, p0

    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->scroll:Landroid/widget/ScrollView;

    .line 188
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->scroll:Landroid/widget/ScrollView;

    iget v2, v0, Lcom/termux/app/ux/UxLinuxActivity;->pageBg:I

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 189
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->scroll:Landroid/widget/ScrollView;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 190
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->scroll:Landroid/widget/ScrollView;

    const-string v3, "ux_linux_page"

    invoke-virtual {v1, v3}, Landroid/widget/ScrollView;->setTag(Ljava/lang/Object;)V

    .line 192
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->content:Landroid/widget/LinearLayout;

    .line 193
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 194
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->content:Landroid/widget/LinearLayout;

    const/high16 v3, 0x41800000    # 16.0f

    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v4

    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v5

    const/high16 v6, 0x41e00000    # 28.0f

    invoke-direct {v0, v6}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v6

    const/4 v7, 0x0

    invoke-virtual {v1, v4, v7, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 195
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->scroll:Landroid/widget/ScrollView;

    iget-object v4, v0, Lcom/termux/app/ux/UxLinuxActivity;->content:Landroid/widget/LinearLayout;

    new-instance v5, Landroid/view/ViewGroup$LayoutParams;

    const/4 v6, -0x1

    const/4 v8, -0x2

    invoke-direct {v5, v6, v8}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v4, v5}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 198
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 199
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 200
    const/high16 v4, 0x40800000    # 4.0f

    invoke-direct {v0, v4}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v5

    const/high16 v9, 0x41600000    # 14.0f

    invoke-direct {v0, v9}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v10

    invoke-direct {v0, v4}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v11

    const/high16 v12, 0x40000000    # 2.0f

    invoke-direct {v0, v12}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v13

    invoke-virtual {v1, v5, v10, v11, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 202
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 203
    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 204
    const/16 v10, 0x10

    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 206
    new-instance v11, Landroid/widget/ImageView;

    invoke-direct {v11, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 207
    const-string v13, "\u8fd4\u56de"

    invoke-virtual {v11, v13}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 208
    invoke-virtual {v0}, Lcom/termux/app/ux/UxLinuxActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v13

    const-string v14, "drawable"

    invoke-virtual {v0}, Lcom/termux/app/ux/UxLinuxActivity;->getPackageName()Ljava/lang/String;

    move-result-object v15

    const-string v12, "ux_ic_back_circle"

    invoke-virtual {v13, v12, v14, v15}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v12

    .line 209
    if-eqz v12, :cond_0

    .line 210
    invoke-virtual {v0}, Lcom/termux/app/ux/UxLinuxActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v13

    invoke-virtual {v13, v12}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v12

    .line 211
    if-eqz v12, :cond_0

    .line 212
    invoke-virtual {v12}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v12

    .line 213
    iget v13, v0, Lcom/termux/app/ux/UxLinuxActivity;->accent:I

    invoke-virtual {v12, v13}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 214
    invoke-virtual {v11, v12}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 217
    :cond_0
    new-instance v12, Lcom/termux/app/ux/UxLinuxActivity$2;

    invoke-direct {v12, v0}, Lcom/termux/app/ux/UxLinuxActivity$2;-><init>(Lcom/termux/app/ux/UxLinuxActivity;)V

    invoke-virtual {v11, v12}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 223
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x41d00000    # 26.0f

    invoke-direct {v0, v13}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v14

    invoke-direct {v0, v13}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v13

    invoke-direct {v12, v14, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v11, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 225
    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 226
    const-string v12, "Linux \u5bb9\u5668"

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 227
    const/high16 v12, 0x41c00000    # 24.0f

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 228
    const-string v12, "sans-serif"

    invoke-static {v12, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v12

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 229
    iget v12, v0, Lcom/termux/app/ux/UxLinuxActivity;->textMain:I

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setTextColor(I)V

    .line 230
    const/high16 v12, 0x41000000    # 8.0f

    invoke-direct {v0, v12}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v13

    invoke-virtual {v11, v13, v7, v7, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 231
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v13, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v11, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 232
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 234
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Lcom/termux/app/ux/UxLinuxActivity;->envLine:Landroid/widget/TextView;

    .line 235
    iget-object v5, v0, Lcom/termux/app/ux/UxLinuxActivity;->envLine:Landroid/widget/TextView;

    const-string v11, "\u6b63\u5728\u68c0\u6d4b\u73af\u5883\u2026"

    invoke-virtual {v5, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 236
    iget-object v5, v0, Lcom/termux/app/ux/UxLinuxActivity;->envLine:Landroid/widget/TextView;

    const/high16 v11, 0x41480000    # 12.5f

    invoke-virtual {v5, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 237
    iget-object v5, v0, Lcom/termux/app/ux/UxLinuxActivity;->envLine:Landroid/widget/TextView;

    iget v13, v0, Lcom/termux/app/ux/UxLinuxActivity;->textDim:I

    invoke-virtual {v5, v13}, Landroid/widget/TextView;->setTextColor(I)V

    .line 238
    iget-object v5, v0, Lcom/termux/app/ux/UxLinuxActivity;->envLine:Landroid/widget/TextView;

    const/high16 v13, 0x42080000    # 34.0f

    invoke-direct {v0, v13}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v13

    invoke-direct {v0, v4}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v14

    invoke-virtual {v5, v13, v14, v7, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 239
    iget-object v5, v0, Lcom/termux/app/ux/UxLinuxActivity;->envLine:Landroid/widget/TextView;

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 240
    iget-object v5, v0, Lcom/termux/app/ux/UxLinuxActivity;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 243
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->content:Landroid/widget/LinearLayout;

    const-string v5, "\u9009\u62e9\u53d1\u884c\u7248"

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxLinuxActivity;->section(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 244
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 245
    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 246
    const/4 v5, 0x0

    :goto_0
    sget-object v13, Lcom/termux/app/ux/UxLinuxActivity;->DISTROS:[[Ljava/lang/String;

    array-length v13, v13

    const/16 v14, 0x11

    const/high16 v15, 0x41200000    # 10.0f

    const/high16 v6, 0x3f800000    # 1.0f

    if-ge v5, v13, :cond_2

    .line 247
    nop

    .line 248
    new-instance v13, Landroid/widget/TextView;

    invoke-direct {v13, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 249
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v16, Lcom/termux/app/ux/UxLinuxActivity;->DISTROS:[[Ljava/lang/String;

    aget-object v16, v16, v5

    const/16 v17, 0x2

    aget-object v9, v16, v17

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "\n"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    sget-object v10, Lcom/termux/app/ux/UxLinuxActivity;->DISTROS:[[Ljava/lang/String;

    aget-object v10, v10, v5

    const/16 v16, 0x3

    aget-object v10, v10, v16

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v13, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 250
    invoke-virtual {v13, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 251
    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setGravity(I)V

    .line 252
    const/high16 v9, 0x40400000    # 3.0f

    invoke-direct {v0, v9}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v9

    int-to-float v9, v9

    invoke-virtual {v13, v9, v6}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 253
    invoke-direct {v0, v4}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v9

    invoke-direct {v0, v15}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v10

    invoke-direct {v0, v4}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v14

    invoke-direct {v0, v15}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v15

    invoke-virtual {v13, v9, v10, v14, v15}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 254
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "ux_linux_chip_"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v13, v9}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 255
    new-instance v9, Lcom/termux/app/ux/UxLinuxActivity$3;

    invoke-direct {v9, v0, v5}, Lcom/termux/app/ux/UxLinuxActivity$3;-><init>(Lcom/termux/app/ux/UxLinuxActivity;I)V

    invoke-virtual {v13, v9}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 283
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v7, v8, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 284
    if-lez v5, :cond_1

    .line 285
    invoke-direct {v0, v12}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v6

    iput v6, v9, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 287
    :cond_1
    invoke-virtual {v1, v13, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 288
    iget-object v6, v0, Lcom/termux/app/ux/UxLinuxActivity;->chips:[Landroid/widget/TextView;

    aput-object v13, v6, v5

    .line 246
    add-int/lit8 v5, v5, 0x1

    const/4 v6, -0x1

    const/high16 v9, 0x41600000    # 14.0f

    const/16 v10, 0x10

    goto/16 :goto_0

    .line 290
    :cond_2
    iget-object v5, v0, Lcom/termux/app/ux/UxLinuxActivity;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 293
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->content:Landroid/widget/LinearLayout;

    const-string v5, "\u72b6\u6001"

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxLinuxActivity;->section(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 294
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 295
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 296
    iget v5, v0, Lcom/termux/app/ux/UxLinuxActivity;->cardBg:I

    iget v9, v0, Lcom/termux/app/ux/UxLinuxActivity;->stroke:I

    invoke-direct {v0, v5, v3, v9}, Lcom/termux/app/ux/UxLinuxActivity;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 297
    const/high16 v5, 0x41600000    # 14.0f

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v9

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v10

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v11

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v13

    invoke-virtual {v1, v9, v10, v11, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 298
    const-string v5, "ux_linux_state_card"

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 300
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 301
    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 302
    const/16 v9, 0x10

    invoke-virtual {v5, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 303
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 305
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v9, v0, Lcom/termux/app/ux/UxLinuxActivity;->stateTitle:Landroid/widget/TextView;

    .line 306
    iget-object v9, v0, Lcom/termux/app/ux/UxLinuxActivity;->stateTitle:Landroid/widget/TextView;

    const/high16 v10, 0x41780000    # 15.5f

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 307
    iget-object v9, v0, Lcom/termux/app/ux/UxLinuxActivity;->stateTitle:Landroid/widget/TextView;

    const-string v11, "sans-serif-medium"

    invoke-static {v11, v7}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v13

    invoke-virtual {v9, v13}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 308
    iget-object v9, v0, Lcom/termux/app/ux/UxLinuxActivity;->stateTitle:Landroid/widget/TextView;

    iget v13, v0, Lcom/termux/app/ux/UxLinuxActivity;->textMain:I

    invoke-virtual {v9, v13}, Landroid/widget/TextView;->setTextColor(I)V

    .line 309
    iget-object v9, v0, Lcom/termux/app/ux/UxLinuxActivity;->stateTitle:Landroid/widget/TextView;

    invoke-virtual {v9, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 310
    iget-object v9, v0, Lcom/termux/app/ux/UxLinuxActivity;->stateTitle:Landroid/widget/TextView;

    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v13, v7, v8, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v9, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 312
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v9, v0, Lcom/termux/app/ux/UxLinuxActivity;->statePill:Landroid/widget/TextView;

    .line 313
    iget-object v9, v0, Lcom/termux/app/ux/UxLinuxActivity;->statePill:Landroid/widget/TextView;

    const/high16 v13, 0x41300000    # 11.0f

    invoke-virtual {v9, v13}, Landroid/widget/TextView;->setTextSize(F)V

    .line 314
    iget-object v9, v0, Lcom/termux/app/ux/UxLinuxActivity;->statePill:Landroid/widget/TextView;

    invoke-virtual {v9, v14}, Landroid/widget/TextView;->setGravity(I)V

    .line 315
    iget-object v9, v0, Lcom/termux/app/ux/UxLinuxActivity;->statePill:Landroid/widget/TextView;

    const/high16 v15, 0x41100000    # 9.0f

    invoke-direct {v0, v15}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v13

    invoke-direct {v0, v4}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v10

    invoke-direct {v0, v15}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v3

    invoke-direct {v0, v4}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v15

    invoke-virtual {v9, v13, v10, v3, v15}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 316
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->statePill:Landroid/widget/TextView;

    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 318
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->stateSub:Landroid/widget/TextView;

    .line 319
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->stateSub:Landroid/widget/TextView;

    const/high16 v5, 0x41400000    # 12.0f

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 320
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->stateSub:Landroid/widget/TextView;

    iget v9, v0, Lcom/termux/app/ux/UxLinuxActivity;->textDim:I

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 321
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->stateSub:Landroid/widget/TextView;

    const/4 v9, 0x0

    const v10, 0x3f933333    # 1.15f

    invoke-virtual {v3, v9, v10}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 322
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x1

    invoke-direct {v3, v13, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 323
    const/high16 v13, 0x40c00000    # 6.0f

    invoke-direct {v0, v13}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v13

    iput v13, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 324
    iget-object v13, v0, Lcom/termux/app/ux/UxLinuxActivity;->stateSub:Landroid/widget/TextView;

    invoke-virtual {v1, v13, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 326
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->primaryBtn:Landroid/widget/TextView;

    .line 327
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->primaryBtn:Landroid/widget/TextView;

    const/high16 v13, 0x41600000    # 14.0f

    invoke-virtual {v3, v13}, Landroid/widget/TextView;->setTextSize(F)V

    .line 328
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->primaryBtn:Landroid/widget/TextView;

    invoke-static {v11, v7}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v13

    invoke-virtual {v3, v13}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 329
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->primaryBtn:Landroid/widget/TextView;

    invoke-virtual {v3, v14}, Landroid/widget/TextView;->setGravity(I)V

    .line 330
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->primaryBtn:Landroid/widget/TextView;

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v13

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v15

    invoke-virtual {v3, v7, v13, v7, v15}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 331
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->primaryBtn:Landroid/widget/TextView;

    const-string v13, "ux_linux_primary"

    invoke-virtual {v3, v13}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 332
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->primaryBtn:Landroid/widget/TextView;

    new-instance v13, Lcom/termux/app/ux/UxLinuxActivity$4;

    invoke-direct {v13, v0}, Lcom/termux/app/ux/UxLinuxActivity$4;-><init>(Lcom/termux/app/ux/UxLinuxActivity;)V

    invoke-virtual {v3, v13}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 338
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x1

    invoke-direct {v3, v13, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 339
    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v13

    iput v13, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 340
    iget-object v13, v0, Lcom/termux/app/ux/UxLinuxActivity;->primaryBtn:Landroid/widget/TextView;

    invoke-virtual {v1, v13, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 342
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->secondaryRow:Landroid/widget/LinearLayout;

    .line 343
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->secondaryRow:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 344
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x1

    invoke-direct {v3, v13, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 345
    invoke-direct {v0, v12}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v13

    iput v13, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 346
    iget-object v13, v0, Lcom/termux/app/ux/UxLinuxActivity;->secondaryRow:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v13, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 348
    const-string v3, "\u91cd\u65b0\u5b89\u88c5"

    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxLinuxActivity;->ghostButton(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->rebuildBtn:Landroid/widget/TextView;

    .line 349
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->rebuildBtn:Landroid/widget/TextView;

    new-instance v13, Lcom/termux/app/ux/UxLinuxActivity$5;

    invoke-direct {v13, v0}, Lcom/termux/app/ux/UxLinuxActivity$5;-><init>(Lcom/termux/app/ux/UxLinuxActivity;)V

    invoke-virtual {v3, v13}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 355
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v7, v8, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 356
    invoke-direct {v0, v12}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v13

    iput v13, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 357
    iget-object v13, v0, Lcom/termux/app/ux/UxLinuxActivity;->secondaryRow:Landroid/widget/LinearLayout;

    iget-object v15, v0, Lcom/termux/app/ux/UxLinuxActivity;->rebuildBtn:Landroid/widget/TextView;

    invoke-virtual {v13, v15, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 359
    const-string v3, "\u5220\u9664"

    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxLinuxActivity;->ghostButton(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->deleteBtn:Landroid/widget/TextView;

    .line 360
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->deleteBtn:Landroid/widget/TextView;

    new-instance v13, Lcom/termux/app/ux/UxLinuxActivity$6;

    invoke-direct {v13, v0}, Lcom/termux/app/ux/UxLinuxActivity$6;-><init>(Lcom/termux/app/ux/UxLinuxActivity;)V

    invoke-virtual {v3, v13}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 366
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->secondaryRow:Landroid/widget/LinearLayout;

    iget-object v13, v0, Lcom/termux/app/ux/UxLinuxActivity;->deleteBtn:Landroid/widget/TextView;

    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v15, v7, v8, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v13, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 368
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 371
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->content:Landroid/widget/LinearLayout;

    const-string v3, "\u8fdc\u7a0b\u684c\u9762"

    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxLinuxActivity;->section(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 372
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->desktopCard:Landroid/widget/LinearLayout;

    .line 373
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->desktopCard:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 374
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->desktopCard:Landroid/widget/LinearLayout;

    iget v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->cardBg:I

    iget v13, v0, Lcom/termux/app/ux/UxLinuxActivity;->stroke:I

    const/high16 v15, 0x41800000    # 16.0f

    invoke-direct {v0, v3, v15, v13}, Lcom/termux/app/ux/UxLinuxActivity;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 375
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->desktopCard:Landroid/widget/LinearLayout;

    const/high16 v13, 0x41600000    # 14.0f

    invoke-direct {v0, v13}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v3

    invoke-direct {v0, v13}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v15

    invoke-direct {v0, v13}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v12

    invoke-direct {v0, v13}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v9

    invoke-virtual {v1, v3, v15, v12, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 376
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->desktopCard:Landroid/widget/LinearLayout;

    const-string v3, "ux_linux_desktop_card"

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 377
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->desktopCard:Landroid/widget/LinearLayout;

    const/16 v3, 0x8

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 379
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 380
    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 381
    const/16 v9, 0x10

    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 382
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->desktopCard:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 384
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 385
    const-string v9, "XFCE4 + VNC"

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 386
    const/high16 v9, 0x41780000    # 15.5f

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 387
    invoke-static {v11, v7}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v9

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 388
    iget v9, v0, Lcom/termux/app/ux/UxLinuxActivity;->textMain:I

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 389
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 390
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v7, v8, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v3, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 392
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPill:Landroid/widget/TextView;

    .line 393
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPill:Landroid/widget/TextView;

    const/high16 v9, 0x41300000    # 11.0f

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 394
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPill:Landroid/widget/TextView;

    invoke-virtual {v3, v14}, Landroid/widget/TextView;->setGravity(I)V

    .line 395
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPill:Landroid/widget/TextView;

    const/high16 v9, 0x41100000    # 9.0f

    invoke-direct {v0, v9}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v12

    invoke-direct {v0, v4}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v13

    invoke-direct {v0, v9}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v9

    invoke-direct {v0, v4}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v4

    invoke-virtual {v3, v12, v13, v9, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 396
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPill:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 398
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->desktopSub:Landroid/widget/TextView;

    .line 399
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->desktopSub:Landroid/widget/TextView;

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 400
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->desktopSub:Landroid/widget/TextView;

    iget v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->textDim:I

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 401
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->desktopSub:Landroid/widget/TextView;

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v10}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 402
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x1

    invoke-direct {v1, v13, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 403
    const/high16 v3, 0x40c00000    # 6.0f

    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 404
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->desktopCard:Landroid/widget/LinearLayout;

    iget-object v4, v0, Lcom/termux/app/ux/UxLinuxActivity;->desktopSub:Landroid/widget/TextView;

    invoke-virtual {v3, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 406
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPrimary:Landroid/widget/TextView;

    .line 407
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPrimary:Landroid/widget/TextView;

    const/high16 v13, 0x41600000    # 14.0f

    invoke-virtual {v1, v13}, Landroid/widget/TextView;->setTextSize(F)V

    .line 408
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPrimary:Landroid/widget/TextView;

    invoke-static {v11, v7}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 409
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPrimary:Landroid/widget/TextView;

    invoke-virtual {v1, v14}, Landroid/widget/TextView;->setGravity(I)V

    .line 410
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPrimary:Landroid/widget/TextView;

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v3

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v4

    invoke-virtual {v1, v7, v3, v7, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 411
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPrimary:Landroid/widget/TextView;

    const-string v3, "ux_linux_desktop_primary"

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 412
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPrimary:Landroid/widget/TextView;

    new-instance v3, Lcom/termux/app/ux/UxLinuxActivity$7;

    invoke-direct {v3, v0}, Lcom/termux/app/ux/UxLinuxActivity$7;-><init>(Lcom/termux/app/ux/UxLinuxActivity;)V

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 418
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x1

    invoke-direct {v1, v13, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 419
    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 420
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->desktopCard:Landroid/widget/LinearLayout;

    iget-object v4, v0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPrimary:Landroid/widget/TextView;

    invoke-virtual {v3, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 422
    const-string v1, "\u590d\u5236\u8fde\u63a5\u5730\u5740"

    invoke-direct {v0, v1}, Lcom/termux/app/ux/UxLinuxActivity;->ghostButton(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->desktopCopy:Landroid/widget/TextView;

    .line 423
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->desktopCopy:Landroid/widget/TextView;

    new-instance v3, Lcom/termux/app/ux/UxLinuxActivity$8;

    invoke-direct {v3, v0}, Lcom/termux/app/ux/UxLinuxActivity$8;-><init>(Lcom/termux/app/ux/UxLinuxActivity;)V

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 429
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x1

    invoke-direct {v1, v13, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 430
    const/high16 v3, 0x41000000    # 8.0f

    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v4

    iput v4, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 431
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->desktopCard:Landroid/widget/LinearLayout;

    iget-object v4, v0, Lcom/termux/app/ux/UxLinuxActivity;->desktopCopy:Landroid/widget/TextView;

    invoke-virtual {v3, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 433
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->content:Landroid/widget/LinearLayout;

    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->desktopCard:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 436
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->logCard:Landroid/widget/LinearLayout;

    .line 437
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->logCard:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 438
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->logCard:Landroid/widget/LinearLayout;

    iget v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->cardBg:I

    iget v4, v0, Lcom/termux/app/ux/UxLinuxActivity;->stroke:I

    const/high16 v15, 0x41800000    # 16.0f

    invoke-direct {v0, v3, v15, v4}, Lcom/termux/app/ux/UxLinuxActivity;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 439
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->logCard:Landroid/widget/LinearLayout;

    const/high16 v13, 0x41600000    # 14.0f

    invoke-direct {v0, v13}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v3

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v4

    invoke-direct {v0, v13}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v9

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v5

    invoke-virtual {v1, v3, v4, v9, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 440
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->logCard:Landroid/widget/LinearLayout;

    const/16 v3, 0x8

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 441
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->logCard:Landroid/widget/LinearLayout;

    const-string v3, "ux_linux_log_card"

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 443
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 444
    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 445
    const/16 v9, 0x10

    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 446
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->logCard:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 448
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 449
    const-string v4, "\u5b89\u88c5\u65e5\u5fd7"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 450
    const/high16 v4, 0x41500000    # 13.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 451
    invoke-static {v11, v7}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 452
    iget v4, v0, Lcom/termux/app/ux/UxLinuxActivity;->textMain:I

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 453
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v7, v8, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 455
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    .line 456
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    const/high16 v4, 0x41380000    # 11.5f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 457
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    iget v4, v0, Lcom/termux/app/ux/UxLinuxActivity;->accent:I

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 458
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 459
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 460
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 462
    new-instance v1, Landroid/widget/ProgressBar;

    const/4 v3, 0x0

    const v4, 0x1010078

    invoke-direct {v1, v0, v3, v4}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    iput-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->progress:Landroid/widget/ProgressBar;

    .line 463
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->progress:Landroid/widget/ProgressBar;

    invoke-virtual {v1, v2}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 464
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->progress:Landroid/widget/ProgressBar;

    const/16 v3, 0x64

    invoke-virtual {v1, v3}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 465
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x40400000    # 3.0f

    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v3

    const/4 v13, -0x1

    invoke-direct {v1, v13, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 466
    const/high16 v3, 0x41200000    # 10.0f

    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v4

    iput v4, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 467
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->logCard:Landroid/widget/LinearLayout;

    iget-object v4, v0, Lcom/termux/app/ux/UxLinuxActivity;->progress:Landroid/widget/ProgressBar;

    invoke-virtual {v3, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 469
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->logScroll:Landroid/widget/ScrollView;

    .line 470
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->logScroll:Landroid/widget/ScrollView;

    iget v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->textDim:I

    const/16 v4, 0xf

    invoke-direct {v0, v3, v4}, Lcom/termux/app/ux/UxLinuxActivity;->withAlpha(II)I

    move-result v3

    const/high16 v4, 0x41200000    # 10.0f

    invoke-direct {v0, v3, v4, v7}, Lcom/termux/app/ux/UxLinuxActivity;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/ScrollView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 471
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->logScroll:Landroid/widget/ScrollView;

    const/high16 v3, 0x41000000    # 8.0f

    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v4

    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v5

    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v7

    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v3

    invoke-virtual {v1, v4, v5, v7, v3}, Landroid/widget/ScrollView;->setPadding(IIII)V

    .line 472
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x433e0000    # 190.0f

    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v3

    const/4 v13, -0x1

    invoke-direct {v1, v13, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 473
    const/high16 v3, 0x41200000    # 10.0f

    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v4

    iput v4, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 474
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->logCard:Landroid/widget/LinearLayout;

    iget-object v4, v0, Lcom/termux/app/ux/UxLinuxActivity;->logScroll:Landroid/widget/ScrollView;

    invoke-virtual {v3, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 476
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->logText:Landroid/widget/TextView;

    .line 477
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->logText:Landroid/widget/TextView;

    const/high16 v3, 0x41200000    # 10.0f

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 478
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->logText:Landroid/widget/TextView;

    iget v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->textDim:I

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 479
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->logText:Landroid/widget/TextView;

    sget-object v3, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 480
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->logText:Landroid/widget/TextView;

    const/high16 v3, 0x40000000    # 2.0f

    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v1, v3, v6}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 481
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->logText:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 482
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->logScroll:Landroid/widget/ScrollView;

    iget-object v2, v0, Lcom/termux/app/ux/UxLinuxActivity;->logText:Landroid/widget/TextView;

    new-instance v3, Landroid/view/ViewGroup$LayoutParams;

    const/4 v13, -0x1

    invoke-direct {v3, v13, v8}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 484
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v13, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 485
    const/high16 v13, 0x41600000    # 14.0f

    invoke-direct {v0, v13}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 486
    iget-object v2, v0, Lcom/termux/app/ux/UxLinuxActivity;->content:Landroid/widget/LinearLayout;

    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->logCard:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 488
    invoke-direct {v0}, Lcom/termux/app/ux/UxLinuxActivity;->refreshChips()V

    .line 489
    return-void
.end method

.method private buildDesktopProcess(Ljava/lang/String;)Ljava/lang/Process;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1039
    const-string v0, "ux-desktop.sh"

    const-string v1, ".ux-desktop.sh"

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxLinuxActivity;->unpackAsset(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 1040
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1043
    const-string v2, "/system/bin/setsid"

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1044
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->prefix()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/bin/bash"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1045
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1046
    const-string v0, "--action"

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1047
    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1048
    const-string p1, "--port"

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1049
    const/16 p1, 0x170d

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1050
    const-string p1, "--geometry"

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1051
    const-string p1, "1280x720"

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1052
    new-instance p1, Ljava/lang/ProcessBuilder;

    invoke-direct {p1, v1}, Ljava/lang/ProcessBuilder;-><init>(Ljava/util/List;)V

    .line 1053
    new-instance v0, Ljava/io/File;

    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->home()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/ProcessBuilder;->directory(Ljava/io/File;)Ljava/lang/ProcessBuilder;

    .line 1054
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    .line 1055
    invoke-virtual {p1}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object p1

    return-object p1
.end method

.method private static closeDrawer(Ljava/lang/Object;)V
    .locals 4

    .line 1547
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getDrawer"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 1548
    if-eqz p0, :cond_0

    .line 1549
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "closeDrawers"

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1552
    :cond_0
    goto :goto_0

    .line 1551
    :catchall_0
    move-exception p0

    .line 1553
    :goto_0
    return-void
.end method

.method private confirmDelete()V
    .locals 5

    .line 667
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5220\u9664 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 668
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->label()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\uff1f"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u53ea\u5220\u9664\u8fd9\u4e2a\u53d1\u884c\u7248\u7684 rootfs\uff08"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 669
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->rootfsPath()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->home()Ljava/lang/String;

    move-result-object v3

    const-string v4, "~"

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\uff09\uff0c\u5176\u4ed6\u53d1\u884c\u7248\u4e0d\u53d7\u5f71\u54cd\u3002"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/termux/app/ux/UxLinuxActivity$11;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxLinuxActivity$11;-><init>(Lcom/termux/app/ux/UxLinuxActivity;)V

    .line 671
    const-string v2, "\u5220\u9664"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 677
    const-string v1, "\u53d6\u6d88"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 678
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 679
    return-void
.end method

.method private confirmRebuild()V
    .locals 3

    .line 653
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u91cd\u65b0\u5b89\u88c5 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 654
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->label()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\uff1f"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 655
    const-string v1, "\u4f1a\u5220\u9664\u73b0\u6709 rootfs \u5e76\u91cd\u65b0\u4e0b\u8f7d\u89e3\u538b\u3002\u5bb9\u5668\u91cc\u7684\u6539\u52a8\u4f1a\u5168\u90e8\u4e22\u5931\u3002"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/termux/app/ux/UxLinuxActivity$10;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxLinuxActivity$10;-><init>(Lcom/termux/app/ux/UxLinuxActivity;)V

    .line 656
    const-string v2, "\u91cd\u65b0\u5b89\u88c5"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 662
    const-string v1, "\u53d6\u6d88"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 663
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 664
    return-void
.end method

.method private copyDesktopAddr()V
    .locals 3

    .line 1309
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopAddr:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1310
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/termux/app/ux/UxLinuxActivity;->localIp()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x170d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopAddr:Ljava/lang/String;

    .line 1313
    :cond_0
    :try_start_0
    const-string v0, "clipboard"

    invoke-virtual {p0, v0}, Lcom/termux/app/ux/UxLinuxActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    .line 1314
    if-eqz v0, :cond_1

    .line 1315
    const-string v1, "vnc"

    iget-object v2, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopAddr:Ljava/lang/String;

    invoke-static {v1, v2}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 1316
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5df2\u590d\u5236 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopAddr:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxLinuxActivity;->toast(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1319
    :cond_1
    goto :goto_0

    .line 1318
    :catchall_0
    move-exception v0

    .line 1320
    :goto_0
    return-void
.end method

.method private deleteRootfs()V
    .locals 3

    .line 682
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->rootfsDir()Ljava/io/File;

    move-result-object v0

    .line 683
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/termux/app/ux/UxLinuxActivity$12;

    invoke-direct {v2, p0, v0}, Lcom/termux/app/ux/UxLinuxActivity$12;-><init>(Lcom/termux/app/ux/UxLinuxActivity;Ljava/io/File;)V

    const-string v0, "ux-linux-rm"

    invoke-direct {v1, v2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 705
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 706
    return-void
.end method

.method private deleteTree(Ljava/io/File;)V
    .locals 4

    .line 1657
    if-nez p1, :cond_0

    .line 1658
    return-void

    .line 1662
    :cond_0
    invoke-static {p1}, Lcom/termux/app/ux/UxLinuxActivity;->isSymlink(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1664
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 1665
    return-void

    .line 1667
    :cond_1
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 1668
    if-eqz v0, :cond_2

    .line 1669
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, v0, v2

    .line 1670
    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxLinuxActivity;->deleteTree(Ljava/io/File;)V

    .line 1669
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1675
    :cond_2
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 1676
    return-void
.end method

.method private desktopPackagesReady()Z
    .locals 3

    .line 994
    new-instance v0, Ljava/io/File;

    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->prefix()Ljava/lang/String;

    move-result-object v1

    const-string v2, "bin"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 995
    new-instance v1, Ljava/io/File;

    const-string v2, "Xvnc"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Ljava/io/File;

    const-string v2, "startxfce4"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private distro()Ljava/lang/String;
    .locals 2

    .line 508
    sget-object v0, Lcom/termux/app/ux/UxLinuxActivity;->DISTROS:[[Ljava/lang/String;

    iget v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->selected:I

    aget-object v0, v0, v1

    const/4 v1, 0x0

    aget-object v0, v0, v1

    return-object v0
.end method

.method private dp(F)I
    .locals 1

    .line 2004
    invoke-virtual {p0}, Lcom/termux/app/ux/UxLinuxActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float p1, p1, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p1, v0

    float-to-int p1, p1

    return p1
.end method

.method private dropPartialRootfs()V
    .locals 3

    .line 846
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->rootfsDir()Ljava/io/File;

    move-result-object v0

    .line 847
    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->hasRootfs(Ljava/io/File;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 848
    return-void

    .line 850
    :cond_0
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/termux/app/ux/UxLinuxActivity$15;

    invoke-direct {v2, p0, v0}, Lcom/termux/app/ux/UxLinuxActivity$15;-><init>(Lcom/termux/app/ux/UxLinuxActivity;Ljava/io/File;)V

    const-string v0, "ux-linux-cleanup"

    invoke-direct {v1, v2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 862
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 863
    return-void
.end method

.method private duSize(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 1593
    const-string v0, ""

    :try_start_0
    new-instance v1, Ljava/lang/ProcessBuilder;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->prefix()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/bin/du"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "-sh"

    filled-new-array {v2, v3, p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    .line 1596
    const/4 p1, 0x1

    invoke-virtual {v1, p1}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    .line 1597
    invoke-virtual {v1}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object p1

    .line 1598
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-virtual {p1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 1599
    nop

    .line 1601
    :cond_0
    :goto_0
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 1602
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 1603
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Ljava/lang/Character;->isDigit(C)Z

    move-result v4

    if-nez v4, :cond_1

    .line 1604
    goto :goto_0

    .line 1606
    :cond_1
    const/16 v1, 0x9

    invoke-virtual {v2, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 1607
    if-lez v1, :cond_2

    invoke-virtual {v2, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_2
    const-string v1, "\\s+"

    invoke-virtual {v2, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    aget-object v1, v1, v3

    .line 1608
    :goto_1
    goto :goto_2

    .line 1601
    :cond_3
    move-object v1, v0

    .line 1610
    :goto_2
    invoke-virtual {p1}, Ljava/lang/Process;->waitFor()I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1611
    return-object v1

    .line 1612
    :catchall_0
    move-exception p1

    .line 1613
    return-object v0
.end method

.method static ensureProot(Landroid/content/Context;)V
    .locals 7

    .line 1734
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lcom/termux/app/ux/UxLinuxActivity;->homePath(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    const-string v2, ".suroot"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 1735
    new-instance v1, Ljava/io/File;

    const-string v2, "bin/proot"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1736
    new-instance v2, Ljava/io/File;

    const-string v3, "tmp"

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1737
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_0

    .line 1739
    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    .line 1741
    :cond_0
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/32 v4, 0x100000

    cmp-long v6, v2, v4

    if-gtz v6, :cond_6

    .line 1742
    :cond_1
    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    .line 1743
    if-eqz v2, :cond_6

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_2

    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    move-result v2

    if-eqz v2, :cond_6

    .line 1744
    :cond_2
    nop

    .line 1745
    nop

    .line 1747
    const/4 v2, 0x0

    const/4 v3, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    const-string v4, "proot-aarch64"

    invoke-virtual {p0, v4}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 1748
    :try_start_1
    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 1749
    const/16 v3, 0x4000

    :try_start_2
    new-array v3, v3, [B

    .line 1751
    :goto_0
    invoke-virtual {p0, v3}, Ljava/io/InputStream;->read([B)I

    move-result v5

    if-lez v5, :cond_3

    .line 1752
    invoke-virtual {v4, v3, v2, v5}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_0

    .line 1754
    :cond_3
    invoke-virtual {v4}, Ljava/io/OutputStream;->flush()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 1758
    nop

    .line 1760
    :try_start_3
    invoke-virtual {v4}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 1762
    goto :goto_1

    .line 1761
    :catchall_0
    move-exception v3

    .line 1764
    :goto_1
    if-eqz p0, :cond_5

    .line 1766
    :try_start_4
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_5

    goto :goto_4

    .line 1755
    :catchall_1
    move-exception v3

    move-object v3, v4

    goto :goto_2

    :catchall_2
    move-exception v4

    goto :goto_2

    :catchall_3
    move-exception p0

    move-object p0, v3

    .line 1758
    :goto_2
    if-eqz v3, :cond_4

    .line 1760
    :try_start_5
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    .line 1762
    goto :goto_3

    .line 1761
    :catchall_4
    move-exception v3

    .line 1764
    :cond_4
    :goto_3
    if-eqz p0, :cond_5

    .line 1766
    :try_start_6
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    .line 1768
    :goto_4
    goto :goto_5

    .line 1767
    :catchall_5
    move-exception p0

    goto :goto_4

    .line 1772
    :cond_5
    :goto_5
    const/4 p0, 0x1

    invoke-virtual {v1, p0, v2}, Ljava/io/File;->setExecutable(ZZ)Z

    .line 1775
    :cond_6
    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->upgradeStartScripts(Ljava/io/File;)V

    .line 1776
    return-void
.end method

.method public static enterContainer(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 9

    .line 1442
    invoke-static {p0}, Lcom/termux/app/ux/UxLinuxActivity;->ensureProot(Landroid/content/Context;)V

    .line 1443
    invoke-static {p0}, Lcom/termux/app/ux/UxLinuxActivity;->homePath(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    .line 1444
    new-instance v7, Ljava/io/File;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/.suroot/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "start-"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, ".sh"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-direct {v7, p2, p3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 1446
    invoke-virtual {v7}, Ljava/io/File;->isFile()Z

    move-result p2

    const/4 p3, 0x0

    if-nez p2, :cond_0

    .line 1447
    const-string p1, "\u627e\u4e0d\u5230\u542f\u52a8\u811a\u672c\uff0c\u5148\u5b89\u88c5\u4e00\u6b21"

    invoke-static {p0, p1, p3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 1448
    return p3

    .line 1450
    :cond_0
    invoke-static {}, Lcom/termux/app/TermuxService;->getInstance()Lcom/termux/app/TermuxService;

    move-result-object v0

    .line 1451
    const/4 p2, 0x1

    if-nez v0, :cond_1

    .line 1452
    const-string p1, "\u5148\u5728\u7ec8\u7aef\u9875\u65b0\u5efa\u4e00\u4e2a\u4f1a\u8bdd\uff0c\u518d\u8fdb\u5165\u5bb9\u5668"

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 1453
    return p3

    .line 1456
    :cond_1
    nop

    .line 1457
    nop

    .line 1463
    const/4 p3, 0x0

    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/termux/app/ux/UxLinuxActivity;->prefixPath(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/bin/bash"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1464
    invoke-virtual {v7}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    .line 1465
    const-string v3, "alpine"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    const-string p1, "Alpine"

    goto :goto_0

    :cond_2
    const-string p1, "Debian"

    :goto_0
    move-object v6, p1

    .line 1463
    const/4 v3, 0x0

    const/4 v5, 0x0

    invoke-virtual/range {v0 .. v6}, Lcom/termux/app/TermuxService;->createTermuxSession(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)Lcom/termux/shared/termux/shell/command/runner/terminal/TermuxSession;

    move-result-object p1

    .line 1466
    if-eqz p1, :cond_4

    .line 1467
    invoke-virtual {p1}, Lcom/termux/shared/termux/shell/command/runner/terminal/TermuxSession;->getTerminalSession()Lcom/termux/terminal/TerminalSession;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1468
    if-eqz p1, :cond_3

    .line 1469
    :try_start_1
    iget-object p3, p1, Lcom/termux/terminal/TerminalSession;->mHandle:Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v8, p3

    move-object p3, p1

    move-object p1, v8

    goto :goto_1

    .line 1472
    :catchall_0
    move-exception v0

    goto :goto_2

    .line 1468
    :cond_3
    move-object v8, p3

    move-object p3, p1

    move-object p1, v8

    goto :goto_1

    .line 1466
    :cond_4
    move-object p1, p3

    .line 1473
    :goto_1
    move-object v8, p3

    move-object p3, p1

    move-object p1, v8

    goto :goto_2

    .line 1472
    :catchall_1
    move-exception v0

    move-object p1, p3

    .line 1475
    :goto_2
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 1476
    const-string v1, "com.termux.app.TermuxActivity"

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setClassName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    .line 1477
    const-string v1, "android.intent.action.MAIN"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 1478
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1479
    if-eqz p3, :cond_5

    .line 1480
    const-string v1, "com.termux.app.session_handle"

    invoke-virtual {v0, v1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1485
    :cond_5
    invoke-static {}, Lcom/termux/app/TermuxActivity;->getLastInstance()Lcom/termux/app/TermuxActivity;

    move-result-object v1

    .line 1486
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 1487
    if-eqz v1, :cond_6

    if-eqz p1, :cond_6

    .line 1488
    nop

    .line 1489
    new-instance p0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 1490
    new-instance v0, Lcom/termux/app/ux/UxLinuxActivity$22;

    invoke-direct {v0, v1, p1}, Lcom/termux/app/ux/UxLinuxActivity$22;-><init>(Lcom/termux/app/TermuxActivity;Lcom/termux/terminal/TerminalSession;)V

    .line 1503
    const-wide/16 v2, 0x1c2

    invoke-virtual {p0, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1504
    new-instance v0, Lcom/termux/app/ux/UxLinuxActivity$23;

    invoke-direct {v0, v1, p1}, Lcom/termux/app/ux/UxLinuxActivity$23;-><init>(Lcom/termux/app/TermuxActivity;Lcom/termux/terminal/TerminalSession;)V

    const-wide/16 v1, 0x9c4

    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1512
    :cond_6
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "enter "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " session="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " pid="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 1513
    if-nez p1, :cond_7

    const/4 v0, -0x1

    goto :goto_3

    :cond_7
    invoke-virtual {p1}, Lcom/termux/terminal/TerminalSession;->getPid()I

    move-result v0

    :goto_3
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " handle="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1512
    const-string p3, "UxLinux"

    invoke-static {p3, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1514
    if-eqz p1, :cond_8

    invoke-virtual {p1}, Lcom/termux/terminal/TerminalSession;->getPid()I

    move-result p0

    if-gtz p0, :cond_8

    .line 1518
    nop

    .line 1519
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "bash \'"

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v7}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p3, "\'\n"

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1520
    new-instance p3, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p3, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v0, Lcom/termux/app/ux/UxLinuxActivity$24;

    invoke-direct {v0, p1, p0}, Lcom/termux/app/ux/UxLinuxActivity$24;-><init>(Lcom/termux/terminal/TerminalSession;Ljava/lang/String;)V

    const-wide/16 p0, 0x384

    invoke-virtual {p3, v0, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1529
    :cond_8
    return p2
.end method

.method private execForOutput(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 1579
    const-string v0, ""

    :try_start_0
    new-instance v1, Ljava/lang/ProcessBuilder;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->prefix()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/bin/sh"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "-c"

    filled-new-array {v2, v3, p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    .line 1580
    const/4 p1, 0x1

    invoke-virtual {v1, p1}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    .line 1581
    invoke-virtual {v1}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object p1

    .line 1582
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-virtual {p1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 1583
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    .line 1584
    invoke-virtual {p1}, Ljava/lang/Process;->waitFor()I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1585
    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    return-object v0

    .line 1586
    :catchall_0
    move-exception p1

    .line 1587
    return-object v0
.end method

.method static existsNoFollow(Ljava/io/File;)Z
    .locals 7

    .line 1694
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 1695
    return v1

    .line 1697
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    .line 1698
    if-nez v0, :cond_1

    const/4 v0, 0x0

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v0

    .line 1699
    :goto_0
    const/4 v2, 0x0

    if-eqz v0, :cond_3

    .line 1700
    array-length v3, v0

    const/4 v4, 0x0

    :goto_1
    if-ge v4, v3, :cond_3

    aget-object v5, v0, v4

    .line 1701
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 1702
    return v1

    .line 1700
    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 1706
    :cond_3
    return v2
.end method

.method private formatMb(J)Ljava/lang/String;
    .locals 3

    .line 1647
    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-gtz v2, :cond_0

    .line 1648
    const-string p1, "\u2014"

    return-object p1

    .line 1650
    :cond_0
    const-wide/16 v0, 0x400

    cmp-long v2, p1, v0

    if-ltz v2, :cond_1

    .line 1651
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    long-to-float p1, p1

    const/high16 p2, 0x44800000    # 1024.0f

    div-float/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    const/4 p2, 0x1

    new-array p2, p2, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, p2, v1

    const-string p1, "%.1f GB"

    invoke-static {v0, p1, p2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1653
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " MB"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private freeMb()J
    .locals 4

    .line 1639
    :try_start_0
    new-instance v0, Landroid/os/StatFs;

    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->home()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    .line 1640
    invoke-virtual {v0}, Landroid/os/StatFs;->getAvailableBytes()J

    move-result-wide v0

    const-wide/32 v2, 0x100000

    div-long/2addr v0, v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-wide v0

    .line 1641
    :catchall_0
    move-exception v0

    .line 1642
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method private ghostButton(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 3

    .line 1946
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1947
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1948
    const/high16 p1, 0x41500000    # 13.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1949
    const-string p1, "sans-serif-medium"

    const/4 v1, 0x0

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1950
    iget p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->textDim:I

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1951
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 1952
    const/high16 p1, 0x41200000    # 10.0f

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v2

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result p1

    invoke-virtual {v0, v1, v2, v1, p1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1953
    iget p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->textDim:I

    const/16 v2, 0x12

    invoke-direct {p0, p1, v2}, Lcom/termux/app/ux/UxLinuxActivity;->withAlpha(II)I

    move-result p1

    const/high16 v2, 0x41400000    # 12.0f

    invoke-direct {p0, p1, v2, v1}, Lcom/termux/app/ux/UxLinuxActivity;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1954
    return-object v0
.end method

.method private handleDesktopLine(Ljava/lang/String;)V
    .locals 3

    .line 1074
    const-string v0, "@@INFO:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 1075
    const/4 v0, 0x7

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 1076
    const-string v0, "running=1"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 1077
    iput-boolean v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopRunning:Z

    goto :goto_0

    .line 1078
    :cond_0
    const-string v0, "running=0"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    .line 1079
    iput-boolean v2, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopRunning:Z

    goto :goto_0

    .line 1080
    :cond_1
    const-string v0, "xvnc=1"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1081
    iput-boolean v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopInstalled:Z

    goto :goto_0

    .line 1082
    :cond_2
    const-string v0, "xvnc=0"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 1083
    iput-boolean v2, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopInstalled:Z

    .line 1085
    :cond_3
    :goto_0
    return-void

    .line 1087
    :cond_4
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxLinuxActivity;->handleLine(Ljava/lang/String;)V

    .line 1088
    return-void
.end method

.method private handleLine(Ljava/lang/String;)V
    .locals 3

    .line 1382
    const-string v0, "@@STAGE:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/16 v1, 0x8

    if-eqz v0, :cond_0

    .line 1383
    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 1384
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/termux/app/ux/UxLinuxActivity$20;

    invoke-direct {v1, p0, p1}, Lcom/termux/app/ux/UxLinuxActivity$20;-><init>(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1393
    return-void

    .line 1395
    :cond_0
    const-string v0, "@@INFO:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1396
    return-void

    .line 1398
    :cond_1
    const-string v0, "@@ERROR:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1399
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u2718 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxLinuxActivity;->appendLog(Ljava/lang/String;)V

    .line 1400
    return-void

    .line 1402
    :cond_2
    const-string v0, "@@DONE"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1403
    return-void

    .line 1405
    :cond_3
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxLinuxActivity;->appendLog(Ljava/lang/String;)V

    .line 1406
    return-void
.end method

.method static hasRootfs(Ljava/io/File;)Z
    .locals 2

    .line 1714
    new-instance v0, Ljava/io/File;

    const-string v1, "usr/lib/os-release"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_1

    new-instance v0, Ljava/io/File;

    const-string v1, "etc/os-release"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1715
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_1

    new-instance v0, Ljava/io/File;

    const-string v1, "etc/apk/world"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1716
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_1

    new-instance v0, Ljava/io/File;

    const-string v1, "etc/debian_version"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1717
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_1

    new-instance v0, Ljava/io/File;

    const-string v1, "etc/alpine-release"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1718
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    .line 1714
    :goto_1
    return p0
.end method

.method private home()Ljava/lang/String;
    .locals 1

    .line 1924
    invoke-static {p0}, Lcom/termux/app/ux/UxLinuxActivity;->homePath(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static homePath(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 1908
    const-string v0, "HOME"

    invoke-static {v0}, Ljava/lang/System;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1909
    if-eqz v0, :cond_0

    const-string v1, "/files/home"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1910
    return-object v0

    .line 1912
    :cond_0
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "home"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static isSymlink(Ljava/io/File;)Z
    .locals 0

    .line 1681
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/system/Os;->lstat(Ljava/lang/String;)Landroid/system/StructStat;

    move-result-object p0

    .line 1682
    iget p0, p0, Landroid/system/StructStat;->st_mode:I

    invoke-static {p0}, Landroid/system/OsConstants;->S_ISLNK(I)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 1683
    :catchall_0
    move-exception p0

    .line 1684
    const/4 p0, 0x0

    return p0
.end method

.method private killTree(Ljava/lang/Process;Ljava/lang/String;)V
    .locals 5

    .line 821
    const-string v0, "-"

    const-string v1, "/system/bin/kill"

    const/4 v2, 0x0

    if-nez p2, :cond_0

    const/4 p2, 0x0

    goto :goto_0

    :cond_0
    :try_start_0
    invoke-direct {p0, p2}, Lcom/termux/app/ux/UxLinuxActivity;->readPidFile(Ljava/lang/String;)I

    move-result p2

    .line 822
    :goto_0
    if-gtz p2, :cond_2

    .line 823
    const-class p2, Ljava/lang/Process;

    const-string v3, "pid"

    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {p2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    .line 824
    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {p2, p1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    .line 825
    instance-of v2, p2, Ljava/lang/Integer;

    if-eqz v2, :cond_1

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    goto :goto_1

    :cond_1
    const/4 p2, -0x1

    .line 827
    :cond_2
    :goto_1
    if-lez p2, :cond_3

    .line 828
    new-instance v2, Ljava/lang/ProcessBuilder;

    const-string v3, "-TERM"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    filled-new-array {v1, v3, v4}, [Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Process;->waitFor()I

    .line 829
    const-wide/16 v2, 0x190

    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V

    .line 830
    new-instance v2, Ljava/lang/ProcessBuilder;

    const-string v3, "-KILL"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    filled-new-array {v1, v3, p2}, [Ljava/lang/String;

    move-result-object p2

    invoke-direct {v2, p2}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Process;->waitFor()I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 831
    return-void

    .line 834
    :cond_3
    goto :goto_2

    .line 833
    :catchall_0
    move-exception p2

    .line 836
    :goto_2
    :try_start_1
    invoke-virtual {p1}, Ljava/lang/Process;->destroy()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 838
    goto :goto_3

    .line 837
    :catchall_1
    move-exception p1

    .line 839
    :goto_3
    return-void
.end method

.method private label()Ljava/lang/String;
    .locals 2

    .line 516
    sget-object v0, Lcom/termux/app/ux/UxLinuxActivity;->DISTROS:[[Ljava/lang/String;

    iget v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->selected:I

    aget-object v0, v0, v1

    const/4 v1, 0x2

    aget-object v0, v0, v1

    return-object v0
.end method

.method static localIp()Ljava/lang/String;
    .locals 4

    .line 1325
    :try_start_0
    invoke-static {}, Ljava/net/NetworkInterface;->getNetworkInterfaces()Ljava/util/Enumeration;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->list(Ljava/util/Enumeration;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/net/NetworkInterface;

    .line 1326
    invoke-virtual {v1}, Ljava/net/NetworkInterface;->isUp()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Ljava/net/NetworkInterface;->isLoopback()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1327
    goto :goto_0

    .line 1329
    :cond_1
    invoke-virtual {v1}, Ljava/net/NetworkInterface;->getName()Ljava/lang/String;

    move-result-object v2

    .line 1330
    if-eqz v2, :cond_0

    const-string v3, "rmnet"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_0

    const-string v3, "dummy"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_0

    const-string v3, "tun"

    .line 1331
    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_0

    const-string v3, "p2p"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 1332
    goto :goto_0

    .line 1334
    :cond_2
    invoke-virtual {v1}, Ljava/net/NetworkInterface;->getInterfaceAddresses()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/net/InterfaceAddress;

    .line 1335
    invoke-virtual {v2}, Ljava/net/InterfaceAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v2

    .line 1336
    instance-of v3, v2, Ljava/net/Inet4Address;

    if-eqz v3, :cond_3

    invoke-virtual {v2}, Ljava/net/InetAddress;->isLoopbackAddress()Z

    move-result v3

    if-nez v3, :cond_3

    .line 1337
    invoke-virtual {v2}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 1339
    :cond_3
    goto :goto_1

    .line 1340
    :cond_4
    goto :goto_0

    .line 1342
    :cond_5
    goto :goto_2

    .line 1341
    :catchall_0
    move-exception v0

    .line 1343
    :goto_2
    const-string v0, ""

    return-object v0
.end method

.method private static logCurrent(Lcom/termux/app/TermuxActivity;Lcom/termux/terminal/TerminalSession;Ljava/lang/String;)V
    .locals 3

    .line 1535
    const-string v0, "UxLinux"

    :try_start_0
    invoke-virtual {p0}, Lcom/termux/app/TermuxActivity;->getCurrentSession()Lcom/termux/terminal/TerminalSession;

    move-result-object p0

    .line 1536
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "cur["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, "]="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    .line 1537
    if-nez p0, :cond_0

    const-string v1, "null"

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/termux/terminal/TerminalSession;->mHandle:Ljava/lang/String;

    :goto_0
    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, " target="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object v1, p1, Lcom/termux/terminal/TerminalSession;->mHandle:Ljava/lang/String;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, " same="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    if-ne p0, p1, :cond_1

    const/4 p0, 0x1

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    :goto_1
    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1536
    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1541
    goto :goto_2

    .line 1539
    :catchall_0
    move-exception p0

    .line 1540
    const-string p1, "probe failed"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1542
    :goto_2
    return-void
.end method

.method private static mapArch(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 1618
    const-string v0, "arm64"

    if-nez p0, :cond_0

    .line 1619
    return-object v0

    .line 1621
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 1622
    const-string v1, "aarch64"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_9

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_4

    .line 1625
    :cond_1
    const-string v1, "armv7"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_8

    const-string v1, "armv8l"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_3

    .line 1628
    :cond_2
    const-string v1, "x86_64"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const-string v2, "amd64"

    if-nez v1, :cond_7

    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    goto :goto_2

    .line 1631
    :cond_3
    const-string v1, "i686"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_6

    const-string v2, "i386"

    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4

    goto :goto_1

    .line 1634
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_5

    goto :goto_0

    :cond_5
    move-object v0, p0

    :goto_0
    return-object v0

    .line 1632
    :cond_6
    :goto_1
    return-object v1

    .line 1629
    :cond_7
    :goto_2
    return-object v2

    .line 1626
    :cond_8
    :goto_3
    const-string p0, "armhf"

    return-object p0

    .line 1623
    :cond_9
    :goto_4
    return-object v0
.end method

.method private onDesktopPrimary()V
    .locals 1

    .line 1091
    iget-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopBusy:Z

    if-eqz v0, :cond_0

    .line 1092
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->stopDesktopWork()V

    .line 1093
    return-void

    .line 1095
    :cond_0
    iget-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopInstalled:Z

    if-nez v0, :cond_1

    .line 1096
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->startDesktopInstall()V

    .line 1097
    return-void

    .line 1099
    :cond_1
    iget-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopRunning:Z

    if-eqz v0, :cond_2

    .line 1100
    const-string v0, "stop"

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxLinuxActivity;->runDesktopToggle(Ljava/lang/String;)V

    goto :goto_0

    .line 1102
    :cond_2
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->startDesktopServe()V

    .line 1104
    :goto_0
    return-void
.end method

.method private onInstallFinished(I)V
    .locals 3

    .line 882
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->proc:Ljava/lang/Process;

    .line 883
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->busy:Z

    .line 884
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->progress:Landroid/widget/ProgressBar;

    if-eqz v0, :cond_0

    .line 885
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->progress:Landroid/widget/ProgressBar;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 887
    :cond_0
    iget-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->cancelRequested:Z

    const v1, -0x1ab7b3

    if-eqz v0, :cond_2

    .line 888
    iget-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    if-eqz p1, :cond_1

    .line 889
    iget-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    const-string v0, "\u5df2\u53d6\u6d88"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 890
    iget-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 892
    :cond_1
    const-string p1, "\u5b89\u88c5\u5df2\u53d6\u6d88\u3002"

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxLinuxActivity;->appendLog(Ljava/lang/String;)V

    .line 893
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->dropPartialRootfs()V

    .line 894
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->refreshEnvAsync()V

    .line 895
    return-void

    .line 897
    :cond_2
    if-nez p1, :cond_4

    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->rootfsDir()Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->hasRootfs(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->startScript()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 898
    iget-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    if-eqz p1, :cond_3

    .line 899
    iget-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    const-string v0, "\u5b8c\u6210"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 900
    iget-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    const v0, -0xd057b1

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 902
    :cond_3
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u2714 "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->label()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " \u5b89\u88c5\u5b8c\u6210\uff0c\u53ef\u4ee5\u8fdb\u5165\u5bb9\u5668\u4e86\u3002"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxLinuxActivity;->appendLog(Ljava/lang/String;)V

    .line 903
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->installed:Z

    .line 904
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->refreshEnvAsync()V

    .line 905
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->refreshState()V

    .line 906
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->refreshDesktopAsync()V

    .line 907
    return-void

    .line 909
    :cond_4
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    if-eqz v0, :cond_5

    .line 910
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    const-string v2, "\u5931\u8d25"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 911
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 913
    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u2718 \u5b89\u88c5\u7ed3\u675f\uff08\u9000\u51fa\u7801 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\uff09\uff0c\u8bf7\u67e5\u770b\u4e0a\u9762\u7684\u65e5\u5fd7\u3002"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxLinuxActivity;->appendLog(Ljava/lang/String;)V

    .line 914
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->refreshEnvAsync()V

    .line 915
    return-void
.end method

.method private onPrimary()V
    .locals 3

    .line 633
    iget-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->busy:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 634
    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxLinuxActivity;->stopInstall(Z)V

    .line 635
    return-void

    .line 637
    :cond_0
    iget-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->installed:Z

    if-eqz v0, :cond_3

    .line 638
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->startScript()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_1

    .line 641
    const/4 v0, 0x1

    invoke-direct {p0, v1, v0}, Lcom/termux/app/ux/UxLinuxActivity;->startInstall(ZZ)V

    .line 642
    return-void

    .line 644
    :cond_1
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->distro()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->suite()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/termux/app/ux/UxLinuxActivity;->arch:Ljava/lang/String;

    invoke-static {p0, v0, v1, v2}, Lcom/termux/app/ux/UxLinuxActivity;->enterContainer(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 645
    const-string v0, "\u5148\u5728\u7ec8\u7aef\u9875\u65b0\u5efa\u4e00\u4e2a\u4f1a\u8bdd\uff0c\u518d\u8fdb\u5165\u5bb9\u5668"

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxLinuxActivity;->toast(Ljava/lang/String;)V

    .line 647
    :cond_2
    return-void

    .line 649
    :cond_3
    invoke-direct {p0, v1, v1}, Lcom/termux/app/ux/UxLinuxActivity;->startInstall(ZZ)V

    .line 650
    return-void
.end method

.method private prefix()Ljava/lang/String;
    .locals 1

    .line 1928
    invoke-static {p0}, Lcom/termux/app/ux/UxLinuxActivity;->prefixPath(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static prefixPath(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 1916
    const-string v0, "PREFIX"

    invoke-static {v0}, Ljava/lang/System;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1917
    if-eqz v0, :cond_0

    const-string v1, "/files/usr"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1918
    return-object v0

    .line 1920
    :cond_0
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "usr"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private readPidFile(Ljava/lang/String;)I
    .locals 4

    .line 868
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->home()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/.suroot/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 869
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result p1

    if-nez p1, :cond_0

    .line 870
    return v0

    .line 872
    :cond_0
    new-instance p1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/FileReader;

    invoke-direct {v2, v1}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {p1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 873
    invoke-virtual {p1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    .line 874
    invoke-virtual {p1}, Ljava/io/BufferedReader;->close()V

    .line 875
    if-nez v1, :cond_1

    :goto_0
    goto :goto_1

    :cond_1
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :goto_1
    return v0

    .line 876
    :catchall_0
    move-exception p1

    .line 877
    return v0
.end method

.method private static readText(Ljava/io/File;)Ljava/lang/String;
    .locals 5

    .line 1885
    nop

    .line 1887
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 1888
    :try_start_1
    new-instance p0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 1889
    const/16 v2, 0x2000

    new-array v2, v2, [B

    .line 1891
    :goto_0
    invoke-virtual {v1, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_0

    .line 1892
    const/4 v4, 0x0

    invoke-virtual {p0, v2, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 1894
    :cond_0
    new-instance v2, Ljava/lang/String;

    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    const-string v3, "UTF-8"

    invoke-direct {v2, p0, v3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1898
    nop

    .line 1900
    :try_start_2
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1902
    goto :goto_1

    .line 1901
    :catchall_0
    move-exception p0

    .line 1894
    :goto_1
    return-object v2

    .line 1895
    :catchall_1
    move-exception p0

    goto :goto_2

    :catchall_2
    move-exception p0

    move-object v1, v0

    .line 1896
    :goto_2
    nop

    .line 1898
    if-eqz v1, :cond_1

    .line 1900
    :try_start_3
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 1902
    goto :goto_3

    .line 1901
    :catchall_3
    move-exception p0

    .line 1896
    :cond_1
    :goto_3
    return-object v0
.end method

.method private refreshChips()V
    .locals 7

    .line 492
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lcom/termux/app/ux/UxLinuxActivity;->chips:[Landroid/widget/TextView;

    array-length v2, v2

    if-ge v1, v2, :cond_5

    .line 493
    iget-object v2, p0, Lcom/termux/app/ux/UxLinuxActivity;->chips:[Landroid/widget/TextView;

    aget-object v2, v2, v1

    if-nez v2, :cond_0

    .line 494
    goto :goto_5

    .line 496
    :cond_0
    iget v2, p0, Lcom/termux/app/ux/UxLinuxActivity;->selected:I

    if-ne v1, v2, :cond_1

    const/4 v2, 0x1

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    .line 497
    :goto_1
    iget-object v3, p0, Lcom/termux/app/ux/UxLinuxActivity;->chips:[Landroid/widget/TextView;

    aget-object v3, v3, v1

    if-eqz v2, :cond_2

    iget v4, p0, Lcom/termux/app/ux/UxLinuxActivity;->accent:I

    const/16 v5, 0x1f

    invoke-direct {p0, v4, v5}, Lcom/termux/app/ux/UxLinuxActivity;->withAlpha(II)I

    move-result v4

    goto :goto_2

    :cond_2
    iget v4, p0, Lcom/termux/app/ux/UxLinuxActivity;->cardBg:I

    .line 498
    :goto_2
    if-eqz v2, :cond_3

    iget v5, p0, Lcom/termux/app/ux/UxLinuxActivity;->accent:I

    const/16 v6, 0x66

    invoke-direct {p0, v5, v6}, Lcom/termux/app/ux/UxLinuxActivity;->withAlpha(II)I

    move-result v5

    goto :goto_3

    :cond_3
    iget v5, p0, Lcom/termux/app/ux/UxLinuxActivity;->stroke:I

    .line 497
    :goto_3
    const/high16 v6, 0x41600000    # 14.0f

    invoke-direct {p0, v4, v6, v5}, Lcom/termux/app/ux/UxLinuxActivity;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 499
    iget-object v3, p0, Lcom/termux/app/ux/UxLinuxActivity;->chips:[Landroid/widget/TextView;

    aget-object v3, v3, v1

    if-eqz v2, :cond_4

    iget v4, p0, Lcom/termux/app/ux/UxLinuxActivity;->accent:I

    goto :goto_4

    :cond_4
    iget v4, p0, Lcom/termux/app/ux/UxLinuxActivity;->textDim:I

    :goto_4
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 500
    iget-object v3, p0, Lcom/termux/app/ux/UxLinuxActivity;->chips:[Landroid/widget/TextView;

    aget-object v3, v3, v1

    .line 501
    nop

    .line 500
    const-string v4, "sans-serif-medium"

    invoke-static {v4, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 492
    :goto_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 503
    :cond_5
    return-void
.end method

.method private refreshDesktopAsync()V
    .locals 3

    .line 1000
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/termux/app/ux/UxLinuxActivity$16;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxLinuxActivity$16;-><init>(Lcom/termux/app/ux/UxLinuxActivity;)V

    const-string v2, "ux-desktop-probe"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1020
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 1021
    return-void
.end method

.method private refreshDesktopUi()V
    .locals 8

    .line 924
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopCard:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    .line 925
    return-void

    .line 927
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopCard:Landroid/widget/LinearLayout;

    iget-boolean v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->busy:Z

    const/16 v2, 0x8

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    const/16 v1, 0x8

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 928
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopAddr:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 929
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/termux/app/ux/UxLinuxActivity;->localIp()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x170d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopAddr:Ljava/lang/String;

    .line 931
    :cond_2
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPill:Landroid/widget/TextView;

    const/16 v1, 0x14

    if-eqz v0, :cond_6

    .line 932
    iget-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopBusy:Z

    const/16 v4, 0x1a

    const/high16 v5, 0x41100000    # 9.0f

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopInstalled:Z

    if-nez v0, :cond_3

    .line 933
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPill:Landroid/widget/TextView;

    const-string v6, "\u5b89\u88c5\u4e2d"

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 934
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPill:Landroid/widget/TextView;

    iget v6, p0, Lcom/termux/app/ux/UxLinuxActivity;->accent:I

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 935
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPill:Landroid/widget/TextView;

    iget v6, p0, Lcom/termux/app/ux/UxLinuxActivity;->accent:I

    invoke-direct {p0, v6, v4}, Lcom/termux/app/ux/UxLinuxActivity;->withAlpha(II)I

    move-result v4

    invoke-direct {p0, v4, v5, v3}, Lcom/termux/app/ux/UxLinuxActivity;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_1

    .line 936
    :cond_3
    iget-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopRunning:Z

    if-eqz v0, :cond_4

    .line 937
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPill:Landroid/widget/TextView;

    const-string v6, "\u8fd0\u884c\u4e2d"

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 938
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPill:Landroid/widget/TextView;

    const v6, -0xd057b1

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 939
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPill:Landroid/widget/TextView;

    invoke-direct {p0, v6, v4}, Lcom/termux/app/ux/UxLinuxActivity;->withAlpha(II)I

    move-result v4

    invoke-direct {p0, v4, v5, v3}, Lcom/termux/app/ux/UxLinuxActivity;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_1

    .line 940
    :cond_4
    iget-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopInstalled:Z

    if-eqz v0, :cond_5

    .line 941
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPill:Landroid/widget/TextView;

    const-string v4, "\u5df2\u5b89\u88c5"

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 942
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPill:Landroid/widget/TextView;

    iget v4, p0, Lcom/termux/app/ux/UxLinuxActivity;->textDim:I

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 943
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPill:Landroid/widget/TextView;

    iget v4, p0, Lcom/termux/app/ux/UxLinuxActivity;->textDim:I

    invoke-direct {p0, v4, v1}, Lcom/termux/app/ux/UxLinuxActivity;->withAlpha(II)I

    move-result v4

    invoke-direct {p0, v4, v5, v3}, Lcom/termux/app/ux/UxLinuxActivity;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_1

    .line 945
    :cond_5
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPill:Landroid/widget/TextView;

    const-string v4, "\u672a\u5b89\u88c5"

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 946
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPill:Landroid/widget/TextView;

    iget v4, p0, Lcom/termux/app/ux/UxLinuxActivity;->textDim:I

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 947
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPill:Landroid/widget/TextView;

    iget v4, p0, Lcom/termux/app/ux/UxLinuxActivity;->textDim:I

    invoke-direct {p0, v4, v1}, Lcom/termux/app/ux/UxLinuxActivity;->withAlpha(II)I

    move-result v4

    invoke-direct {p0, v4, v5, v3}, Lcom/termux/app/ux/UxLinuxActivity;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 950
    :cond_6
    :goto_1
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopSub:Landroid/widget/TextView;

    if-eqz v0, :cond_a

    .line 951
    iget-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopBusy:Z

    if-eqz v0, :cond_7

    iget-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopInstalled:Z

    if-nez v0, :cond_7

    .line 952
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopSub:Landroid/widget/TextView;

    const-string v4, "\u6b63\u5728\u901a\u8fc7 Termux \u5305\u7ba1\u7406\u5668\u5b89\u88c5\uff0c\u8fdb\u5ea6\u89c1\u4e0b\u65b9\u65e5\u5fd7\u3002\n\u9996\u6b21\u5b89\u88c5\u4f1a\u4e0b\u8f7d\u7ea6 250 MB\uff0c\u5efa\u8bae\u63a5 Wi-Fi\u3002"

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2

    .line 954
    :cond_7
    iget-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopInstalled:Z

    if-nez v0, :cond_8

    .line 955
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopSub:Landroid/widget/TextView;

    const-string v4, "\u88c5 XFCE4 \u684c\u9762 + TigerVNC \u670d\u52a1\uff0c\u4e4b\u540e\u7528\u7535\u8111/\u624b\u673a\u7684 VNC \u5ba2\u6237\u7aef\u8fde\u8fdb\u6765\u3002\n\u684c\u9762\u8dd1\u5728 Termux \u4fa7\uff1aAndroid \u7981\u6b62\u5e94\u7528\u5efa\u786c\u94fe\u63a5\u3001\u4e5f\u6321\u4f4f\u4e86\u5bb9\u5668\u91cc\u7684 dbus\uff0c\u6240\u4ee5\u5728 proot \u91cc apt/apk \u88c5\u4e0d\u4e86 XFCE\u3002"

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2

    .line 958
    :cond_8
    iget-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopRunning:Z

    if-eqz v0, :cond_9

    .line 959
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopSub:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "VNC \u5ba2\u6237\u7aef\u91cc\u8f93\u5165 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopAddr:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " \u8fde\u63a5\n\u5206\u8fa8\u7387 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "1280x720"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " \u00b7 \u65e0\u5bc6\u7801\uff0c\u4ec5\u9650\u540c\u4e00\u5c40\u57df\u7f51"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2

    .line 962
    :cond_9
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopSub:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u5df2\u5b89\u88c5 \u00b7 \u7aef\u53e3 5901 \u00b7 \u5206\u8fa8\u7387 1280x720\n\u542f\u52a8\u540e\u5373\u53ef\u7528 VNC \u5ba2\u6237\u7aef\u8fde\u63a5 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopAddr:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 966
    :cond_a
    :goto_2
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPrimary:Landroid/widget/TextView;

    if-eqz v0, :cond_f

    .line 967
    iget-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopBusy:Z

    const/16 v4, 0x4d

    const/high16 v5, 0x41400000    # 12.0f

    const v6, -0x1ab7b3

    if-eqz v0, :cond_c

    .line 968
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPrimary:Landroid/widget/TextView;

    iget-boolean v7, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopInstalled:Z

    if-eqz v7, :cond_b

    const-string v7, "\u5904\u7406\u4e2d\u2026"

    goto :goto_3

    :cond_b
    const-string v7, "\u53d6\u6d88\u5b89\u88c5"

    :goto_3
    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 969
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPrimary:Landroid/widget/TextView;

    invoke-direct {p0, v6, v1}, Lcom/termux/app/ux/UxLinuxActivity;->withAlpha(II)I

    move-result v1

    .line 970
    invoke-direct {p0, v6, v4}, Lcom/termux/app/ux/UxLinuxActivity;->withAlpha(II)I

    move-result v4

    .line 969
    invoke-direct {p0, v1, v5, v4}, Lcom/termux/app/ux/UxLinuxActivity;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 971
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPrimary:Landroid/widget/TextView;

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_4

    .line 972
    :cond_c
    iget-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopInstalled:Z

    const/4 v7, -0x1

    if-nez v0, :cond_d

    .line 973
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPrimary:Landroid/widget/TextView;

    const-string v1, "\u5b89\u88c5 XFCE4 + VNC"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 974
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPrimary:Landroid/widget/TextView;

    iget v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->accent:I

    invoke-direct {p0, v1, v5, v3}, Lcom/termux/app/ux/UxLinuxActivity;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 975
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPrimary:Landroid/widget/TextView;

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_4

    .line 976
    :cond_d
    iget-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopRunning:Z

    if-eqz v0, :cond_e

    .line 977
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPrimary:Landroid/widget/TextView;

    const-string v7, "\u505c\u6b62 VNC \u670d\u52a1"

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 978
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPrimary:Landroid/widget/TextView;

    invoke-direct {p0, v6, v1}, Lcom/termux/app/ux/UxLinuxActivity;->withAlpha(II)I

    move-result v1

    .line 979
    invoke-direct {p0, v6, v4}, Lcom/termux/app/ux/UxLinuxActivity;->withAlpha(II)I

    move-result v4

    .line 978
    invoke-direct {p0, v1, v5, v4}, Lcom/termux/app/ux/UxLinuxActivity;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 980
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPrimary:Landroid/widget/TextView;

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_4

    .line 982
    :cond_e
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPrimary:Landroid/widget/TextView;

    const-string v1, "\u542f\u52a8 VNC \u670d\u52a1"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 983
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPrimary:Landroid/widget/TextView;

    iget v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->accent:I

    invoke-direct {p0, v1, v5, v3}, Lcom/termux/app/ux/UxLinuxActivity;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 984
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPrimary:Landroid/widget/TextView;

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 987
    :cond_f
    :goto_4
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopCopy:Landroid/widget/TextView;

    if-eqz v0, :cond_11

    .line 988
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopCopy:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopInstalled:Z

    if-eqz v1, :cond_10

    iget-boolean v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopRunning:Z

    if-eqz v1, :cond_10

    const/4 v2, 0x0

    :cond_10
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 990
    :cond_11
    return-void
.end method

.method private refreshEnvAsync()V
    .locals 3

    .line 533
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->rootfsPath()Ljava/lang/String;

    move-result-object v0

    .line 534
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/termux/app/ux/UxLinuxActivity$9;

    invoke-direct {v2, p0, v0}, Lcom/termux/app/ux/UxLinuxActivity$9;-><init>(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)V

    const-string v0, "ux-linux-env"

    invoke-direct {v1, v2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 561
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 562
    return-void
.end method

.method private refreshState()V
    .locals 7

    .line 565
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->envLine:Landroid/widget/TextView;

    if-eqz v0, :cond_2

    .line 566
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->envLine:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/termux/app/ux/UxLinuxActivity;->arch:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/termux/app/ux/UxLinuxActivity;->prootReady:Z

    if-eqz v2, :cond_0

    const-string v2, " \u00b7 proot \u5c31\u7eea"

    goto :goto_0

    :cond_0
    const-string v2, " \u00b7 proot \u5f85\u5b89\u88c5"

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u00b7 \u5269\u4f59 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p0, Lcom/termux/app/ux/UxLinuxActivity;->freeMb:J

    .line 567
    invoke-direct {p0, v2, v3}, Lcom/termux/app/ux/UxLinuxActivity;->formatMb(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 566
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 569
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->envLine:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->prootReady:Z

    if-eqz v1, :cond_1

    iget v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->textDim:I

    goto :goto_1

    :cond_1
    const v1, -0x4bacf7

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 571
    :cond_2
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->stateTitle:Landroid/widget/TextView;

    if-eqz v0, :cond_3

    .line 572
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->stateTitle:Landroid/widget/TextView;

    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->label()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 576
    :cond_3
    iget-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->installed:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->startScript()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_4

    const/4 v0, 0x1

    goto :goto_2

    :cond_4
    const/4 v0, 0x0

    .line 577
    :goto_2
    iget-object v2, p0, Lcom/termux/app/ux/UxLinuxActivity;->statePill:Landroid/widget/TextView;

    if-eqz v2, :cond_c

    .line 578
    iget-object v2, p0, Lcom/termux/app/ux/UxLinuxActivity;->statePill:Landroid/widget/TextView;

    iget-boolean v3, p0, Lcom/termux/app/ux/UxLinuxActivity;->busy:Z

    if-eqz v3, :cond_5

    const-string v3, "\u5b89\u88c5\u4e2d"

    goto :goto_3

    :cond_5
    if-eqz v0, :cond_6

    const-string v3, "\u5df2\u5b89\u88c5"

    goto :goto_3

    :cond_6
    iget-boolean v3, p0, Lcom/termux/app/ux/UxLinuxActivity;->installed:Z

    if-eqz v3, :cond_7

    const-string v3, "\u5f85\u4fee\u590d"

    goto :goto_3

    :cond_7
    const-string v3, "\u672a\u5b89\u88c5"

    :goto_3
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 579
    iget-object v2, p0, Lcom/termux/app/ux/UxLinuxActivity;->statePill:Landroid/widget/TextView;

    iget-boolean v3, p0, Lcom/termux/app/ux/UxLinuxActivity;->busy:Z

    const v4, -0xd057b1

    if-nez v3, :cond_9

    if-nez v0, :cond_8

    goto :goto_4

    :cond_8
    const v3, -0xd057b1

    goto :goto_5

    :cond_9
    :goto_4
    const v3, -0x756b5a

    :goto_5
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 580
    iget-object v2, p0, Lcom/termux/app/ux/UxLinuxActivity;->statePill:Landroid/widget/TextView;

    .line 581
    iget-boolean v3, p0, Lcom/termux/app/ux/UxLinuxActivity;->busy:Z

    if-eqz v3, :cond_a

    iget v4, p0, Lcom/termux/app/ux/UxLinuxActivity;->accent:I

    goto :goto_6

    :cond_a
    if-eqz v0, :cond_b

    goto :goto_6

    :cond_b
    iget v4, p0, Lcom/termux/app/ux/UxLinuxActivity;->textDim:I

    .line 580
    :goto_6
    const/16 v3, 0x1a

    invoke-direct {p0, v4, v3}, Lcom/termux/app/ux/UxLinuxActivity;->withAlpha(II)I

    move-result v3

    const/high16 v4, 0x41100000    # 9.0f

    invoke-direct {p0, v3, v4, v1}, Lcom/termux/app/ux/UxLinuxActivity;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 583
    :cond_c
    iget-object v2, p0, Lcom/termux/app/ux/UxLinuxActivity;->stateSub:Landroid/widget/TextView;

    if-eqz v2, :cond_13

    .line 584
    iget-boolean v2, p0, Lcom/termux/app/ux/UxLinuxActivity;->busy:Z

    if-eqz v2, :cond_d

    .line 585
    iget-object v2, p0, Lcom/termux/app/ux/UxLinuxActivity;->stateSub:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u6b63\u5728\u5b89\u88c5 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->label()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\uff0c\u5b8c\u6210\u540e\u53ef\u76f4\u63a5\u8fdb\u5165\u5bb9\u5668\u3002"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_a

    .line 586
    :cond_d
    const-string v2, "\u2014"

    const-string v3, "\u5360\u7528 "

    if-eqz v0, :cond_f

    .line 587
    iget-object v4, p0, Lcom/termux/app/ux/UxLinuxActivity;->stateSub:Landroid/widget/TextView;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v5, p0, Lcom/termux/app/ux/UxLinuxActivity;->installedSize:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_e

    goto :goto_7

    :cond_e
    iget-object v2, p0, Lcom/termux/app/ux/UxLinuxActivity;->installedSize:Ljava/lang/String;

    :goto_7
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u00b7 \u542f\u52a8\u811a\u672c start-"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 588
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->distro()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".sh"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 587
    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_a

    .line 589
    :cond_f
    iget-boolean v4, p0, Lcom/termux/app/ux/UxLinuxActivity;->installed:Z

    if-eqz v4, :cond_11

    .line 590
    iget-object v4, p0, Lcom/termux/app/ux/UxLinuxActivity;->stateSub:Landroid/widget/TextView;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v5, p0, Lcom/termux/app/ux/UxLinuxActivity;->installedSize:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_10

    goto :goto_8

    :cond_10
    iget-object v2, p0, Lcom/termux/app/ux/UxLinuxActivity;->installedSize:Ljava/lang/String;

    :goto_8
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u00b7 \u4e0a\u6b21\u5b89\u88c5\u6ca1\u8d70\u5b8c\uff0c\u7f3a\u5c11\u542f\u52a8\u811a\u672c\n\u70b9\u300c\u4fee\u590d\u5b89\u88c5\u300d\u8865\u5b8c\u914d\u7f6e\uff08\u4e0d\u91cd\u65b0\u4e0b\u8f7d\uff09"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_a

    .line 593
    :cond_11
    iget-object v2, p0, Lcom/termux/app/ux/UxLinuxActivity;->stateSub:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u5c06\u4e0b\u8f7d "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->label()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/termux/app/ux/UxLinuxActivity;->arch:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ") \u5230\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 594
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->rootfsPath()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->home()Ljava/lang/String;

    move-result-object v5

    const-string v6, "~"

    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n\u9996\u6b21\u5b89\u88c5\u9700\u8981\u4e0b\u8f7d\u7ea6 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 595
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->distro()Ljava/lang/String;

    move-result-object v4

    const-string v5, "alpine"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_12

    const-string v4, "3\u20135 MB"

    goto :goto_9

    :cond_12
    const-string v4, "150\u2013220 MB"

    :goto_9
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\u3002"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 593
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 598
    :cond_13
    :goto_a
    iget-object v2, p0, Lcom/termux/app/ux/UxLinuxActivity;->primaryBtn:Landroid/widget/TextView;

    if-eqz v2, :cond_17

    .line 599
    iget-boolean v2, p0, Lcom/termux/app/ux/UxLinuxActivity;->busy:Z

    const/high16 v3, 0x41400000    # 12.0f

    if-eqz v2, :cond_14

    .line 600
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->primaryBtn:Landroid/widget/TextView;

    const-string v2, "\u53d6\u6d88\u5b89\u88c5"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 601
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->primaryBtn:Landroid/widget/TextView;

    const/16 v2, 0x14

    const v4, -0x1ab7b3

    invoke-direct {p0, v4, v2}, Lcom/termux/app/ux/UxLinuxActivity;->withAlpha(II)I

    move-result v2

    .line 602
    const/16 v5, 0x4d

    invoke-direct {p0, v4, v5}, Lcom/termux/app/ux/UxLinuxActivity;->withAlpha(II)I

    move-result v5

    .line 601
    invoke-direct {p0, v2, v3, v5}, Lcom/termux/app/ux/UxLinuxActivity;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 603
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->primaryBtn:Landroid/widget/TextView;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_b

    .line 604
    :cond_14
    const/4 v2, -0x1

    if-eqz v0, :cond_15

    .line 605
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->primaryBtn:Landroid/widget/TextView;

    const-string v4, "\u8fdb\u5165\u5bb9\u5668"

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 606
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->primaryBtn:Landroid/widget/TextView;

    iget v4, p0, Lcom/termux/app/ux/UxLinuxActivity;->accent:I

    invoke-direct {p0, v4, v3, v1}, Lcom/termux/app/ux/UxLinuxActivity;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 607
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->primaryBtn:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_b

    .line 608
    :cond_15
    iget-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->installed:Z

    if-eqz v0, :cond_16

    .line 609
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->primaryBtn:Landroid/widget/TextView;

    const-string v4, "\u4fee\u590d\u5b89\u88c5"

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 610
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->primaryBtn:Landroid/widget/TextView;

    iget v4, p0, Lcom/termux/app/ux/UxLinuxActivity;->accent:I

    invoke-direct {p0, v4, v3, v1}, Lcom/termux/app/ux/UxLinuxActivity;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 611
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->primaryBtn:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_b

    .line 613
    :cond_16
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->primaryBtn:Landroid/widget/TextView;

    const-string v4, "\u5f00\u59cb\u5b89\u88c5"

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 614
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->primaryBtn:Landroid/widget/TextView;

    iget v4, p0, Lcom/termux/app/ux/UxLinuxActivity;->accent:I

    invoke-direct {p0, v4, v3, v1}, Lcom/termux/app/ux/UxLinuxActivity;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 615
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->primaryBtn:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 618
    :cond_17
    :goto_b
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->secondaryRow:Landroid/widget/LinearLayout;

    const/16 v2, 0x8

    if-eqz v0, :cond_19

    .line 619
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->secondaryRow:Landroid/widget/LinearLayout;

    iget-boolean v3, p0, Lcom/termux/app/ux/UxLinuxActivity;->installed:Z

    if-eqz v3, :cond_18

    iget-boolean v3, p0, Lcom/termux/app/ux/UxLinuxActivity;->busy:Z

    if-nez v3, :cond_18

    const/4 v3, 0x0

    goto :goto_c

    :cond_18
    const/16 v3, 0x8

    :goto_c
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 621
    :cond_19
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->logCard:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_1c

    .line 622
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->logCard:Landroid/widget/LinearLayout;

    iget-boolean v3, p0, Lcom/termux/app/ux/UxLinuxActivity;->busy:Z

    if-nez v3, :cond_1b

    iget v3, p0, Lcom/termux/app/ux/UxLinuxActivity;->logLines:I

    if-lez v3, :cond_1a

    goto :goto_d

    :cond_1a
    const/16 v3, 0x8

    goto :goto_e

    :cond_1b
    :goto_d
    const/4 v3, 0x0

    :goto_e
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 624
    :cond_1c
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->progress:Landroid/widget/ProgressBar;

    if-eqz v0, :cond_1e

    .line 625
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->progress:Landroid/widget/ProgressBar;

    iget-boolean v3, p0, Lcom/termux/app/ux/UxLinuxActivity;->busy:Z

    if-eqz v3, :cond_1d

    goto :goto_f

    :cond_1d
    const/16 v1, 0x8

    :goto_f
    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 627
    :cond_1e
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->refreshDesktopUi()V

    .line 628
    return-void
.end method

.method private static repairStartScript(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    .line 1835
    nop

    .line 1836
    nop

    .line 1838
    const-string v0, "COMMAND=\"proot\""

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    const-string v2, "SUROOT=\""

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v1, :cond_0

    .line 1839
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, "\"\nPROOT=\"$SUROOT/bin/proot\"\n[ -x \"$PROOT\" ] || PROOT=proot\nexport PROOT_TMP_DIR=\"$SUROOT/tmp\"\nmkdir -p \"$PROOT_TMP_DIR\"\nCOMMAND=\"$PROOT\""

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 1846
    const-string v0, "COMMAND+=\" --link2symlink\"\n"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 1847
    const/4 v0, 0x1

    goto :goto_0

    .line 1838
    :cond_0
    const/4 v0, 0x0

    .line 1851
    :goto_0
    const-string v1, "PROOT=\"/bin/proot\""

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    const-string v6, "mkdir -p \"\"\n"

    if-nez v5, :cond_1

    const-string v5, "[ -x \"\" ]"

    invoke-virtual {p0, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_1

    .line 1852
    const-string v5, "PROOT_TMP_DIR=\"/tmp\""

    invoke-virtual {p0, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_1

    invoke-virtual {p0, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 1853
    :cond_1
    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 1854
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "unset LD_PRELOAD\nSUROOT=\""

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, "\"\n"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v5, "unset LD_PRELOAD\\n"

    invoke-virtual {p0, v5, v0}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1857
    :cond_2
    const-string v0, "PROOT=\"$SUROOT/bin/proot\""

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 1858
    const-string v0, "[ -x \"\" ] || PROOT=\"proot\""

    const-string v1, "[ -x \"$PROOT\" ] || PROOT=proot"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 1859
    const-string v0, "[ -x \"\" ] || PROOT=proot"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 1860
    const-string v0, "export PROOT_TMP_DIR=\"/tmp\""

    const-string v1, "export PROOT_TMP_DIR=\"$SUROOT/tmp\""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 1861
    const-string v0, "mkdir -p \"$PROOT_TMP_DIR\"\n"

    invoke-virtual {p0, v6, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 1862
    const-string v0, "COMMAND=\"\"\n"

    const-string v1, "COMMAND=\"$PROOT\"\n"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 1863
    const/4 v0, 0x1

    .line 1867
    :cond_3
    const-string v1, "$SUROOT/bin/proot"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, "/bin/proot"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    .line 1868
    const-string v1, "\nCOMMAND="

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    .line 1869
    if-ltz v1, :cond_4

    .line 1870
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    add-int/2addr v1, v3

    invoke-virtual {p0, v4, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\"\nPROOT=\"$SUROOT/bin/proot\"\n[ -x \"$PROOT\" ] || PROOT=proot\nexport PROOT_TMP_DIR=\"$SUROOT/tmp\"\nmkdir -p \"$PROOT_TMP_DIR\"\n"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 1876
    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1877
    goto :goto_1

    .line 1881
    :cond_4
    move v3, v0

    :goto_1
    if-eqz v3, :cond_5

    goto :goto_2

    :cond_5
    const/4 p0, 0x0

    :goto_2
    return-object p0
.end method

.method private resolveTheme()V
    .locals 3

    .line 1972
    invoke-virtual {p0}, Lcom/termux/app/ux/UxLinuxActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v0, v0, 0x30

    const/16 v1, 0x20

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 1974
    :goto_0
    if-eqz v0, :cond_1

    const v1, -0xf1efed

    goto :goto_1

    :cond_1
    const v1, -0xa0908

    :goto_1
    const-string v2, "uxBg"

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/UxLinuxActivity;->themeColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->pageBg:I

    .line 1975
    if-eqz v0, :cond_2

    const v1, -0xe8e5e1

    goto :goto_2

    :cond_2
    const/4 v1, -0x1

    :goto_2
    const-string v2, "uxSurface"

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/UxLinuxActivity;->themeColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->cardBg:I

    .line 1976
    if-eqz v0, :cond_3

    const v1, -0xd9d4cd

    goto :goto_3

    :cond_3
    const v1, -0x191714

    :goto_3
    const-string v2, "uxDivider"

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/UxLinuxActivity;->themeColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->stroke:I

    .line 1977
    if-eqz v0, :cond_4

    const v1, -0xd0b09

    goto :goto_4

    :cond_4
    const v1, -0xeeebe8

    :goto_4
    const-string v2, "uxText"

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/UxLinuxActivity;->themeColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->textMain:I

    .line 1978
    if-eqz v0, :cond_5

    const v0, -0x675d4d

    goto :goto_5

    :cond_5
    const v0, -0x948d80

    :goto_5
    const-string v1, "uxTextSecondary"

    invoke-direct {p0, v1, v0}, Lcom/termux/app/ux/UxLinuxActivity;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->textDim:I

    .line 1979
    const-string v0, "colorPrimary"

    const v1, -0xc47d0a

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxLinuxActivity;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->accent:I

    .line 1980
    return-void
.end method

.method private rootfsDir()Ljava/io/File;
    .locals 2

    .line 524
    new-instance v0, Ljava/io/File;

    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->rootfsPath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method private rootfsPath()Ljava/lang/String;
    .locals 3

    .line 520
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->home()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/.suroot/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->distro()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->suite()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->arch:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private round(IFI)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 1958
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1959
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1960
    invoke-direct {p0, p2}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1961
    if-eqz p3, :cond_0

    .line 1962
    const/high16 p1, 0x3f800000    # 1.0f

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result p1

    const/4 p2, 0x1

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-virtual {v0, p1, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1964
    :cond_0
    return-object v0
.end method

.method private runDesktop(Ljava/lang/String;)I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1059
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxLinuxActivity;->buildDesktopProcess(Ljava/lang/String;)Ljava/lang/Process;

    move-result-object p1

    .line 1060
    iput-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopProc:Ljava/lang/Process;

    .line 1062
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-virtual {p1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    const/16 v3, 0x1000

    invoke-direct {v1, v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    .line 1064
    :goto_0
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 1065
    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxLinuxActivity;->handleDesktopLine(Ljava/lang/String;)V

    goto :goto_0

    .line 1067
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Process;->waitFor()I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1069
    iput-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopProc:Ljava/lang/Process;

    .line 1067
    return p1

    .line 1069
    :catchall_0
    move-exception p1

    iput-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopProc:Ljava/lang/Process;

    .line 1070
    throw p1
.end method

.method private runDesktopQuiet()Z
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1025
    const-string v0, "status"

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxLinuxActivity;->buildDesktopProcess(Ljava/lang/String;)Ljava/lang/Process;

    move-result-object v0

    .line 1026
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-virtual {v0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    const/16 v3, 0x800

    invoke-direct {v1, v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    .line 1027
    const/4 v2, 0x0

    .line 1029
    :cond_0
    :goto_0
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 1030
    const-string v4, "running=1"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 1031
    const/4 v2, 0x1

    goto :goto_0

    .line 1034
    :cond_1
    invoke-virtual {v0}, Ljava/lang/Process;->waitFor()I

    .line 1035
    return v2
.end method

.method private runDesktopToggle(Ljava/lang/String;)V
    .locals 4

    .line 1249
    iget-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopBusy:Z

    if-eqz v0, :cond_0

    .line 1250
    return-void

    .line 1252
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopBusy:Z

    .line 1253
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->logCard:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 1254
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->logCard:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1256
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    if-eqz v0, :cond_3

    .line 1257
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    const-string v2, "start"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    const-string v2, "\u542f\u52a8 VNC\u2026"

    goto :goto_0

    :cond_2
    const-string v2, "\u505c\u6b62 VNC\u2026"

    :goto_0
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1258
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    iget v2, p0, Lcom/termux/app/ux/UxLinuxActivity;->accent:I

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1260
    :cond_3
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->progress:Landroid/widget/ProgressBar;

    if-eqz v0, :cond_4

    .line 1261
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->progress:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 1263
    :cond_4
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->refreshDesktopUi()V

    .line 1264
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/termux/app/ux/UxLinuxActivity$19;

    invoke-direct {v1, p0, p1}, Lcom/termux/app/ux/UxLinuxActivity$19;-><init>(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ux-desktop-"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1296
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 1297
    return-void
.end method

.method private section(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 4

    .line 1936
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1937
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1938
    const/high16 p1, 0x41400000    # 12.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1939
    iget p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->textDim:I

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1940
    const-string p1, "sans-serif-medium"

    const/4 v1, 0x0

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1941
    const/high16 p1, 0x40800000    # 4.0f

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v1

    const/high16 v2, 0x41600000    # 14.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v2

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result p1

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v3

    invoke-virtual {v0, v1, v2, p1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1942
    return-object v0
.end method

.method private startDesktopInstall()V
    .locals 3

    .line 1107
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopBusy:Z

    .line 1108
    const/4 v0, 0x0

    iput v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->logLines:I

    .line 1109
    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->logBuf:Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 1110
    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->logText:Landroid/widget/TextView;

    if-eqz v1, :cond_0

    .line 1111
    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->logText:Landroid/widget/TextView;

    const-string v2, ""

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1113
    :cond_0
    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->logCard:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_1

    .line 1114
    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->logCard:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1116
    :cond_1
    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    if-eqz v1, :cond_2

    .line 1117
    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    const-string v2, "\u51c6\u5907\u5b89\u88c5\u684c\u9762\u2026"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1118
    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    iget v2, p0, Lcom/termux/app/ux/UxLinuxActivity;->accent:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1120
    :cond_2
    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->progress:Landroid/widget/ProgressBar;

    if-eqz v1, :cond_3

    .line 1121
    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->progress:Landroid/widget/ProgressBar;

    invoke-virtual {v1, v0}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 1123
    :cond_3
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->refreshDesktopUi()V

    .line 1124
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/termux/app/ux/UxLinuxActivity$17;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxLinuxActivity$17;-><init>(Lcom/termux/app/ux/UxLinuxActivity;)V

    const-string v2, "ux-desktop-install"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1160
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 1161
    return-void
.end method

.method private startDesktopServe()V
    .locals 3

    .line 1172
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopBusy:Z

    .line 1173
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->logCard:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 1174
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->logCard:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1176
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    .line 1177
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    const-string v2, "\u542f\u52a8\u684c\u9762\u2026"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1178
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    iget v2, p0, Lcom/termux/app/ux/UxLinuxActivity;->accent:I

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1180
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->progress:Landroid/widget/ProgressBar;

    if-eqz v0, :cond_2

    .line 1181
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->progress:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 1183
    :cond_2
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->refreshDesktopUi()V

    .line 1184
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/termux/app/ux/UxLinuxActivity$18;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxLinuxActivity$18;-><init>(Lcom/termux/app/ux/UxLinuxActivity;)V

    const-string v2, "ux-desktop-start"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1245
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 1246
    return-void
.end method

.method private startInstall(ZZ)V
    .locals 8

    .line 709
    invoke-static {p0}, Lcom/termux/app/ux/UxLinuxActivity;->ensureProot(Landroid/content/Context;)V

    .line 710
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->distro()Ljava/lang/String;

    move-result-object v2

    .line 711
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->suite()Ljava/lang/String;

    move-result-object v3

    .line 712
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->installed:Z

    .line 713
    iput-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopInstalled:Z

    .line 714
    iput-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopRunning:Z

    .line 715
    const-string v1, ""

    iput-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopAddr:Ljava/lang/String;

    .line 716
    iput v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->logLines:I

    .line 717
    iget-object v4, p0, Lcom/termux/app/ux/UxLinuxActivity;->logBuf:Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 718
    iget-object v4, p0, Lcom/termux/app/ux/UxLinuxActivity;->logText:Landroid/widget/TextView;

    if-eqz v4, :cond_0

    .line 719
    iget-object v4, p0, Lcom/termux/app/ux/UxLinuxActivity;->logText:Landroid/widget/TextView;

    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 721
    :cond_0
    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    if-eqz v1, :cond_1

    .line 722
    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    const-string v4, "\u51c6\u5907\u4e2d\u2026"

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 724
    :cond_1
    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->logCard:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_2

    .line 725
    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->logCard:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 727
    :cond_2
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->proc:Ljava/lang/Process;

    .line 728
    iput-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->cancelRequested:Z

    .line 729
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->busy:Z

    .line 730
    new-instance v6, Ljava/lang/Object;

    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    .line 732
    new-instance v7, Ljava/lang/Thread;

    new-instance v0, Lcom/termux/app/ux/UxLinuxActivity$13;

    move-object v1, p0

    move v5, p1

    move v4, p2

    invoke-direct/range {v0 .. v6}, Lcom/termux/app/ux/UxLinuxActivity$13;-><init>(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/Object;)V

    const-string p1, "ux-linux-install"

    invoke-direct {v7, v0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object v7, v1, Lcom/termux/app/ux/UxLinuxActivity;->worker:Ljava/lang/Thread;

    .line 786
    iget-object p1, v1, Lcom/termux/app/ux/UxLinuxActivity;->worker:Ljava/lang/Thread;

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 787
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->refreshState()V

    .line 790
    iget-object p1, v1, Lcom/termux/app/ux/UxLinuxActivity;->scroll:Landroid/widget/ScrollView;

    if-eqz p1, :cond_3

    iget-object p1, v1, Lcom/termux/app/ux/UxLinuxActivity;->logCard:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_3

    .line 791
    iget-object p1, v1, Lcom/termux/app/ux/UxLinuxActivity;->scroll:Landroid/widget/ScrollView;

    new-instance p2, Lcom/termux/app/ux/UxLinuxActivity$14;

    invoke-direct {p2, p0}, Lcom/termux/app/ux/UxLinuxActivity$14;-><init>(Lcom/termux/app/ux/UxLinuxActivity;)V

    invoke-virtual {p1, p2}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    .line 798
    :cond_3
    return-void
.end method

.method private startScript()Ljava/io/File;
    .locals 4

    .line 529
    new-instance v0, Ljava/io/File;

    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->rootfsDir()Ljava/io/File;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "start-"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->distro()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".sh"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private stopDesktopWork()V
    .locals 2

    .line 1300
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopProc:Ljava/lang/Process;

    .line 1301
    if-nez v0, :cond_0

    .line 1302
    return-void

    .line 1304
    :cond_0
    const-string v1, "\u5df2\u8bf7\u6c42\u53d6\u6d88\u2026"

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxLinuxActivity;->appendLog(Ljava/lang/String;)V

    .line 1305
    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxLinuxActivity;->killTree(Ljava/lang/Process;Ljava/lang/String;)V

    .line 1306
    return-void
.end method

.method private stopInstall(Z)V
    .locals 2

    .line 801
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->cancelRequested:Z

    .line 802
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->proc:Ljava/lang/Process;

    .line 803
    if-eqz v0, :cond_0

    .line 804
    const-string v1, "install.pid"

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxLinuxActivity;->killTree(Ljava/lang/Process;Ljava/lang/String;)V

    .line 806
    :cond_0
    if-nez p1, :cond_1

    .line 807
    const-string p1, "\u5df2\u8bf7\u6c42\u53d6\u6d88\uff0c\u7b49\u5f85\u8fdb\u7a0b\u9000\u51fa\u2026"

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxLinuxActivity;->appendLog(Ljava/lang/String;)V

    .line 809
    :cond_1
    return-void
.end method

.method private suite()Ljava/lang/String;
    .locals 2

    .line 512
    sget-object v0, Lcom/termux/app/ux/UxLinuxActivity;->DISTROS:[[Ljava/lang/String;

    iget v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->selected:I

    aget-object v0, v0, v1

    const/4 v1, 0x1

    aget-object v0, v0, v1

    return-object v0
.end method

.method private themeColor(Ljava/lang/String;I)I
    .locals 3

    .line 1984
    :try_start_0
    invoke-virtual {p0}, Lcom/termux/app/ux/UxLinuxActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "attr"

    invoke-virtual {p0}, Lcom/termux/app/ux/UxLinuxActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 1985
    if-nez p1, :cond_0

    .line 1986
    return p2

    .line 1988
    :cond_0
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 1989
    invoke-virtual {p0}, Lcom/termux/app/ux/UxLinuxActivity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, p1, v0, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 1990
    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1c

    if-lt p1, v1, :cond_1

    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1f

    if-gt p1, v1, :cond_1

    .line 1992
    iget p1, v0, Landroid/util/TypedValue;->data:I

    return p1

    .line 1994
    :cond_1
    iget p1, v0, Landroid/util/TypedValue;->resourceId:I

    if-eqz p1, :cond_2

    .line 1995
    invoke-virtual {p0}, Lcom/termux/app/ux/UxLinuxActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    iget v0, v0, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    .line 1999
    :cond_2
    goto :goto_0

    .line 1998
    :catchall_0
    move-exception p1

    .line 2000
    :goto_0
    return p2
.end method

.method private toast(Ljava/lang/String;)V
    .locals 1

    .line 1932
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1933
    return-void
.end method

.method private unpackAsset(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1353
    new-instance v0, Ljava/io/File;

    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->home()Ljava/lang/String;

    move-result-object v1

    const-string v2, ".suroot"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 1354
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 1355
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u65e0\u6cd5\u521b\u5efa "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1357
    :cond_1
    :goto_0
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1358
    invoke-virtual {p0}, Lcom/termux/app/ux/UxLinuxActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    .line 1359
    new-instance p2, Ljava/io/FileOutputStream;

    invoke-direct {p2, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 1360
    const/16 v0, 0x2000

    new-array v0, v0, [B

    .line 1363
    :goto_1
    :try_start_0
    invoke-virtual {p1, v0}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, 0x0

    if-lez v2, :cond_2

    .line 1364
    invoke-virtual {p2, v0, v3, v2}, Ljava/io/OutputStream;->write([BII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    goto :goto_1

    .line 1368
    :cond_2
    :try_start_1
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1370
    goto :goto_2

    .line 1369
    :catchall_0
    move-exception p2

    .line 1372
    :goto_2
    :try_start_2
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 1374
    goto :goto_3

    .line 1373
    :catchall_1
    move-exception p1

    .line 1375
    nop

    .line 1377
    :goto_3
    const/4 p1, 0x1

    invoke-virtual {v1, p1, v3}, Ljava/io/File;->setExecutable(ZZ)Z

    .line 1378
    return-object v1

    .line 1367
    :catchall_2
    move-exception v0

    .line 1368
    :try_start_3
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 1370
    goto :goto_4

    .line 1369
    :catchall_3
    move-exception p2

    .line 1372
    :goto_4
    :try_start_4
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 1374
    goto :goto_5

    .line 1373
    :catchall_4
    move-exception p1

    .line 1375
    :goto_5
    throw v0
.end method

.method private unpackInstaller()Ljava/io/File;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1349
    const-string v0, "ux-rootfs-install.sh"

    const-string v1, ".ux-install.sh"

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxLinuxActivity;->unpackAsset(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method private static upgradeStartScripts(Ljava/io/File;)V
    .locals 11

    .line 1780
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 1781
    if-nez v0, :cond_0

    .line 1782
    return-void

    .line 1784
    :cond_0
    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_9

    aget-object v4, v0, v3

    .line 1785
    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-nez v5, :cond_1

    .line 1786
    goto :goto_4

    .line 1788
    :cond_1
    invoke-virtual {v4}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v4

    .line 1789
    if-nez v4, :cond_2

    .line 1790
    goto :goto_4

    .line 1792
    :cond_2
    array-length v5, v4

    const/4 v6, 0x0

    :goto_1
    if-ge v6, v5, :cond_8

    aget-object v7, v4, v6

    .line 1793
    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    .line 1794
    const-string v9, "start-"

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_7

    const-string v9, ".sh"

    invoke-virtual {v8, v9}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_3

    .line 1795
    goto :goto_3

    .line 1798
    :cond_3
    :try_start_0
    invoke-static {v7}, Lcom/termux/app/ux/UxLinuxActivity;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object v8

    .line 1799
    if-nez v8, :cond_4

    .line 1800
    goto :goto_3

    .line 1802
    :cond_4
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Lcom/termux/app/ux/UxLinuxActivity;->repairStartScript(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 1803
    if-eqz v9, :cond_6

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_5

    goto :goto_2

    .line 1806
    :cond_5
    nop

    .line 1807
    new-instance v8, Ljava/io/FileOutputStream;

    invoke-direct {v8, v7}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1809
    :try_start_1
    const-string v10, "UTF-8"

    invoke-virtual {v9, v10}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/io/OutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1811
    :try_start_2
    invoke-virtual {v8}, Ljava/io/OutputStream;->close()V

    .line 1812
    nop

    .line 1814
    const/4 v8, 0x1

    invoke-virtual {v7, v8, v2}, Ljava/io/File;->setExecutable(ZZ)Z

    .line 1817
    goto :goto_3

    .line 1811
    :catchall_0
    move-exception v7

    invoke-virtual {v8}, Ljava/io/OutputStream;->close()V

    .line 1812
    throw v7
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 1804
    :cond_6
    :goto_2
    goto :goto_3

    .line 1815
    :catchall_1
    move-exception v7

    .line 1792
    :cond_7
    :goto_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 1784
    :cond_8
    :goto_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1820
    :cond_9
    return-void
.end method

.method private withAlpha(II)I
    .locals 1

    .line 1968
    const v0, 0xffffff

    and-int/2addr p1, v0

    shl-int/lit8 p2, p2, 0x18

    or-int/2addr p1, p2

    return p1
.end method

.method private static writeWhenReady(Lcom/termux/terminal/TerminalSession;Ljava/lang/String;I)V
    .locals 2

    .line 1558
    invoke-virtual {p0}, Lcom/termux/terminal/TerminalSession;->getPid()I

    move-result v0

    if-lez v0, :cond_0

    .line 1559
    const-string p2, "UTF-8"

    invoke-static {p2}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    .line 1560
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "write "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    array-length v0, p1

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " bytes, pid="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p0}, Lcom/termux/terminal/TerminalSession;->getPid()I

    move-result v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "UxLinux"

    invoke-static {v0, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1561
    const/4 p2, 0x0

    array-length v0, p1

    invoke-virtual {p0, p1, p2, v0}, Lcom/termux/terminal/TerminalSession;->write([BII)V

    .line 1562
    return-void

    .line 1564
    :cond_0
    const/16 v0, 0x19

    if-lt p2, v0, :cond_1

    .line 1565
    return-void

    .line 1567
    :cond_1
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/termux/app/ux/UxLinuxActivity$25;

    invoke-direct {v1, p0, p1, p2}, Lcom/termux/app/ux/UxLinuxActivity$25;-><init>(Lcom/termux/terminal/TerminalSession;Ljava/lang/String;I)V

    const-wide/16 p0, 0x96

    invoke-virtual {v0, v1, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1573
    return-void
.end method


# virtual methods
.method public onBackPressed()V
    .locals 3

    .line 155
    iget-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->busy:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopBusy:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 175
    :cond_0
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    .line 176
    return-void

    .line 156
    :cond_1
    :goto_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 157
    const-string v1, "\u5b89\u88c5\u8fd8\u5728\u8fdb\u884c"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 158
    const-string v1, "\u73b0\u5728\u79bb\u5f00\u4f1a\u4e2d\u65ad\u5b89\u88c5\uff0c\u5df2\u4e0b\u8f7d\u7684\u90e8\u5206\u4f1a\u4fdd\u7559\uff0c\u4e0b\u6b21\u53ef\u4ee5\u7ee7\u7eed\u3002"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 159
    const-string v1, "\u7559\u5728\u9875\u9762"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/termux/app/ux/UxLinuxActivity$1;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxLinuxActivity$1;-><init>(Lcom/termux/app/ux/UxLinuxActivity;)V

    .line 160
    const-string v2, "\u505c\u6b62\u5e76\u9000\u51fa"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 172
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 173
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 141
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 142
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->resolveTheme()V

    .line 143
    const-string p1, "ux_linux"

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/termux/app/ux/UxLinuxActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v1, "selected"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->selected:I

    .line 144
    iget p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->selected:I

    if-ltz p1, :cond_0

    iget p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->selected:I

    sget-object v1, Lcom/termux/app/ux/UxLinuxActivity;->DISTROS:[[Ljava/lang/String;

    array-length v1, v1

    if-lt p1, v1, :cond_1

    .line 145
    :cond_0
    iput v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->selected:I

    .line 147
    :cond_1
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->build()V

    .line 148
    iget-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {p0, p1}, Lcom/termux/app/ux/UxLinuxActivity;->setContentView(Landroid/view/View;)V

    .line 149
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->refreshEnvAsync()V

    .line 150
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->refreshDesktopAsync()V

    .line 151
    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 180
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->ui:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 181
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 182
    return-void
.end method
