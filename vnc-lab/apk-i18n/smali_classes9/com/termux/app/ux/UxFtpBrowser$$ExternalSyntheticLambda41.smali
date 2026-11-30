.class public final synthetic Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda41;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/termux/app/ux/UxFtpClient$ProgressListener;


# instance fields
.field public final synthetic f$0:Lcom/termux/app/ux/UxFtpBrowser;

.field public final synthetic f$1:Landroid/app/Dialog;


# direct methods
.method public synthetic constructor <init>(Lcom/termux/app/ux/UxFtpBrowser;Landroid/app/Dialog;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda41;->f$0:Lcom/termux/app/ux/UxFtpBrowser;

    iput-object p2, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda41;->f$1:Landroid/app/Dialog;

    return-void
.end method


# virtual methods
.method public final onProgress(JJ)V
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda41;->f$0:Lcom/termux/app/ux/UxFtpBrowser;

    iget-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda41;->f$1:Landroid/app/Dialog;

    move-wide v2, p1

    move-wide v4, p3

    invoke-virtual/range {v0 .. v5}, Lcom/termux/app/ux/UxFtpBrowser;->lambda$startUpload$32$com-termux-app-ux-UxFtpBrowser(Landroid/app/Dialog;JJ)V

    return-void
.end method
