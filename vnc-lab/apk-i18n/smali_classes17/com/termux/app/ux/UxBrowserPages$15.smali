.class Lcom/termux/app/ux/UxBrowserPages$15;
.super Ljava/lang/Object;
.source "UxBrowserPages.java"

# interfaces
.implements Lcom/termux/app/ux/UxDownloader$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxBrowserPages;->showDownloads(Landroid/app/Activity;Lcom/termux/app/ux/UxBrowserPages$Host;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$listHost:Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>(Landroid/widget/LinearLayout;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 344
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$15;->val$listHost:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private refreshRow(Landroid/widget/LinearLayout;Lcom/termux/app/ux/UxDownloader$Task;)V
    .locals 3

    .line 354
    if-eqz p1, :cond_3

    if-nez p2, :cond_0

    goto :goto_2

    .line 357
    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 358
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 359
    invoke-virtual {v1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    if-ne v2, p2, :cond_1

    .line 360
    const-string p1, "ux_dl_state"

    invoke-virtual {v1, p1}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p1

    .line 361
    instance-of v0, p1, Landroid/widget/TextView;

    if-eqz v0, :cond_2

    .line 362
    check-cast p1, Landroid/widget/TextView;

    invoke-static {p2}, Lcom/termux/app/ux/UxBrowserPages;->access$1100(Lcom/termux/app/ux/UxDownloader$Task;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 357
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 367
    :cond_2
    :goto_1
    return-void

    .line 355
    :cond_3
    :goto_2
    return-void
.end method


# virtual methods
.method public onProgress(Lcom/termux/app/ux/UxDownloader$Task;)V
    .locals 1

    .line 346
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPages$15;->val$listHost:Landroid/widget/LinearLayout;

    invoke-direct {p0, v0, p1}, Lcom/termux/app/ux/UxBrowserPages$15;->refreshRow(Landroid/widget/LinearLayout;Lcom/termux/app/ux/UxDownloader$Task;)V

    .line 347
    return-void
.end method

.method public onState(Lcom/termux/app/ux/UxDownloader$Task;)V
    .locals 1

    .line 350
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPages$15;->val$listHost:Landroid/widget/LinearLayout;

    invoke-direct {p0, v0, p1}, Lcom/termux/app/ux/UxBrowserPages$15;->refreshRow(Landroid/widget/LinearLayout;Lcom/termux/app/ux/UxDownloader$Task;)V

    .line 351
    return-void
.end method
