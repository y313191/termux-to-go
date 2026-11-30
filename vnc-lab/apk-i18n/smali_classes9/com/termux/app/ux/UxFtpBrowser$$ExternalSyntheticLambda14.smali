.class public final synthetic Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda14;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/termux/app/ux/UxFtpBrowser;

.field public final synthetic f$1:Ljava/io/File;

.field public final synthetic f$2:Lcom/termux/app/ux/UxFtpClient;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Lcom/termux/app/ux/UxFtpBrowser$Row;

.field public final synthetic f$5:Landroid/app/Dialog;


# direct methods
.method public synthetic constructor <init>(Lcom/termux/app/ux/UxFtpBrowser;Ljava/io/File;Lcom/termux/app/ux/UxFtpClient;Ljava/lang/String;Lcom/termux/app/ux/UxFtpBrowser$Row;Landroid/app/Dialog;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda14;->f$0:Lcom/termux/app/ux/UxFtpBrowser;

    iput-object p2, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda14;->f$1:Ljava/io/File;

    iput-object p3, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda14;->f$2:Lcom/termux/app/ux/UxFtpClient;

    iput-object p4, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda14;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda14;->f$4:Lcom/termux/app/ux/UxFtpBrowser$Row;

    iput-object p6, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda14;->f$5:Landroid/app/Dialog;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda14;->f$0:Lcom/termux/app/ux/UxFtpBrowser;

    iget-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda14;->f$1:Ljava/io/File;

    iget-object v2, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda14;->f$2:Lcom/termux/app/ux/UxFtpClient;

    iget-object v3, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda14;->f$3:Ljava/lang/String;

    iget-object v4, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda14;->f$4:Lcom/termux/app/ux/UxFtpBrowser$Row;

    iget-object v5, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda14;->f$5:Landroid/app/Dialog;

    invoke-virtual/range {v0 .. v5}, Lcom/termux/app/ux/UxFtpBrowser;->lambda$doDownload$41$com-termux-app-ux-UxFtpBrowser(Ljava/io/File;Lcom/termux/app/ux/UxFtpClient;Ljava/lang/String;Lcom/termux/app/ux/UxFtpBrowser$Row;Landroid/app/Dialog;)V

    return-void
.end method
