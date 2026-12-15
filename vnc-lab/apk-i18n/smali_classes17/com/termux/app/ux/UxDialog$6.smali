.class Lcom/termux/app/ux/UxDialog$6;
.super Ljava/lang/Object;
.source "UxDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxDialog;->multiChoice(Landroid/app/Activity;Ljava/lang/String;[Ljava/lang/String;[ZLjava/lang/String;Ljava/lang/String;Lcom/termux/app/ux/UxDialog$MultiClick;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$boxes:[Landroid/widget/CheckBox;

.field final synthetic val$dlg:Landroid/app/Dialog;

.field final synthetic val$onOk:Lcom/termux/app/ux/UxDialog$MultiClick;


# direct methods
.method constructor <init>([Landroid/widget/CheckBox;Landroid/app/Dialog;Lcom/termux/app/ux/UxDialog$MultiClick;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 322
    iput-object p1, p0, Lcom/termux/app/ux/UxDialog$6;->val$boxes:[Landroid/widget/CheckBox;

    iput-object p2, p0, Lcom/termux/app/ux/UxDialog$6;->val$dlg:Landroid/app/Dialog;

    iput-object p3, p0, Lcom/termux/app/ux/UxDialog$6;->val$onOk:Lcom/termux/app/ux/UxDialog$MultiClick;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 325
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 326
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v2, p0, Lcom/termux/app/ux/UxDialog$6;->val$boxes:[Landroid/widget/CheckBox;

    array-length v2, v2

    if-ge v1, v2, :cond_1

    .line 327
    iget-object v2, p0, Lcom/termux/app/ux/UxDialog$6;->val$boxes:[Landroid/widget/CheckBox;

    aget-object v2, v2, v1

    invoke-virtual {v2}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 328
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 326
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 331
    :cond_1
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v2, v1, [I

    .line 332
    nop

    :goto_1
    if-ge v0, v1, :cond_2

    .line 333
    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    aput v3, v2, v0

    .line 332
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 335
    :cond_2
    iget-object p1, p0, Lcom/termux/app/ux/UxDialog$6;->val$dlg:Landroid/app/Dialog;

    invoke-static {p1}, Lcom/termux/app/ux/UxDialog;->access$000(Landroid/app/Dialog;)V

    .line 336
    iget-object p1, p0, Lcom/termux/app/ux/UxDialog$6;->val$onOk:Lcom/termux/app/ux/UxDialog$MultiClick;

    if-eqz p1, :cond_3

    .line 337
    iget-object p1, p0, Lcom/termux/app/ux/UxDialog$6;->val$onOk:Lcom/termux/app/ux/UxDialog$MultiClick;

    invoke-interface {p1, v2}, Lcom/termux/app/ux/UxDialog$MultiClick;->onOk([I)V

    .line 339
    :cond_3
    return-void
.end method
