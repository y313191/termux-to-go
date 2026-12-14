.class Lcom/termux/app/ux/UxDialog$3;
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
.field final synthetic val$dlgHolder:[Landroid/app/Dialog;

.field final synthetic val$idx:I

.field final synthetic val$onPick:Lcom/termux/app/ux/UxDialog$RowClick;


# direct methods
.method constructor <init>([Landroid/app/Dialog;Lcom/termux/app/ux/UxDialog$RowClick;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 204
    iput-object p1, p0, Lcom/termux/app/ux/UxDialog$3;->val$dlgHolder:[Landroid/app/Dialog;

    iput-object p2, p0, Lcom/termux/app/ux/UxDialog$3;->val$onPick:Lcom/termux/app/ux/UxDialog$RowClick;

    iput p3, p0, Lcom/termux/app/ux/UxDialog$3;->val$idx:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 207
    iget-object p1, p0, Lcom/termux/app/ux/UxDialog$3;->val$dlgHolder:[Landroid/app/Dialog;

    const/4 v0, 0x0

    aget-object p1, p1, v0

    invoke-static {p1}, Lcom/termux/app/ux/UxDialog;->access$000(Landroid/app/Dialog;)V

    .line 208
    iget-object p1, p0, Lcom/termux/app/ux/UxDialog$3;->val$onPick:Lcom/termux/app/ux/UxDialog$RowClick;

    if-eqz p1, :cond_0

    .line 209
    iget-object p1, p0, Lcom/termux/app/ux/UxDialog$3;->val$onPick:Lcom/termux/app/ux/UxDialog$RowClick;

    iget-object v1, p0, Lcom/termux/app/ux/UxDialog$3;->val$dlgHolder:[Landroid/app/Dialog;

    aget-object v0, v1, v0

    iget v1, p0, Lcom/termux/app/ux/UxDialog$3;->val$idx:I

    invoke-interface {p1, v0, v1}, Lcom/termux/app/ux/UxDialog$RowClick;->onClick(Landroid/app/Dialog;I)V

    .line 211
    :cond_0
    return-void
.end method
