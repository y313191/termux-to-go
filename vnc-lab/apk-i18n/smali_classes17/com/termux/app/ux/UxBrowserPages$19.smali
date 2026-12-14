.class Lcom/termux/app/ux/UxBrowserPages$19;
.super Ljava/lang/Object;
.source "UxBrowserPages.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxBrowserPages;->showSettings(Landroid/app/Activity;Lcom/termux/app/ux/UxBrowserPages$Host;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 419
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$19;->val$act:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 421
    new-instance p1, Lcom/termux/app/ux/UxDialog$Opts;

    invoke-direct {p1}, Lcom/termux/app/ux/UxDialog$Opts;-><init>()V

    .line 422
    const-string v0, "\u6e05\u9664"

    iput-object v0, p1, Lcom/termux/app/ux/UxDialog$Opts;->positive:Ljava/lang/String;

    .line 423
    const-string v0, "\u53d6\u6d88"

    iput-object v0, p1, Lcom/termux/app/ux/UxDialog$Opts;->negative:Ljava/lang/String;

    .line 424
    new-instance v0, Lcom/termux/app/ux/UxBrowserPages$19$1;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/UxBrowserPages$19$1;-><init>(Lcom/termux/app/ux/UxBrowserPages$19;)V

    iput-object v0, p1, Lcom/termux/app/ux/UxDialog$Opts;->onPositive:Landroid/content/DialogInterface$OnClickListener;

    .line 430
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPages$19;->val$act:Landroid/app/Activity;

    const-string v1, "\u6e05\u9664\u6570\u636e"

    const-string v2, "\u6e05\u9664\u6d4f\u89c8\u5386\u53f2\uff1f\uff08\u4e0d\u5f71\u54cd\u4e66\u7b7e\uff09"

    invoke-static {v0, v1, v2, p1}, Lcom/termux/app/ux/UxDialog;->message(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lcom/termux/app/ux/UxDialog$Opts;)Landroid/app/Dialog;

    .line 431
    return-void
.end method
