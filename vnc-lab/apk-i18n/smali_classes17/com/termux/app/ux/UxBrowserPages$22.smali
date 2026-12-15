.class Lcom/termux/app/ux/UxBrowserPages$22;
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

.field final synthetic val$close:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 527
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$22;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lcom/termux/app/ux/UxBrowserPages$22;->val$close:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 8

    .line 529
    sget-object p1, Lcom/termux/app/ux/UxBrowserPage;->SEARCH_IDS:[Ljava/lang/String;

    .line 530
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPages$22;->val$act:Landroid/app/Activity;

    sget-object v2, Lcom/termux/app/ux/UxBrowserPage;->SEARCH_NAMES:[Ljava/lang/String;

    new-instance v4, Lcom/termux/app/ux/UxBrowserPages$22$1;

    invoke-direct {v4, p0, p1}, Lcom/termux/app/ux/UxBrowserPages$22$1;-><init>(Lcom/termux/app/ux/UxBrowserPages$22;[Ljava/lang/String;)V

    const/4 v6, 0x0

    const/4 v7, 0x0

    const-string v1, "\u641c\u7d22\u5f15\u64ce"

    const/4 v3, 0x0

    const/4 v5, 0x0

    invoke-static/range {v0 .. v7}, Lcom/termux/app/ux/UxDialog;->list(Landroid/app/Activity;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Lcom/termux/app/ux/UxDialog$RowClick;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    .line 566
    return-void
.end method
