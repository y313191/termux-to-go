.class Lcom/termux/app/ux/UxDialog$3;
.super Ljava/lang/Object;
.source "UxDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxDialog;->inputs(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[ZLjava/lang/String;Ljava/lang/String;Lcom/termux/app/ux/UxDialog$InputsClick;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$dlg:Landroid/app/Dialog;

.field final synthetic val$fields:[Landroid/widget/EditText;

.field final synthetic val$onOk:Lcom/termux/app/ux/UxDialog$InputsClick;


# direct methods
.method constructor <init>([Landroid/widget/EditText;Landroid/app/Dialog;Lcom/termux/app/ux/UxDialog$InputsClick;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 230
    iput-object p1, p0, Lcom/termux/app/ux/UxDialog$3;->val$fields:[Landroid/widget/EditText;

    iput-object p2, p0, Lcom/termux/app/ux/UxDialog$3;->val$dlg:Landroid/app/Dialog;

    iput-object p3, p0, Lcom/termux/app/ux/UxDialog$3;->val$onOk:Lcom/termux/app/ux/UxDialog$InputsClick;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 233
    iget-object p1, p0, Lcom/termux/app/ux/UxDialog$3;->val$fields:[Landroid/widget/EditText;

    array-length p1, p1

    new-array p1, p1, [Ljava/lang/String;

    .line 234
    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/termux/app/ux/UxDialog$3;->val$fields:[Landroid/widget/EditText;

    array-length v1, v1

    if-ge v0, v1, :cond_1

    .line 235
    iget-object v1, p0, Lcom/termux/app/ux/UxDialog$3;->val$fields:[Landroid/widget/EditText;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    .line 236
    if-nez v1, :cond_0

    const-string v1, ""

    goto :goto_1

    :cond_0
    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_1
    aput-object v1, p1, v0

    .line 234
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 238
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxDialog$3;->val$dlg:Landroid/app/Dialog;

    invoke-static {v0}, Lcom/termux/app/ux/UxDialog;->access$000(Landroid/app/Dialog;)V

    .line 239
    iget-object v0, p0, Lcom/termux/app/ux/UxDialog$3;->val$onOk:Lcom/termux/app/ux/UxDialog$InputsClick;

    if-eqz v0, :cond_2

    .line 240
    iget-object v0, p0, Lcom/termux/app/ux/UxDialog$3;->val$onOk:Lcom/termux/app/ux/UxDialog$InputsClick;

    invoke-interface {v0, p1}, Lcom/termux/app/ux/UxDialog$InputsClick;->onOk([Ljava/lang/String;)V

    .line 242
    :cond_2
    return-void
.end method
