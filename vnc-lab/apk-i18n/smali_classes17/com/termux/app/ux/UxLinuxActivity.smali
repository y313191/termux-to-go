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

.field private containerProbeBusy:Z

.field private volatile containerRunning:Z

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

.field private stopContainerBtn:Landroid/widget/TextView;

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

    .line 137
    iput-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopAddr:Ljava/lang/String;

    .line 139
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->ui:Landroid/os/Handler;

    .line 140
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

.method static synthetic access$1200(Lcom/termux/app/ux/UxLinuxActivity;)Z
    .locals 0

    .line 63
    iget-boolean p0, p0, Lcom/termux/app/ux/UxLinuxActivity;->containerRunning:Z

    return p0
.end method

.method static synthetic access$1202(Lcom/termux/app/ux/UxLinuxActivity;Z)Z
    .locals 0

    .line 63
    iput-boolean p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->containerRunning:Z

    return p1
.end method

.method static synthetic access$1300(Lcom/termux/app/ux/UxLinuxActivity;)V
    .locals 0

    .line 63
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->refreshChips()V

    return-void
.end method

.method static synthetic access$1400(Lcom/termux/app/ux/UxLinuxActivity;)V
    .locals 0

    .line 63
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->refreshState()V

    return-void
.end method

.method static synthetic access$1500(Lcom/termux/app/ux/UxLinuxActivity;)V
    .locals 0

    .line 63
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->refreshEnvAsync()V

    return-void
.end method

.method static synthetic access$1600(Lcom/termux/app/ux/UxLinuxActivity;)V
    .locals 0

    .line 63
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->refreshDesktopAsync()V

    return-void
.end method

.method static synthetic access$1700(Lcom/termux/app/ux/UxLinuxActivity;)V
    .locals 0

    .line 63
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->refreshRunningAsync()V

    return-void
.end method

.method static synthetic access$1800(Lcom/termux/app/ux/UxLinuxActivity;)V
    .locals 0

    .line 63
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->onPrimary()V

    return-void
.end method

.method static synthetic access$1900(Lcom/termux/app/ux/UxLinuxActivity;)V
    .locals 0

    .line 63
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->stopContainer()V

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
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->confirmRebuild()V

    return-void
.end method

.method static synthetic access$202(Lcom/termux/app/ux/UxLinuxActivity;Z)Z
    .locals 0

    .line 63
    iput-boolean p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopBusy:Z

    return p1
.end method

.method static synthetic access$2100(Lcom/termux/app/ux/UxLinuxActivity;)V
    .locals 0

    .line 63
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->confirmDelete()V

    return-void
.end method

.method static synthetic access$2200(Lcom/termux/app/ux/UxLinuxActivity;)V
    .locals 0

    .line 63
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->onDesktopPrimary()V

    return-void
.end method

.method static synthetic access$2300(Lcom/termux/app/ux/UxLinuxActivity;)V
    .locals 0

    .line 63
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->copyDesktopAddr()V

    return-void
.end method

.method static synthetic access$2400(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 63
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxLinuxActivity;->execForOutput(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2500(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 63
    invoke-static {p0}, Lcom/termux/app/ux/UxLinuxActivity;->mapArch(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2600(Lcom/termux/app/ux/UxLinuxActivity;)Ljava/lang/String;
    .locals 0

    .line 63
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->prefix()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2700(Lcom/termux/app/ux/UxLinuxActivity;)J
    .locals 2

    .line 63
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->freeMb()J

    move-result-wide v0

    return-wide v0
.end method

.method static synthetic access$2800(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 63
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxLinuxActivity;->duSize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2902(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 63
    iput-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->rawArch:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$300(Lcom/termux/app/ux/UxLinuxActivity;)V
    .locals 0

    .line 63
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->stopDesktopWork()V

    return-void
.end method

.method static synthetic access$3002(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 63
    iput-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->arch:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$3102(Lcom/termux/app/ux/UxLinuxActivity;Z)Z
    .locals 0

    .line 63
    iput-boolean p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->prootReady:Z

    return p1
.end method

.method static synthetic access$3202(Lcom/termux/app/ux/UxLinuxActivity;J)J
    .locals 0

    .line 63
    iput-wide p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->freeMb:J

    return-wide p1
.end method

.method static synthetic access$3302(Lcom/termux/app/ux/UxLinuxActivity;Z)Z
    .locals 0

    .line 63
    iput-boolean p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->installed:Z

    return p1
.end method

.method static synthetic access$3402(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 63
    iput-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->installedSize:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$3500(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/os/Handler;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/termux/app/ux/UxLinuxActivity;->ui:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$3602(Lcom/termux/app/ux/UxLinuxActivity;Z)Z
    .locals 0

    .line 63
    iput-boolean p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->containerProbeBusy:Z

    return p1
.end method

.method static synthetic access$3700(Lcom/termux/app/ux/UxLinuxActivity;)V
    .locals 0

    .line 63
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->doStopContainer()V

    return-void
.end method

.method static synthetic access$3800(Ljava/lang/String;I)V
    .locals 0

    .line 63
    invoke-static {p0, p1}, Lcom/termux/app/ux/UxLinuxActivity;->signalProcess(Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic access$3900(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)V
    .locals 0

    .line 63
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxLinuxActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$400(Lcom/termux/app/ux/UxLinuxActivity;)Ljava/lang/Process;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/termux/app/ux/UxLinuxActivity;->proc:Ljava/lang/Process;

    return-object p0
.end method

.method static synthetic access$4000(Lcom/termux/app/ux/UxLinuxActivity;ZZ)V
    .locals 0

    .line 63
    invoke-direct {p0, p1, p2}, Lcom/termux/app/ux/UxLinuxActivity;->startInstall(ZZ)V

    return-void
.end method

.method static synthetic access$402(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/Process;)Ljava/lang/Process;
    .locals 0

    .line 63
    iput-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->proc:Ljava/lang/Process;

    return-object p1
.end method

.method static synthetic access$4100(Lcom/termux/app/ux/UxLinuxActivity;)V
    .locals 0

    .line 63
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->deleteRootfs()V

    return-void
.end method

.method static synthetic access$4200(Lcom/termux/app/ux/UxLinuxActivity;Ljava/io/File;)V
    .locals 0

    .line 63
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxLinuxActivity;->deleteTree(Ljava/io/File;)V

    return-void
.end method

.method static synthetic access$4300(Lcom/termux/app/ux/UxLinuxActivity;)Ljava/io/File;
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

.method static synthetic access$4400(Lcom/termux/app/ux/UxLinuxActivity;)Ljava/lang/String;
    .locals 0

    .line 63
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->home()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$4500(Lcom/termux/app/ux/UxLinuxActivity;)Z
    .locals 0

    .line 63
    iget-boolean p0, p0, Lcom/termux/app/ux/UxLinuxActivity;->cancelRequested:Z

    return p0
.end method

.method static synthetic access$4600(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)V
    .locals 0

    .line 63
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxLinuxActivity;->handleLine(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$4700(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)V
    .locals 0

    .line 63
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxLinuxActivity;->appendLog(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$4800(Lcom/termux/app/ux/UxLinuxActivity;I)V
    .locals 0

    .line 63
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxLinuxActivity;->onInstallFinished(I)V

    return-void
.end method

.method static synthetic access$4900(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/termux/app/ux/UxLinuxActivity;->logCard:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$500(Lcom/termux/app/ux/UxLinuxActivity;)I
    .locals 0

    .line 63
    iget p0, p0, Lcom/termux/app/ux/UxLinuxActivity;->selected:I

    return p0
.end method

.method static synthetic access$5000(Lcom/termux/app/ux/UxLinuxActivity;F)I
    .locals 0

    .line 63
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result p0

    return p0
.end method

.method static synthetic access$502(Lcom/termux/app/ux/UxLinuxActivity;I)I
    .locals 0

    .line 63
    iput p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->selected:I

    return p1
.end method

.method static synthetic access$5100(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/widget/ScrollView;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/termux/app/ux/UxLinuxActivity;->scroll:Landroid/widget/ScrollView;

    return-object p0
.end method

.method static synthetic access$5200(Lcom/termux/app/ux/UxLinuxActivity;)Z
    .locals 0

    .line 63
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->desktopPackagesReady()Z

    move-result p0

    return p0
.end method

.method static synthetic access$5300(Lcom/termux/app/ux/UxLinuxActivity;)Z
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

.method static synthetic access$5400(Lcom/termux/app/ux/UxLinuxActivity;)V
    .locals 0

    .line 63
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->refreshDesktopUi()V

    return-void
.end method

.method static synthetic access$5500(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)I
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

.method static synthetic access$5600(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/widget/ProgressBar;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/termux/app/ux/UxLinuxActivity;->progress:Landroid/widget/ProgressBar;

    return-object p0
.end method

.method static synthetic access$5700(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/widget/TextView;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$5800(Lcom/termux/app/ux/UxLinuxActivity;)I
    .locals 0

    .line 63
    iget p0, p0, Lcom/termux/app/ux/UxLinuxActivity;->accent:I

    return p0
.end method

.method static synthetic access$5900(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/widget/ScrollView;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/termux/app/ux/UxLinuxActivity;->logScroll:Landroid/widget/ScrollView;

    return-object p0
.end method

.method static synthetic access$6000(Ljava/lang/Object;)V
    .locals 0

    .line 63
    invoke-static {p0}, Lcom/termux/app/ux/UxLinuxActivity;->closeDrawer(Ljava/lang/Object;)V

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

.method static synthetic access$6100(Lcom/termux/app/TermuxActivity;Lcom/termux/terminal/TerminalSession;Ljava/lang/String;)V
    .locals 0

    .line 63
    invoke-static {p0, p1, p2}, Lcom/termux/app/ux/UxLinuxActivity;->logCurrent(Lcom/termux/app/TermuxActivity;Lcom/termux/terminal/TerminalSession;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$6200(Lcom/termux/terminal/TerminalSession;Ljava/lang/String;I)V
    .locals 0

    .line 63
    invoke-static {p0, p1, p2}, Lcom/termux/app/ux/UxLinuxActivity;->writeWhenReady(Lcom/termux/terminal/TerminalSession;Ljava/lang/String;I)V

    return-void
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

.method private static addIfAbsent(Ljava/util/ArrayList;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 786
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 787
    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 789
    :cond_0
    return-void
.end method

.method private appendLog(Ljava/lang/String;)V
    .locals 2

    .line 1670
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/termux/app/ux/UxLinuxActivity$25;

    invoke-direct {v1, p0, p1}, Lcom/termux/app/ux/UxLinuxActivity$25;-><init>(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1694
    return-void
.end method

.method private build()V
    .locals 18

    .line 202
    move-object/from16 v0, p0

    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->scroll:Landroid/widget/ScrollView;

    .line 203
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->scroll:Landroid/widget/ScrollView;

    iget v2, v0, Lcom/termux/app/ux/UxLinuxActivity;->pageBg:I

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 204
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->scroll:Landroid/widget/ScrollView;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 205
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->scroll:Landroid/widget/ScrollView;

    const-string v3, "ux_linux_page"

    invoke-virtual {v1, v3}, Landroid/widget/ScrollView;->setTag(Ljava/lang/Object;)V

    .line 207
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->content:Landroid/widget/LinearLayout;

    .line 208
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 209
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

    .line 210
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->scroll:Landroid/widget/ScrollView;

    iget-object v4, v0, Lcom/termux/app/ux/UxLinuxActivity;->content:Landroid/widget/LinearLayout;

    new-instance v5, Landroid/view/ViewGroup$LayoutParams;

    const/4 v6, -0x1

    const/4 v8, -0x2

    invoke-direct {v5, v6, v8}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v4, v5}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 213
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 214
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 215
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

    .line 217
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 218
    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 219
    const/16 v10, 0x10

    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 221
    new-instance v11, Landroid/widget/ImageView;

    invoke-direct {v11, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 222
    const-string v13, "\u8fd4\u56de"

    invoke-virtual {v11, v13}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 223
    invoke-virtual {v0}, Lcom/termux/app/ux/UxLinuxActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v13

    const-string v14, "drawable"

    invoke-virtual {v0}, Lcom/termux/app/ux/UxLinuxActivity;->getPackageName()Ljava/lang/String;

    move-result-object v15

    const-string v12, "ux_ic_back_circle"

    invoke-virtual {v13, v12, v14, v15}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v12

    .line 224
    if-eqz v12, :cond_0

    .line 225
    invoke-virtual {v0}, Lcom/termux/app/ux/UxLinuxActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v13

    invoke-virtual {v13, v12}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v12

    .line 226
    if-eqz v12, :cond_0

    .line 227
    invoke-virtual {v12}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v12

    .line 228
    iget v13, v0, Lcom/termux/app/ux/UxLinuxActivity;->accent:I

    invoke-virtual {v12, v13}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 229
    invoke-virtual {v11, v12}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 232
    :cond_0
    new-instance v12, Lcom/termux/app/ux/UxLinuxActivity$2;

    invoke-direct {v12, v0}, Lcom/termux/app/ux/UxLinuxActivity$2;-><init>(Lcom/termux/app/ux/UxLinuxActivity;)V

    invoke-virtual {v11, v12}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 238
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x41d00000    # 26.0f

    invoke-direct {v0, v13}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v14

    invoke-direct {v0, v13}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v13

    invoke-direct {v12, v14, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v11, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 240
    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 241
    const-string v12, "Linux \u5bb9\u5668"

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 242
    const/high16 v12, 0x41c00000    # 24.0f

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 243
    const-string v12, "sans-serif"

    invoke-static {v12, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v12

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 244
    iget v12, v0, Lcom/termux/app/ux/UxLinuxActivity;->textMain:I

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setTextColor(I)V

    .line 245
    const/high16 v12, 0x41000000    # 8.0f

    invoke-direct {v0, v12}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v13

    invoke-virtual {v11, v13, v7, v7, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 246
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v13, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v11, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 247
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 249
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Lcom/termux/app/ux/UxLinuxActivity;->envLine:Landroid/widget/TextView;

    .line 250
    iget-object v5, v0, Lcom/termux/app/ux/UxLinuxActivity;->envLine:Landroid/widget/TextView;

    const-string v11, "\u6b63\u5728\u68c0\u6d4b\u73af\u5883\u2026"

    invoke-virtual {v5, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 251
    iget-object v5, v0, Lcom/termux/app/ux/UxLinuxActivity;->envLine:Landroid/widget/TextView;

    const/high16 v11, 0x41480000    # 12.5f

    invoke-virtual {v5, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 252
    iget-object v5, v0, Lcom/termux/app/ux/UxLinuxActivity;->envLine:Landroid/widget/TextView;

    iget v13, v0, Lcom/termux/app/ux/UxLinuxActivity;->textDim:I

    invoke-virtual {v5, v13}, Landroid/widget/TextView;->setTextColor(I)V

    .line 253
    iget-object v5, v0, Lcom/termux/app/ux/UxLinuxActivity;->envLine:Landroid/widget/TextView;

    const/high16 v13, 0x42080000    # 34.0f

    invoke-direct {v0, v13}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v13

    invoke-direct {v0, v4}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v14

    invoke-virtual {v5, v13, v14, v7, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 254
    iget-object v5, v0, Lcom/termux/app/ux/UxLinuxActivity;->envLine:Landroid/widget/TextView;

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 255
    iget-object v5, v0, Lcom/termux/app/ux/UxLinuxActivity;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 258
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->content:Landroid/widget/LinearLayout;

    const-string v5, "\u9009\u62e9\u53d1\u884c\u7248"

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxLinuxActivity;->section(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 259
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 260
    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 261
    const/4 v5, 0x0

    :goto_0
    sget-object v13, Lcom/termux/app/ux/UxLinuxActivity;->DISTROS:[[Ljava/lang/String;

    array-length v13, v13

    const/16 v14, 0x11

    const/high16 v15, 0x41200000    # 10.0f

    const/high16 v6, 0x3f800000    # 1.0f

    if-ge v5, v13, :cond_2

    .line 262
    nop

    .line 263
    new-instance v13, Landroid/widget/TextView;

    invoke-direct {v13, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 264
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

    .line 265
    invoke-virtual {v13, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 266
    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setGravity(I)V

    .line 267
    const/high16 v9, 0x40400000    # 3.0f

    invoke-direct {v0, v9}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v9

    int-to-float v9, v9

    invoke-virtual {v13, v9, v6}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 268
    invoke-direct {v0, v4}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v9

    invoke-direct {v0, v15}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v10

    invoke-direct {v0, v4}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v14

    invoke-direct {v0, v15}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v15

    invoke-virtual {v13, v9, v10, v14, v15}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 269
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

    .line 270
    new-instance v9, Lcom/termux/app/ux/UxLinuxActivity$3;

    invoke-direct {v9, v0, v5}, Lcom/termux/app/ux/UxLinuxActivity$3;-><init>(Lcom/termux/app/ux/UxLinuxActivity;I)V

    invoke-virtual {v13, v9}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 300
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v7, v8, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 301
    if-lez v5, :cond_1

    .line 302
    invoke-direct {v0, v12}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v6

    iput v6, v9, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 304
    :cond_1
    invoke-virtual {v1, v13, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 305
    iget-object v6, v0, Lcom/termux/app/ux/UxLinuxActivity;->chips:[Landroid/widget/TextView;

    aput-object v13, v6, v5

    .line 261
    add-int/lit8 v5, v5, 0x1

    const/4 v6, -0x1

    const/high16 v9, 0x41600000    # 14.0f

    const/16 v10, 0x10

    goto/16 :goto_0

    .line 307
    :cond_2
    iget-object v5, v0, Lcom/termux/app/ux/UxLinuxActivity;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 310
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->content:Landroid/widget/LinearLayout;

    const-string v5, "\u72b6\u6001"

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxLinuxActivity;->section(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 311
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 312
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 313
    iget v5, v0, Lcom/termux/app/ux/UxLinuxActivity;->cardBg:I

    iget v9, v0, Lcom/termux/app/ux/UxLinuxActivity;->stroke:I

    invoke-direct {v0, v5, v3, v9}, Lcom/termux/app/ux/UxLinuxActivity;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 314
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

    .line 315
    const-string v5, "ux_linux_state_card"

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 317
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 318
    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 319
    const/16 v9, 0x10

    invoke-virtual {v5, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 320
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 322
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v9, v0, Lcom/termux/app/ux/UxLinuxActivity;->stateTitle:Landroid/widget/TextView;

    .line 323
    iget-object v9, v0, Lcom/termux/app/ux/UxLinuxActivity;->stateTitle:Landroid/widget/TextView;

    const/high16 v10, 0x41780000    # 15.5f

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 324
    iget-object v9, v0, Lcom/termux/app/ux/UxLinuxActivity;->stateTitle:Landroid/widget/TextView;

    const-string v11, "sans-serif-medium"

    invoke-static {v11, v7}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v13

    invoke-virtual {v9, v13}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 325
    iget-object v9, v0, Lcom/termux/app/ux/UxLinuxActivity;->stateTitle:Landroid/widget/TextView;

    iget v13, v0, Lcom/termux/app/ux/UxLinuxActivity;->textMain:I

    invoke-virtual {v9, v13}, Landroid/widget/TextView;->setTextColor(I)V

    .line 326
    iget-object v9, v0, Lcom/termux/app/ux/UxLinuxActivity;->stateTitle:Landroid/widget/TextView;

    invoke-virtual {v9, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 327
    iget-object v9, v0, Lcom/termux/app/ux/UxLinuxActivity;->stateTitle:Landroid/widget/TextView;

    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v13, v7, v8, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v9, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 329
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v9, v0, Lcom/termux/app/ux/UxLinuxActivity;->statePill:Landroid/widget/TextView;

    .line 330
    iget-object v9, v0, Lcom/termux/app/ux/UxLinuxActivity;->statePill:Landroid/widget/TextView;

    const/high16 v13, 0x41300000    # 11.0f

    invoke-virtual {v9, v13}, Landroid/widget/TextView;->setTextSize(F)V

    .line 331
    iget-object v9, v0, Lcom/termux/app/ux/UxLinuxActivity;->statePill:Landroid/widget/TextView;

    invoke-virtual {v9, v14}, Landroid/widget/TextView;->setGravity(I)V

    .line 332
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

    .line 333
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->statePill:Landroid/widget/TextView;

    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 335
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->stateSub:Landroid/widget/TextView;

    .line 336
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->stateSub:Landroid/widget/TextView;

    const/high16 v5, 0x41400000    # 12.0f

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 337
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->stateSub:Landroid/widget/TextView;

    iget v9, v0, Lcom/termux/app/ux/UxLinuxActivity;->textDim:I

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 338
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->stateSub:Landroid/widget/TextView;

    const/4 v9, 0x0

    const v10, 0x3f933333    # 1.15f

    invoke-virtual {v3, v9, v10}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 339
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x1

    invoke-direct {v3, v13, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 340
    const/high16 v13, 0x40c00000    # 6.0f

    invoke-direct {v0, v13}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v13

    iput v13, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 341
    iget-object v13, v0, Lcom/termux/app/ux/UxLinuxActivity;->stateSub:Landroid/widget/TextView;

    invoke-virtual {v1, v13, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 343
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->primaryBtn:Landroid/widget/TextView;

    .line 344
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->primaryBtn:Landroid/widget/TextView;

    const/high16 v13, 0x41600000    # 14.0f

    invoke-virtual {v3, v13}, Landroid/widget/TextView;->setTextSize(F)V

    .line 345
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->primaryBtn:Landroid/widget/TextView;

    invoke-static {v11, v7}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v13

    invoke-virtual {v3, v13}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 346
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->primaryBtn:Landroid/widget/TextView;

    invoke-virtual {v3, v14}, Landroid/widget/TextView;->setGravity(I)V

    .line 347
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->primaryBtn:Landroid/widget/TextView;

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v13

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v15

    invoke-virtual {v3, v7, v13, v7, v15}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 348
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->primaryBtn:Landroid/widget/TextView;

    const-string v13, "ux_linux_primary"

    invoke-virtual {v3, v13}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 349
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->primaryBtn:Landroid/widget/TextView;

    new-instance v13, Lcom/termux/app/ux/UxLinuxActivity$4;

    invoke-direct {v13, v0}, Lcom/termux/app/ux/UxLinuxActivity$4;-><init>(Lcom/termux/app/ux/UxLinuxActivity;)V

    invoke-virtual {v3, v13}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 355
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x1

    invoke-direct {v3, v13, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 356
    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v13

    iput v13, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 357
    iget-object v13, v0, Lcom/termux/app/ux/UxLinuxActivity;->primaryBtn:Landroid/widget/TextView;

    invoke-virtual {v1, v13, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 359
    const-string v3, "\u505c\u6b62\u5bb9\u5668"

    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxLinuxActivity;->ghostButton(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->stopContainerBtn:Landroid/widget/TextView;

    .line 360
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->stopContainerBtn:Landroid/widget/TextView;

    const v13, -0x1ab7b3

    invoke-virtual {v3, v13}, Landroid/widget/TextView;->setTextColor(I)V

    .line 361
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->stopContainerBtn:Landroid/widget/TextView;

    const-string v13, "ux_linux_stop_container"

    invoke-virtual {v3, v13}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 362
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->stopContainerBtn:Landroid/widget/TextView;

    new-instance v13, Lcom/termux/app/ux/UxLinuxActivity$5;

    invoke-direct {v13, v0}, Lcom/termux/app/ux/UxLinuxActivity$5;-><init>(Lcom/termux/app/ux/UxLinuxActivity;)V

    invoke-virtual {v3, v13}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 368
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x1

    invoke-direct {v3, v13, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 369
    invoke-direct {v0, v12}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v13

    iput v13, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 370
    iget-object v13, v0, Lcom/termux/app/ux/UxLinuxActivity;->stopContainerBtn:Landroid/widget/TextView;

    invoke-virtual {v1, v13, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 372
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->secondaryRow:Landroid/widget/LinearLayout;

    .line 373
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->secondaryRow:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 374
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x1

    invoke-direct {v3, v13, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 375
    invoke-direct {v0, v12}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v13

    iput v13, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 376
    iget-object v13, v0, Lcom/termux/app/ux/UxLinuxActivity;->secondaryRow:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v13, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 378
    const-string v3, "\u91cd\u65b0\u5b89\u88c5"

    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxLinuxActivity;->ghostButton(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->rebuildBtn:Landroid/widget/TextView;

    .line 379
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->rebuildBtn:Landroid/widget/TextView;

    new-instance v13, Lcom/termux/app/ux/UxLinuxActivity$6;

    invoke-direct {v13, v0}, Lcom/termux/app/ux/UxLinuxActivity$6;-><init>(Lcom/termux/app/ux/UxLinuxActivity;)V

    invoke-virtual {v3, v13}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 385
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v7, v8, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 386
    invoke-direct {v0, v12}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v13

    iput v13, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 387
    iget-object v13, v0, Lcom/termux/app/ux/UxLinuxActivity;->secondaryRow:Landroid/widget/LinearLayout;

    iget-object v15, v0, Lcom/termux/app/ux/UxLinuxActivity;->rebuildBtn:Landroid/widget/TextView;

    invoke-virtual {v13, v15, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 389
    const-string v3, "\u5220\u9664"

    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxLinuxActivity;->ghostButton(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->deleteBtn:Landroid/widget/TextView;

    .line 390
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->deleteBtn:Landroid/widget/TextView;

    new-instance v13, Lcom/termux/app/ux/UxLinuxActivity$7;

    invoke-direct {v13, v0}, Lcom/termux/app/ux/UxLinuxActivity$7;-><init>(Lcom/termux/app/ux/UxLinuxActivity;)V

    invoke-virtual {v3, v13}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 396
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->secondaryRow:Landroid/widget/LinearLayout;

    iget-object v13, v0, Lcom/termux/app/ux/UxLinuxActivity;->deleteBtn:Landroid/widget/TextView;

    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v15, v7, v8, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v13, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 398
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 401
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->content:Landroid/widget/LinearLayout;

    const-string v3, "\u8fdc\u7a0b\u684c\u9762"

    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxLinuxActivity;->section(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 402
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->desktopCard:Landroid/widget/LinearLayout;

    .line 403
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->desktopCard:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 404
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->desktopCard:Landroid/widget/LinearLayout;

    iget v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->cardBg:I

    iget v13, v0, Lcom/termux/app/ux/UxLinuxActivity;->stroke:I

    const/high16 v15, 0x41800000    # 16.0f

    invoke-direct {v0, v3, v15, v13}, Lcom/termux/app/ux/UxLinuxActivity;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 405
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

    .line 406
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->desktopCard:Landroid/widget/LinearLayout;

    const-string v3, "ux_linux_desktop_card"

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 407
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->desktopCard:Landroid/widget/LinearLayout;

    const/16 v3, 0x8

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 409
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 410
    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 411
    const/16 v9, 0x10

    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 412
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->desktopCard:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 414
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 415
    const-string v9, "XFCE4 + VNC"

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 416
    const/high16 v9, 0x41780000    # 15.5f

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 417
    invoke-static {v11, v7}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v9

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 418
    iget v9, v0, Lcom/termux/app/ux/UxLinuxActivity;->textMain:I

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 419
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 420
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v7, v8, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v3, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 422
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPill:Landroid/widget/TextView;

    .line 423
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPill:Landroid/widget/TextView;

    const/high16 v9, 0x41300000    # 11.0f

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 424
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPill:Landroid/widget/TextView;

    invoke-virtual {v3, v14}, Landroid/widget/TextView;->setGravity(I)V

    .line 425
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

    .line 426
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPill:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 428
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->desktopSub:Landroid/widget/TextView;

    .line 429
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->desktopSub:Landroid/widget/TextView;

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 430
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->desktopSub:Landroid/widget/TextView;

    iget v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->textDim:I

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 431
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->desktopSub:Landroid/widget/TextView;

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v10}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 432
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x1

    invoke-direct {v1, v13, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 433
    const/high16 v3, 0x40c00000    # 6.0f

    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 434
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->desktopCard:Landroid/widget/LinearLayout;

    iget-object v4, v0, Lcom/termux/app/ux/UxLinuxActivity;->desktopSub:Landroid/widget/TextView;

    invoke-virtual {v3, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 436
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPrimary:Landroid/widget/TextView;

    .line 437
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPrimary:Landroid/widget/TextView;

    const/high16 v13, 0x41600000    # 14.0f

    invoke-virtual {v1, v13}, Landroid/widget/TextView;->setTextSize(F)V

    .line 438
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPrimary:Landroid/widget/TextView;

    invoke-static {v11, v7}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 439
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPrimary:Landroid/widget/TextView;

    invoke-virtual {v1, v14}, Landroid/widget/TextView;->setGravity(I)V

    .line 440
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPrimary:Landroid/widget/TextView;

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v3

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v4

    invoke-virtual {v1, v7, v3, v7, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 441
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPrimary:Landroid/widget/TextView;

    const-string v3, "ux_linux_desktop_primary"

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 442
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPrimary:Landroid/widget/TextView;

    new-instance v3, Lcom/termux/app/ux/UxLinuxActivity$8;

    invoke-direct {v3, v0}, Lcom/termux/app/ux/UxLinuxActivity$8;-><init>(Lcom/termux/app/ux/UxLinuxActivity;)V

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 448
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x1

    invoke-direct {v1, v13, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 449
    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 450
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->desktopCard:Landroid/widget/LinearLayout;

    iget-object v4, v0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPrimary:Landroid/widget/TextView;

    invoke-virtual {v3, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 452
    const-string v1, "\u590d\u5236\u8fde\u63a5\u5730\u5740"

    invoke-direct {v0, v1}, Lcom/termux/app/ux/UxLinuxActivity;->ghostButton(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->desktopCopy:Landroid/widget/TextView;

    .line 453
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->desktopCopy:Landroid/widget/TextView;

    new-instance v3, Lcom/termux/app/ux/UxLinuxActivity$9;

    invoke-direct {v3, v0}, Lcom/termux/app/ux/UxLinuxActivity$9;-><init>(Lcom/termux/app/ux/UxLinuxActivity;)V

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 459
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x1

    invoke-direct {v1, v13, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 460
    const/high16 v3, 0x41000000    # 8.0f

    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v4

    iput v4, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 461
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->desktopCard:Landroid/widget/LinearLayout;

    iget-object v4, v0, Lcom/termux/app/ux/UxLinuxActivity;->desktopCopy:Landroid/widget/TextView;

    invoke-virtual {v3, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 463
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->content:Landroid/widget/LinearLayout;

    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->desktopCard:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 466
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->logCard:Landroid/widget/LinearLayout;

    .line 467
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->logCard:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 468
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->logCard:Landroid/widget/LinearLayout;

    iget v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->cardBg:I

    iget v4, v0, Lcom/termux/app/ux/UxLinuxActivity;->stroke:I

    const/high16 v15, 0x41800000    # 16.0f

    invoke-direct {v0, v3, v15, v4}, Lcom/termux/app/ux/UxLinuxActivity;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 469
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

    .line 470
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->logCard:Landroid/widget/LinearLayout;

    const/16 v3, 0x8

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 471
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->logCard:Landroid/widget/LinearLayout;

    const-string v3, "ux_linux_log_card"

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 473
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 474
    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 475
    const/16 v9, 0x10

    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 476
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->logCard:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 478
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 479
    const-string v4, "\u5b89\u88c5\u65e5\u5fd7"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 480
    const/high16 v4, 0x41500000    # 13.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 481
    invoke-static {v11, v7}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 482
    iget v4, v0, Lcom/termux/app/ux/UxLinuxActivity;->textMain:I

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 483
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v7, v8, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 485
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    .line 486
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    const/high16 v4, 0x41380000    # 11.5f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 487
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    iget v4, v0, Lcom/termux/app/ux/UxLinuxActivity;->accent:I

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 488
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 489
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 490
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 492
    new-instance v1, Landroid/widget/ProgressBar;

    const/4 v3, 0x0

    const v4, 0x1010078

    invoke-direct {v1, v0, v3, v4}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    iput-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->progress:Landroid/widget/ProgressBar;

    .line 493
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->progress:Landroid/widget/ProgressBar;

    invoke-virtual {v1, v2}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 494
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->progress:Landroid/widget/ProgressBar;

    const/16 v3, 0x64

    invoke-virtual {v1, v3}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 495
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x40400000    # 3.0f

    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v3

    const/4 v13, -0x1

    invoke-direct {v1, v13, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 496
    const/high16 v3, 0x41200000    # 10.0f

    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v4

    iput v4, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 497
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->logCard:Landroid/widget/LinearLayout;

    iget-object v4, v0, Lcom/termux/app/ux/UxLinuxActivity;->progress:Landroid/widget/ProgressBar;

    invoke-virtual {v3, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 499
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->logScroll:Landroid/widget/ScrollView;

    .line 500
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->logScroll:Landroid/widget/ScrollView;

    iget v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->textDim:I

    const/16 v4, 0xf

    invoke-direct {v0, v3, v4}, Lcom/termux/app/ux/UxLinuxActivity;->withAlpha(II)I

    move-result v3

    const/high16 v4, 0x41200000    # 10.0f

    invoke-direct {v0, v3, v4, v7}, Lcom/termux/app/ux/UxLinuxActivity;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/ScrollView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 501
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

    .line 502
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x433e0000    # 190.0f

    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v3

    const/4 v13, -0x1

    invoke-direct {v1, v13, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 503
    const/high16 v3, 0x41200000    # 10.0f

    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v4

    iput v4, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 504
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->logCard:Landroid/widget/LinearLayout;

    iget-object v4, v0, Lcom/termux/app/ux/UxLinuxActivity;->logScroll:Landroid/widget/ScrollView;

    invoke-virtual {v3, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 506
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->logText:Landroid/widget/TextView;

    .line 507
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->logText:Landroid/widget/TextView;

    const/high16 v3, 0x41200000    # 10.0f

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 508
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->logText:Landroid/widget/TextView;

    iget v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->textDim:I

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 509
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->logText:Landroid/widget/TextView;

    sget-object v3, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 510
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->logText:Landroid/widget/TextView;

    const/high16 v3, 0x40000000    # 2.0f

    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v1, v3, v6}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 511
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->logText:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 512
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->logScroll:Landroid/widget/ScrollView;

    iget-object v2, v0, Lcom/termux/app/ux/UxLinuxActivity;->logText:Landroid/widget/TextView;

    new-instance v3, Landroid/view/ViewGroup$LayoutParams;

    const/4 v13, -0x1

    invoke-direct {v3, v13, v8}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 514
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v13, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 515
    const/high16 v13, 0x41600000    # 14.0f

    invoke-direct {v0, v13}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 516
    iget-object v2, v0, Lcom/termux/app/ux/UxLinuxActivity;->content:Landroid/widget/LinearLayout;

    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->logCard:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 518
    invoke-direct {v0}, Lcom/termux/app/ux/UxLinuxActivity;->refreshChips()V

    .line 519
    return-void
.end method

.method private buildDesktopProcess(Ljava/lang/String;)Ljava/lang/Process;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1304
    const-string v0, "ux-desktop.sh"

    const-string v1, ".ux-desktop.sh"

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxLinuxActivity;->unpackAsset(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 1305
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1308
    const-string v2, "/system/bin/setsid"

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1309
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

    .line 1310
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1311
    const-string v0, "--action"

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1312
    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1313
    const-string p1, "--port"

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1314
    const/16 p1, 0x170d

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1315
    const-string p1, "--geometry"

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1316
    const-string p1, "1280x720"

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1317
    new-instance p1, Ljava/lang/ProcessBuilder;

    invoke-direct {p1, v1}, Ljava/lang/ProcessBuilder;-><init>(Ljava/util/List;)V

    .line 1318
    new-instance v0, Ljava/io/File;

    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->home()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/ProcessBuilder;->directory(Ljava/io/File;)Ljava/lang/ProcessBuilder;

    .line 1319
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    .line 1320
    invoke-virtual {p1}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object p1

    return-object p1
.end method

.method private static closeDrawer(Ljava/lang/Object;)V
    .locals 4

    .line 2005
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

    .line 2006
    if-eqz p0, :cond_0

    .line 2007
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

    .line 2010
    :cond_0
    goto :goto_0

    .line 2009
    :catchall_0
    move-exception p0

    .line 2011
    :goto_0
    return-void
.end method

.method private confirmDelete()V
    .locals 5

    .line 926
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5220\u9664 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 927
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

    .line 928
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

    new-instance v1, Lcom/termux/app/ux/UxLinuxActivity$15;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxLinuxActivity$15;-><init>(Lcom/termux/app/ux/UxLinuxActivity;)V

    .line 930
    const-string v2, "\u5220\u9664"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 936
    const-string v1, "\u53d6\u6d88"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 937
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 938
    return-void
.end method

.method private confirmRebuild()V
    .locals 3

    .line 912
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u91cd\u65b0\u5b89\u88c5 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 913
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

    .line 914
    const-string v1, "\u4f1a\u5220\u9664\u73b0\u6709 rootfs \u5e76\u91cd\u65b0\u4e0b\u8f7d\u89e3\u538b\u3002\u5bb9\u5668\u91cc\u7684\u6539\u52a8\u4f1a\u5168\u90e8\u4e22\u5931\u3002"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/termux/app/ux/UxLinuxActivity$14;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxLinuxActivity$14;-><init>(Lcom/termux/app/ux/UxLinuxActivity;)V

    .line 915
    const-string v2, "\u91cd\u65b0\u5b89\u88c5"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 921
    const-string v1, "\u53d6\u6d88"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 922
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 923
    return-void
.end method

.method private copyDesktopAddr()V
    .locals 3

    .line 1570
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopAddr:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1571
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

    .line 1574
    :cond_0
    :try_start_0
    const-string v0, "clipboard"

    invoke-virtual {p0, v0}, Lcom/termux/app/ux/UxLinuxActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    .line 1575
    if-eqz v0, :cond_1

    .line 1576
    const-string v1, "vnc"

    iget-object v2, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopAddr:Ljava/lang/String;

    invoke-static {v1, v2}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 1577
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

    .line 1580
    :cond_1
    goto :goto_0

    .line 1579
    :catchall_0
    move-exception v0

    .line 1581
    :goto_0
    return-void
.end method

.method private deleteRootfs()V
    .locals 3

    .line 941
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->rootfsDir()Ljava/io/File;

    move-result-object v0

    .line 942
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/termux/app/ux/UxLinuxActivity$16;

    invoke-direct {v2, p0, v0}, Lcom/termux/app/ux/UxLinuxActivity$16;-><init>(Lcom/termux/app/ux/UxLinuxActivity;Ljava/io/File;)V

    const-string v0, "ux-linux-rm"

    invoke-direct {v1, v2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 970
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 971
    return-void
.end method

.method private deleteTree(Ljava/io/File;)V
    .locals 4

    .line 2115
    if-nez p1, :cond_0

    .line 2116
    return-void

    .line 2120
    :cond_0
    invoke-static {p1}, Lcom/termux/app/ux/UxLinuxActivity;->isSymlink(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2122
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 2123
    return-void

    .line 2125
    :cond_1
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 2126
    if-eqz v0, :cond_2

    .line 2127
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, v0, v2

    .line 2128
    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxLinuxActivity;->deleteTree(Ljava/io/File;)V

    .line 2127
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 2133
    :cond_2
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 2134
    return-void
.end method

.method private desktopPackagesReady()Z
    .locals 3

    .line 1259
    new-instance v0, Ljava/io/File;

    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->prefix()Ljava/lang/String;

    move-result-object v1

    const-string v2, "bin"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 1260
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

    .line 538
    sget-object v0, Lcom/termux/app/ux/UxLinuxActivity;->DISTROS:[[Ljava/lang/String;

    iget v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->selected:I

    aget-object v0, v0, v1

    const/4 v1, 0x0

    aget-object v0, v0, v1

    return-object v0
.end method

.method private doStopContainer()V
    .locals 3

    .line 844
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->rootfsPath()Ljava/lang/String;

    move-result-object v0

    .line 845
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/termux/app/ux/UxLinuxActivity$13;

    invoke-direct {v2, p0, v0}, Lcom/termux/app/ux/UxLinuxActivity$13;-><init>(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)V

    const-string v0, "ux-linux-stop"

    invoke-direct {v1, v2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 873
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 874
    return-void
.end method

.method private dp(F)I
    .locals 1

    .line 2483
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

    .line 1111
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->rootfsDir()Ljava/io/File;

    move-result-object v0

    .line 1112
    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->hasRootfs(Ljava/io/File;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1113
    return-void

    .line 1115
    :cond_0
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/termux/app/ux/UxLinuxActivity$19;

    invoke-direct {v2, p0, v0}, Lcom/termux/app/ux/UxLinuxActivity$19;-><init>(Lcom/termux/app/ux/UxLinuxActivity;Ljava/io/File;)V

    const-string v0, "ux-linux-cleanup"

    invoke-direct {v1, v2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1127
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 1128
    return-void
.end method

.method private duSize(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 2051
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

    .line 2054
    const/4 p1, 0x1

    invoke-virtual {v1, p1}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    .line 2055
    invoke-virtual {v1}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object p1

    .line 2056
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-virtual {p1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 2057
    nop

    .line 2059
    :cond_0
    :goto_0
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 2060
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 2061
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Ljava/lang/Character;->isDigit(C)Z

    move-result v4

    if-nez v4, :cond_1

    .line 2062
    goto :goto_0

    .line 2064
    :cond_1
    const/16 v1, 0x9

    invoke-virtual {v2, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 2065
    if-lez v1, :cond_2

    invoke-virtual {v2, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_2
    const-string v1, "\\s+"

    invoke-virtual {v2, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    aget-object v1, v1, v3

    .line 2066
    :goto_1
    goto :goto_2

    .line 2059
    :cond_3
    move-object v1, v0

    .line 2068
    :goto_2
    invoke-virtual {p1}, Ljava/lang/Process;->waitFor()I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2069
    return-object v1

    .line 2070
    :catchall_0
    move-exception p1

    .line 2071
    return-object v0
.end method

.method static ensureProot(Landroid/content/Context;)V
    .locals 7

    .line 2192
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lcom/termux/app/ux/UxLinuxActivity;->homePath(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    const-string v2, ".suroot"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 2193
    new-instance v1, Ljava/io/File;

    const-string v2, "bin/proot"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 2194
    new-instance v2, Ljava/io/File;

    const-string v3, "tmp"

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 2195
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_0

    .line 2197
    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    .line 2199
    :cond_0
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/32 v4, 0x100000

    cmp-long v6, v2, v4

    if-gtz v6, :cond_6

    .line 2200
    :cond_1
    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    .line 2201
    if-eqz v2, :cond_6

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_2

    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    move-result v2

    if-eqz v2, :cond_6

    .line 2202
    :cond_2
    nop

    .line 2203
    nop

    .line 2205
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

    .line 2206
    :try_start_1
    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 2207
    const/16 v3, 0x4000

    :try_start_2
    new-array v3, v3, [B

    .line 2209
    :goto_0
    invoke-virtual {p0, v3}, Ljava/io/InputStream;->read([B)I

    move-result v5

    if-lez v5, :cond_3

    .line 2210
    invoke-virtual {v4, v3, v2, v5}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_0

    .line 2212
    :cond_3
    invoke-virtual {v4}, Ljava/io/OutputStream;->flush()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 2216
    nop

    .line 2218
    :try_start_3
    invoke-virtual {v4}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 2220
    goto :goto_1

    .line 2219
    :catchall_0
    move-exception v3

    .line 2222
    :goto_1
    if-eqz p0, :cond_5

    .line 2224
    :try_start_4
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_5

    goto :goto_4

    .line 2213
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

    .line 2216
    :goto_2
    if-eqz v3, :cond_4

    .line 2218
    :try_start_5
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    .line 2220
    goto :goto_3

    .line 2219
    :catchall_4
    move-exception v3

    .line 2222
    :cond_4
    :goto_3
    if-eqz p0, :cond_5

    .line 2224
    :try_start_6
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    .line 2226
    :goto_4
    goto :goto_5

    .line 2225
    :catchall_5
    move-exception p0

    goto :goto_4

    .line 2230
    :cond_5
    :goto_5
    const/4 p0, 0x1

    invoke-virtual {v1, p0, v2}, Ljava/io/File;->setExecutable(ZZ)Z

    .line 2233
    :cond_6
    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->upgradeStartScripts(Ljava/io/File;)V

    .line 2234
    return-void
.end method

.method public static enterContainer(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 10

    .line 1708
    invoke-static {p0}, Lcom/termux/app/ux/UxLinuxActivity;->ensureProot(Landroid/content/Context;)V

    .line 1709
    invoke-static {p0}, Lcom/termux/app/ux/UxLinuxActivity;->homePath(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    .line 1710
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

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

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1711
    new-instance v6, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "start-"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ".sh"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v6, v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 1712
    invoke-virtual {v6}, Ljava/io/File;->isFile()Z

    move-result v1

    const/4 v3, 0x0

    if-nez v1, :cond_0

    .line 1713
    const-string p1, "\u627e\u4e0d\u5230\u542f\u52a8\u811a\u672c\uff0c\u5148\u5b89\u88c5\u4e00\u6b21"

    invoke-static {p0, p1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 1714
    return v3

    .line 1716
    :cond_0
    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->pidsInRootfs(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    const/4 v8, 0x1

    if-nez v0, :cond_1

    .line 1717
    const-string p1, "\u5bb9\u5668\u5df2\u7ecf\u5728\u8fd0\u884c\uff1a\u5728\u7ec8\u7aef\u8f93\u5165 exit\uff0c\u6216\u70b9\u300c\u505c\u6b62\u5bb9\u5668\u300d"

    invoke-static {p0, p1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 1718
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 1719
    return v8

    .line 1721
    :cond_1
    invoke-static {}, Lcom/termux/app/TermuxService;->getInstance()Lcom/termux/app/TermuxService;

    move-result-object v7

    .line 1722
    if-nez v7, :cond_2

    .line 1723
    const-string p1, "\u5148\u5728\u7ec8\u7aef\u9875\u65b0\u5efa\u4e00\u4e2a\u4f1a\u8bdd\uff0c\u518d\u8fdb\u5165\u5bb9\u5668"

    invoke-static {p0, p1, v8}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 1724
    return v3

    .line 1727
    :cond_2
    nop

    .line 1728
    nop

    .line 1729
    nop

    .line 1735
    const/4 v9, 0x0

    move-object v1, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    :try_start_0
    invoke-static/range {v1 .. v6}, Lcom/termux/app/ux/UxLinuxActivity;->writeEnterWrapper(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    move-object p2, v1

    move-object p1, v6

    :try_start_1
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p2}, Lcom/termux/app/ux/UxLinuxActivity;->prefixPath(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, "/bin/bash"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    .line 1736
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    .line 1737
    const-string v1, "alpine"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    const-string v1, "Alpine"

    goto :goto_0

    :cond_3
    const-string v1, "Debian"
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 1735
    :goto_0
    const/4 v4, 0x0

    const/4 v6, 0x0

    move-object v3, v7

    move-object v7, v1

    move-object v1, v3

    move-object v3, v0

    move-object v5, v2

    move-object v2, p3

    :try_start_2
    invoke-virtual/range {v1 .. v7}, Lcom/termux/app/TermuxService;->createTermuxSession(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)Lcom/termux/shared/termux/shell/command/runner/terminal/TermuxSession;

    move-result-object p3

    .line 1738
    if-eqz p3, :cond_5

    .line 1739
    invoke-virtual {p3}, Lcom/termux/shared/termux/shell/command/runner/terminal/TermuxSession;->getTerminalSession()Lcom/termux/terminal/TerminalSession;

    move-result-object p3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 1740
    if-eqz p3, :cond_4

    .line 1741
    :try_start_3
    iget-object v0, p3, Lcom/termux/terminal/TerminalSession;->mHandle:Ljava/lang/String;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    move-object v9, p3

    goto :goto_1

    .line 1744
    :catchall_0
    move-exception v0

    goto :goto_3

    .line 1740
    :cond_4
    move-object v0, v9

    move-object v9, p3

    goto :goto_1

    .line 1738
    :cond_5
    move-object v0, v9

    .line 1745
    :goto_1
    move-object v6, p0

    goto :goto_4

    .line 1744
    :catchall_1
    move-exception v0

    goto :goto_2

    :catchall_2
    move-exception v0

    move-object v1, v7

    :goto_2
    move-object p3, v9

    goto :goto_3

    :catchall_3
    move-exception v0

    move-object p2, v1

    move-object p1, v6

    move-object v1, v7

    move-object p0, v9

    move-object p3, p0

    :goto_3
    move-object v0, v9

    move-object v9, p3

    move-object v6, p0

    .line 1746
    :goto_4
    if-eqz v9, :cond_6

    .line 1747
    invoke-static {p2, v1, v9}, Lcom/termux/app/ux/UxLinuxActivity;->watchContainerSession(Landroid/content/Context;Lcom/termux/app/TermuxService;Lcom/termux/terminal/TerminalSession;)V

    .line 1750
    :cond_6
    new-instance p0, Landroid/content/Intent;

    invoke-direct {p0}, Landroid/content/Intent;-><init>()V

    .line 1751
    const-string p3, "com.termux.app.TermuxActivity"

    invoke-virtual {p0, p2, p3}, Landroid/content/Intent;->setClassName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    .line 1752
    const-string p3, "android.intent.action.MAIN"

    invoke-virtual {p0, p3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 1753
    const/high16 p3, 0x10000000

    invoke-virtual {p0, p3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1754
    if-eqz v0, :cond_7

    .line 1755
    const-string p3, "com.termux.app.session_handle"

    invoke-virtual {p0, p3, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1760
    :cond_7
    invoke-static {}, Lcom/termux/app/TermuxActivity;->getLastInstance()Lcom/termux/app/TermuxActivity;

    move-result-object p3

    .line 1761
    invoke-virtual {p2, p0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 1762
    if-eqz p3, :cond_8

    if-eqz v9, :cond_8

    .line 1763
    nop

    .line 1764
    new-instance p0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 1765
    new-instance p2, Lcom/termux/app/ux/UxLinuxActivity$26;

    invoke-direct {p2, p3, v9}, Lcom/termux/app/ux/UxLinuxActivity$26;-><init>(Lcom/termux/app/TermuxActivity;Lcom/termux/terminal/TerminalSession;)V

    .line 1778
    const-wide/16 v1, 0x1c2

    invoke-virtual {p0, p2, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1779
    new-instance p2, Lcom/termux/app/ux/UxLinuxActivity$27;

    invoke-direct {p2, p3, v9}, Lcom/termux/app/ux/UxLinuxActivity$27;-><init>(Lcom/termux/app/TermuxActivity;Lcom/termux/terminal/TerminalSession;)V

    const-wide/16 v1, 0x9c4

    invoke-virtual {p0, p2, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1787
    :cond_8
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "enter "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, " session="

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, " pid="

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 1788
    if-nez v9, :cond_9

    const/4 p2, -0x1

    goto :goto_5

    :cond_9
    invoke-virtual {v9}, Lcom/termux/terminal/TerminalSession;->getPid()I

    move-result p2

    :goto_5
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, " handle="

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1787
    const-string p2, "UxLinux"

    invoke-static {p2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1789
    if-eqz v9, :cond_b

    invoke-virtual {v9}, Lcom/termux/terminal/TerminalSession;->getPid()I

    move-result p0

    if-gtz p0, :cond_b

    .line 1793
    nop

    .line 1794
    if-eqz v6, :cond_a

    goto :goto_6

    :cond_a
    move-object v6, p1

    .line 1795
    :goto_6
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "bash \'"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\'\n"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1796
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance p2, Lcom/termux/app/ux/UxLinuxActivity$28;

    invoke-direct {p2, v9, p0}, Lcom/termux/app/ux/UxLinuxActivity$28;-><init>(Lcom/termux/terminal/TerminalSession;Ljava/lang/String;)V

    const-wide/16 v0, 0x384

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1805
    :cond_b
    return v8
.end method

.method private static escapeSh(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 1933
    const-string v0, "\\"

    const-string v1, "\\\\"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\""

    const-string v1, "\\\""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "$"

    const-string v1, "\\$"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "`"

    const-string v1, "\\`"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private execForOutput(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 2037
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

    .line 2038
    const/4 p1, 0x1

    invoke-virtual {v1, p1}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    .line 2039
    invoke-virtual {v1}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object p1

    .line 2040
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-virtual {p1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 2041
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    .line 2042
    invoke-virtual {p1}, Ljava/lang/Process;->waitFor()I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2043
    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    return-object v0

    .line 2044
    :catchall_0
    move-exception p1

    .line 2045
    return-object v0
.end method

.method static existsNoFollow(Ljava/io/File;)Z
    .locals 7

    .line 2152
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 2153
    return v1

    .line 2155
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    .line 2156
    if-nez v0, :cond_1

    const/4 v0, 0x0

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v0

    .line 2157
    :goto_0
    const/4 v2, 0x0

    if-eqz v0, :cond_3

    .line 2158
    array-length v3, v0

    const/4 v4, 0x0

    :goto_1
    if-ge v4, v3, :cond_3

    aget-object v5, v0, v4

    .line 2159
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 2160
    return v1

    .line 2158
    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 2164
    :cond_3
    return v2
.end method

.method private formatMb(J)Ljava/lang/String;
    .locals 3

    .line 2105
    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-gtz v2, :cond_0

    .line 2106
    const-string p1, "\u2014"

    return-object p1

    .line 2108
    :cond_0
    const-wide/16 v0, 0x400

    cmp-long v2, p1, v0

    if-ltz v2, :cond_1

    .line 2109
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

    .line 2111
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

    .line 2097
    :try_start_0
    new-instance v0, Landroid/os/StatFs;

    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->home()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    .line 2098
    invoke-virtual {v0}, Landroid/os/StatFs;->getAvailableBytes()J

    move-result-wide v0

    const-wide/32 v2, 0x100000

    div-long/2addr v0, v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-wide v0

    .line 2099
    :catchall_0
    move-exception v0

    .line 2100
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method private ghostButton(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 3

    .line 2425
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2426
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2427
    const/high16 p1, 0x41500000    # 13.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2428
    const-string p1, "sans-serif-medium"

    const/4 v1, 0x0

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 2429
    iget p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->textDim:I

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2430
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 2431
    const/high16 p1, 0x41200000    # 10.0f

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v2

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result p1

    invoke-virtual {v0, v1, v2, v1, p1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2432
    iget p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->textDim:I

    const/16 v2, 0x12

    invoke-direct {p0, p1, v2}, Lcom/termux/app/ux/UxLinuxActivity;->withAlpha(II)I

    move-result p1

    const/high16 v2, 0x41400000    # 12.0f

    invoke-direct {p0, p1, v2, v1}, Lcom/termux/app/ux/UxLinuxActivity;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2433
    return-object v0
.end method

.method private handleDesktopLine(Ljava/lang/String;)V
    .locals 3

    .line 1339
    const-string v0, "@@INFO:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 1340
    const/4 v0, 0x7

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 1341
    const-string v0, "running=1"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 1342
    iput-boolean v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopRunning:Z

    goto :goto_0

    .line 1343
    :cond_0
    const-string v0, "running=0"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    .line 1344
    iput-boolean v2, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopRunning:Z

    goto :goto_0

    .line 1345
    :cond_1
    const-string v0, "xvnc=1"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1346
    iput-boolean v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopInstalled:Z

    goto :goto_0

    .line 1347
    :cond_2
    const-string v0, "xvnc=0"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 1348
    iput-boolean v2, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopInstalled:Z

    .line 1350
    :cond_3
    :goto_0
    return-void

    .line 1352
    :cond_4
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxLinuxActivity;->handleLine(Ljava/lang/String;)V

    .line 1353
    return-void
.end method

.method private handleLine(Ljava/lang/String;)V
    .locals 3

    .line 1643
    const-string v0, "@@STAGE:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/16 v1, 0x8

    if-eqz v0, :cond_0

    .line 1644
    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 1645
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/termux/app/ux/UxLinuxActivity$24;

    invoke-direct {v1, p0, p1}, Lcom/termux/app/ux/UxLinuxActivity$24;-><init>(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1654
    return-void

    .line 1656
    :cond_0
    const-string v0, "@@INFO:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1657
    return-void

    .line 1659
    :cond_1
    const-string v0, "@@ERROR:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1660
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

    .line 1661
    return-void

    .line 1663
    :cond_2
    const-string v0, "@@DONE"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1664
    return-void

    .line 1666
    :cond_3
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxLinuxActivity;->appendLog(Ljava/lang/String;)V

    .line 1667
    return-void
.end method

.method static hasRootfs(Ljava/io/File;)Z
    .locals 2

    .line 2172
    new-instance v0, Ljava/io/File;

    const-string v1, "usr/lib/os-release"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_1

    new-instance v0, Ljava/io/File;

    const-string v1, "etc/os-release"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 2173
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_1

    new-instance v0, Ljava/io/File;

    const-string v1, "etc/apk/world"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 2174
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_1

    new-instance v0, Ljava/io/File;

    const-string v1, "etc/debian_version"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 2175
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_1

    new-instance v0, Ljava/io/File;

    const-string v1, "etc/alpine-release"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 2176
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

    .line 2172
    :goto_1
    return p0
.end method

.method private home()Ljava/lang/String;
    .locals 1

    .line 2403
    invoke-static {p0}, Lcom/termux/app/ux/UxLinuxActivity;->homePath(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static homePath(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 2387
    const-string v0, "HOME"

    invoke-static {v0}, Ljava/lang/System;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2388
    if-eqz v0, :cond_0

    const-string v1, "/files/home"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2389
    return-object v0

    .line 2391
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

    .line 2139
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/system/Os;->lstat(Ljava/lang/String;)Landroid/system/StructStat;

    move-result-object p0

    .line 2140
    iget p0, p0, Landroid/system/StructStat;->st_mode:I

    invoke-static {p0}, Landroid/system/OsConstants;->S_ISLNK(I)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 2141
    :catchall_0
    move-exception p0

    .line 2142
    const/4 p0, 0x0

    return p0
.end method

.method private static isolateProotTmp(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 2242
    if-eqz p0, :cond_1

    const-string v0, "export PROOT_TMP_DIR=\"$SUROOT/tmp\""

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 2245
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "export PROOT_TMP_DIR=\"$SUROOT/tmp/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "\""

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 2243
    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private killTree(Ljava/lang/Process;Ljava/lang/String;)V
    .locals 5

    .line 1086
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

    .line 1087
    :goto_0
    if-gtz p2, :cond_2

    .line 1088
    const-class p2, Ljava/lang/Process;

    const-string v3, "pid"

    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {p2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    .line 1089
    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {p2, p1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    .line 1090
    instance-of v2, p2, Ljava/lang/Integer;

    if-eqz v2, :cond_1

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    goto :goto_1

    :cond_1
    const/4 p2, -0x1

    .line 1092
    :cond_2
    :goto_1
    if-lez p2, :cond_3

    .line 1093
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

    .line 1094
    const-wide/16 v2, 0x190

    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V

    .line 1095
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

    .line 1096
    return-void

    .line 1099
    :cond_3
    goto :goto_2

    .line 1098
    :catchall_0
    move-exception p2

    .line 1101
    :goto_2
    :try_start_1
    invoke-virtual {p1}, Ljava/lang/Process;->destroy()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1103
    goto :goto_3

    .line 1102
    :catchall_1
    move-exception p1

    .line 1104
    :goto_3
    return-void
.end method

.method private label()Ljava/lang/String;
    .locals 2

    .line 546
    sget-object v0, Lcom/termux/app/ux/UxLinuxActivity;->DISTROS:[[Ljava/lang/String;

    iget v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->selected:I

    aget-object v0, v0, v1

    const/4 v1, 0x2

    aget-object v0, v0, v1

    return-object v0
.end method

.method static localIp()Ljava/lang/String;
    .locals 4

    .line 1586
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

    .line 1587
    invoke-virtual {v1}, Ljava/net/NetworkInterface;->isUp()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Ljava/net/NetworkInterface;->isLoopback()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1588
    goto :goto_0

    .line 1590
    :cond_1
    invoke-virtual {v1}, Ljava/net/NetworkInterface;->getName()Ljava/lang/String;

    move-result-object v2

    .line 1591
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

    .line 1592
    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_0

    const-string v3, "p2p"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 1593
    goto :goto_0

    .line 1595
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

    .line 1596
    invoke-virtual {v2}, Ljava/net/InterfaceAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v2

    .line 1597
    instance-of v3, v2, Ljava/net/Inet4Address;

    if-eqz v3, :cond_3

    invoke-virtual {v2}, Ljava/net/InetAddress;->isLoopbackAddress()Z

    move-result v3

    if-nez v3, :cond_3

    .line 1598
    invoke-virtual {v2}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 1600
    :cond_3
    goto :goto_1

    .line 1601
    :cond_4
    goto :goto_0

    .line 1603
    :cond_5
    goto :goto_2

    .line 1602
    :catchall_0
    move-exception v0

    .line 1604
    :goto_2
    const-string v0, ""

    return-object v0
.end method

.method private static logCurrent(Lcom/termux/app/TermuxActivity;Lcom/termux/terminal/TerminalSession;Ljava/lang/String;)V
    .locals 3

    .line 1993
    const-string v0, "UxLinux"

    :try_start_0
    invoke-virtual {p0}, Lcom/termux/app/TermuxActivity;->getCurrentSession()Lcom/termux/terminal/TerminalSession;

    move-result-object p0

    .line 1994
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

    .line 1995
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

    .line 1994
    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1999
    goto :goto_2

    .line 1997
    :catchall_0
    move-exception p0

    .line 1998
    const-string p1, "probe failed"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2000
    :goto_2
    return-void
.end method

.method private static mapArch(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 2076
    const-string v0, "arm64"

    if-nez p0, :cond_0

    .line 2077
    return-object v0

    .line 2079
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 2080
    const-string v1, "aarch64"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_9

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_4

    .line 2083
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

    .line 2086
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

    .line 2089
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

    .line 2092
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_5

    goto :goto_0

    :cond_5
    move-object v0, p0

    :goto_0
    return-object v0

    .line 2090
    :cond_6
    :goto_1
    return-object v1

    .line 2087
    :cond_7
    :goto_2
    return-object v2

    .line 2084
    :cond_8
    :goto_3
    const-string p0, "armhf"

    return-object p0

    .line 2081
    :cond_9
    :goto_4
    return-object v0
.end method

.method private onDesktopPrimary()V
    .locals 1

    .line 1356
    iget-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopBusy:Z

    if-eqz v0, :cond_0

    .line 1357
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->stopDesktopWork()V

    .line 1358
    return-void

    .line 1360
    :cond_0
    iget-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopInstalled:Z

    if-nez v0, :cond_1

    .line 1361
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->startDesktopInstall()V

    .line 1362
    return-void

    .line 1364
    :cond_1
    iget-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopRunning:Z

    if-eqz v0, :cond_2

    .line 1365
    const-string v0, "stop"

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxLinuxActivity;->runDesktopToggle(Ljava/lang/String;)V

    goto :goto_0

    .line 1367
    :cond_2
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->startDesktopServe()V

    .line 1369
    :goto_0
    return-void
.end method

.method private onInstallFinished(I)V
    .locals 3

    .line 1147
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->proc:Ljava/lang/Process;

    .line 1148
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->busy:Z

    .line 1149
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->progress:Landroid/widget/ProgressBar;

    if-eqz v0, :cond_0

    .line 1150
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->progress:Landroid/widget/ProgressBar;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 1152
    :cond_0
    iget-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->cancelRequested:Z

    const v1, -0x1ab7b3

    if-eqz v0, :cond_2

    .line 1153
    iget-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    if-eqz p1, :cond_1

    .line 1154
    iget-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    const-string v0, "\u5df2\u53d6\u6d88"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1155
    iget-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1157
    :cond_1
    const-string p1, "\u5b89\u88c5\u5df2\u53d6\u6d88\u3002"

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxLinuxActivity;->appendLog(Ljava/lang/String;)V

    .line 1158
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->dropPartialRootfs()V

    .line 1159
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->refreshEnvAsync()V

    .line 1160
    return-void

    .line 1162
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

    .line 1163
    iget-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    if-eqz p1, :cond_3

    .line 1164
    iget-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    const-string v0, "\u5b8c\u6210"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1165
    iget-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    const v0, -0xd057b1

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1167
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

    .line 1168
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->installed:Z

    .line 1169
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->refreshEnvAsync()V

    .line 1170
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->refreshState()V

    .line 1171
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->refreshDesktopAsync()V

    .line 1172
    return-void

    .line 1174
    :cond_4
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    if-eqz v0, :cond_5

    .line 1175
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    const-string v2, "\u5931\u8d25"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1176
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1178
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

    .line 1179
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->refreshEnvAsync()V

    .line 1180
    return-void
.end method

.method private onPrimary()V
    .locals 3

    .line 886
    iget-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->busy:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 887
    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxLinuxActivity;->stopInstall(Z)V

    .line 888
    return-void

    .line 890
    :cond_0
    iget-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->installed:Z

    if-eqz v0, :cond_4

    .line 891
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->startScript()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_1

    .line 894
    const/4 v0, 0x1

    invoke-direct {p0, v1, v0}, Lcom/termux/app/ux/UxLinuxActivity;->startInstall(ZZ)V

    .line 895
    return-void

    .line 897
    :cond_1
    iget-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->containerRunning:Z

    if-eqz v0, :cond_2

    .line 900
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->label()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u5df2\u7ecf\u5728\u8fd0\u884c\uff1a\u5728\u7ec8\u7aef\u8f93\u5165 exit\uff0c\u6216\u70b9\u300c\u505c\u6b62\u5bb9\u5668\u300d"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxLinuxActivity;->toast(Ljava/lang/String;)V

    .line 901
    return-void

    .line 903
    :cond_2
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->distro()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->suite()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/termux/app/ux/UxLinuxActivity;->arch:Ljava/lang/String;

    invoke-static {p0, v0, v1, v2}, Lcom/termux/app/ux/UxLinuxActivity;->enterContainer(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 904
    const-string v0, "\u5148\u5728\u7ec8\u7aef\u9875\u65b0\u5efa\u4e00\u4e2a\u4f1a\u8bdd\uff0c\u518d\u8fdb\u5165\u5bb9\u5668"

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxLinuxActivity;->toast(Ljava/lang/String;)V

    .line 906
    :cond_3
    return-void

    .line 908
    :cond_4
    invoke-direct {p0, v1, v1}, Lcom/termux/app/ux/UxLinuxActivity;->startInstall(ZZ)V

    .line 909
    return-void
.end method

.method static pidsInRootfs(Ljava/lang/String;)Ljava/util/ArrayList;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 717
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 721
    new-instance v1, Ljava/util/ArrayList;

    const/4 v2, 0x3

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 722
    const-string v2, "/"

    invoke-virtual {p0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {p0, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 723
    :cond_0
    invoke-static {v1, p0}, Lcom/termux/app/ux/UxLinuxActivity;->addIfAbsent(Ljava/util/ArrayList;Ljava/lang/String;)V

    .line 725
    :try_start_0
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/termux/app/ux/UxLinuxActivity;->addIfAbsent(Ljava/util/ArrayList;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 727
    goto :goto_0

    .line 726
    :catchall_0
    move-exception v2

    .line 728
    :goto_0
    const-string v2, "/data/user/0/"

    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    const-string v5, "/data/data/"

    if-eqz v4, :cond_1

    .line 729
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/termux/app/ux/UxLinuxActivity;->addIfAbsent(Ljava/util/ArrayList;Ljava/lang/String;)V

    goto :goto_1

    .line 730
    :cond_1
    invoke-virtual {p0, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 731
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {p0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/termux/app/ux/UxLinuxActivity;->addIfAbsent(Ljava/util/ArrayList;Ljava/lang/String;)V

    .line 735
    :cond_2
    :goto_1
    const/16 v2, 0x2f

    invoke-virtual {p0, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v4

    .line 736
    if-lez v4, :cond_3

    add-int/lit8 v4, v4, 0x1

    invoke-virtual {p0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 737
    :cond_3
    new-instance v4, Ljava/util/ArrayList;

    const/4 v5, 0x2

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(I)V

    .line 738
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_5

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 739
    invoke-virtual {v6, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v7

    .line 740
    if-lez v7, :cond_4

    .line 741
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "/tmp/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Lcom/termux/app/ux/UxLinuxActivity;->addIfAbsent(Ljava/util/ArrayList;Ljava/lang/String;)V

    .line 743
    :cond_4
    goto :goto_2

    .line 745
    :cond_5
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result p0

    .line 746
    new-instance v2, Ljava/io/File;

    const-string v5, "/proc"

    invoke-direct {v2, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v2

    .line 747
    if-nez v2, :cond_6

    .line 748
    return-object v0

    .line 750
    :cond_6
    array-length v5, v2

    const/4 v6, 0x0

    :goto_3
    if-ge v6, v5, :cond_e

    aget-object v7, v2, v6

    .line 751
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_d

    invoke-virtual {v7, v3}, Ljava/lang/String;->charAt(I)C

    move-result v8

    invoke-static {v8}, Ljava/lang/Character;->isDigit(C)Z

    move-result v8

    if-nez v8, :cond_7

    .line 752
    goto/16 :goto_8

    .line 756
    :cond_7
    :try_start_1
    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    .line 759
    nop

    .line 760
    if-ne v8, p0, :cond_8

    .line 761
    goto :goto_8

    .line 764
    :cond_8
    :try_start_2
    new-instance v9, Ljava/io/File;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "/proc/"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v10, "/exe"

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v9, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v7

    .line 765
    invoke-static {v7, v1}, Lcom/termux/app/ux/UxLinuxActivity;->startsWithAny(Ljava/lang/String;Ljava/util/ArrayList;)Z

    move-result v9

    if-nez v9, :cond_a

    invoke-static {v7, v4}, Lcom/termux/app/ux/UxLinuxActivity;->startsWithAny(Ljava/lang/String;Ljava/util/ArrayList;)Z

    move-result v7

    if-eqz v7, :cond_9

    goto :goto_4

    .line 770
    :cond_9
    goto :goto_5

    .line 766
    :cond_a
    :goto_4
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 767
    goto :goto_8

    .line 769
    :catchall_1
    move-exception v7

    .line 772
    :goto_5
    :try_start_3
    invoke-static {v8}, Lcom/termux/app/ux/UxLinuxActivity;->readProcCmdline(I)Ljava/lang/String;

    move-result-object v7

    .line 773
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_6
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_c

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    .line 774
    invoke-virtual {v7, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_b

    .line 775
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 776
    goto :goto_7

    .line 778
    :cond_b
    goto :goto_6

    .line 780
    :cond_c
    :goto_7
    goto :goto_8

    .line 779
    :catchall_2
    move-exception v7

    goto :goto_8

    .line 757
    :catchall_3
    move-exception v7

    .line 758
    nop

    .line 750
    :cond_d
    :goto_8
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_3

    .line 782
    :cond_e
    return-object v0
.end method

.method private prefix()Ljava/lang/String;
    .locals 1

    .line 2407
    invoke-static {p0}, Lcom/termux/app/ux/UxLinuxActivity;->prefixPath(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static prefixPath(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 2395
    const-string v0, "PREFIX"

    invoke-static {v0}, Ljava/lang/System;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2396
    if-eqz v0, :cond_0

    const-string v1, "/files/usr"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2397
    return-object v0

    .line 2399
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

    .line 1133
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

    .line 1134
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result p1

    if-nez p1, :cond_0

    .line 1135
    return v0

    .line 1137
    :cond_0
    new-instance p1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/FileReader;

    invoke-direct {v2, v1}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {p1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 1138
    invoke-virtual {p1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    .line 1139
    invoke-virtual {p1}, Ljava/io/BufferedReader;->close()V

    .line 1140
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

    .line 1141
    :catchall_0
    move-exception p1

    .line 1142
    return v0
.end method

.method private static readProcCmdline(I)Ljava/lang/String;
    .locals 5

    .line 801
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x80

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 802
    nop

    .line 804
    const/4 v1, 0x0

    :try_start_0
    new-instance v2, Ljava/io/FileInputStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "/proc/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v3, "/cmdline"

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v2, p0}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 805
    const/16 p0, 0x200

    :try_start_1
    new-array p0, p0, [B

    .line 807
    :cond_0
    invoke-virtual {v2, p0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    if-lez v1, :cond_2

    .line 808
    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_0

    .line 809
    aget-byte v4, p0, v3

    if-nez v4, :cond_1

    const/16 v4, 0x20

    goto :goto_1

    :cond_1
    aget-byte v4, p0, v3

    int-to-char v4, v4

    :goto_1
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 808
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 814
    :cond_2
    nop

    .line 816
    :try_start_2
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    goto :goto_3

    .line 812
    :catchall_0
    move-exception p0

    move-object v1, v2

    goto :goto_2

    :catchall_1
    move-exception p0

    .line 814
    :goto_2
    if-eqz v1, :cond_3

    .line 816
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 818
    :goto_3
    goto :goto_4

    .line 817
    :catchall_2
    move-exception p0

    goto :goto_3

    .line 821
    :cond_3
    :goto_4
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static readText(Ljava/io/File;)Ljava/lang/String;
    .locals 5

    .line 2364
    nop

    .line 2366
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 2367
    :try_start_1
    new-instance p0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 2368
    const/16 v2, 0x2000

    new-array v2, v2, [B

    .line 2370
    :goto_0
    invoke-virtual {v1, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_0

    .line 2371
    const/4 v4, 0x0

    invoke-virtual {p0, v2, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 2373
    :cond_0
    new-instance v2, Ljava/lang/String;

    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    const-string v3, "UTF-8"

    invoke-direct {v2, p0, v3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 2377
    nop

    .line 2379
    :try_start_2
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 2381
    goto :goto_1

    .line 2380
    :catchall_0
    move-exception p0

    .line 2373
    :goto_1
    return-object v2

    .line 2374
    :catchall_1
    move-exception p0

    goto :goto_2

    :catchall_2
    move-exception p0

    move-object v1, v0

    .line 2375
    :goto_2
    nop

    .line 2377
    if-eqz v1, :cond_1

    .line 2379
    :try_start_3
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 2381
    goto :goto_3

    .line 2380
    :catchall_3
    move-exception p0

    .line 2375
    :cond_1
    :goto_3
    return-object v0
.end method

.method private refreshChips()V
    .locals 7

    .line 522
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lcom/termux/app/ux/UxLinuxActivity;->chips:[Landroid/widget/TextView;

    array-length v2, v2

    if-ge v1, v2, :cond_5

    .line 523
    iget-object v2, p0, Lcom/termux/app/ux/UxLinuxActivity;->chips:[Landroid/widget/TextView;

    aget-object v2, v2, v1

    if-nez v2, :cond_0

    .line 524
    goto :goto_5

    .line 526
    :cond_0
    iget v2, p0, Lcom/termux/app/ux/UxLinuxActivity;->selected:I

    if-ne v1, v2, :cond_1

    const/4 v2, 0x1

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    .line 527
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

    .line 528
    :goto_2
    if-eqz v2, :cond_3

    iget v5, p0, Lcom/termux/app/ux/UxLinuxActivity;->accent:I

    const/16 v6, 0x66

    invoke-direct {p0, v5, v6}, Lcom/termux/app/ux/UxLinuxActivity;->withAlpha(II)I

    move-result v5

    goto :goto_3

    :cond_3
    iget v5, p0, Lcom/termux/app/ux/UxLinuxActivity;->stroke:I

    .line 527
    :goto_3
    const/high16 v6, 0x41600000    # 14.0f

    invoke-direct {p0, v4, v6, v5}, Lcom/termux/app/ux/UxLinuxActivity;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 529
    iget-object v3, p0, Lcom/termux/app/ux/UxLinuxActivity;->chips:[Landroid/widget/TextView;

    aget-object v3, v3, v1

    if-eqz v2, :cond_4

    iget v4, p0, Lcom/termux/app/ux/UxLinuxActivity;->accent:I

    goto :goto_4

    :cond_4
    iget v4, p0, Lcom/termux/app/ux/UxLinuxActivity;->textDim:I

    :goto_4
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 530
    iget-object v3, p0, Lcom/termux/app/ux/UxLinuxActivity;->chips:[Landroid/widget/TextView;

    aget-object v3, v3, v1

    .line 531
    nop

    .line 530
    const-string v4, "sans-serif-medium"

    invoke-static {v4, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 522
    :goto_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 533
    :cond_5
    return-void
.end method

.method private refreshDesktopAsync()V
    .locals 3

    .line 1265
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/termux/app/ux/UxLinuxActivity$20;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxLinuxActivity$20;-><init>(Lcom/termux/app/ux/UxLinuxActivity;)V

    const-string v2, "ux-desktop-probe"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1285
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 1286
    return-void
.end method

.method private refreshDesktopUi()V
    .locals 8

    .line 1189
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopCard:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    .line 1190
    return-void

    .line 1192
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

    .line 1193
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopAddr:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1194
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

    .line 1196
    :cond_2
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPill:Landroid/widget/TextView;

    const/16 v1, 0x14

    if-eqz v0, :cond_6

    .line 1197
    iget-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopBusy:Z

    const/16 v4, 0x1a

    const/high16 v5, 0x41100000    # 9.0f

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopInstalled:Z

    if-nez v0, :cond_3

    .line 1198
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPill:Landroid/widget/TextView;

    const-string v6, "\u5b89\u88c5\u4e2d"

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1199
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPill:Landroid/widget/TextView;

    iget v6, p0, Lcom/termux/app/ux/UxLinuxActivity;->accent:I

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1200
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPill:Landroid/widget/TextView;

    iget v6, p0, Lcom/termux/app/ux/UxLinuxActivity;->accent:I

    invoke-direct {p0, v6, v4}, Lcom/termux/app/ux/UxLinuxActivity;->withAlpha(II)I

    move-result v4

    invoke-direct {p0, v4, v5, v3}, Lcom/termux/app/ux/UxLinuxActivity;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_1

    .line 1201
    :cond_3
    iget-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopRunning:Z

    if-eqz v0, :cond_4

    .line 1202
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPill:Landroid/widget/TextView;

    const-string v6, "\u8fd0\u884c\u4e2d"

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1203
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPill:Landroid/widget/TextView;

    const v6, -0xd057b1

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1204
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPill:Landroid/widget/TextView;

    invoke-direct {p0, v6, v4}, Lcom/termux/app/ux/UxLinuxActivity;->withAlpha(II)I

    move-result v4

    invoke-direct {p0, v4, v5, v3}, Lcom/termux/app/ux/UxLinuxActivity;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_1

    .line 1205
    :cond_4
    iget-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopInstalled:Z

    if-eqz v0, :cond_5

    .line 1206
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPill:Landroid/widget/TextView;

    const-string v4, "\u5df2\u5b89\u88c5"

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1207
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPill:Landroid/widget/TextView;

    iget v4, p0, Lcom/termux/app/ux/UxLinuxActivity;->textDim:I

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1208
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPill:Landroid/widget/TextView;

    iget v4, p0, Lcom/termux/app/ux/UxLinuxActivity;->textDim:I

    invoke-direct {p0, v4, v1}, Lcom/termux/app/ux/UxLinuxActivity;->withAlpha(II)I

    move-result v4

    invoke-direct {p0, v4, v5, v3}, Lcom/termux/app/ux/UxLinuxActivity;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_1

    .line 1210
    :cond_5
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPill:Landroid/widget/TextView;

    const-string v4, "\u672a\u5b89\u88c5"

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1211
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPill:Landroid/widget/TextView;

    iget v4, p0, Lcom/termux/app/ux/UxLinuxActivity;->textDim:I

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1212
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPill:Landroid/widget/TextView;

    iget v4, p0, Lcom/termux/app/ux/UxLinuxActivity;->textDim:I

    invoke-direct {p0, v4, v1}, Lcom/termux/app/ux/UxLinuxActivity;->withAlpha(II)I

    move-result v4

    invoke-direct {p0, v4, v5, v3}, Lcom/termux/app/ux/UxLinuxActivity;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1215
    :cond_6
    :goto_1
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopSub:Landroid/widget/TextView;

    if-eqz v0, :cond_a

    .line 1216
    iget-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopBusy:Z

    if-eqz v0, :cond_7

    iget-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopInstalled:Z

    if-nez v0, :cond_7

    .line 1217
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopSub:Landroid/widget/TextView;

    const-string v4, "\u6b63\u5728\u901a\u8fc7 Termux \u5305\u7ba1\u7406\u5668\u5b89\u88c5\uff0c\u8fdb\u5ea6\u89c1\u4e0b\u65b9\u65e5\u5fd7\u3002\n\u9996\u6b21\u5b89\u88c5\u4f1a\u4e0b\u8f7d\u7ea6 250 MB\uff0c\u5efa\u8bae\u63a5 Wi-Fi\u3002"

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2

    .line 1219
    :cond_7
    iget-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopInstalled:Z

    if-nez v0, :cond_8

    .line 1220
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopSub:Landroid/widget/TextView;

    const-string v4, "\u88c5 XFCE4 \u684c\u9762 + TigerVNC \u670d\u52a1\uff0c\u4e4b\u540e\u7528\u7535\u8111/\u624b\u673a\u7684 VNC \u5ba2\u6237\u7aef\u8fde\u8fdb\u6765\u3002\n\u684c\u9762\u8dd1\u5728 Termux \u4fa7\uff1aAndroid \u7981\u6b62\u5e94\u7528\u5efa\u786c\u94fe\u63a5\u3001\u4e5f\u6321\u4f4f\u4e86\u5bb9\u5668\u91cc\u7684 dbus\uff0c\u6240\u4ee5\u5728 proot \u91cc apt/apk \u88c5\u4e0d\u4e86 XFCE\u3002"

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2

    .line 1223
    :cond_8
    iget-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopRunning:Z

    if-eqz v0, :cond_9

    .line 1224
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

    .line 1227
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

    .line 1231
    :cond_a
    :goto_2
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPrimary:Landroid/widget/TextView;

    if-eqz v0, :cond_f

    .line 1232
    iget-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopBusy:Z

    const/16 v4, 0x4d

    const/high16 v5, 0x41400000    # 12.0f

    const v6, -0x1ab7b3

    if-eqz v0, :cond_c

    .line 1233
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPrimary:Landroid/widget/TextView;

    iget-boolean v7, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopInstalled:Z

    if-eqz v7, :cond_b

    const-string v7, "\u5904\u7406\u4e2d\u2026"

    goto :goto_3

    :cond_b
    const-string v7, "\u53d6\u6d88\u5b89\u88c5"

    :goto_3
    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1234
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPrimary:Landroid/widget/TextView;

    invoke-direct {p0, v6, v1}, Lcom/termux/app/ux/UxLinuxActivity;->withAlpha(II)I

    move-result v1

    .line 1235
    invoke-direct {p0, v6, v4}, Lcom/termux/app/ux/UxLinuxActivity;->withAlpha(II)I

    move-result v4

    .line 1234
    invoke-direct {p0, v1, v5, v4}, Lcom/termux/app/ux/UxLinuxActivity;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1236
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPrimary:Landroid/widget/TextView;

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_4

    .line 1237
    :cond_c
    iget-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopInstalled:Z

    const/4 v7, -0x1

    if-nez v0, :cond_d

    .line 1238
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPrimary:Landroid/widget/TextView;

    const-string v1, "\u5b89\u88c5 XFCE4 + VNC"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1239
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPrimary:Landroid/widget/TextView;

    iget v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->accent:I

    invoke-direct {p0, v1, v5, v3}, Lcom/termux/app/ux/UxLinuxActivity;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1240
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPrimary:Landroid/widget/TextView;

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_4

    .line 1241
    :cond_d
    iget-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopRunning:Z

    if-eqz v0, :cond_e

    .line 1242
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPrimary:Landroid/widget/TextView;

    const-string v7, "\u505c\u6b62 VNC \u670d\u52a1"

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1243
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPrimary:Landroid/widget/TextView;

    invoke-direct {p0, v6, v1}, Lcom/termux/app/ux/UxLinuxActivity;->withAlpha(II)I

    move-result v1

    .line 1244
    invoke-direct {p0, v6, v4}, Lcom/termux/app/ux/UxLinuxActivity;->withAlpha(II)I

    move-result v4

    .line 1243
    invoke-direct {p0, v1, v5, v4}, Lcom/termux/app/ux/UxLinuxActivity;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1245
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPrimary:Landroid/widget/TextView;

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_4

    .line 1247
    :cond_e
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPrimary:Landroid/widget/TextView;

    const-string v1, "\u542f\u52a8 VNC \u670d\u52a1"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1248
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPrimary:Landroid/widget/TextView;

    iget v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->accent:I

    invoke-direct {p0, v1, v5, v3}, Lcom/termux/app/ux/UxLinuxActivity;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1249
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopPrimary:Landroid/widget/TextView;

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1252
    :cond_f
    :goto_4
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopCopy:Landroid/widget/TextView;

    if-eqz v0, :cond_11

    .line 1253
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopCopy:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopInstalled:Z

    if-eqz v1, :cond_10

    iget-boolean v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopRunning:Z

    if-eqz v1, :cond_10

    const/4 v2, 0x0

    :cond_10
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1255
    :cond_11
    return-void
.end method

.method private refreshEnvAsync()V
    .locals 3

    .line 563
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->rootfsPath()Ljava/lang/String;

    move-result-object v0

    .line 564
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/termux/app/ux/UxLinuxActivity$10;

    invoke-direct {v2, p0, v0}, Lcom/termux/app/ux/UxLinuxActivity$10;-><init>(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)V

    const-string v0, "ux-linux-env"

    invoke-direct {v1, v2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 591
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 592
    return-void
.end method

.method private refreshRunningAsync()V
    .locals 3

    .line 687
    iget-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->containerProbeBusy:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->busy:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 690
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->containerProbeBusy:Z

    .line 691
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->rootfsPath()Ljava/lang/String;

    move-result-object v0

    .line 692
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/termux/app/ux/UxLinuxActivity$11;

    invoke-direct {v2, p0, v0}, Lcom/termux/app/ux/UxLinuxActivity$11;-><init>(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)V

    const-string v0, "ux-linux-running"

    invoke-direct {v1, v2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 708
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 709
    return-void

    .line 688
    :cond_1
    :goto_0
    return-void
.end method

.method private refreshState()V
    .locals 7

    .line 595
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->envLine:Landroid/widget/TextView;

    if-eqz v0, :cond_2

    .line 596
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

    .line 597
    invoke-direct {p0, v2, v3}, Lcom/termux/app/ux/UxLinuxActivity;->formatMb(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 596
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 599
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->envLine:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->prootReady:Z

    if-eqz v1, :cond_1

    iget v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->textDim:I

    goto :goto_1

    :cond_1
    const v1, -0x4bacf7

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 601
    :cond_2
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->stateTitle:Landroid/widget/TextView;

    if-eqz v0, :cond_3

    .line 602
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->stateTitle:Landroid/widget/TextView;

    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->label()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 606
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

    .line 607
    :goto_2
    iget-object v2, p0, Lcom/termux/app/ux/UxLinuxActivity;->statePill:Landroid/widget/TextView;

    if-eqz v2, :cond_c

    .line 610
    iget-boolean v2, p0, Lcom/termux/app/ux/UxLinuxActivity;->busy:Z

    const v3, -0xd057b1

    const v4, -0x756b5a

    if-eqz v2, :cond_5

    .line 611
    nop

    .line 612
    iget v2, p0, Lcom/termux/app/ux/UxLinuxActivity;->accent:I

    const-string v5, "\u5b89\u88c5\u4e2d"

    goto :goto_3

    .line 613
    :cond_5
    iget-boolean v2, p0, Lcom/termux/app/ux/UxLinuxActivity;->containerRunning:Z

    if-eqz v2, :cond_6

    .line 614
    nop

    .line 615
    const-string v5, "\u8fd0\u884c\u4e2d"

    const v2, -0xd057b1

    goto :goto_3

    .line 616
    :cond_6
    if-eqz v0, :cond_7

    .line 617
    nop

    .line 618
    const-string v5, "\u5df2\u5b89\u88c5"

    const v2, -0x756b5a

    goto :goto_3

    .line 619
    :cond_7
    iget-boolean v2, p0, Lcom/termux/app/ux/UxLinuxActivity;->installed:Z

    if-eqz v2, :cond_8

    .line 620
    nop

    .line 621
    const-string v5, "\u5f85\u4fee\u590d"

    const v2, -0x756b5a

    goto :goto_3

    .line 623
    :cond_8
    nop

    .line 624
    const-string v5, "\u672a\u5b89\u88c5"

    const v2, -0x756b5a

    .line 626
    :goto_3
    iget-object v6, p0, Lcom/termux/app/ux/UxLinuxActivity;->statePill:Landroid/widget/TextView;

    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 627
    iget-object v5, p0, Lcom/termux/app/ux/UxLinuxActivity;->statePill:Landroid/widget/TextView;

    iget-boolean v6, p0, Lcom/termux/app/ux/UxLinuxActivity;->busy:Z

    if-eqz v6, :cond_9

    const v3, -0x756b5a

    goto :goto_4

    :cond_9
    iget-boolean v6, p0, Lcom/termux/app/ux/UxLinuxActivity;->containerRunning:Z

    if-eqz v6, :cond_a

    goto :goto_4

    .line 628
    :cond_a
    if-eqz v0, :cond_b

    goto :goto_4

    :cond_b
    const v3, -0x756b5a

    .line 627
    :goto_4
    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 629
    iget-object v3, p0, Lcom/termux/app/ux/UxLinuxActivity;->statePill:Landroid/widget/TextView;

    const/16 v4, 0x1a

    invoke-direct {p0, v2, v4}, Lcom/termux/app/ux/UxLinuxActivity;->withAlpha(II)I

    move-result v2

    const/high16 v4, 0x41100000    # 9.0f

    invoke-direct {p0, v2, v4, v1}, Lcom/termux/app/ux/UxLinuxActivity;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 631
    :cond_c
    iget-object v2, p0, Lcom/termux/app/ux/UxLinuxActivity;->stateSub:Landroid/widget/TextView;

    if-eqz v2, :cond_14

    .line 632
    iget-boolean v2, p0, Lcom/termux/app/ux/UxLinuxActivity;->busy:Z

    if-eqz v2, :cond_d

    .line 633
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

    goto/16 :goto_8

    .line 634
    :cond_d
    iget-boolean v2, p0, Lcom/termux/app/ux/UxLinuxActivity;->containerRunning:Z

    if-eqz v2, :cond_e

    .line 635
    iget-object v2, p0, Lcom/termux/app/ux/UxLinuxActivity;->stateSub:Landroid/widget/TextView;

    const-string v3, "\u5bb9\u5668\u6b63\u5728\u8fd0\u884c \u00b7 \u5728\u7ec8\u7aef\u8f93\u5165 exit \u9000\u51fa\uff0c\u6216\u70b9\u4e0b\u9762\u7684\u300c\u505c\u6b62\u5bb9\u5668\u300d"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_8

    .line 636
    :cond_e
    const-string v2, "\u2014"

    const-string v3, "\u5360\u7528 "

    if-eqz v0, :cond_10

    .line 637
    iget-object v4, p0, Lcom/termux/app/ux/UxLinuxActivity;->stateSub:Landroid/widget/TextView;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v5, p0, Lcom/termux/app/ux/UxLinuxActivity;->installedSize:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_f

    goto :goto_5

    :cond_f
    iget-object v2, p0, Lcom/termux/app/ux/UxLinuxActivity;->installedSize:Ljava/lang/String;

    :goto_5
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u00b7 \u672a\u8fd0\u884c\n\u53ea\u6709\u70b9\u300c\u8fdb\u5165\u5bb9\u5668\u300d\u624d\u4f1a\u542f\u52a8 proot\uff0c\u4e0d\u4f1a\u968f App \u81ea\u52a8\u542f\u52a8"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_8

    .line 639
    :cond_10
    iget-boolean v4, p0, Lcom/termux/app/ux/UxLinuxActivity;->installed:Z

    if-eqz v4, :cond_12

    .line 640
    iget-object v4, p0, Lcom/termux/app/ux/UxLinuxActivity;->stateSub:Landroid/widget/TextView;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v5, p0, Lcom/termux/app/ux/UxLinuxActivity;->installedSize:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_11

    goto :goto_6

    :cond_11
    iget-object v2, p0, Lcom/termux/app/ux/UxLinuxActivity;->installedSize:Ljava/lang/String;

    :goto_6
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u00b7 \u4e0a\u6b21\u5b89\u88c5\u6ca1\u8d70\u5b8c\uff0c\u7f3a\u5c11\u542f\u52a8\u811a\u672c\n\u70b9\u300c\u4fee\u590d\u5b89\u88c5\u300d\u8865\u5b8c\u914d\u7f6e\uff08\u4e0d\u91cd\u65b0\u4e0b\u8f7d\uff09"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_8

    .line 643
    :cond_12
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

    .line 644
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

    .line 645
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->distro()Ljava/lang/String;

    move-result-object v4

    const-string v5, "alpine"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_13

    const-string v4, "3\u20135 MB"

    goto :goto_7

    :cond_13
    const-string v4, "150\u2013220 MB"

    :goto_7
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\u3002"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 643
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 648
    :cond_14
    :goto_8
    iget-object v2, p0, Lcom/termux/app/ux/UxLinuxActivity;->primaryBtn:Landroid/widget/TextView;

    if-eqz v2, :cond_18

    .line 649
    iget-boolean v2, p0, Lcom/termux/app/ux/UxLinuxActivity;->busy:Z

    const/high16 v3, 0x41400000    # 12.0f

    if-eqz v2, :cond_15

    .line 650
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->primaryBtn:Landroid/widget/TextView;

    const-string v2, "\u53d6\u6d88\u5b89\u88c5"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 651
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->primaryBtn:Landroid/widget/TextView;

    const/16 v2, 0x14

    const v4, -0x1ab7b3

    invoke-direct {p0, v4, v2}, Lcom/termux/app/ux/UxLinuxActivity;->withAlpha(II)I

    move-result v2

    .line 652
    const/16 v5, 0x4d

    invoke-direct {p0, v4, v5}, Lcom/termux/app/ux/UxLinuxActivity;->withAlpha(II)I

    move-result v5

    .line 651
    invoke-direct {p0, v2, v3, v5}, Lcom/termux/app/ux/UxLinuxActivity;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 653
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->primaryBtn:Landroid/widget/TextView;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_9

    .line 654
    :cond_15
    const/4 v2, -0x1

    if-eqz v0, :cond_16

    .line 655
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->primaryBtn:Landroid/widget/TextView;

    const-string v4, "\u8fdb\u5165\u5bb9\u5668"

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 656
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->primaryBtn:Landroid/widget/TextView;

    iget v4, p0, Lcom/termux/app/ux/UxLinuxActivity;->accent:I

    invoke-direct {p0, v4, v3, v1}, Lcom/termux/app/ux/UxLinuxActivity;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 657
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->primaryBtn:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_9

    .line 658
    :cond_16
    iget-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->installed:Z

    if-eqz v0, :cond_17

    .line 659
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->primaryBtn:Landroid/widget/TextView;

    const-string v4, "\u4fee\u590d\u5b89\u88c5"

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 660
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->primaryBtn:Landroid/widget/TextView;

    iget v4, p0, Lcom/termux/app/ux/UxLinuxActivity;->accent:I

    invoke-direct {p0, v4, v3, v1}, Lcom/termux/app/ux/UxLinuxActivity;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 661
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->primaryBtn:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_9

    .line 663
    :cond_17
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->primaryBtn:Landroid/widget/TextView;

    const-string v4, "\u5f00\u59cb\u5b89\u88c5"

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 664
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->primaryBtn:Landroid/widget/TextView;

    iget v4, p0, Lcom/termux/app/ux/UxLinuxActivity;->accent:I

    invoke-direct {p0, v4, v3, v1}, Lcom/termux/app/ux/UxLinuxActivity;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 665
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->primaryBtn:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 668
    :cond_18
    :goto_9
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->secondaryRow:Landroid/widget/LinearLayout;

    const/16 v2, 0x8

    if-eqz v0, :cond_1a

    .line 669
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->secondaryRow:Landroid/widget/LinearLayout;

    iget-boolean v3, p0, Lcom/termux/app/ux/UxLinuxActivity;->installed:Z

    if-eqz v3, :cond_19

    iget-boolean v3, p0, Lcom/termux/app/ux/UxLinuxActivity;->busy:Z

    if-nez v3, :cond_19

    const/4 v3, 0x0

    goto :goto_a

    :cond_19
    const/16 v3, 0x8

    :goto_a
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 671
    :cond_1a
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->stopContainerBtn:Landroid/widget/TextView;

    if-eqz v0, :cond_1c

    .line 672
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->stopContainerBtn:Landroid/widget/TextView;

    iget-boolean v3, p0, Lcom/termux/app/ux/UxLinuxActivity;->containerRunning:Z

    if-eqz v3, :cond_1b

    iget-boolean v3, p0, Lcom/termux/app/ux/UxLinuxActivity;->busy:Z

    if-nez v3, :cond_1b

    const/4 v3, 0x0

    goto :goto_b

    :cond_1b
    const/16 v3, 0x8

    :goto_b
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 674
    :cond_1c
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->logCard:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_1f

    .line 675
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->logCard:Landroid/widget/LinearLayout;

    iget-boolean v3, p0, Lcom/termux/app/ux/UxLinuxActivity;->busy:Z

    if-nez v3, :cond_1e

    iget v3, p0, Lcom/termux/app/ux/UxLinuxActivity;->logLines:I

    if-lez v3, :cond_1d

    goto :goto_c

    :cond_1d
    const/16 v3, 0x8

    goto :goto_d

    :cond_1e
    :goto_c
    const/4 v3, 0x0

    :goto_d
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 677
    :cond_1f
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->progress:Landroid/widget/ProgressBar;

    if-eqz v0, :cond_21

    .line 678
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->progress:Landroid/widget/ProgressBar;

    iget-boolean v3, p0, Lcom/termux/app/ux/UxLinuxActivity;->busy:Z

    if-eqz v3, :cond_20

    goto :goto_e

    :cond_20
    const/16 v1, 0x8

    :goto_e
    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 680
    :cond_21
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->refreshDesktopUi()V

    .line 681
    return-void
.end method

.method private static repairStartScript(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    .line 2314
    nop

    .line 2315
    nop

    .line 2317
    const-string v0, "COMMAND=\"proot\""

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    const-string v2, "SUROOT=\""

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v1, :cond_0

    .line 2318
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

    .line 2325
    const-string v0, "COMMAND+=\" --link2symlink\"\n"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 2326
    const/4 v0, 0x1

    goto :goto_0

    .line 2317
    :cond_0
    const/4 v0, 0x0

    .line 2330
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

    .line 2331
    const-string v5, "PROOT_TMP_DIR=\"/tmp\""

    invoke-virtual {p0, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_1

    invoke-virtual {p0, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 2332
    :cond_1
    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 2333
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

    .line 2336
    :cond_2
    const-string v0, "PROOT=\"$SUROOT/bin/proot\""

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 2337
    const-string v0, "[ -x \"\" ] || PROOT=\"proot\""

    const-string v1, "[ -x \"$PROOT\" ] || PROOT=proot"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 2338
    const-string v0, "[ -x \"\" ] || PROOT=proot"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 2339
    const-string v0, "export PROOT_TMP_DIR=\"/tmp\""

    const-string v1, "export PROOT_TMP_DIR=\"$SUROOT/tmp\""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 2340
    const-string v0, "mkdir -p \"$PROOT_TMP_DIR\"\n"

    invoke-virtual {p0, v6, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 2341
    const-string v0, "COMMAND=\"\"\n"

    const-string v1, "COMMAND=\"$PROOT\"\n"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 2342
    const/4 v0, 0x1

    .line 2346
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

    .line 2347
    const-string v1, "\nCOMMAND="

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    .line 2348
    if-ltz v1, :cond_4

    .line 2349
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

    .line 2355
    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 2356
    goto :goto_1

    .line 2360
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

    .line 2451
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

    .line 2453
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

    .line 2454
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

    .line 2455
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

    .line 2456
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

    .line 2457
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

    .line 2458
    const-string v0, "colorPrimary"

    const v1, -0xc47d0a

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxLinuxActivity;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->accent:I

    .line 2459
    return-void
.end method

.method private rootfsDir()Ljava/io/File;
    .locals 2

    .line 554
    new-instance v0, Ljava/io/File;

    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->rootfsPath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method private rootfsPath()Ljava/lang/String;
    .locals 3

    .line 550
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

    .line 2437
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 2438
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 2439
    invoke-direct {p0, p2}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 2440
    if-eqz p3, :cond_0

    .line 2441
    const/high16 p1, 0x3f800000    # 1.0f

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result p1

    const/4 p2, 0x1

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-virtual {v0, p1, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 2443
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

    .line 1324
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxLinuxActivity;->buildDesktopProcess(Ljava/lang/String;)Ljava/lang/Process;

    move-result-object p1

    .line 1325
    iput-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopProc:Ljava/lang/Process;

    .line 1327
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-virtual {p1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    const/16 v3, 0x1000

    invoke-direct {v1, v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    .line 1329
    :goto_0
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 1330
    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxLinuxActivity;->handleDesktopLine(Ljava/lang/String;)V

    goto :goto_0

    .line 1332
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Process;->waitFor()I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1334
    iput-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopProc:Ljava/lang/Process;

    .line 1332
    return p1

    .line 1334
    :catchall_0
    move-exception p1

    iput-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopProc:Ljava/lang/Process;

    .line 1335
    throw p1
.end method

.method private runDesktopQuiet()Z
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1290
    const-string v0, "status"

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxLinuxActivity;->buildDesktopProcess(Ljava/lang/String;)Ljava/lang/Process;

    move-result-object v0

    .line 1291
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-virtual {v0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    const/16 v3, 0x800

    invoke-direct {v1, v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    .line 1292
    const/4 v2, 0x0

    .line 1294
    :cond_0
    :goto_0
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 1295
    const-string v4, "running=1"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 1296
    const/4 v2, 0x1

    goto :goto_0

    .line 1299
    :cond_1
    invoke-virtual {v0}, Ljava/lang/Process;->waitFor()I

    .line 1300
    return v2
.end method

.method private runDesktopToggle(Ljava/lang/String;)V
    .locals 4

    .line 1510
    iget-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopBusy:Z

    if-eqz v0, :cond_0

    .line 1511
    return-void

    .line 1513
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopBusy:Z

    .line 1514
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->logCard:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 1515
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->logCard:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1517
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    if-eqz v0, :cond_3

    .line 1518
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

    .line 1519
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    iget v2, p0, Lcom/termux/app/ux/UxLinuxActivity;->accent:I

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1521
    :cond_3
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->progress:Landroid/widget/ProgressBar;

    if-eqz v0, :cond_4

    .line 1522
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->progress:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 1524
    :cond_4
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->refreshDesktopUi()V

    .line 1525
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/termux/app/ux/UxLinuxActivity$23;

    invoke-direct {v1, p0, p1}, Lcom/termux/app/ux/UxLinuxActivity$23;-><init>(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)V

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

    .line 1557
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 1558
    return-void
.end method

.method private section(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 4

    .line 2415
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2416
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2417
    const/high16 p1, 0x41400000    # 12.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2418
    iget p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->textDim:I

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2419
    const-string p1, "sans-serif-medium"

    const/4 v1, 0x0

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 2420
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

    .line 2421
    return-object v0
.end method

.method private static signalProcess(Ljava/lang/String;I)V
    .locals 2

    .line 878
    :try_start_0
    new-instance v0, Ljava/lang/ProcessBuilder;

    const-string v1, "/system/bin/kill"

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    filled-new-array {v1, p0, p1}, [Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Process;->waitFor()I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 880
    goto :goto_0

    .line 879
    :catchall_0
    move-exception p0

    .line 881
    :goto_0
    return-void
.end method

.method private startDesktopInstall()V
    .locals 3

    .line 1372
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopBusy:Z

    .line 1373
    const/4 v0, 0x0

    iput v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->logLines:I

    .line 1374
    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->logBuf:Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 1375
    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->logText:Landroid/widget/TextView;

    if-eqz v1, :cond_0

    .line 1376
    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->logText:Landroid/widget/TextView;

    const-string v2, ""

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1378
    :cond_0
    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->logCard:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_1

    .line 1379
    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->logCard:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1381
    :cond_1
    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    if-eqz v1, :cond_2

    .line 1382
    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    const-string v2, "\u51c6\u5907\u5b89\u88c5\u684c\u9762\u2026"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1383
    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    iget v2, p0, Lcom/termux/app/ux/UxLinuxActivity;->accent:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1385
    :cond_2
    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->progress:Landroid/widget/ProgressBar;

    if-eqz v1, :cond_3

    .line 1386
    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->progress:Landroid/widget/ProgressBar;

    invoke-virtual {v1, v0}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 1388
    :cond_3
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->refreshDesktopUi()V

    .line 1389
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/termux/app/ux/UxLinuxActivity$21;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxLinuxActivity$21;-><init>(Lcom/termux/app/ux/UxLinuxActivity;)V

    const-string v2, "ux-desktop-install"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1425
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 1426
    return-void
.end method

.method private startDesktopServe()V
    .locals 3

    .line 1437
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopBusy:Z

    .line 1438
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->logCard:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 1439
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->logCard:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1441
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    .line 1442
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    const-string v2, "\u542f\u52a8\u684c\u9762\u2026"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1443
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    iget v2, p0, Lcom/termux/app/ux/UxLinuxActivity;->accent:I

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1445
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->progress:Landroid/widget/ProgressBar;

    if-eqz v0, :cond_2

    .line 1446
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->progress:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 1448
    :cond_2
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->refreshDesktopUi()V

    .line 1449
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/termux/app/ux/UxLinuxActivity$22;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxLinuxActivity$22;-><init>(Lcom/termux/app/ux/UxLinuxActivity;)V

    const-string v2, "ux-desktop-start"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1506
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 1507
    return-void
.end method

.method private startInstall(ZZ)V
    .locals 8

    .line 974
    invoke-static {p0}, Lcom/termux/app/ux/UxLinuxActivity;->ensureProot(Landroid/content/Context;)V

    .line 975
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->distro()Ljava/lang/String;

    move-result-object v2

    .line 976
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->suite()Ljava/lang/String;

    move-result-object v3

    .line 977
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->installed:Z

    .line 978
    iput-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopInstalled:Z

    .line 979
    iput-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopRunning:Z

    .line 980
    const-string v1, ""

    iput-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopAddr:Ljava/lang/String;

    .line 981
    iput v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->logLines:I

    .line 982
    iget-object v4, p0, Lcom/termux/app/ux/UxLinuxActivity;->logBuf:Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 983
    iget-object v4, p0, Lcom/termux/app/ux/UxLinuxActivity;->logText:Landroid/widget/TextView;

    if-eqz v4, :cond_0

    .line 984
    iget-object v4, p0, Lcom/termux/app/ux/UxLinuxActivity;->logText:Landroid/widget/TextView;

    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 986
    :cond_0
    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    if-eqz v1, :cond_1

    .line 987
    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    const-string v4, "\u51c6\u5907\u4e2d\u2026"

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 989
    :cond_1
    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->logCard:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_2

    .line 990
    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->logCard:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 992
    :cond_2
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->proc:Ljava/lang/Process;

    .line 993
    iput-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->cancelRequested:Z

    .line 994
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->busy:Z

    .line 995
    new-instance v6, Ljava/lang/Object;

    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    .line 997
    new-instance v7, Ljava/lang/Thread;

    new-instance v0, Lcom/termux/app/ux/UxLinuxActivity$17;

    move-object v1, p0

    move v5, p1

    move v4, p2

    invoke-direct/range {v0 .. v6}, Lcom/termux/app/ux/UxLinuxActivity$17;-><init>(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/Object;)V

    const-string p1, "ux-linux-install"

    invoke-direct {v7, v0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object v7, v1, Lcom/termux/app/ux/UxLinuxActivity;->worker:Ljava/lang/Thread;

    .line 1051
    iget-object p1, v1, Lcom/termux/app/ux/UxLinuxActivity;->worker:Ljava/lang/Thread;

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 1052
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->refreshState()V

    .line 1055
    iget-object p1, v1, Lcom/termux/app/ux/UxLinuxActivity;->scroll:Landroid/widget/ScrollView;

    if-eqz p1, :cond_3

    iget-object p1, v1, Lcom/termux/app/ux/UxLinuxActivity;->logCard:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_3

    .line 1056
    iget-object p1, v1, Lcom/termux/app/ux/UxLinuxActivity;->scroll:Landroid/widget/ScrollView;

    new-instance p2, Lcom/termux/app/ux/UxLinuxActivity$18;

    invoke-direct {p2, p0}, Lcom/termux/app/ux/UxLinuxActivity$18;-><init>(Lcom/termux/app/ux/UxLinuxActivity;)V

    invoke-virtual {p1, p2}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    .line 1063
    :cond_3
    return-void
.end method

.method private startScript()Ljava/io/File;
    .locals 4

    .line 559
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

.method private static startsWithAny(Ljava/lang/String;Ljava/util/ArrayList;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .line 792
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 793
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 794
    const/4 p0, 0x1

    return p0

    .line 796
    :cond_0
    goto :goto_0

    .line 797
    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method private stopContainer()V
    .locals 3

    .line 826
    iget-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->containerRunning:Z

    if-nez v0, :cond_0

    .line 827
    const-string v0, "\u5bb9\u5668\u6ca1\u6709\u5728\u8fd0\u884c"

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxLinuxActivity;->toast(Ljava/lang/String;)V

    .line 828
    return-void

    .line 830
    :cond_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u505c\u6b62 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 831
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

    .line 832
    const-string v1, "\u5bb9\u5668\u91cc\u6ca1\u4fdd\u5b58\u7684\u5de5\u4f5c\u4f1a\u4e22\u5931\uff0crootfs \u548c\u5df2\u88c5\u8f6f\u4ef6\u90fd\u4fdd\u7559\u3002"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/termux/app/ux/UxLinuxActivity$12;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxLinuxActivity$12;-><init>(Lcom/termux/app/ux/UxLinuxActivity;)V

    .line 833
    const-string v2, "\u505c\u6b62"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 839
    const-string v1, "\u53d6\u6d88"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 840
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 841
    return-void
.end method

.method private stopDesktopWork()V
    .locals 2

    .line 1561
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopProc:Ljava/lang/Process;

    .line 1562
    if-nez v0, :cond_0

    .line 1563
    return-void

    .line 1565
    :cond_0
    const-string v1, "\u5df2\u8bf7\u6c42\u53d6\u6d88\u2026"

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxLinuxActivity;->appendLog(Ljava/lang/String;)V

    .line 1566
    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxLinuxActivity;->killTree(Ljava/lang/Process;Ljava/lang/String;)V

    .line 1567
    return-void
.end method

.method private stopInstall(Z)V
    .locals 2

    .line 1066
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->cancelRequested:Z

    .line 1067
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->proc:Ljava/lang/Process;

    .line 1068
    if-eqz v0, :cond_0

    .line 1069
    const-string v1, "install.pid"

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxLinuxActivity;->killTree(Ljava/lang/Process;Ljava/lang/String;)V

    .line 1071
    :cond_0
    if-nez p1, :cond_1

    .line 1072
    const-string p1, "\u5df2\u8bf7\u6c42\u53d6\u6d88\uff0c\u7b49\u5f85\u8fdb\u7a0b\u9000\u51fa\u2026"

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxLinuxActivity;->appendLog(Ljava/lang/String;)V

    .line 1074
    :cond_1
    return-void
.end method

.method private suite()Ljava/lang/String;
    .locals 2

    .line 542
    sget-object v0, Lcom/termux/app/ux/UxLinuxActivity;->DISTROS:[[Ljava/lang/String;

    iget v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->selected:I

    aget-object v0, v0, v1

    const/4 v1, 0x1

    aget-object v0, v0, v1

    return-object v0
.end method

.method private themeColor(Ljava/lang/String;I)I
    .locals 3

    .line 2463
    :try_start_0
    invoke-virtual {p0}, Lcom/termux/app/ux/UxLinuxActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "attr"

    invoke-virtual {p0}, Lcom/termux/app/ux/UxLinuxActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 2464
    if-nez p1, :cond_0

    .line 2465
    return p2

    .line 2467
    :cond_0
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 2468
    invoke-virtual {p0}, Lcom/termux/app/ux/UxLinuxActivity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, p1, v0, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 2469
    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1c

    if-lt p1, v1, :cond_1

    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1f

    if-gt p1, v1, :cond_1

    .line 2471
    iget p1, v0, Landroid/util/TypedValue;->data:I

    return p1

    .line 2473
    :cond_1
    iget p1, v0, Landroid/util/TypedValue;->resourceId:I

    if-eqz p1, :cond_2

    .line 2474
    invoke-virtual {p0}, Lcom/termux/app/ux/UxLinuxActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    iget v0, v0, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    .line 2478
    :cond_2
    goto :goto_0

    .line 2477
    :catchall_0
    move-exception p1

    .line 2479
    :goto_0
    return p2
.end method

.method private toast(Ljava/lang/String;)V
    .locals 1

    .line 2411
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 2412
    return-void
.end method

.method private unpackAsset(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1614
    new-instance v0, Ljava/io/File;

    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->home()Ljava/lang/String;

    move-result-object v1

    const-string v2, ".suroot"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 1615
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 1616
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

    .line 1618
    :cond_1
    :goto_0
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1619
    invoke-virtual {p0}, Lcom/termux/app/ux/UxLinuxActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    .line 1620
    new-instance p2, Ljava/io/FileOutputStream;

    invoke-direct {p2, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 1621
    const/16 v0, 0x2000

    new-array v0, v0, [B

    .line 1624
    :goto_1
    :try_start_0
    invoke-virtual {p1, v0}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, 0x0

    if-lez v2, :cond_2

    .line 1625
    invoke-virtual {p2, v0, v3, v2}, Ljava/io/OutputStream;->write([BII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    goto :goto_1

    .line 1629
    :cond_2
    :try_start_1
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1631
    goto :goto_2

    .line 1630
    :catchall_0
    move-exception p2

    .line 1633
    :goto_2
    :try_start_2
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 1635
    goto :goto_3

    .line 1634
    :catchall_1
    move-exception p1

    .line 1636
    nop

    .line 1638
    :goto_3
    const/4 p1, 0x1

    invoke-virtual {v1, p1, v3}, Ljava/io/File;->setExecutable(ZZ)Z

    .line 1639
    return-object v1

    .line 1628
    :catchall_2
    move-exception v0

    .line 1629
    :try_start_3
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 1631
    goto :goto_4

    .line 1630
    :catchall_3
    move-exception p2

    .line 1633
    :goto_4
    :try_start_4
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 1635
    goto :goto_5

    .line 1634
    :catchall_4
    move-exception p1

    .line 1636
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

    .line 1610
    const-string v0, "ux-rootfs-install.sh"

    const-string v1, ".ux-install.sh"

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxLinuxActivity;->unpackAsset(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method private static upgradeStartScripts(Ljava/io/File;)V
    .locals 12

    .line 2249
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 2250
    if-nez v0, :cond_0

    .line 2251
    return-void

    .line 2253
    :cond_0
    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_a

    aget-object v4, v0, v3

    .line 2254
    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-nez v5, :cond_1

    .line 2255
    goto/16 :goto_4

    .line 2257
    :cond_1
    invoke-virtual {v4}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v5

    .line 2258
    if-nez v5, :cond_2

    .line 2259
    goto :goto_4

    .line 2261
    :cond_2
    array-length v6, v5

    const/4 v7, 0x0

    :goto_1
    if-ge v7, v6, :cond_9

    aget-object v8, v5, v7

    .line 2262
    invoke-virtual {v8}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    .line 2263
    const-string v10, "start-"

    invoke-virtual {v9, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_8

    const-string v10, ".sh"

    invoke-virtual {v9, v10}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_3

    .line 2264
    goto :goto_3

    .line 2267
    :cond_3
    :try_start_0
    invoke-static {v8}, Lcom/termux/app/ux/UxLinuxActivity;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object v9

    .line 2268
    if-nez v9, :cond_4

    .line 2269
    goto :goto_3

    .line 2271
    :cond_4
    nop

    .line 2272
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Lcom/termux/app/ux/UxLinuxActivity;->repairStartScript(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 2273
    if-eqz v10, :cond_5

    .line 2274
    goto :goto_2

    .line 2273
    :cond_5
    move-object v10, v9

    .line 2279
    :goto_2
    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Lcom/termux/app/ux/UxLinuxActivity;->isolateProotTmp(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 2280
    if-eqz v11, :cond_6

    .line 2281
    move-object v10, v11

    .line 2283
    :cond_6
    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_7

    .line 2284
    goto :goto_3

    .line 2286
    :cond_7
    new-instance v9, Ljava/io/FileOutputStream;

    invoke-direct {v9, v8}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 2288
    :try_start_1
    const-string v11, "UTF-8"

    invoke-virtual {v10, v11}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/io/OutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2290
    :try_start_2
    invoke-virtual {v9}, Ljava/io/OutputStream;->close()V

    .line 2291
    nop

    .line 2293
    const/4 v9, 0x1

    invoke-virtual {v8, v9, v2}, Ljava/io/File;->setExecutable(ZZ)Z

    .line 2296
    goto :goto_3

    .line 2290
    :catchall_0
    move-exception v8

    invoke-virtual {v9}, Ljava/io/OutputStream;->close()V

    .line 2291
    throw v8
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 2294
    :catchall_1
    move-exception v8

    .line 2261
    :cond_8
    :goto_3
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 2253
    :cond_9
    :goto_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 2299
    :cond_a
    return-void
.end method

.method private static watchContainerSession(Landroid/content/Context;Lcom/termux/app/TermuxService;Lcom/termux/terminal/TerminalSession;)V
    .locals 3

    .line 1943
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 1944
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/termux/app/ux/UxLinuxActivity$29;

    invoke-direct {v2, p2, v0, p0, p1}, Lcom/termux/app/ux/UxLinuxActivity$29;-><init>(Lcom/termux/terminal/TerminalSession;Landroid/os/Handler;Landroid/content/Context;Lcom/termux/app/TermuxService;)V

    const-string p0, "ux-container-watch"

    invoke-direct {v1, v2, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1987
    const/4 p0, 0x1

    invoke-virtual {v1, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 1988
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 1989
    return-void
.end method

.method private withAlpha(II)I
    .locals 1

    .line 2447
    const v0, 0xffffff

    and-int/2addr p1, v0

    shl-int/lit8 p2, p2, 0x18

    or-int/2addr p1, p2

    return p1
.end method

.method static writeEnterWrapper(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1819
    new-instance v0, Ljava/io/File;

    const-string v1, ".suroot"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 1820
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p1

    if-nez p1, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 1821
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "\u65e0\u6cd5\u521b\u5efa "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 1823
    :cond_1
    :goto_0
    new-instance p1, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "-"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1824
    new-instance v1, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "enter-"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, ".sh"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {v1, v0, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1826
    new-instance p2, Ljava/lang/StringBuilder;

    const/16 p3, 0x708

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 1827
    const-string p3, "#!"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-static {p0}, Lcom/termux/app/ux/UxLinuxActivity;->prefixPath(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p3, "/bin/bash\n"

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1828
    const-string p0, "# \u7531 App \u7684\u300cLinux \u5bb9\u5668\u300d\u9875\u751f\u6210\uff08\u6bcf\u6b21\u8fdb\u5165\u90fd\u4f1a\u91cd\u5199\uff09\uff0c\u4e0d\u8981\u624b\u6539\u3002\n"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1829
    const-string p0, "# \u4f5c\u7528\uff1a\u8fdb\u5165 proot\uff0c\u9000\u51fa\u540e\u6e05\u7406\u5bb9\u5668\u6b8b\u7559\u8fdb\u7a0b\uff0c\u8ba9 exit \u771f\u7684\u628a\u5bb9\u5668\u5173\u6389\u3002\n"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1830
    const-string p0, "RT=\""

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/termux/app/ux/UxLinuxActivity;->escapeSh(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\"\n"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1831
    const-string p0, "# App \u8fdb\u7a0b\u770b\u5230\u7684\u662f /data/user/0/...\uff0c\u4f1a\u8bdd\u91cc\u7684 $HOME \u662f /data/data/...\uff08\u540c\u4e00\u76ee\u5f55\u7684\n"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1832
    const-string p0, "# \u4e24\u79cd\u5199\u6cd5\uff0cbind mount \u4e0d\u4f1a\u4e92\u76f8\u89e3\u6790\uff09\u3002\u4e24\u79cd\u90fd\u8981\u5339\u914d\uff0c\u5426\u5219 sweep \u627e\u4e0d\u5230\u5bb9\u5668\u8fdb\u7a0b\u3002\n"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1833
    const-string p0, "case \"$RT\" in\n"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1834
    const-string p0, "    /data/user/0/*) RT_ALT=\"/data/data/${RT#/data/user/0/}\" ;;\n"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1835
    const-string p0, "    /data/data/*) RT_ALT=\"/data/user/0/${RT#/data/data/}\" ;;\n"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1836
    const-string p0, "    *) RT_ALT=\"$RT\" ;;\n"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1837
    const-string p0, "esac\n"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1838
    const-string p0, "# proot \u628a\u5bb9\u5668\u91cc\u7684\u4e8c\u8fdb\u5236\u590d\u5236\u5230\u81ea\u5df1\u7684\u4e34\u65f6\u76ee\u5f55\u518d\u6267\u884c\uff08prooted-<pid>-xxxx\uff09\uff0c\n"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1839
    const-string p0, "# \u6240\u4ee5\u8fd9\u4e9b\u8fdb\u7a0b\u7684 /proc/<pid>/exe \u6307\u5411\u4e34\u65f6\u76ee\u5f55\u800c\u4e0d\u662f rootfs\uff0c\u5fc5\u987b\u4e00\u8d77\u5339\u914d\u3002\n"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1840
    const-string p0, "RT_NAME=\"${RT##*/}\"\n"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1841
    const-string p0, "TMP_RT=\"${RT%/*}/tmp/$RT_NAME\"\n"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1842
    const-string p0, "TMP_ALT=\"${RT_ALT%/*}/tmp/$RT_NAME\"\n"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1843
    const-string p0, "START=\""

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Lcom/termux/app/ux/UxLinuxActivity;->escapeSh(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1844
    const-string p0, "cd \"$HOME\" 2>/dev/null || cd /\n"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1845
    const-string p0, "\n"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1846
    const-string p1, "# proot \u653e\u8fdb\u540e\u53f0\uff0c\u811a\u672c\u81ea\u5df1\u76ef\u7740\u5bb9\u5668\u91cc\u7684\u767b\u5f55 shell\uff1a\u53ea\u6709\u5b83\u9000\u51fa\u624d\u7b97\u300c\u9000\u51fa\u5bb9\u5668\u300d\u3002\n"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1847
    const-string p1, "# \u4e0d\u80fd\u53ea\u7b49 proot \u81ea\u5df1\u8fd4\u56de \u2014\u2014 \u5bb9\u5668\u91cc\u8fd8\u6709\u540e\u53f0\u8fdb\u7a0b\u65f6\uff0cproot \u4f1a\u4e00\u76f4\u7b49\u5b83\u4eec\uff0c\n"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1848
    const-string p1, "# \u4e8e\u662f exit \u4e4b\u540e\u5bb9\u5668\u7559\u5728\u540e\u53f0\u8dd1\uff0c\u6b63\u662f\u8981\u907f\u514d\u7684\u60c5\u51b5\u3002\n"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1849
    const-string p1, "# \u540e\u53f0\u4f5c\u4e1a\u5728\u975e\u4ea4\u4e92 shell \u91cc\u9ed8\u8ba4\u628a stdin \u63a5\u5230 /dev/null\uff08\u5bb9\u5668 shell \u4f1a\u7acb\u523b EOF \u9000\u51fa\uff09\uff0c\n"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1850
    const-string p1, "# \u6240\u4ee5\u5148\u628a\u4f1a\u8bdd\u7684 tty \u5b58\u4e00\u4efd\u518d\u663e\u5f0f\u63a5\u56de\u53bb\u3002\n"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1851
    const-string p1, "exec 9<&0\n"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1852
    const-string p1, "BEGAN=$(date +%s)\n"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1853
    const-string p1, "bash \"$START\" 0<&9 &\n"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1854
    const-string p1, "PROOT_PID=$!\n"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1855
    const-string p1, "exec 9<&-\n"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1856
    const-string p1, "GUEST_PID=\"\"\n"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1857
    const-string p1, "for i in 1 2 3 4 5 6 7 8 9 10; do\n"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1858
    const-string p1, "    for p in /proc/[0-9]*; do\n"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1859
    const-string p3, "        st=$(cat \"$p/stat\" 2>/dev/null) || continue\n"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1860
    const-string p3, "        rest=${st##*) }\n"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1861
    const-string p3, "        set -- $rest\n"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1862
    const-string p3, "        if [ \"$2\" = \"$PROOT_PID\" ]; then GUEST_PID=${p#/proc/}; break; fi\n"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1863
    const-string p3, "    done\n"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1864
    const-string p4, "    [ -n \"$GUEST_PID\" ] && break\n"

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1865
    const-string p4, "    kill -0 \"$PROOT_PID\" 2>/dev/null || break\n"

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1866
    const-string p4, "    sleep 0.3\n"

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1867
    const-string p4, "done\n"

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1868
    const-string p4, "if [ -n \"$GUEST_PID\" ]; then\n"

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1869
    const-string p4, "    while kill -0 \"$GUEST_PID\" 2>/dev/null; do sleep 0.7; done\n"

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1870
    const-string p4, "fi\n"

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1871
    const-string p5, "rc=0\n"

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1872
    const-string p5, "# \u79d2\u9000\uff1a\u4e0d\u662f\u7528\u6237 exit\uff0c\u800c\u662f\u5bb9\u5668\u6839\u672c\u6ca1\u8dd1\u8d77\u6765\u3002\u7559\u4e2a\u8bf4\u660e\uff0c\u522b\u8ba9\u5b83\u9759\u9ed8\u6d88\u5931\u3002\n"

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1873
    const-string p5, "if [ $(( $(date +%s) - BEGAN )) -lt 3 ]; then\n"

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1874
    const-string p5, "    echo\n"

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1875
    const-string p5, "    echo \"\u5bb9\u5668\u6ca1\u6709\u542f\u52a8\u8d77\u6765\uff083 \u79d2\u5185\u5c31\u9000\u51fa\u4e86\uff09\u3002\"\n"

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1876
    const-string p5, "    echo \"\u53ef\u4ee5\u6362\u4e00\u4e2a\u53d1\u884c\u7248\u8bd5\uff0c\u6216\u70b9\u300c\u91cd\u65b0\u5b89\u88c5\u300d\u91cd\u5efa\u5bb9\u5668\u3002\"\n"

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1877
    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1878
    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1879
    const-string p0, "# proot \u4e0d\u505a chroot\uff0c\u5bb9\u5668\u91cc\u7684\u8fdb\u7a0b\u5728\u5bbf\u4e3b\u673a\u4e0a\u4ecd\u662f\u666e\u901a\u8fdb\u7a0b\uff0c\u53ea\u662f exe \u6307\u5411 rootfs \u6216\n"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1880
    const-string p0, "# proot \u7684\u4e34\u65f6\u76ee\u5f55\u3002\u5148 TERM \u7ed9\u5b83\u4eec\u6536\u5c3e\u7684\u673a\u4f1a\uff0c10 \u8f6e\u8fd8\u6ca1\u8d70\u5c31 KILL\u3002\n"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1881
    const-string p0, "sweep() {\n"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1882
    const-string p0, "    local i p pid left exe\n"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1883
    const-string p0, "    for i in 1 2 3 4 5 6 7 8 9 10; do\n"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1884
    const-string p5, "        left=0\n"

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1885
    const-string p5, "        for p in /proc/[0-9]*; do\n"

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1886
    const-string p5, "            pid=${p#/proc/}\n"

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1887
    const-string p5, "            [ \"$pid\" = \"$$\" ] && continue\n"

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1888
    const-string p5, "            [ \"$pid\" = \"$PROOT_PID\" ] && continue\n"

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1889
    const-string p5, "            exe=$(readlink \"$p/exe\" 2>/dev/null) || continue\n"

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1890
    const-string p5, "            case \"$exe\" in \"$RT\"/*|\"$RT_ALT\"/*|\"$TMP_RT\"/*|\"$TMP_ALT\"/*) ;; *) continue ;; esac\n"

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1891
    const-string p5, "            left=1\n"

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1892
    const-string p5, "            kill -TERM \"$pid\" 2>/dev/null\n"

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1893
    const-string p5, "        done\n"

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1894
    const-string p5, "        [ \"$left\" -eq 0 ] && return 0\n"

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1895
    const-string p5, "        sleep 0.3\n"

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1896
    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1897
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1898
    const-string p1, "        pid=${p#/proc/}\n"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1899
    const-string p1, "        [ \"$pid\" = \"$$\" ] && continue\n"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1900
    const-string p1, "        [ \"$pid\" = \"$PROOT_PID\" ] && continue\n"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1901
    const-string p1, "        exe=$(readlink \"$p/exe\" 2>/dev/null) || continue\n"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1902
    const-string p1, "        case \"$exe\" in \"$RT\"/*|\"$RT_ALT\"/*|\"$TMP_RT\"/*|\"$TMP_ALT\"/*) kill -KILL \"$pid\" 2>/dev/null ;; esac\n"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1903
    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1904
    const-string p1, "}\n"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1905
    const-string p1, "sweep\n"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1906
    const-string p1, "# \u5bb9\u5668 shell \u5df2\u7ecf\u8d70\u4e86\uff0cproot \u82e5\u8fd8\u8d56\u7740\uff08ptrace \u5361\u4f4f\uff09\u5c31\u628a\u5b83\u6536\u6389\u3002\n"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1907
    const-string p1, "if kill -0 \"$PROOT_PID\" 2>/dev/null; then\n"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1908
    const-string p1, "    kill -TERM \"$PROOT_PID\" 2>/dev/null\n"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1909
    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1910
    const-string p0, "        kill -0 \"$PROOT_PID\" 2>/dev/null || break\n"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1911
    const-string p0, "        sleep 0.2\n"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1912
    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1913
    const-string p0, "    kill -KILL \"$PROOT_PID\" 2>/dev/null\n"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1914
    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1915
    const-string p0, "wait \"$PROOT_PID\" 2>/dev/null\n"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1916
    const-string p0, "exit $rc\n"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1918
    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 1920
    :try_start_0
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "UTF-8"

    invoke-virtual {p1, p2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1923
    :try_start_1
    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1925
    goto :goto_1

    .line 1924
    :catchall_0
    move-exception p0

    .line 1926
    nop

    .line 1928
    :goto_1
    const/4 p0, 0x1

    const/4 p1, 0x0

    invoke-virtual {v1, p0, p1}, Ljava/io/File;->setExecutable(ZZ)Z

    .line 1929
    return-object v1

    .line 1922
    :catchall_1
    move-exception p1

    .line 1923
    :try_start_2
    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 1925
    goto :goto_2

    .line 1924
    :catchall_2
    move-exception p0

    .line 1926
    :goto_2
    throw p1
.end method

.method private static writeWhenReady(Lcom/termux/terminal/TerminalSession;Ljava/lang/String;I)V
    .locals 2

    .line 2016
    invoke-virtual {p0}, Lcom/termux/terminal/TerminalSession;->getPid()I

    move-result v0

    if-lez v0, :cond_0

    .line 2017
    const-string p2, "UTF-8"

    invoke-static {p2}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    .line 2018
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

    .line 2019
    const/4 p2, 0x0

    array-length v0, p1

    invoke-virtual {p0, p1, p2, v0}, Lcom/termux/terminal/TerminalSession;->write([BII)V

    .line 2020
    return-void

    .line 2022
    :cond_0
    const/16 v0, 0x19

    if-lt p2, v0, :cond_1

    .line 2023
    return-void

    .line 2025
    :cond_1
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/termux/app/ux/UxLinuxActivity$30;

    invoke-direct {v1, p0, p1, p2}, Lcom/termux/app/ux/UxLinuxActivity$30;-><init>(Lcom/termux/terminal/TerminalSession;Ljava/lang/String;I)V

    const-wide/16 p0, 0x96

    invoke-virtual {v0, v1, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 2031
    return-void
.end method


# virtual methods
.method public onBackPressed()V
    .locals 3

    .line 170
    iget-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->busy:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->desktopBusy:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 190
    :cond_0
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    .line 191
    return-void

    .line 171
    :cond_1
    :goto_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 172
    const-string v1, "\u5b89\u88c5\u8fd8\u5728\u8fdb\u884c"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 173
    const-string v1, "\u73b0\u5728\u79bb\u5f00\u4f1a\u4e2d\u65ad\u5b89\u88c5\uff0c\u5df2\u4e0b\u8f7d\u7684\u90e8\u5206\u4f1a\u4fdd\u7559\uff0c\u4e0b\u6b21\u53ef\u4ee5\u7ee7\u7eed\u3002"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 174
    const-string v1, "\u7559\u5728\u9875\u9762"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/termux/app/ux/UxLinuxActivity$1;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxLinuxActivity$1;-><init>(Lcom/termux/app/ux/UxLinuxActivity;)V

    .line 175
    const-string v2, "\u505c\u6b62\u5e76\u9000\u51fa"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 187
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 188
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 147
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 148
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->resolveTheme()V

    .line 149
    const-string p1, "ux_linux"

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/termux/app/ux/UxLinuxActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v1, "selected"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->selected:I

    .line 150
    iget p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->selected:I

    if-ltz p1, :cond_0

    iget p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->selected:I

    sget-object v1, Lcom/termux/app/ux/UxLinuxActivity;->DISTROS:[[Ljava/lang/String;

    array-length v1, v1

    if-lt p1, v1, :cond_1

    .line 151
    :cond_0
    iput v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->selected:I

    .line 153
    :cond_1
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->build()V

    .line 154
    iget-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {p0, p1}, Lcom/termux/app/ux/UxLinuxActivity;->setContentView(Landroid/view/View;)V

    .line 155
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->refreshEnvAsync()V

    .line 156
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->refreshDesktopAsync()V

    .line 157
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->refreshRunningAsync()V

    .line 158
    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 195
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->ui:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 196
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 197
    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 162
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 165
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->refreshRunningAsync()V

    .line 166
    return-void
.end method
