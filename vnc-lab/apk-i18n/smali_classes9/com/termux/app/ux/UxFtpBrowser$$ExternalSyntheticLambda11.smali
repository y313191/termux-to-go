.class public final synthetic Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/termux/app/ux/UxFtpBrowser;

.field public final synthetic f$1:Lcom/termux/app/ux/UxFtpClient;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/io/File;

.field public final synthetic f$4:Lcom/termux/app/ux/UxFtpBrowser$Row;


# direct methods
.method public synthetic constructor <init>(Lcom/termux/app/ux/UxFtpBrowser;Lcom/termux/app/ux/UxFtpClient;Ljava/lang/String;Ljava/io/File;Lcom/termux/app/ux/UxFtpBrowser$Row;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda11;->f$0:Lcom/termux/app/ux/UxFtpBrowser;

    iput-object p2, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda11;->f$1:Lcom/termux/app/ux/UxFtpClient;

    iput-object p3, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda11;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda11;->f$3:Ljava/io/File;

    iput-object p5, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda11;->f$4:Lcom/termux/app/ux/UxFtpBrowser$Row;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 7

    .line 0
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda11;->f$0:Lcom/termux/app/ux/UxFtpBrowser;

    iget-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda11;->f$1:Lcom/termux/app/ux/UxFtpClient;

    iget-object v2, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda11;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda11;->f$3:Ljava/io/File;

    iget-object v4, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda11;->f$4:Lcom/termux/app/ux/UxFtpBrowser$Row;

    move-object v5, p1

    move v6, p2

    invoke-virtual/range {v0 .. v6}, Lcom/termux/app/ux/UxFtpBrowser;->lambda$startDownload$36$com-termux-app-ux-UxFtpBrowser(Lcom/termux/app/ux/UxFtpClient;Ljava/lang/String;Ljava/io/File;Lcom/termux/app/ux/UxFtpBrowser$Row;Landroid/content/DialogInterface;I)V

    return-void
.end method
