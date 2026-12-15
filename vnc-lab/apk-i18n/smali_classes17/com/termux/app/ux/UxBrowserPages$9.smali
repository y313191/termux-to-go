.class Lcom/termux/app/ux/UxBrowserPages$9;
.super Ljava/lang/Object;
.source "UxBrowserPages.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxBrowserPages;->showBookmarks(Landroid/app/Activity;Lcom/termux/app/ux/UxBrowserPages$Host;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$close:Ljava/lang/Runnable;

.field final synthetic val$listHost:Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 212
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$9;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lcom/termux/app/ux/UxBrowserPages$9;->val$listHost:Landroid/widget/LinearLayout;

    iput-object p3, p0, Lcom/termux/app/ux/UxBrowserPages$9;->val$close:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 0

    .line 221
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 218
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 214
    iget-object p2, p0, Lcom/termux/app/ux/UxBrowserPages$9;->val$act:Landroid/app/Activity;

    iget-object p3, p0, Lcom/termux/app/ux/UxBrowserPages$9;->val$listHost:Landroid/widget/LinearLayout;

    iget-object p4, p0, Lcom/termux/app/ux/UxBrowserPages$9;->val$close:Ljava/lang/Runnable;

    if-nez p1, :cond_0

    const-string p1, ""

    goto :goto_0

    :cond_0
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-static {p2, p3, p4, p1}, Lcom/termux/app/ux/UxBrowserPages;->access$100(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 215
    return-void
.end method
