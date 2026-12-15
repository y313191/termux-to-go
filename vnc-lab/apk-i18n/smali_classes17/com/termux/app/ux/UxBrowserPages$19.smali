.class Lcom/termux/app/ux/UxBrowserPages$19;
.super Ljava/lang/Object;
.source "UxBrowserPages.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxBrowserPages;->fillDownloads(Landroid/app/Activity;Landroid/widget/LinearLayout;Lcom/termux/app/ux/UxBrowserPages$Host;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$browserHost:Lcom/termux/app/ux/UxBrowserPages$Host;

.field final synthetic val$host:Landroid/widget/LinearLayout;

.field final synthetic val$t:Lcom/termux/app/ux/UxDownloader$Task;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/widget/LinearLayout;Lcom/termux/app/ux/UxBrowserPages$Host;Lcom/termux/app/ux/UxDownloader$Task;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 416
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$19;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lcom/termux/app/ux/UxBrowserPages$19;->val$host:Landroid/widget/LinearLayout;

    iput-object p3, p0, Lcom/termux/app/ux/UxBrowserPages$19;->val$browserHost:Lcom/termux/app/ux/UxBrowserPages$Host;

    iput-object p4, p0, Lcom/termux/app/ux/UxBrowserPages$19;->val$t:Lcom/termux/app/ux/UxDownloader$Task;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 3

    .line 418
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$19;->val$act:Landroid/app/Activity;

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPages$19;->val$host:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPages$19;->val$browserHost:Lcom/termux/app/ux/UxBrowserPages$Host;

    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPages$19;->val$t:Lcom/termux/app/ux/UxDownloader$Task;

    invoke-static {p1, v0, v1, v2}, Lcom/termux/app/ux/UxBrowserPages;->access$1200(Landroid/app/Activity;Landroid/widget/LinearLayout;Lcom/termux/app/ux/UxBrowserPages$Host;Lcom/termux/app/ux/UxDownloader$Task;)V

    .line 419
    const/4 p1, 0x1

    return p1
.end method
