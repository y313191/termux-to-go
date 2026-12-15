.class Lcom/termux/app/ux/UxBrowserPages$7;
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

.field final synthetic val$host:Lcom/termux/app/ux/UxBrowserPages$Host;

.field final synthetic val$listHost:Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/widget/LinearLayout;Lcom/termux/app/ux/UxBrowserPages$Host;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 199
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$7;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lcom/termux/app/ux/UxBrowserPages$7;->val$listHost:Landroid/widget/LinearLayout;

    iput-object p3, p0, Lcom/termux/app/ux/UxBrowserPages$7;->val$host:Lcom/termux/app/ux/UxBrowserPages$Host;

    iput-object p4, p0, Lcom/termux/app/ux/UxBrowserPages$7;->val$close:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 201
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$7;->val$act:Landroid/app/Activity;

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPages$7;->val$listHost:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPages$7;->val$host:Lcom/termux/app/ux/UxBrowserPages$Host;

    invoke-static {p1, v0, v1}, Lcom/termux/app/ux/UxBrowserPages;->access$800(Landroid/app/Activity;Landroid/widget/LinearLayout;Lcom/termux/app/ux/UxBrowserPages$Host;)V

    .line 202
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$7;->val$close:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 203
    return-void
.end method
