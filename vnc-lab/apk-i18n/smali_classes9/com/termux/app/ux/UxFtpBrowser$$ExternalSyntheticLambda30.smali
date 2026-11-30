.class public final synthetic Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda30;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/termux/app/ux/UxFtpBrowser;

.field public final synthetic f$1:Landroid/widget/EditText;

.field public final synthetic f$2:Landroid/widget/EditText;

.field public final synthetic f$3:Landroid/widget/EditText;

.field public final synthetic f$4:Landroid/widget/EditText;

.field public final synthetic f$5:Landroid/widget/CheckBox;

.field public final synthetic f$6:Landroid/widget/CheckBox;

.field public final synthetic f$7:Landroid/view/View;

.field public final synthetic f$8:Landroid/app/Dialog;


# direct methods
.method public synthetic constructor <init>(Lcom/termux/app/ux/UxFtpBrowser;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/CheckBox;Landroid/widget/CheckBox;Landroid/view/View;Landroid/app/Dialog;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda30;->f$0:Lcom/termux/app/ux/UxFtpBrowser;

    iput-object p2, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda30;->f$1:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda30;->f$2:Landroid/widget/EditText;

    iput-object p4, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda30;->f$3:Landroid/widget/EditText;

    iput-object p5, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda30;->f$4:Landroid/widget/EditText;

    iput-object p6, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda30;->f$5:Landroid/widget/CheckBox;

    iput-object p7, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda30;->f$6:Landroid/widget/CheckBox;

    iput-object p8, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda30;->f$7:Landroid/view/View;

    iput-object p9, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda30;->f$8:Landroid/app/Dialog;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 10

    .line 0
    iget-object v0, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda30;->f$0:Lcom/termux/app/ux/UxFtpBrowser;

    iget-object v1, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda30;->f$1:Landroid/widget/EditText;

    iget-object v2, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda30;->f$2:Landroid/widget/EditText;

    iget-object v3, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda30;->f$3:Landroid/widget/EditText;

    iget-object v4, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda30;->f$4:Landroid/widget/EditText;

    iget-object v5, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda30;->f$5:Landroid/widget/CheckBox;

    iget-object v6, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda30;->f$6:Landroid/widget/CheckBox;

    iget-object v7, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda30;->f$7:Landroid/view/View;

    iget-object v8, p0, Lcom/termux/app/ux/UxFtpBrowser$$ExternalSyntheticLambda30;->f$8:Landroid/app/Dialog;

    move-object v9, p1

    invoke-virtual/range {v0 .. v9}, Lcom/termux/app/ux/UxFtpBrowser;->lambda$promptConnect$8$com-termux-app-ux-UxFtpBrowser(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/CheckBox;Landroid/widget/CheckBox;Landroid/view/View;Landroid/app/Dialog;Landroid/view/View;)V

    return-void
.end method
