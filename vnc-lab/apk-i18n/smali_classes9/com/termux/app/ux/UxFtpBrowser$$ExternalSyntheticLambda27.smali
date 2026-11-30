.class public final synthetic Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda27;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/termux/app/ux/UxFtpBrowser;

.field public final synthetic f$1:Landroid/app/Dialog;

.field public final synthetic f$2:J

.field public final synthetic f$3:J


# direct methods
.method public synthetic constructor <init>(Lcom/termux/app/ux/UxFtpBrowser;Landroid/app/Dialog;JJ)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda27;->f$0:Lcom/termux/app/ux/UxFtpBrowser;

    iput-object p2, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda27;->f$1:Landroid/app/Dialog;

    iput-wide p3, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda27;->f$2:J

    iput-wide p5, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda27;->f$3:J

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda27;->f$0:Lcom/termux/app/ux/UxFtpBrowser;

    iget-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda27;->f$1:Landroid/app/Dialog;

    iget-wide v2, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda27;->f$2:J

    iget-wide v4, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda27;->f$3:J

    invoke-virtual/range {v0 .. v5}, Lcom/termux/app/ux/UxFtpBrowser;->lambda$startUpload$31$com-termux-app-ux-UxFtpBrowser(Landroid/app/Dialog;JJ)V

    return-void
.end method
