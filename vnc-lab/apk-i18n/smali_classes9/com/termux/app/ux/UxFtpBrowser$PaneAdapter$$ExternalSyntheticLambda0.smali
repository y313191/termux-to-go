.class public final synthetic Lcom/termux/app/ux/UxFtpBrowser$PaneAdapter$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/termux/app/ux/UxFtpBrowser$PaneAdapter;

.field public final synthetic f$1:Lcom/termux/app/ux/UxFtpBrowser$Row;


# direct methods
.method public synthetic constructor <init>(Lcom/termux/app/ux/UxFtpBrowser$PaneAdapter;Lcom/termux/app/ux/UxFtpBrowser$Row;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/termux/app/ux/UxFtpBrowser$PaneAdapter$$ExternalSyntheticLambda0;->f$0:Lcom/termux/app/ux/UxFtpBrowser$PaneAdapter;

    iput-object p2, p0, Lcom/termux/app/ux/UxFtpBrowser$PaneAdapter$$ExternalSyntheticLambda0;->f$1:Lcom/termux/app/ux/UxFtpBrowser$Row;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser$PaneAdapter$$ExternalSyntheticLambda0;->f$0:Lcom/termux/app/ux/UxFtpBrowser$PaneAdapter;

    iget-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser$PaneAdapter$$ExternalSyntheticLambda0;->f$1:Lcom/termux/app/ux/UxFtpBrowser$Row;

    invoke-virtual {v0, v1, p1}, Lcom/termux/app/ux/UxFtpBrowser$PaneAdapter;->lambda$getView$0$com-termux-app-ux-UxFtpBrowser$PaneAdapter(Lcom/termux/app/ux/UxFtpBrowser$Row;Landroid/view/View;)V

    return-void
.end method
