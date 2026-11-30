.class public final synthetic Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda35;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/termux/app/ux/UxFtpBrowser;

.field public final synthetic f$1:Lcom/termux/app/ux/UxFtpBrowser$RemoteAction;

.field public final synthetic f$2:Lcom/termux/app/ux/UxFtpClient;


# direct methods
.method public synthetic constructor <init>(Lcom/termux/app/ux/UxFtpBrowser;Lcom/termux/app/ux/UxFtpBrowser$RemoteAction;Lcom/termux/app/ux/UxFtpClient;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda35;->f$0:Lcom/termux/app/ux/UxFtpBrowser;

    iput-object p2, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda35;->f$1:Lcom/termux/app/ux/UxFtpBrowser$RemoteAction;

    iput-object p3, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda35;->f$2:Lcom/termux/app/ux/UxFtpClient;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda35;->f$0:Lcom/termux/app/ux/UxFtpBrowser;

    iget-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda35;->f$1:Lcom/termux/app/ux/UxFtpBrowser$RemoteAction;

    iget-object v2, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda35;->f$2:Lcom/termux/app/ux/UxFtpClient;

    invoke-virtual {v0, v1, v2}, Lcom/termux/app/ux/UxFtpBrowser;->lambda$runRemoteCommand$30$com-termux-app-ux-UxFtpBrowser(Lcom/termux/app/ux/UxFtpBrowser$RemoteAction;Lcom/termux/app/ux/UxFtpClient;)V

    return-void
.end method
