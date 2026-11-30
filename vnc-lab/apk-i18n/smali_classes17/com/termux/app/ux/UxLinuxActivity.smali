.class public Lcom/termux/app/ux/UxLinuxActivity;
.super Landroid/app/Activity;
.source "UxLinuxActivity.java"


# static fields
.field private static final DISTROS:[[Ljava/lang/String;

.field private static final KEY_SEL:Ljava/lang/String; = "selected"

.field private static final PREFS:Ljava/lang/String; = "ux_linux"


# instance fields
.field private accent:I

.field private arch:Ljava/lang/String;

.field private busy:Z

.field private volatile cancelRequested:Z

.field private cardBg:I

.field private final chips:[Landroid/widget/TextView;

.field private content:Landroid/widget/LinearLayout;

.field private deleteBtn:Landroid/widget/TextView;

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

    .line 59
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

    .line 56
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 78
    const/4 v0, 0x3

    new-array v0, v0, [Landroid/widget/TextView;

    iput-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->chips:[Landroid/widget/TextView;

    .line 93
    const-string v0, "arm64"

    iput-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->arch:Ljava/lang/String;

    .line 94
    const-string v0, ""

    iput-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->rawArch:Ljava/lang/String;

    .line 98
    iput-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->installedSize:Ljava/lang/String;

    .line 107
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->ui:Landroid/os/Handler;

    .line 108
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->logBuf:Ljava/lang/StringBuilder;

    return-void
.end method

.method static synthetic access$000(Lcom/termux/app/ux/UxLinuxActivity;Z)V
    .locals 0

    .line 56
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxLinuxActivity;->stopInstall(Z)V

    return-void
.end method

.method static synthetic access$100(Lcom/termux/app/ux/UxLinuxActivity;)Ljava/lang/Process;
    .locals 0

    .line 56
    iget-object p0, p0, Lcom/termux/app/ux/UxLinuxActivity;->proc:Ljava/lang/Process;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/termux/app/ux/UxLinuxActivity;)V
    .locals 0

    .line 56
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->confirmRebuild()V

    return-void
.end method

.method static synthetic access$102(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/Process;)Ljava/lang/Process;
    .locals 0

    .line 56
    iput-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->proc:Ljava/lang/Process;

    return-object p1
.end method

.method static synthetic access$1100(Lcom/termux/app/ux/UxLinuxActivity;)V
    .locals 0

    .line 56
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->confirmDelete()V

    return-void
.end method

.method static synthetic access$1200(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 56
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxLinuxActivity;->execForOutput(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1300(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 56
    invoke-static {p0}, Lcom/termux/app/ux/UxLinuxActivity;->mapArch(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1400(Lcom/termux/app/ux/UxLinuxActivity;)Ljava/lang/String;
    .locals 0

    .line 56
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->prefix()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1500(Lcom/termux/app/ux/UxLinuxActivity;)J
    .locals 2

    .line 56
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->freeMb()J

    move-result-wide v0

    return-wide v0
.end method

.method static synthetic access$1600(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 56
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxLinuxActivity;->duSize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1702(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 56
    iput-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->rawArch:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1802(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 56
    iput-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->arch:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1902(Lcom/termux/app/ux/UxLinuxActivity;Z)Z
    .locals 0

    .line 56
    iput-boolean p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->prootReady:Z

    return p1
.end method

.method static synthetic access$200(Lcom/termux/app/ux/UxLinuxActivity;)I
    .locals 0

    .line 56
    iget p0, p0, Lcom/termux/app/ux/UxLinuxActivity;->selected:I

    return p0
.end method

.method static synthetic access$2002(Lcom/termux/app/ux/UxLinuxActivity;J)J
    .locals 0

    .line 56
    iput-wide p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->freeMb:J

    return-wide p1
.end method

.method static synthetic access$202(Lcom/termux/app/ux/UxLinuxActivity;I)I
    .locals 0

    .line 56
    iput p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->selected:I

    return p1
.end method

.method static synthetic access$2102(Lcom/termux/app/ux/UxLinuxActivity;Z)Z
    .locals 0

    .line 56
    iput-boolean p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->installed:Z

    return p1
.end method

.method static synthetic access$2202(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 56
    iput-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->installedSize:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$2300(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/os/Handler;
    .locals 0

    .line 56
    iget-object p0, p0, Lcom/termux/app/ux/UxLinuxActivity;->ui:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$2400(Lcom/termux/app/ux/UxLinuxActivity;ZZ)V
    .locals 0

    .line 56
    invoke-direct {p0, p1, p2}, Lcom/termux/app/ux/UxLinuxActivity;->startInstall(ZZ)V

    return-void
.end method

.method static synthetic access$2500(Lcom/termux/app/ux/UxLinuxActivity;)V
    .locals 0

    .line 56
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->deleteRootfs()V

    return-void
.end method

.method static synthetic access$2600(Lcom/termux/app/ux/UxLinuxActivity;Ljava/io/File;)V
    .locals 0

    .line 56
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxLinuxActivity;->deleteTree(Ljava/io/File;)V

    return-void
.end method

.method static synthetic access$2700(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)V
    .locals 0

    .line 56
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxLinuxActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2800(Lcom/termux/app/ux/UxLinuxActivity;)Ljava/io/File;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 56
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->unpackInstaller()Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2900(Lcom/termux/app/ux/UxLinuxActivity;)Ljava/lang/String;
    .locals 0

    .line 56
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->home()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$3000(Lcom/termux/app/ux/UxLinuxActivity;)Z
    .locals 0

    .line 56
    iget-boolean p0, p0, Lcom/termux/app/ux/UxLinuxActivity;->cancelRequested:Z

    return p0
.end method

.method static synthetic access$302(Lcom/termux/app/ux/UxLinuxActivity;I)I
    .locals 0

    .line 56
    iput p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->logLines:I

    return p1
.end method

.method static synthetic access$308(Lcom/termux/app/ux/UxLinuxActivity;)I
    .locals 2

    .line 56
    iget v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->logLines:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->logLines:I

    return v0
.end method

.method static synthetic access$3100(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)V
    .locals 0

    .line 56
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxLinuxActivity;->handleLine(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$3200(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)V
    .locals 0

    .line 56
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxLinuxActivity;->appendLog(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$3300(Lcom/termux/app/ux/UxLinuxActivity;I)V
    .locals 0

    .line 56
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxLinuxActivity;->onInstallFinished(I)V

    return-void
.end method

.method static synthetic access$3400(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 56
    iget-object p0, p0, Lcom/termux/app/ux/UxLinuxActivity;->logCard:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$3500(Lcom/termux/app/ux/UxLinuxActivity;F)I
    .locals 0

    .line 56
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result p0

    return p0
.end method

.method static synthetic access$3600(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/widget/ScrollView;
    .locals 0

    .line 56
    iget-object p0, p0, Lcom/termux/app/ux/UxLinuxActivity;->scroll:Landroid/widget/ScrollView;

    return-object p0
.end method

.method static synthetic access$3700(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/widget/TextView;
    .locals 0

    .line 56
    iget-object p0, p0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$3800(Lcom/termux/app/ux/UxLinuxActivity;)I
    .locals 0

    .line 56
    iget p0, p0, Lcom/termux/app/ux/UxLinuxActivity;->accent:I

    return p0
.end method

.method static synthetic access$3900(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/widget/ScrollView;
    .locals 0

    .line 56
    iget-object p0, p0, Lcom/termux/app/ux/UxLinuxActivity;->logScroll:Landroid/widget/ScrollView;

    return-object p0
.end method

.method static synthetic access$400(Lcom/termux/app/ux/UxLinuxActivity;)Ljava/lang/StringBuilder;
    .locals 0

    .line 56
    iget-object p0, p0, Lcom/termux/app/ux/UxLinuxActivity;->logBuf:Ljava/lang/StringBuilder;

    return-object p0
.end method

.method static synthetic access$4000(Ljava/lang/Object;)V
    .locals 0

    .line 56
    invoke-static {p0}, Lcom/termux/app/ux/UxLinuxActivity;->closeDrawer(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$4100(Lcom/termux/app/TermuxActivity;Lcom/termux/terminal/TerminalSession;Ljava/lang/String;)V
    .locals 0

    .line 56
    invoke-static {p0, p1, p2}, Lcom/termux/app/ux/UxLinuxActivity;->logCurrent(Lcom/termux/app/TermuxActivity;Lcom/termux/terminal/TerminalSession;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$4200(Lcom/termux/terminal/TerminalSession;Ljava/lang/String;I)V
    .locals 0

    .line 56
    invoke-static {p0, p1, p2}, Lcom/termux/app/ux/UxLinuxActivity;->writeWhenReady(Lcom/termux/terminal/TerminalSession;Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic access$500(Lcom/termux/app/ux/UxLinuxActivity;)Landroid/widget/TextView;
    .locals 0

    .line 56
    iget-object p0, p0, Lcom/termux/app/ux/UxLinuxActivity;->logText:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$600(Lcom/termux/app/ux/UxLinuxActivity;)V
    .locals 0

    .line 56
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->refreshChips()V

    return-void
.end method

.method static synthetic access$700(Lcom/termux/app/ux/UxLinuxActivity;)V
    .locals 0

    .line 56
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->refreshState()V

    return-void
.end method

.method static synthetic access$800(Lcom/termux/app/ux/UxLinuxActivity;)V
    .locals 0

    .line 56
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->refreshEnvAsync()V

    return-void
.end method

.method static synthetic access$900(Lcom/termux/app/ux/UxLinuxActivity;)V
    .locals 0

    .line 56
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->onPrimary()V

    return-void
.end method

.method private appendLog(Ljava/lang/String;)V
    .locals 2

    .line 867
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/termux/app/ux/UxLinuxActivity$15;

    invoke-direct {v1, p0, p1}, Lcom/termux/app/ux/UxLinuxActivity$15;-><init>(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 891
    return-void
.end method

.method private build()V
    .locals 18

    .line 155
    move-object/from16 v0, p0

    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->scroll:Landroid/widget/ScrollView;

    .line 156
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->scroll:Landroid/widget/ScrollView;

    iget v2, v0, Lcom/termux/app/ux/UxLinuxActivity;->pageBg:I

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 157
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->scroll:Landroid/widget/ScrollView;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 158
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->scroll:Landroid/widget/ScrollView;

    const-string v3, "ux_linux_page"

    invoke-virtual {v1, v3}, Landroid/widget/ScrollView;->setTag(Ljava/lang/Object;)V

    .line 160
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->content:Landroid/widget/LinearLayout;

    .line 161
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 162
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

    .line 163
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->scroll:Landroid/widget/ScrollView;

    iget-object v4, v0, Lcom/termux/app/ux/UxLinuxActivity;->content:Landroid/widget/LinearLayout;

    new-instance v5, Landroid/view/ViewGroup$LayoutParams;

    const/4 v6, -0x1

    const/4 v8, -0x2

    invoke-direct {v5, v6, v8}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v4, v5}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 166
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 167
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 168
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

    .line 170
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 171
    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 172
    const/16 v10, 0x10

    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 174
    new-instance v11, Landroid/widget/ImageView;

    invoke-direct {v11, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 175
    const-string v13, "\u8fd4\u56de"

    invoke-virtual {v11, v13}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 176
    invoke-virtual {v0}, Lcom/termux/app/ux/UxLinuxActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v13

    const-string v14, "drawable"

    invoke-virtual {v0}, Lcom/termux/app/ux/UxLinuxActivity;->getPackageName()Ljava/lang/String;

    move-result-object v15

    const-string v12, "ux_ic_back_circle"

    invoke-virtual {v13, v12, v14, v15}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v12

    .line 177
    if-eqz v12, :cond_0

    .line 178
    invoke-virtual {v0}, Lcom/termux/app/ux/UxLinuxActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v13

    invoke-virtual {v13, v12}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v12

    .line 179
    if-eqz v12, :cond_0

    .line 180
    invoke-virtual {v12}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v12

    .line 181
    iget v13, v0, Lcom/termux/app/ux/UxLinuxActivity;->accent:I

    invoke-virtual {v12, v13}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 182
    invoke-virtual {v11, v12}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 185
    :cond_0
    new-instance v12, Lcom/termux/app/ux/UxLinuxActivity$2;

    invoke-direct {v12, v0}, Lcom/termux/app/ux/UxLinuxActivity$2;-><init>(Lcom/termux/app/ux/UxLinuxActivity;)V

    invoke-virtual {v11, v12}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 191
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x41d00000    # 26.0f

    invoke-direct {v0, v13}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v14

    invoke-direct {v0, v13}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v13

    invoke-direct {v12, v14, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v11, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 193
    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 194
    const-string v12, "Linux \u5bb9\u5668"

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 195
    const/high16 v12, 0x41c00000    # 24.0f

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 196
    const-string v12, "sans-serif"

    invoke-static {v12, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v12

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 197
    iget v12, v0, Lcom/termux/app/ux/UxLinuxActivity;->textMain:I

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setTextColor(I)V

    .line 198
    const/high16 v12, 0x41000000    # 8.0f

    invoke-direct {v0, v12}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v13

    invoke-virtual {v11, v13, v7, v7, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 199
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v13, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v11, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 200
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 202
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Lcom/termux/app/ux/UxLinuxActivity;->envLine:Landroid/widget/TextView;

    .line 203
    iget-object v5, v0, Lcom/termux/app/ux/UxLinuxActivity;->envLine:Landroid/widget/TextView;

    const-string v11, "\u6b63\u5728\u68c0\u6d4b\u73af\u5883\u2026"

    invoke-virtual {v5, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 204
    iget-object v5, v0, Lcom/termux/app/ux/UxLinuxActivity;->envLine:Landroid/widget/TextView;

    const/high16 v11, 0x41480000    # 12.5f

    invoke-virtual {v5, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 205
    iget-object v5, v0, Lcom/termux/app/ux/UxLinuxActivity;->envLine:Landroid/widget/TextView;

    iget v13, v0, Lcom/termux/app/ux/UxLinuxActivity;->textDim:I

    invoke-virtual {v5, v13}, Landroid/widget/TextView;->setTextColor(I)V

    .line 206
    iget-object v5, v0, Lcom/termux/app/ux/UxLinuxActivity;->envLine:Landroid/widget/TextView;

    const/high16 v13, 0x42080000    # 34.0f

    invoke-direct {v0, v13}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v13

    invoke-direct {v0, v4}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v14

    invoke-virtual {v5, v13, v14, v7, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 207
    iget-object v5, v0, Lcom/termux/app/ux/UxLinuxActivity;->envLine:Landroid/widget/TextView;

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 208
    iget-object v5, v0, Lcom/termux/app/ux/UxLinuxActivity;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 211
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->content:Landroid/widget/LinearLayout;

    const-string v5, "\u9009\u62e9\u53d1\u884c\u7248"

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxLinuxActivity;->section(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 212
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 213
    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 214
    const/4 v5, 0x0

    :goto_0
    sget-object v13, Lcom/termux/app/ux/UxLinuxActivity;->DISTROS:[[Ljava/lang/String;

    array-length v13, v13

    const/high16 v14, 0x40400000    # 3.0f

    const/16 v15, 0x11

    const/high16 v6, 0x41200000    # 10.0f

    const/high16 v10, 0x3f800000    # 1.0f

    if-ge v5, v13, :cond_2

    .line 215
    nop

    .line 216
    new-instance v13, Landroid/widget/TextView;

    invoke-direct {v13, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 217
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v16, Lcom/termux/app/ux/UxLinuxActivity;->DISTROS:[[Ljava/lang/String;

    aget-object v16, v16, v5

    const/16 v17, 0x2

    aget-object v3, v16, v17

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v9, "\n"

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v9, Lcom/termux/app/ux/UxLinuxActivity;->DISTROS:[[Ljava/lang/String;

    aget-object v9, v9, v5

    const/16 v16, 0x3

    aget-object v9, v9, v16

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v13, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 218
    invoke-virtual {v13, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 219
    invoke-virtual {v13, v15}, Landroid/widget/TextView;->setGravity(I)V

    .line 220
    invoke-direct {v0, v14}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v13, v3, v10}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 221
    invoke-direct {v0, v4}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v3

    invoke-direct {v0, v6}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v9

    invoke-direct {v0, v4}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v14

    invoke-direct {v0, v6}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v6

    invoke-virtual {v13, v3, v9, v14, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 222
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "ux_linux_chip_"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v13, v3}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 223
    new-instance v3, Lcom/termux/app/ux/UxLinuxActivity$3;

    invoke-direct {v3, v0, v5}, Lcom/termux/app/ux/UxLinuxActivity$3;-><init>(Lcom/termux/app/ux/UxLinuxActivity;I)V

    invoke-virtual {v13, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 247
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v7, v8, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 248
    if-lez v5, :cond_1

    .line 249
    invoke-direct {v0, v12}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v6

    iput v6, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 251
    :cond_1
    invoke-virtual {v1, v13, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 252
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->chips:[Landroid/widget/TextView;

    aput-object v13, v3, v5

    .line 214
    add-int/lit8 v5, v5, 0x1

    const/high16 v3, 0x41800000    # 16.0f

    const/4 v6, -0x1

    const/high16 v9, 0x41600000    # 14.0f

    const/16 v10, 0x10

    goto/16 :goto_0

    .line 254
    :cond_2
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 257
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->content:Landroid/widget/LinearLayout;

    const-string v3, "\u72b6\u6001"

    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxLinuxActivity;->section(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 258
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 259
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 260
    iget v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->cardBg:I

    iget v5, v0, Lcom/termux/app/ux/UxLinuxActivity;->stroke:I

    const/high16 v9, 0x41800000    # 16.0f

    invoke-direct {v0, v3, v9, v5}, Lcom/termux/app/ux/UxLinuxActivity;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 261
    const/high16 v3, 0x41600000    # 14.0f

    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v5

    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v9

    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v11

    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v13

    invoke-virtual {v1, v5, v9, v11, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 262
    const-string v3, "ux_linux_state_card"

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 264
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 265
    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 266
    const/16 v5, 0x10

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 267
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 269
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Lcom/termux/app/ux/UxLinuxActivity;->stateTitle:Landroid/widget/TextView;

    .line 270
    iget-object v5, v0, Lcom/termux/app/ux/UxLinuxActivity;->stateTitle:Landroid/widget/TextView;

    const/high16 v9, 0x41780000    # 15.5f

    invoke-virtual {v5, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 271
    iget-object v5, v0, Lcom/termux/app/ux/UxLinuxActivity;->stateTitle:Landroid/widget/TextView;

    const-string v9, "sans-serif-medium"

    invoke-static {v9, v7}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v11

    invoke-virtual {v5, v11}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 272
    iget-object v5, v0, Lcom/termux/app/ux/UxLinuxActivity;->stateTitle:Landroid/widget/TextView;

    iget v11, v0, Lcom/termux/app/ux/UxLinuxActivity;->textMain:I

    invoke-virtual {v5, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 273
    iget-object v5, v0, Lcom/termux/app/ux/UxLinuxActivity;->stateTitle:Landroid/widget/TextView;

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 274
    iget-object v5, v0, Lcom/termux/app/ux/UxLinuxActivity;->stateTitle:Landroid/widget/TextView;

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v7, v8, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v5, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 276
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Lcom/termux/app/ux/UxLinuxActivity;->statePill:Landroid/widget/TextView;

    .line 277
    iget-object v5, v0, Lcom/termux/app/ux/UxLinuxActivity;->statePill:Landroid/widget/TextView;

    const/high16 v11, 0x41300000    # 11.0f

    invoke-virtual {v5, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 278
    iget-object v5, v0, Lcom/termux/app/ux/UxLinuxActivity;->statePill:Landroid/widget/TextView;

    invoke-virtual {v5, v15}, Landroid/widget/TextView;->setGravity(I)V

    .line 279
    iget-object v5, v0, Lcom/termux/app/ux/UxLinuxActivity;->statePill:Landroid/widget/TextView;

    const/high16 v11, 0x41100000    # 9.0f

    invoke-direct {v0, v11}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v13

    invoke-direct {v0, v4}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v6

    invoke-direct {v0, v11}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v11

    invoke-direct {v0, v4}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v4

    invoke-virtual {v5, v13, v6, v11, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 280
    iget-object v4, v0, Lcom/termux/app/ux/UxLinuxActivity;->statePill:Landroid/widget/TextView;

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 282
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->stateSub:Landroid/widget/TextView;

    .line 283
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->stateSub:Landroid/widget/TextView;

    const/high16 v4, 0x41400000    # 12.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 284
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->stateSub:Landroid/widget/TextView;

    iget v5, v0, Lcom/termux/app/ux/UxLinuxActivity;->textDim:I

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 285
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->stateSub:Landroid/widget/TextView;

    const/4 v5, 0x0

    const v6, 0x3f933333    # 1.15f

    invoke-virtual {v3, v5, v6}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 286
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v3, v5, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 287
    const/high16 v5, 0x40c00000    # 6.0f

    invoke-direct {v0, v5}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v5

    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 288
    iget-object v5, v0, Lcom/termux/app/ux/UxLinuxActivity;->stateSub:Landroid/widget/TextView;

    invoke-virtual {v1, v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 290
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->primaryBtn:Landroid/widget/TextView;

    .line 291
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->primaryBtn:Landroid/widget/TextView;

    const/high16 v5, 0x41600000    # 14.0f

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 292
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->primaryBtn:Landroid/widget/TextView;

    invoke-static {v9, v7}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 293
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->primaryBtn:Landroid/widget/TextView;

    invoke-virtual {v3, v15}, Landroid/widget/TextView;->setGravity(I)V

    .line 294
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->primaryBtn:Landroid/widget/TextView;

    invoke-direct {v0, v4}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v5

    invoke-direct {v0, v4}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v6

    invoke-virtual {v3, v7, v5, v7, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 295
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->primaryBtn:Landroid/widget/TextView;

    const-string v5, "ux_linux_primary"

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 296
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->primaryBtn:Landroid/widget/TextView;

    new-instance v5, Lcom/termux/app/ux/UxLinuxActivity$4;

    invoke-direct {v5, v0}, Lcom/termux/app/ux/UxLinuxActivity$4;-><init>(Lcom/termux/app/ux/UxLinuxActivity;)V

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 302
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v3, v5, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 303
    invoke-direct {v0, v4}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v5

    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 304
    iget-object v5, v0, Lcom/termux/app/ux/UxLinuxActivity;->primaryBtn:Landroid/widget/TextView;

    invoke-virtual {v1, v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 306
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->secondaryRow:Landroid/widget/LinearLayout;

    .line 307
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->secondaryRow:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 308
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v3, v5, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 309
    invoke-direct {v0, v12}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v5

    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 310
    iget-object v5, v0, Lcom/termux/app/ux/UxLinuxActivity;->secondaryRow:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 312
    const-string v3, "\u91cd\u65b0\u5b89\u88c5"

    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxLinuxActivity;->ghostButton(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->rebuildBtn:Landroid/widget/TextView;

    .line 313
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->rebuildBtn:Landroid/widget/TextView;

    new-instance v5, Lcom/termux/app/ux/UxLinuxActivity$5;

    invoke-direct {v5, v0}, Lcom/termux/app/ux/UxLinuxActivity$5;-><init>(Lcom/termux/app/ux/UxLinuxActivity;)V

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 319
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v7, v8, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 320
    invoke-direct {v0, v12}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v5

    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 321
    iget-object v5, v0, Lcom/termux/app/ux/UxLinuxActivity;->secondaryRow:Landroid/widget/LinearLayout;

    iget-object v6, v0, Lcom/termux/app/ux/UxLinuxActivity;->rebuildBtn:Landroid/widget/TextView;

    invoke-virtual {v5, v6, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 323
    const-string v3, "\u5220\u9664"

    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxLinuxActivity;->ghostButton(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->deleteBtn:Landroid/widget/TextView;

    .line 324
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->deleteBtn:Landroid/widget/TextView;

    new-instance v5, Lcom/termux/app/ux/UxLinuxActivity$6;

    invoke-direct {v5, v0}, Lcom/termux/app/ux/UxLinuxActivity$6;-><init>(Lcom/termux/app/ux/UxLinuxActivity;)V

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 330
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->secondaryRow:Landroid/widget/LinearLayout;

    iget-object v5, v0, Lcom/termux/app/ux/UxLinuxActivity;->deleteBtn:Landroid/widget/TextView;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v7, v8, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 332
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 335
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->logCard:Landroid/widget/LinearLayout;

    .line 336
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->logCard:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 337
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->logCard:Landroid/widget/LinearLayout;

    iget v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->cardBg:I

    iget v5, v0, Lcom/termux/app/ux/UxLinuxActivity;->stroke:I

    const/high16 v6, 0x41800000    # 16.0f

    invoke-direct {v0, v3, v6, v5}, Lcom/termux/app/ux/UxLinuxActivity;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 338
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->logCard:Landroid/widget/LinearLayout;

    const/high16 v3, 0x41600000    # 14.0f

    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v5

    invoke-direct {v0, v4}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v6

    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v11

    invoke-direct {v0, v4}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v3

    invoke-virtual {v1, v5, v6, v11, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 339
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->logCard:Landroid/widget/LinearLayout;

    const/16 v3, 0x8

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 340
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->logCard:Landroid/widget/LinearLayout;

    const-string v3, "ux_linux_log_card"

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 342
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 343
    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 344
    const/16 v5, 0x10

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 345
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->logCard:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 347
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 348
    const-string v4, "\u5b89\u88c5\u65e5\u5fd7"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 349
    const/high16 v4, 0x41500000    # 13.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 350
    invoke-static {v9, v7}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 351
    iget v4, v0, Lcom/termux/app/ux/UxLinuxActivity;->textMain:I

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 352
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v7, v8, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 354
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    .line 355
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    const/high16 v4, 0x41380000    # 11.5f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 356
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    iget v4, v0, Lcom/termux/app/ux/UxLinuxActivity;->accent:I

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 357
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 358
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 359
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 361
    new-instance v1, Landroid/widget/ProgressBar;

    const/4 v3, 0x0

    const v4, 0x1010078

    invoke-direct {v1, v0, v3, v4}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    iput-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->progress:Landroid/widget/ProgressBar;

    .line 362
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->progress:Landroid/widget/ProgressBar;

    invoke-virtual {v1, v2}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 363
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->progress:Landroid/widget/ProgressBar;

    const/16 v3, 0x64

    invoke-virtual {v1, v3}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 364
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v14}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v3

    const/4 v5, -0x1

    invoke-direct {v1, v5, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 365
    const/high16 v3, 0x41200000    # 10.0f

    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v4

    iput v4, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 366
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->logCard:Landroid/widget/LinearLayout;

    iget-object v4, v0, Lcom/termux/app/ux/UxLinuxActivity;->progress:Landroid/widget/ProgressBar;

    invoke-virtual {v3, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 368
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->logScroll:Landroid/widget/ScrollView;

    .line 369
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->logScroll:Landroid/widget/ScrollView;

    iget v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->textDim:I

    const/16 v4, 0xf

    invoke-direct {v0, v3, v4}, Lcom/termux/app/ux/UxLinuxActivity;->withAlpha(II)I

    move-result v3

    const/high16 v4, 0x41200000    # 10.0f

    invoke-direct {v0, v3, v4, v7}, Lcom/termux/app/ux/UxLinuxActivity;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/ScrollView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 370
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->logScroll:Landroid/widget/ScrollView;

    invoke-direct {v0, v12}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v3

    invoke-direct {v0, v12}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v4

    invoke-direct {v0, v12}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v5

    invoke-direct {v0, v12}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v6

    invoke-virtual {v1, v3, v4, v5, v6}, Landroid/widget/ScrollView;->setPadding(IIII)V

    .line 371
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x433e0000    # 190.0f

    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v3

    const/4 v5, -0x1

    invoke-direct {v1, v5, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 372
    const/high16 v3, 0x41200000    # 10.0f

    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v4

    iput v4, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 373
    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->logCard:Landroid/widget/LinearLayout;

    iget-object v4, v0, Lcom/termux/app/ux/UxLinuxActivity;->logScroll:Landroid/widget/ScrollView;

    invoke-virtual {v3, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 375
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->logText:Landroid/widget/TextView;

    .line 376
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->logText:Landroid/widget/TextView;

    const/high16 v3, 0x41200000    # 10.0f

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 377
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->logText:Landroid/widget/TextView;

    iget v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->textDim:I

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 378
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->logText:Landroid/widget/TextView;

    sget-object v3, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 379
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->logText:Landroid/widget/TextView;

    const/high16 v3, 0x40000000    # 2.0f

    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v1, v3, v10}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 380
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->logText:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 381
    iget-object v1, v0, Lcom/termux/app/ux/UxLinuxActivity;->logScroll:Landroid/widget/ScrollView;

    iget-object v2, v0, Lcom/termux/app/ux/UxLinuxActivity;->logText:Landroid/widget/TextView;

    new-instance v3, Landroid/view/ViewGroup$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v3, v5, v8}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 383
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v5, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 384
    const/high16 v3, 0x41600000    # 14.0f

    invoke-direct {v0, v3}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 385
    iget-object v2, v0, Lcom/termux/app/ux/UxLinuxActivity;->content:Landroid/widget/LinearLayout;

    iget-object v3, v0, Lcom/termux/app/ux/UxLinuxActivity;->logCard:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 387
    invoke-direct {v0}, Lcom/termux/app/ux/UxLinuxActivity;->refreshChips()V

    .line 388
    return-void
.end method

.method private static closeDrawer(Ljava/lang/Object;)V
    .locals 4

    .line 1005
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

    .line 1006
    if-eqz p0, :cond_0

    .line 1007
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

    .line 1010
    :cond_0
    goto :goto_0

    .line 1009
    :catchall_0
    move-exception p0

    .line 1011
    :goto_0
    return-void
.end method

.method private confirmDelete()V
    .locals 5

    .line 565
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5220\u9664 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 566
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

    .line 567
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

    new-instance v1, Lcom/termux/app/ux/UxLinuxActivity$9;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxLinuxActivity$9;-><init>(Lcom/termux/app/ux/UxLinuxActivity;)V

    .line 569
    const-string v2, "\u5220\u9664"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 575
    const-string v1, "\u53d6\u6d88"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 576
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 577
    return-void
.end method

.method private confirmRebuild()V
    .locals 3

    .line 551
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u91cd\u65b0\u5b89\u88c5 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 552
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

    .line 553
    const-string v1, "\u4f1a\u5220\u9664\u73b0\u6709 rootfs \u5e76\u91cd\u65b0\u4e0b\u8f7d\u89e3\u538b\u3002\u5bb9\u5668\u91cc\u7684\u6539\u52a8\u4f1a\u5168\u90e8\u4e22\u5931\u3002"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/termux/app/ux/UxLinuxActivity$8;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxLinuxActivity$8;-><init>(Lcom/termux/app/ux/UxLinuxActivity;)V

    .line 554
    const-string v2, "\u91cd\u65b0\u5b89\u88c5"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 560
    const-string v1, "\u53d6\u6d88"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 561
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 562
    return-void
.end method

.method private deleteRootfs()V
    .locals 3

    .line 580
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->rootfsDir()Ljava/io/File;

    move-result-object v0

    .line 581
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/termux/app/ux/UxLinuxActivity$10;

    invoke-direct {v2, p0, v0}, Lcom/termux/app/ux/UxLinuxActivity$10;-><init>(Lcom/termux/app/ux/UxLinuxActivity;Ljava/io/File;)V

    const-string v0, "ux-linux-rm"

    invoke-direct {v1, v2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 600
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 601
    return-void
.end method

.method private deleteTree(Ljava/io/File;)V
    .locals 4

    .line 1115
    if-nez p1, :cond_0

    .line 1116
    return-void

    .line 1120
    :cond_0
    invoke-static {p1}, Lcom/termux/app/ux/UxLinuxActivity;->isSymlink(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1122
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 1123
    return-void

    .line 1125
    :cond_1
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 1126
    if-eqz v0, :cond_2

    .line 1127
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, v0, v2

    .line 1128
    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxLinuxActivity;->deleteTree(Ljava/io/File;)V

    .line 1127
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1133
    :cond_2
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 1134
    return-void
.end method

.method private distro()Ljava/lang/String;
    .locals 2

    .line 407
    sget-object v0, Lcom/termux/app/ux/UxLinuxActivity;->DISTROS:[[Ljava/lang/String;

    iget v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->selected:I

    aget-object v0, v0, v1

    const/4 v1, 0x0

    aget-object v0, v0, v1

    return-object v0
.end method

.method private dp(F)I
    .locals 1

    .line 1462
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

    .line 738
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->rootfsDir()Ljava/io/File;

    move-result-object v0

    .line 739
    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->hasRootfs(Ljava/io/File;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 740
    return-void

    .line 742
    :cond_0
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/termux/app/ux/UxLinuxActivity$13;

    invoke-direct {v2, p0, v0}, Lcom/termux/app/ux/UxLinuxActivity$13;-><init>(Lcom/termux/app/ux/UxLinuxActivity;Ljava/io/File;)V

    const-string v0, "ux-linux-cleanup"

    invoke-direct {v1, v2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 754
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 755
    return-void
.end method

.method private duSize(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 1051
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

    .line 1054
    const/4 p1, 0x1

    invoke-virtual {v1, p1}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    .line 1055
    invoke-virtual {v1}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object p1

    .line 1056
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-virtual {p1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 1057
    nop

    .line 1059
    :cond_0
    :goto_0
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 1060
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 1061
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Ljava/lang/Character;->isDigit(C)Z

    move-result v4

    if-nez v4, :cond_1

    .line 1062
    goto :goto_0

    .line 1064
    :cond_1
    const/16 v1, 0x9

    invoke-virtual {v2, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 1065
    if-lez v1, :cond_2

    invoke-virtual {v2, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_2
    const-string v1, "\\s+"

    invoke-virtual {v2, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    aget-object v1, v1, v3

    .line 1066
    :goto_1
    goto :goto_2

    .line 1059
    :cond_3
    move-object v1, v0

    .line 1068
    :goto_2
    invoke-virtual {p1}, Ljava/lang/Process;->waitFor()I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1069
    return-object v1

    .line 1070
    :catchall_0
    move-exception p1

    .line 1071
    return-object v0
.end method

.method static ensureProot(Landroid/content/Context;)V
    .locals 7

    .line 1192
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lcom/termux/app/ux/UxLinuxActivity;->homePath(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    const-string v2, ".suroot"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 1193
    new-instance v1, Ljava/io/File;

    const-string v2, "bin/proot"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1194
    new-instance v2, Ljava/io/File;

    const-string v3, "tmp"

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1195
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_0

    .line 1197
    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    .line 1199
    :cond_0
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/32 v4, 0x100000

    cmp-long v6, v2, v4

    if-gtz v6, :cond_6

    .line 1200
    :cond_1
    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    .line 1201
    if-eqz v2, :cond_6

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_2

    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    move-result v2

    if-eqz v2, :cond_6

    .line 1202
    :cond_2
    nop

    .line 1203
    nop

    .line 1205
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

    .line 1206
    :try_start_1
    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 1207
    const/16 v3, 0x4000

    :try_start_2
    new-array v3, v3, [B

    .line 1209
    :goto_0
    invoke-virtual {p0, v3}, Ljava/io/InputStream;->read([B)I

    move-result v5

    if-lez v5, :cond_3

    .line 1210
    invoke-virtual {v4, v3, v2, v5}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_0

    .line 1212
    :cond_3
    invoke-virtual {v4}, Ljava/io/OutputStream;->flush()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 1216
    nop

    .line 1218
    :try_start_3
    invoke-virtual {v4}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 1220
    goto :goto_1

    .line 1219
    :catchall_0
    move-exception v3

    .line 1222
    :goto_1
    if-eqz p0, :cond_5

    .line 1224
    :try_start_4
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_5

    goto :goto_4

    .line 1213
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

    .line 1216
    :goto_2
    if-eqz v3, :cond_4

    .line 1218
    :try_start_5
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    .line 1220
    goto :goto_3

    .line 1219
    :catchall_4
    move-exception v3

    .line 1222
    :cond_4
    :goto_3
    if-eqz p0, :cond_5

    .line 1224
    :try_start_6
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    .line 1226
    :goto_4
    goto :goto_5

    .line 1225
    :catchall_5
    move-exception p0

    goto :goto_4

    .line 1230
    :cond_5
    :goto_5
    const/4 p0, 0x1

    invoke-virtual {v1, p0, v2}, Ljava/io/File;->setExecutable(ZZ)Z

    .line 1233
    :cond_6
    invoke-static {v0}, Lcom/termux/app/ux/UxLinuxActivity;->upgradeStartScripts(Ljava/io/File;)V

    .line 1234
    return-void
.end method

.method public static enterContainer(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 9

    .line 900
    invoke-static {p0}, Lcom/termux/app/ux/UxLinuxActivity;->ensureProot(Landroid/content/Context;)V

    .line 901
    invoke-static {p0}, Lcom/termux/app/ux/UxLinuxActivity;->homePath(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    .line 902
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

    .line 904
    invoke-virtual {v7}, Ljava/io/File;->isFile()Z

    move-result p2

    const/4 p3, 0x0

    if-nez p2, :cond_0

    .line 905
    const-string p1, "\u627e\u4e0d\u5230\u542f\u52a8\u811a\u672c\uff0c\u5148\u5b89\u88c5\u4e00\u6b21"

    invoke-static {p0, p1, p3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 906
    return p3

    .line 908
    :cond_0
    invoke-static {}, Lcom/termux/app/TermuxService;->getInstance()Lcom/termux/app/TermuxService;

    move-result-object v0

    .line 909
    const/4 p2, 0x1

    if-nez v0, :cond_1

    .line 910
    const-string p1, "\u5148\u5728\u7ec8\u7aef\u9875\u65b0\u5efa\u4e00\u4e2a\u4f1a\u8bdd\uff0c\u518d\u8fdb\u5165\u5bb9\u5668"

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 911
    return p3

    .line 914
    :cond_1
    nop

    .line 915
    nop

    .line 921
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

    .line 922
    invoke-virtual {v7}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    .line 923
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

    .line 921
    const/4 v3, 0x0

    const/4 v5, 0x0

    invoke-virtual/range {v0 .. v6}, Lcom/termux/app/TermuxService;->createTermuxSession(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)Lcom/termux/shared/termux/shell/command/runner/terminal/TermuxSession;

    move-result-object p1

    .line 924
    if-eqz p1, :cond_4

    .line 925
    invoke-virtual {p1}, Lcom/termux/shared/termux/shell/command/runner/terminal/TermuxSession;->getTerminalSession()Lcom/termux/terminal/TerminalSession;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 926
    if-eqz p1, :cond_3

    .line 927
    :try_start_1
    iget-object p3, p1, Lcom/termux/terminal/TerminalSession;->mHandle:Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v8, p3

    move-object p3, p1

    move-object p1, v8

    goto :goto_1

    .line 930
    :catchall_0
    move-exception v0

    goto :goto_2

    .line 926
    :cond_3
    move-object v8, p3

    move-object p3, p1

    move-object p1, v8

    goto :goto_1

    .line 924
    :cond_4
    move-object p1, p3

    .line 931
    :goto_1
    move-object v8, p3

    move-object p3, p1

    move-object p1, v8

    goto :goto_2

    .line 930
    :catchall_1
    move-exception v0

    move-object p1, p3

    .line 933
    :goto_2
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 934
    const-string v1, "com.termux.app.TermuxActivity"

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setClassName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    .line 935
    const-string v1, "android.intent.action.MAIN"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 936
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 937
    if-eqz p3, :cond_5

    .line 938
    const-string v1, "com.termux.app.session_handle"

    invoke-virtual {v0, v1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 943
    :cond_5
    invoke-static {}, Lcom/termux/app/TermuxActivity;->getLastInstance()Lcom/termux/app/TermuxActivity;

    move-result-object v1

    .line 944
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 945
    if-eqz v1, :cond_6

    if-eqz p1, :cond_6

    .line 946
    nop

    .line 947
    new-instance p0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 948
    new-instance v0, Lcom/termux/app/ux/UxLinuxActivity$16;

    invoke-direct {v0, v1, p1}, Lcom/termux/app/ux/UxLinuxActivity$16;-><init>(Lcom/termux/app/TermuxActivity;Lcom/termux/terminal/TerminalSession;)V

    .line 961
    const-wide/16 v2, 0x1c2

    invoke-virtual {p0, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 962
    new-instance v0, Lcom/termux/app/ux/UxLinuxActivity$17;

    invoke-direct {v0, v1, p1}, Lcom/termux/app/ux/UxLinuxActivity$17;-><init>(Lcom/termux/app/TermuxActivity;Lcom/termux/terminal/TerminalSession;)V

    const-wide/16 v1, 0x9c4

    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 970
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

    .line 971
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

    .line 970
    const-string p3, "UxLinux"

    invoke-static {p3, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 972
    if-eqz p1, :cond_8

    invoke-virtual {p1}, Lcom/termux/terminal/TerminalSession;->getPid()I

    move-result p0

    if-gtz p0, :cond_8

    .line 976
    nop

    .line 977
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

    .line 978
    new-instance p3, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p3, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v0, Lcom/termux/app/ux/UxLinuxActivity$18;

    invoke-direct {v0, p1, p0}, Lcom/termux/app/ux/UxLinuxActivity$18;-><init>(Lcom/termux/terminal/TerminalSession;Ljava/lang/String;)V

    const-wide/16 p0, 0x384

    invoke-virtual {p3, v0, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 987
    :cond_8
    return p2
.end method

.method private execForOutput(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 1037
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

    .line 1038
    const/4 p1, 0x1

    invoke-virtual {v1, p1}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    .line 1039
    invoke-virtual {v1}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object p1

    .line 1040
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-virtual {p1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 1041
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    .line 1042
    invoke-virtual {p1}, Ljava/lang/Process;->waitFor()I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1043
    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    return-object v0

    .line 1044
    :catchall_0
    move-exception p1

    .line 1045
    return-object v0
.end method

.method static existsNoFollow(Ljava/io/File;)Z
    .locals 7

    .line 1152
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 1153
    return v1

    .line 1155
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    .line 1156
    if-nez v0, :cond_1

    const/4 v0, 0x0

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v0

    .line 1157
    :goto_0
    const/4 v2, 0x0

    if-eqz v0, :cond_3

    .line 1158
    array-length v3, v0

    const/4 v4, 0x0

    :goto_1
    if-ge v4, v3, :cond_3

    aget-object v5, v0, v4

    .line 1159
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 1160
    return v1

    .line 1158
    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 1164
    :cond_3
    return v2
.end method

.method private formatMb(J)Ljava/lang/String;
    .locals 3

    .line 1105
    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-gtz v2, :cond_0

    .line 1106
    const-string p1, "\u2014"

    return-object p1

    .line 1108
    :cond_0
    const-wide/16 v0, 0x400

    cmp-long v2, p1, v0

    if-ltz v2, :cond_1

    .line 1109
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

    .line 1111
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

    .line 1097
    :try_start_0
    new-instance v0, Landroid/os/StatFs;

    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->home()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    .line 1098
    invoke-virtual {v0}, Landroid/os/StatFs;->getAvailableBytes()J

    move-result-wide v0

    const-wide/32 v2, 0x100000

    div-long/2addr v0, v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-wide v0

    .line 1099
    :catchall_0
    move-exception v0

    .line 1100
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method private ghostButton(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 3

    .line 1404
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1405
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1406
    const/high16 p1, 0x41500000    # 13.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1407
    const-string p1, "sans-serif-medium"

    const/4 v1, 0x0

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1408
    iget p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->textDim:I

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1409
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 1410
    const/high16 p1, 0x41200000    # 10.0f

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result v2

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result p1

    invoke-virtual {v0, v1, v2, v1, p1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1411
    iget p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->textDim:I

    const/16 v2, 0x12

    invoke-direct {p0, p1, v2}, Lcom/termux/app/ux/UxLinuxActivity;->withAlpha(II)I

    move-result p1

    const/high16 v2, 0x41400000    # 12.0f

    invoke-direct {p0, p1, v2, v1}, Lcom/termux/app/ux/UxLinuxActivity;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1412
    return-object v0
.end method

.method private handleLine(Ljava/lang/String;)V
    .locals 3

    .line 840
    const-string v0, "@@STAGE:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/16 v1, 0x8

    if-eqz v0, :cond_0

    .line 841
    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 842
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/termux/app/ux/UxLinuxActivity$14;

    invoke-direct {v1, p0, p1}, Lcom/termux/app/ux/UxLinuxActivity$14;-><init>(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 851
    return-void

    .line 853
    :cond_0
    const-string v0, "@@INFO:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 854
    return-void

    .line 856
    :cond_1
    const-string v0, "@@ERROR:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 857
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

    .line 858
    return-void

    .line 860
    :cond_2
    const-string v0, "@@DONE"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 861
    return-void

    .line 863
    :cond_3
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxLinuxActivity;->appendLog(Ljava/lang/String;)V

    .line 864
    return-void
.end method

.method static hasRootfs(Ljava/io/File;)Z
    .locals 2

    .line 1172
    new-instance v0, Ljava/io/File;

    const-string v1, "usr/lib/os-release"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_1

    new-instance v0, Ljava/io/File;

    const-string v1, "etc/os-release"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1173
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_1

    new-instance v0, Ljava/io/File;

    const-string v1, "etc/apk/world"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1174
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_1

    new-instance v0, Ljava/io/File;

    const-string v1, "etc/debian_version"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1175
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_1

    new-instance v0, Ljava/io/File;

    const-string v1, "etc/alpine-release"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1176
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

    .line 1172
    :goto_1
    return p0
.end method

.method private home()Ljava/lang/String;
    .locals 1

    .line 1382
    invoke-static {p0}, Lcom/termux/app/ux/UxLinuxActivity;->homePath(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static homePath(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 1366
    const-string v0, "HOME"

    invoke-static {v0}, Ljava/lang/System;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1367
    if-eqz v0, :cond_0

    const-string v1, "/files/home"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1368
    return-object v0

    .line 1370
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

    .line 1139
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/system/Os;->lstat(Ljava/lang/String;)Landroid/system/StructStat;

    move-result-object p0

    .line 1140
    iget p0, p0, Landroid/system/StructStat;->st_mode:I

    invoke-static {p0}, Landroid/system/OsConstants;->S_ISLNK(I)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 1141
    :catchall_0
    move-exception p0

    .line 1142
    const/4 p0, 0x0

    return p0
.end method

.method private killTree(Ljava/lang/Process;)V
    .locals 6

    .line 713
    const-string v0, "-"

    const-string v1, "/system/bin/kill"

    :try_start_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->readPidFile()I

    move-result v2

    .line 714
    if-gtz v2, :cond_1

    .line 715
    const-class v2, Ljava/lang/Process;

    const-string v3, "pid"

    const/4 v4, 0x0

    new-array v5, v4, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 716
    new-array v3, v4, [Ljava/lang/Object;

    invoke-virtual {v2, p1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 717
    instance-of v3, v2, Ljava/lang/Integer;

    if-eqz v3, :cond_0

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_0

    :cond_0
    const/4 v2, -0x1

    .line 719
    :cond_1
    :goto_0
    if-lez v2, :cond_2

    .line 720
    new-instance v3, Ljava/lang/ProcessBuilder;

    const-string v4, "-TERM"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    filled-new-array {v1, v4, v5}, [Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Process;->waitFor()I

    .line 721
    const-wide/16 v3, 0x190

    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V

    .line 722
    new-instance v3, Ljava/lang/ProcessBuilder;

    const-string v4, "-KILL"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v1, v4, v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v0}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Process;->waitFor()I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 723
    return-void

    .line 726
    :cond_2
    goto :goto_1

    .line 725
    :catchall_0
    move-exception v0

    .line 728
    :goto_1
    :try_start_1
    invoke-virtual {p1}, Ljava/lang/Process;->destroy()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 730
    goto :goto_2

    .line 729
    :catchall_1
    move-exception p1

    .line 731
    :goto_2
    return-void
.end method

.method private label()Ljava/lang/String;
    .locals 2

    .line 415
    sget-object v0, Lcom/termux/app/ux/UxLinuxActivity;->DISTROS:[[Ljava/lang/String;

    iget v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->selected:I

    aget-object v0, v0, v1

    const/4 v1, 0x2

    aget-object v0, v0, v1

    return-object v0
.end method

.method private static logCurrent(Lcom/termux/app/TermuxActivity;Lcom/termux/terminal/TerminalSession;Ljava/lang/String;)V
    .locals 3

    .line 993
    const-string v0, "UxLinux"

    :try_start_0
    invoke-virtual {p0}, Lcom/termux/app/TermuxActivity;->getCurrentSession()Lcom/termux/terminal/TerminalSession;

    move-result-object p0

    .line 994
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

    .line 995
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

    .line 994
    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 999
    goto :goto_2

    .line 997
    :catchall_0
    move-exception p0

    .line 998
    const-string p1, "probe failed"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1000
    :goto_2
    return-void
.end method

.method private static mapArch(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 1076
    const-string v0, "arm64"

    if-nez p0, :cond_0

    .line 1077
    return-object v0

    .line 1079
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 1080
    const-string v1, "aarch64"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_9

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_4

    .line 1083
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

    .line 1086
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

    .line 1089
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

    .line 1092
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_5

    goto :goto_0

    :cond_5
    move-object v0, p0

    :goto_0
    return-object v0

    .line 1090
    :cond_6
    :goto_1
    return-object v1

    .line 1087
    :cond_7
    :goto_2
    return-object v2

    .line 1084
    :cond_8
    :goto_3
    const-string p0, "armhf"

    return-object p0

    .line 1081
    :cond_9
    :goto_4
    return-object v0
.end method

.method private onInstallFinished(I)V
    .locals 3

    .line 774
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->proc:Ljava/lang/Process;

    .line 775
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->busy:Z

    .line 776
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->progress:Landroid/widget/ProgressBar;

    if-eqz v0, :cond_0

    .line 777
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->progress:Landroid/widget/ProgressBar;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 779
    :cond_0
    iget-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->cancelRequested:Z

    const v1, -0x1ab7b3

    if-eqz v0, :cond_2

    .line 780
    iget-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    if-eqz p1, :cond_1

    .line 781
    iget-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    const-string v0, "\u5df2\u53d6\u6d88"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 782
    iget-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 784
    :cond_1
    const-string p1, "\u5b89\u88c5\u5df2\u53d6\u6d88\u3002"

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxLinuxActivity;->appendLog(Ljava/lang/String;)V

    .line 785
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->dropPartialRootfs()V

    .line 786
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->refreshEnvAsync()V

    .line 787
    return-void

    .line 789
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

    .line 790
    iget-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    if-eqz p1, :cond_3

    .line 791
    iget-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    const-string v0, "\u5b8c\u6210"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 792
    iget-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    const v0, -0xd057b1

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 794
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

    .line 795
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->installed:Z

    .line 796
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->refreshEnvAsync()V

    .line 797
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->refreshState()V

    .line 798
    return-void

    .line 800
    :cond_4
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    if-eqz v0, :cond_5

    .line 801
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    const-string v2, "\u5931\u8d25"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 802
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 804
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

    .line 805
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->refreshEnvAsync()V

    .line 806
    return-void
.end method

.method private onPrimary()V
    .locals 3

    .line 531
    iget-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->busy:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 532
    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxLinuxActivity;->stopInstall(Z)V

    .line 533
    return-void

    .line 535
    :cond_0
    iget-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->installed:Z

    if-eqz v0, :cond_3

    .line 536
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->startScript()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_1

    .line 539
    const/4 v0, 0x1

    invoke-direct {p0, v1, v0}, Lcom/termux/app/ux/UxLinuxActivity;->startInstall(ZZ)V

    .line 540
    return-void

    .line 542
    :cond_1
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->distro()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->suite()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/termux/app/ux/UxLinuxActivity;->arch:Ljava/lang/String;

    invoke-static {p0, v0, v1, v2}, Lcom/termux/app/ux/UxLinuxActivity;->enterContainer(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 543
    const-string v0, "\u5148\u5728\u7ec8\u7aef\u9875\u65b0\u5efa\u4e00\u4e2a\u4f1a\u8bdd\uff0c\u518d\u8fdb\u5165\u5bb9\u5668"

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxLinuxActivity;->toast(Ljava/lang/String;)V

    .line 545
    :cond_2
    return-void

    .line 547
    :cond_3
    invoke-direct {p0, v1, v1}, Lcom/termux/app/ux/UxLinuxActivity;->startInstall(ZZ)V

    .line 548
    return-void
.end method

.method private prefix()Ljava/lang/String;
    .locals 1

    .line 1386
    invoke-static {p0}, Lcom/termux/app/ux/UxLinuxActivity;->prefixPath(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static prefixPath(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 1374
    const-string v0, "PREFIX"

    invoke-static {v0}, Ljava/lang/System;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1375
    if-eqz v0, :cond_0

    const-string v1, "/files/usr"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1376
    return-object v0

    .line 1378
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

.method private readPidFile()I
    .locals 4

    .line 760
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->home()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/.suroot/install.pid"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 761
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-nez v2, :cond_0

    .line 762
    return v0

    .line 764
    :cond_0
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/FileReader;

    invoke-direct {v3, v1}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 765
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    .line 766
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    .line 767
    if-nez v1, :cond_1

    :goto_0
    goto :goto_1

    :cond_1
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :goto_1
    return v0

    .line 768
    :catchall_0
    move-exception v1

    .line 769
    return v0
.end method

.method private static readText(Ljava/io/File;)Ljava/lang/String;
    .locals 5

    .line 1343
    nop

    .line 1345
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 1346
    :try_start_1
    new-instance p0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 1347
    const/16 v2, 0x2000

    new-array v2, v2, [B

    .line 1349
    :goto_0
    invoke-virtual {v1, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_0

    .line 1350
    const/4 v4, 0x0

    invoke-virtual {p0, v2, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 1352
    :cond_0
    new-instance v2, Ljava/lang/String;

    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    const-string v3, "UTF-8"

    invoke-direct {v2, p0, v3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1356
    nop

    .line 1358
    :try_start_2
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1360
    goto :goto_1

    .line 1359
    :catchall_0
    move-exception p0

    .line 1352
    :goto_1
    return-object v2

    .line 1353
    :catchall_1
    move-exception p0

    goto :goto_2

    :catchall_2
    move-exception p0

    move-object v1, v0

    .line 1354
    :goto_2
    nop

    .line 1356
    if-eqz v1, :cond_1

    .line 1358
    :try_start_3
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 1360
    goto :goto_3

    .line 1359
    :catchall_3
    move-exception p0

    .line 1354
    :cond_1
    :goto_3
    return-object v0
.end method

.method private refreshChips()V
    .locals 7

    .line 391
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lcom/termux/app/ux/UxLinuxActivity;->chips:[Landroid/widget/TextView;

    array-length v2, v2

    if-ge v1, v2, :cond_5

    .line 392
    iget-object v2, p0, Lcom/termux/app/ux/UxLinuxActivity;->chips:[Landroid/widget/TextView;

    aget-object v2, v2, v1

    if-nez v2, :cond_0

    .line 393
    goto :goto_5

    .line 395
    :cond_0
    iget v2, p0, Lcom/termux/app/ux/UxLinuxActivity;->selected:I

    if-ne v1, v2, :cond_1

    const/4 v2, 0x1

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    .line 396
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

    .line 397
    :goto_2
    if-eqz v2, :cond_3

    iget v5, p0, Lcom/termux/app/ux/UxLinuxActivity;->accent:I

    const/16 v6, 0x66

    invoke-direct {p0, v5, v6}, Lcom/termux/app/ux/UxLinuxActivity;->withAlpha(II)I

    move-result v5

    goto :goto_3

    :cond_3
    iget v5, p0, Lcom/termux/app/ux/UxLinuxActivity;->stroke:I

    .line 396
    :goto_3
    const/high16 v6, 0x41600000    # 14.0f

    invoke-direct {p0, v4, v6, v5}, Lcom/termux/app/ux/UxLinuxActivity;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 398
    iget-object v3, p0, Lcom/termux/app/ux/UxLinuxActivity;->chips:[Landroid/widget/TextView;

    aget-object v3, v3, v1

    if-eqz v2, :cond_4

    iget v4, p0, Lcom/termux/app/ux/UxLinuxActivity;->accent:I

    goto :goto_4

    :cond_4
    iget v4, p0, Lcom/termux/app/ux/UxLinuxActivity;->textDim:I

    :goto_4
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 399
    iget-object v3, p0, Lcom/termux/app/ux/UxLinuxActivity;->chips:[Landroid/widget/TextView;

    aget-object v3, v3, v1

    .line 400
    nop

    .line 399
    const-string v4, "sans-serif-medium"

    invoke-static {v4, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 391
    :goto_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 402
    :cond_5
    return-void
.end method

.method private refreshEnvAsync()V
    .locals 3

    .line 432
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->rootfsPath()Ljava/lang/String;

    move-result-object v0

    .line 433
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/termux/app/ux/UxLinuxActivity$7;

    invoke-direct {v2, p0, v0}, Lcom/termux/app/ux/UxLinuxActivity$7;-><init>(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;)V

    const-string v0, "ux-linux-env"

    invoke-direct {v1, v2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 460
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 461
    return-void
.end method

.method private refreshState()V
    .locals 7

    .line 464
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->envLine:Landroid/widget/TextView;

    if-eqz v0, :cond_2

    .line 465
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

    .line 466
    invoke-direct {p0, v2, v3}, Lcom/termux/app/ux/UxLinuxActivity;->formatMb(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 465
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 468
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->envLine:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->prootReady:Z

    if-eqz v1, :cond_1

    iget v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->textDim:I

    goto :goto_1

    :cond_1
    const v1, -0x4bacf7

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 470
    :cond_2
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->stateTitle:Landroid/widget/TextView;

    if-eqz v0, :cond_3

    .line 471
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->stateTitle:Landroid/widget/TextView;

    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->label()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 475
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

    .line 476
    :goto_2
    iget-object v2, p0, Lcom/termux/app/ux/UxLinuxActivity;->statePill:Landroid/widget/TextView;

    if-eqz v2, :cond_c

    .line 477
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

    .line 478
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

    .line 479
    iget-object v2, p0, Lcom/termux/app/ux/UxLinuxActivity;->statePill:Landroid/widget/TextView;

    .line 480
    iget-boolean v3, p0, Lcom/termux/app/ux/UxLinuxActivity;->busy:Z

    if-eqz v3, :cond_a

    iget v4, p0, Lcom/termux/app/ux/UxLinuxActivity;->accent:I

    goto :goto_6

    :cond_a
    if-eqz v0, :cond_b

    goto :goto_6

    :cond_b
    iget v4, p0, Lcom/termux/app/ux/UxLinuxActivity;->textDim:I

    .line 479
    :goto_6
    const/16 v3, 0x1a

    invoke-direct {p0, v4, v3}, Lcom/termux/app/ux/UxLinuxActivity;->withAlpha(II)I

    move-result v3

    const/high16 v4, 0x41100000    # 9.0f

    invoke-direct {p0, v3, v4, v1}, Lcom/termux/app/ux/UxLinuxActivity;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 482
    :cond_c
    iget-object v2, p0, Lcom/termux/app/ux/UxLinuxActivity;->stateSub:Landroid/widget/TextView;

    if-eqz v2, :cond_13

    .line 483
    iget-boolean v2, p0, Lcom/termux/app/ux/UxLinuxActivity;->busy:Z

    if-eqz v2, :cond_d

    .line 484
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

    .line 485
    :cond_d
    const-string v2, "\u2014"

    const-string v3, "\u5360\u7528 "

    if-eqz v0, :cond_f

    .line 486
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

    .line 487
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->distro()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".sh"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 486
    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_a

    .line 488
    :cond_f
    iget-boolean v4, p0, Lcom/termux/app/ux/UxLinuxActivity;->installed:Z

    if-eqz v4, :cond_11

    .line 489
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

    .line 492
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

    .line 493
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

    .line 494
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

    .line 492
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 497
    :cond_13
    :goto_a
    iget-object v2, p0, Lcom/termux/app/ux/UxLinuxActivity;->primaryBtn:Landroid/widget/TextView;

    if-eqz v2, :cond_17

    .line 498
    iget-boolean v2, p0, Lcom/termux/app/ux/UxLinuxActivity;->busy:Z

    const/high16 v3, 0x41400000    # 12.0f

    if-eqz v2, :cond_14

    .line 499
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->primaryBtn:Landroid/widget/TextView;

    const-string v2, "\u53d6\u6d88\u5b89\u88c5"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 500
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->primaryBtn:Landroid/widget/TextView;

    const/16 v2, 0x14

    const v4, -0x1ab7b3

    invoke-direct {p0, v4, v2}, Lcom/termux/app/ux/UxLinuxActivity;->withAlpha(II)I

    move-result v2

    .line 501
    const/16 v5, 0x4d

    invoke-direct {p0, v4, v5}, Lcom/termux/app/ux/UxLinuxActivity;->withAlpha(II)I

    move-result v5

    .line 500
    invoke-direct {p0, v2, v3, v5}, Lcom/termux/app/ux/UxLinuxActivity;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 502
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->primaryBtn:Landroid/widget/TextView;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_b

    .line 503
    :cond_14
    const/4 v2, -0x1

    if-eqz v0, :cond_15

    .line 504
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->primaryBtn:Landroid/widget/TextView;

    const-string v4, "\u8fdb\u5165\u5bb9\u5668"

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 505
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->primaryBtn:Landroid/widget/TextView;

    iget v4, p0, Lcom/termux/app/ux/UxLinuxActivity;->accent:I

    invoke-direct {p0, v4, v3, v1}, Lcom/termux/app/ux/UxLinuxActivity;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 506
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->primaryBtn:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_b

    .line 507
    :cond_15
    iget-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->installed:Z

    if-eqz v0, :cond_16

    .line 508
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->primaryBtn:Landroid/widget/TextView;

    const-string v4, "\u4fee\u590d\u5b89\u88c5"

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 509
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->primaryBtn:Landroid/widget/TextView;

    iget v4, p0, Lcom/termux/app/ux/UxLinuxActivity;->accent:I

    invoke-direct {p0, v4, v3, v1}, Lcom/termux/app/ux/UxLinuxActivity;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 510
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->primaryBtn:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_b

    .line 512
    :cond_16
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->primaryBtn:Landroid/widget/TextView;

    const-string v4, "\u5f00\u59cb\u5b89\u88c5"

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 513
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->primaryBtn:Landroid/widget/TextView;

    iget v4, p0, Lcom/termux/app/ux/UxLinuxActivity;->accent:I

    invoke-direct {p0, v4, v3, v1}, Lcom/termux/app/ux/UxLinuxActivity;->round(IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 514
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->primaryBtn:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 517
    :cond_17
    :goto_b
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->secondaryRow:Landroid/widget/LinearLayout;

    const/16 v2, 0x8

    if-eqz v0, :cond_19

    .line 518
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

    .line 520
    :cond_19
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->logCard:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_1c

    .line 521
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

    .line 523
    :cond_1c
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->progress:Landroid/widget/ProgressBar;

    if-eqz v0, :cond_1e

    .line 524
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->progress:Landroid/widget/ProgressBar;

    iget-boolean v3, p0, Lcom/termux/app/ux/UxLinuxActivity;->busy:Z

    if-eqz v3, :cond_1d

    goto :goto_f

    :cond_1d
    const/16 v1, 0x8

    :goto_f
    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 526
    :cond_1e
    return-void
.end method

.method private static repairStartScript(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    .line 1293
    nop

    .line 1294
    nop

    .line 1296
    const-string v0, "COMMAND=\"proot\""

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    const-string v2, "SUROOT=\""

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v1, :cond_0

    .line 1297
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

    .line 1304
    const-string v0, "COMMAND+=\" --link2symlink\"\n"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 1305
    const/4 v0, 0x1

    goto :goto_0

    .line 1296
    :cond_0
    const/4 v0, 0x0

    .line 1309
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

    .line 1310
    const-string v5, "PROOT_TMP_DIR=\"/tmp\""

    invoke-virtual {p0, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_1

    invoke-virtual {p0, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 1311
    :cond_1
    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 1312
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

    .line 1315
    :cond_2
    const-string v0, "PROOT=\"$SUROOT/bin/proot\""

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 1316
    const-string v0, "[ -x \"\" ] || PROOT=\"proot\""

    const-string v1, "[ -x \"$PROOT\" ] || PROOT=proot"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 1317
    const-string v0, "[ -x \"\" ] || PROOT=proot"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 1318
    const-string v0, "export PROOT_TMP_DIR=\"/tmp\""

    const-string v1, "export PROOT_TMP_DIR=\"$SUROOT/tmp\""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 1319
    const-string v0, "mkdir -p \"$PROOT_TMP_DIR\"\n"

    invoke-virtual {p0, v6, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 1320
    const-string v0, "COMMAND=\"\"\n"

    const-string v1, "COMMAND=\"$PROOT\"\n"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 1321
    const/4 v0, 0x1

    .line 1325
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

    .line 1326
    const-string v1, "\nCOMMAND="

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    .line 1327
    if-ltz v1, :cond_4

    .line 1328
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

    .line 1334
    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1335
    goto :goto_1

    .line 1339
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

    .line 1430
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

    .line 1432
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

    .line 1433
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

    .line 1434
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

    .line 1435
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

    .line 1436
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

    .line 1437
    const-string v0, "colorPrimary"

    const v1, -0xc47d0a

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxLinuxActivity;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->accent:I

    .line 1438
    return-void
.end method

.method private rootfsDir()Ljava/io/File;
    .locals 2

    .line 423
    new-instance v0, Ljava/io/File;

    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->rootfsPath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method private rootfsPath()Ljava/lang/String;
    .locals 3

    .line 419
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

    .line 1416
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1417
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1418
    invoke-direct {p0, p2}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1419
    if-eqz p3, :cond_0

    .line 1420
    const/high16 p1, 0x3f800000    # 1.0f

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxLinuxActivity;->dp(F)I

    move-result p1

    const/4 p2, 0x1

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-virtual {v0, p1, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1422
    :cond_0
    return-object v0
.end method

.method private section(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 4

    .line 1394
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1395
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1396
    const/high16 p1, 0x41400000    # 12.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1397
    iget p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->textDim:I

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1398
    const-string p1, "sans-serif-medium"

    const/4 v1, 0x0

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1399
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

    .line 1400
    return-object v0
.end method

.method private startInstall(ZZ)V
    .locals 8

    .line 604
    invoke-static {p0}, Lcom/termux/app/ux/UxLinuxActivity;->ensureProot(Landroid/content/Context;)V

    .line 605
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->distro()Ljava/lang/String;

    move-result-object v2

    .line 606
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->suite()Ljava/lang/String;

    move-result-object v3

    .line 607
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->installed:Z

    .line 608
    iput v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->logLines:I

    .line 609
    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->logBuf:Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 610
    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->logText:Landroid/widget/TextView;

    if-eqz v1, :cond_0

    .line 611
    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->logText:Landroid/widget/TextView;

    const-string v4, ""

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 613
    :cond_0
    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    if-eqz v1, :cond_1

    .line 614
    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->stageText:Landroid/widget/TextView;

    const-string v4, "\u51c6\u5907\u4e2d\u2026"

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 616
    :cond_1
    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->logCard:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_2

    .line 617
    iget-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->logCard:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 619
    :cond_2
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->proc:Ljava/lang/Process;

    .line 620
    iput-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->cancelRequested:Z

    .line 621
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->busy:Z

    .line 622
    new-instance v6, Ljava/lang/Object;

    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    .line 624
    new-instance v7, Ljava/lang/Thread;

    new-instance v0, Lcom/termux/app/ux/UxLinuxActivity$11;

    move-object v1, p0

    move v5, p1

    move v4, p2

    invoke-direct/range {v0 .. v6}, Lcom/termux/app/ux/UxLinuxActivity$11;-><init>(Lcom/termux/app/ux/UxLinuxActivity;Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/Object;)V

    const-string p1, "ux-linux-install"

    invoke-direct {v7, v0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object v7, v1, Lcom/termux/app/ux/UxLinuxActivity;->worker:Ljava/lang/Thread;

    .line 678
    iget-object p1, v1, Lcom/termux/app/ux/UxLinuxActivity;->worker:Ljava/lang/Thread;

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 679
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->refreshState()V

    .line 682
    iget-object p1, v1, Lcom/termux/app/ux/UxLinuxActivity;->scroll:Landroid/widget/ScrollView;

    if-eqz p1, :cond_3

    iget-object p1, v1, Lcom/termux/app/ux/UxLinuxActivity;->logCard:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_3

    .line 683
    iget-object p1, v1, Lcom/termux/app/ux/UxLinuxActivity;->scroll:Landroid/widget/ScrollView;

    new-instance p2, Lcom/termux/app/ux/UxLinuxActivity$12;

    invoke-direct {p2, p0}, Lcom/termux/app/ux/UxLinuxActivity$12;-><init>(Lcom/termux/app/ux/UxLinuxActivity;)V

    invoke-virtual {p1, p2}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    .line 690
    :cond_3
    return-void
.end method

.method private startScript()Ljava/io/File;
    .locals 4

    .line 428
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

.method private stopInstall(Z)V
    .locals 1

    .line 693
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->cancelRequested:Z

    .line 694
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->proc:Ljava/lang/Process;

    .line 695
    if-eqz v0, :cond_0

    .line 696
    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxLinuxActivity;->killTree(Ljava/lang/Process;)V

    .line 698
    :cond_0
    if-nez p1, :cond_1

    .line 699
    const-string p1, "\u5df2\u8bf7\u6c42\u53d6\u6d88\uff0c\u7b49\u5f85\u8fdb\u7a0b\u9000\u51fa\u2026"

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxLinuxActivity;->appendLog(Ljava/lang/String;)V

    .line 701
    :cond_1
    return-void
.end method

.method private suite()Ljava/lang/String;
    .locals 2

    .line 411
    sget-object v0, Lcom/termux/app/ux/UxLinuxActivity;->DISTROS:[[Ljava/lang/String;

    iget v1, p0, Lcom/termux/app/ux/UxLinuxActivity;->selected:I

    aget-object v0, v0, v1

    const/4 v1, 0x1

    aget-object v0, v0, v1

    return-object v0
.end method

.method private themeColor(Ljava/lang/String;I)I
    .locals 3

    .line 1442
    :try_start_0
    invoke-virtual {p0}, Lcom/termux/app/ux/UxLinuxActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "attr"

    invoke-virtual {p0}, Lcom/termux/app/ux/UxLinuxActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 1443
    if-nez p1, :cond_0

    .line 1444
    return p2

    .line 1446
    :cond_0
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 1447
    invoke-virtual {p0}, Lcom/termux/app/ux/UxLinuxActivity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, p1, v0, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 1448
    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1c

    if-lt p1, v1, :cond_1

    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1f

    if-gt p1, v1, :cond_1

    .line 1450
    iget p1, v0, Landroid/util/TypedValue;->data:I

    return p1

    .line 1452
    :cond_1
    iget p1, v0, Landroid/util/TypedValue;->resourceId:I

    if-eqz p1, :cond_2

    .line 1453
    invoke-virtual {p0}, Lcom/termux/app/ux/UxLinuxActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    iget v0, v0, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    .line 1457
    :cond_2
    goto :goto_0

    .line 1456
    :catchall_0
    move-exception p1

    .line 1458
    :goto_0
    return p2
.end method

.method private toast(Ljava/lang/String;)V
    .locals 1

    .line 1390
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1391
    return-void
.end method

.method private unpackInstaller()Ljava/io/File;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 811
    new-instance v0, Ljava/io/File;

    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->home()Ljava/lang/String;

    move-result-object v1

    const-string v2, ".suroot"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 812
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 813
    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u65e0\u6cd5\u521b\u5efa "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 815
    :cond_1
    :goto_0
    new-instance v1, Ljava/io/File;

    const-string v2, ".ux-install.sh"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 816
    invoke-virtual {p0}, Lcom/termux/app/ux/UxLinuxActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v2, "ux-rootfs-install.sh"

    invoke-virtual {v0, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    .line 817
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 818
    const/16 v3, 0x2000

    new-array v3, v3, [B

    .line 821
    :goto_1
    :try_start_0
    invoke-virtual {v0, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    const/4 v5, 0x0

    if-lez v4, :cond_2

    .line 822
    invoke-virtual {v2, v3, v5, v4}, Ljava/io/OutputStream;->write([BII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    goto :goto_1

    .line 826
    :cond_2
    :try_start_1
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 828
    goto :goto_2

    .line 827
    :catchall_0
    move-exception v2

    .line 830
    :goto_2
    :try_start_2
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 832
    goto :goto_3

    .line 831
    :catchall_1
    move-exception v0

    .line 833
    nop

    .line 835
    :goto_3
    const/4 v0, 0x1

    invoke-virtual {v1, v0, v5}, Ljava/io/File;->setExecutable(ZZ)Z

    .line 836
    return-object v1

    .line 825
    :catchall_2
    move-exception v1

    .line 826
    :try_start_3
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 828
    goto :goto_4

    .line 827
    :catchall_3
    move-exception v2

    .line 830
    :goto_4
    :try_start_4
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 832
    goto :goto_5

    .line 831
    :catchall_4
    move-exception v0

    .line 833
    :goto_5
    throw v1
.end method

.method private static upgradeStartScripts(Ljava/io/File;)V
    .locals 11

    .line 1238
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 1239
    if-nez v0, :cond_0

    .line 1240
    return-void

    .line 1242
    :cond_0
    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_9

    aget-object v4, v0, v3

    .line 1243
    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-nez v5, :cond_1

    .line 1244
    goto :goto_4

    .line 1246
    :cond_1
    invoke-virtual {v4}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v4

    .line 1247
    if-nez v4, :cond_2

    .line 1248
    goto :goto_4

    .line 1250
    :cond_2
    array-length v5, v4

    const/4 v6, 0x0

    :goto_1
    if-ge v6, v5, :cond_8

    aget-object v7, v4, v6

    .line 1251
    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    .line 1252
    const-string v9, "start-"

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_7

    const-string v9, ".sh"

    invoke-virtual {v8, v9}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_3

    .line 1253
    goto :goto_3

    .line 1256
    :cond_3
    :try_start_0
    invoke-static {v7}, Lcom/termux/app/ux/UxLinuxActivity;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object v8

    .line 1257
    if-nez v8, :cond_4

    .line 1258
    goto :goto_3

    .line 1260
    :cond_4
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Lcom/termux/app/ux/UxLinuxActivity;->repairStartScript(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 1261
    if-eqz v9, :cond_6

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_5

    goto :goto_2

    .line 1264
    :cond_5
    nop

    .line 1265
    new-instance v8, Ljava/io/FileOutputStream;

    invoke-direct {v8, v7}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1267
    :try_start_1
    const-string v10, "UTF-8"

    invoke-virtual {v9, v10}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/io/OutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1269
    :try_start_2
    invoke-virtual {v8}, Ljava/io/OutputStream;->close()V

    .line 1270
    nop

    .line 1272
    const/4 v8, 0x1

    invoke-virtual {v7, v8, v2}, Ljava/io/File;->setExecutable(ZZ)Z

    .line 1275
    goto :goto_3

    .line 1269
    :catchall_0
    move-exception v7

    invoke-virtual {v8}, Ljava/io/OutputStream;->close()V

    .line 1270
    throw v7
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 1262
    :cond_6
    :goto_2
    goto :goto_3

    .line 1273
    :catchall_1
    move-exception v7

    .line 1250
    :cond_7
    :goto_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 1242
    :cond_8
    :goto_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1278
    :cond_9
    return-void
.end method

.method private withAlpha(II)I
    .locals 1

    .line 1426
    const v0, 0xffffff

    and-int/2addr p1, v0

    shl-int/lit8 p2, p2, 0x18

    or-int/2addr p1, p2

    return p1
.end method

.method private static writeWhenReady(Lcom/termux/terminal/TerminalSession;Ljava/lang/String;I)V
    .locals 2

    .line 1016
    invoke-virtual {p0}, Lcom/termux/terminal/TerminalSession;->getPid()I

    move-result v0

    if-lez v0, :cond_0

    .line 1017
    const-string p2, "UTF-8"

    invoke-static {p2}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    .line 1018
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

    .line 1019
    const/4 p2, 0x0

    array-length v0, p1

    invoke-virtual {p0, p1, p2, v0}, Lcom/termux/terminal/TerminalSession;->write([BII)V

    .line 1020
    return-void

    .line 1022
    :cond_0
    const/16 v0, 0x19

    if-lt p2, v0, :cond_1

    .line 1023
    return-void

    .line 1025
    :cond_1
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/termux/app/ux/UxLinuxActivity$19;

    invoke-direct {v1, p0, p1, p2}, Lcom/termux/app/ux/UxLinuxActivity$19;-><init>(Lcom/termux/terminal/TerminalSession;Ljava/lang/String;I)V

    const-wide/16 p0, 0x96

    invoke-virtual {v0, v1, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1031
    return-void
.end method


# virtual methods
.method public onBackPressed()V
    .locals 3

    .line 128
    iget-boolean v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->busy:Z

    if-eqz v0, :cond_0

    .line 129
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 130
    const-string v1, "\u5b89\u88c5\u8fd8\u5728\u8fdb\u884c"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 131
    const-string v1, "\u73b0\u5728\u79bb\u5f00\u4f1a\u4e2d\u65ad\u5b89\u88c5\uff0c\u5df2\u4e0b\u8f7d\u7684\u90e8\u5206\u4f1a\u4fdd\u7559\uff0c\u4e0b\u6b21\u53ef\u4ee5\u7ee7\u7eed\u3002"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 132
    const-string v1, "\u7559\u5728\u9875\u9762"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/termux/app/ux/UxLinuxActivity$1;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxLinuxActivity$1;-><init>(Lcom/termux/app/ux/UxLinuxActivity;)V

    .line 133
    const-string v2, "\u505c\u6b62\u5e76\u9000\u51fa"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 140
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 141
    return-void

    .line 143
    :cond_0
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    .line 144
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 115
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 116
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->resolveTheme()V

    .line 117
    const-string p1, "ux_linux"

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/termux/app/ux/UxLinuxActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v1, "selected"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->selected:I

    .line 118
    iget p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->selected:I

    if-ltz p1, :cond_0

    iget p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->selected:I

    sget-object v1, Lcom/termux/app/ux/UxLinuxActivity;->DISTROS:[[Ljava/lang/String;

    array-length v1, v1

    if-lt p1, v1, :cond_1

    .line 119
    :cond_0
    iput v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->selected:I

    .line 121
    :cond_1
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->build()V

    .line 122
    iget-object p1, p0, Lcom/termux/app/ux/UxLinuxActivity;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {p0, p1}, Lcom/termux/app/ux/UxLinuxActivity;->setContentView(Landroid/view/View;)V

    .line 123
    invoke-direct {p0}, Lcom/termux/app/ux/UxLinuxActivity;->refreshEnvAsync()V

    .line 124
    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 148
    iget-object v0, p0, Lcom/termux/app/ux/UxLinuxActivity;->ui:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 149
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 150
    return-void
.end method
