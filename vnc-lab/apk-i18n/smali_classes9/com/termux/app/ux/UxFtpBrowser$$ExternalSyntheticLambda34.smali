.class public final synthetic Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda34;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/termux/app/ux/UxFtpBrowser;

.field public final synthetic f$1:Landroid/widget/EditText;

.field public final synthetic f$2:Lcom/termux/app/ux/UxFtpBrowser$Row;


# direct methods
.method public synthetic constructor <init>(Lcom/termux/app/ux/UxFtpBrowser;Landroid/widget/EditText;Lcom/termux/app/ux/UxFtpBrowser$Row;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda34;->f$0:Lcom/termux/app/ux/UxFtpBrowser;

    iput-object p2, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda34;->f$1:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda34;->f$2:Lcom/termux/app/ux/UxFtpBrowser$Row;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda34;->f$0:Lcom/termux/app/ux/UxFtpBrowser;

    iget-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda34;->f$1:Landroid/widget/EditText;

    iget-object v2, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda34;->f$2:Lcom/termux/app/ux/UxFtpBrowser$Row;

    invoke-virtual {v0, v1, v2, p1, p2}, Lcom/termux/app/ux/UxFtpBrowser;->lambda$promptRenameRemote$23$com-termux-app-ux-UxFtpBrowser(Landroid/widget/EditText;Lcom/termux/app/ux/UxFtpBrowser$Row;Landroid/content/DialogInterface;I)V

    return-void
.end method
