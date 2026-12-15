.class Lcom/termux/app/ux/UxBrowserPages$3;
.super Ljava/lang/Object;
.source "UxBrowserPages.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 155
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$3;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lcom/termux/app/ux/UxBrowserPages$3;->val$listHost:Landroid/widget/LinearLayout;

    iput-object p3, p0, Lcom/termux/app/ux/UxBrowserPages$3;->val$close:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 158
    new-instance p1, Lcom/termux/app/ux/UxDialog$Opts;

    invoke-direct {p1}, Lcom/termux/app/ux/UxDialog$Opts;-><init>()V

    .line 159
    const-string v0, "\u6e05\u7a7a"

    iput-object v0, p1, Lcom/termux/app/ux/UxDialog$Opts;->positive:Ljava/lang/String;

    .line 160
    const-string v0, "\u53d6\u6d88"

    iput-object v0, p1, Lcom/termux/app/ux/UxDialog$Opts;->negative:Ljava/lang/String;

    .line 161
    new-instance v0, Lcom/termux/app/ux/UxBrowserPages$3$1;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/UxBrowserPages$3$1;-><init>(Lcom/termux/app/ux/UxBrowserPages$3;)V

    iput-object v0, p1, Lcom/termux/app/ux/UxDialog$Opts;->onPositive:Landroid/content/DialogInterface$OnClickListener;

    .line 168
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPages$3;->val$act:Landroid/app/Activity;

    const-string v1, "\u4e66\u7b7e"

    const-string v2, "\u6e05\u7a7a\u6240\u6709\u4e66\u7b7e\uff1f"

    invoke-static {v0, v1, v2, p1}, Lcom/termux/app/ux/UxDialog;->message(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lcom/termux/app/ux/UxDialog$Opts;)Landroid/app/Dialog;

    .line 169
    return-void
.end method
