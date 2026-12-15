.class Lcom/termux/app/ux/UxBrowserPages$8;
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

.field final synthetic val$listHost:Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 205
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$8;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lcom/termux/app/ux/UxBrowserPages$8;->val$listHost:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 207
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$8;->val$act:Landroid/app/Activity;

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPages$8;->val$listHost:Landroid/widget/LinearLayout;

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Lcom/termux/app/ux/UxBrowserPages;->access$900(Landroid/app/Activity;Landroid/widget/LinearLayout;Z)V

    .line 208
    return-void
.end method
