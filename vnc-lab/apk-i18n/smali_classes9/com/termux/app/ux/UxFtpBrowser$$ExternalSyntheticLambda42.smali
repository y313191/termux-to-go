.class public final synthetic Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda42;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/termux/app/ux/UxFtpBrowser;

.field public final synthetic f$1:Landroid/app/Dialog;

.field public final synthetic f$2:Lcom/termux/app/ux/UxFtpBrowser$Row;


# direct methods
.method public synthetic constructor <init>(Lcom/termux/app/ux/UxFtpBrowser;Landroid/app/Dialog;Lcom/termux/app/ux/UxFtpBrowser$Row;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda42;->f$0:Lcom/termux/app/ux/UxFtpBrowser;

    iput-object p2, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda42;->f$1:Landroid/app/Dialog;

    iput-object p3, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda42;->f$2:Lcom/termux/app/ux/UxFtpBrowser$Row;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda42;->f$0:Lcom/termux/app/ux/UxFtpBrowser;

    iget-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda42;->f$1:Landroid/app/Dialog;

    iget-object v2, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda42;->f$2:Lcom/termux/app/ux/UxFtpBrowser$Row;

    invoke-virtual {v0, v1, v2}, Lcom/termux/app/ux/UxFtpBrowser;->lambda$startUpload$33$com-termux-app-ux-UxFtpBrowser(Landroid/app/Dialog;Lcom/termux/app/ux/UxFtpBrowser$Row;)V

    return-void
.end method
