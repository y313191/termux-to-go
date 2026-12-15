.class Lcom/termux/app/ux/UxDialog$10;
.super Ljava/lang/Object;
.source "UxDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxDialog;->list(Landroid/app/Activity;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Lcom/termux/app/ux/UxDialog$RowClick;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$dlg:Landroid/app/Dialog;

.field final synthetic val$onNeutral:Landroid/content/DialogInterface$OnClickListener;


# direct methods
.method constructor <init>(Landroid/app/Dialog;Landroid/content/DialogInterface$OnClickListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 470
    iput-object p1, p0, Lcom/termux/app/ux/UxDialog$10;->val$dlg:Landroid/app/Dialog;

    iput-object p2, p0, Lcom/termux/app/ux/UxDialog$10;->val$onNeutral:Landroid/content/DialogInterface$OnClickListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 473
    iget-object p1, p0, Lcom/termux/app/ux/UxDialog$10;->val$dlg:Landroid/app/Dialog;

    invoke-static {p1}, Lcom/termux/app/ux/UxDialog;->access$000(Landroid/app/Dialog;)V

    .line 474
    iget-object p1, p0, Lcom/termux/app/ux/UxDialog$10;->val$onNeutral:Landroid/content/DialogInterface$OnClickListener;

    if-eqz p1, :cond_0

    .line 475
    iget-object p1, p0, Lcom/termux/app/ux/UxDialog$10;->val$onNeutral:Landroid/content/DialogInterface$OnClickListener;

    iget-object v0, p0, Lcom/termux/app/ux/UxDialog$10;->val$dlg:Landroid/app/Dialog;

    const/4 v1, -0x3

    invoke-interface {p1, v0, v1}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    .line 477
    :cond_0
    return-void
.end method
