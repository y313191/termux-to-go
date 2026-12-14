.class Lcom/termux/app/ux/UxBrowserPages$4;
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

.field final synthetic val$bDelete:Landroid/widget/TextView;

.field final synthetic val$bDone:Landroid/widget/TextView;

.field final synthetic val$bMove:Landroid/widget/TextView;

.field final synthetic val$bOpen:Landroid/widget/TextView;

.field final synthetic val$bSelectAll:Landroid/widget/TextView;

.field final synthetic val$bottom:Landroid/widget/LinearLayout;

.field final synthetic val$listHost:Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>(Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 171
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$4;->val$bottom:Landroid/widget/LinearLayout;

    iput-object p2, p0, Lcom/termux/app/ux/UxBrowserPages$4;->val$bSelectAll:Landroid/widget/TextView;

    iput-object p3, p0, Lcom/termux/app/ux/UxBrowserPages$4;->val$bMove:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/termux/app/ux/UxBrowserPages$4;->val$bDelete:Landroid/widget/TextView;

    iput-object p5, p0, Lcom/termux/app/ux/UxBrowserPages$4;->val$bOpen:Landroid/widget/TextView;

    iput-object p6, p0, Lcom/termux/app/ux/UxBrowserPages$4;->val$bDone:Landroid/widget/TextView;

    iput-object p7, p0, Lcom/termux/app/ux/UxBrowserPages$4;->val$act:Landroid/app/Activity;

    iput-object p8, p0, Lcom/termux/app/ux/UxBrowserPages$4;->val$listHost:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    .line 174
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$4;->val$bottom:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 175
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$4;->val$bottom:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPages$4;->val$bSelectAll:Landroid/widget/TextView;

    const/4 v1, 0x0

    const/4 v2, -0x2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v1, v2, v3}, Lcom/termux/app/ux/UxBrowserPages;->access$500(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {p1, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 176
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$4;->val$bottom:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPages$4;->val$bMove:Landroid/widget/TextView;

    invoke-static {v1, v2, v3}, Lcom/termux/app/ux/UxBrowserPages;->access$500(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {p1, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 177
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$4;->val$bottom:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPages$4;->val$bDelete:Landroid/widget/TextView;

    invoke-static {v1, v2, v3}, Lcom/termux/app/ux/UxBrowserPages;->access$500(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {p1, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 178
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$4;->val$bottom:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPages$4;->val$bOpen:Landroid/widget/TextView;

    invoke-static {v1, v2, v3}, Lcom/termux/app/ux/UxBrowserPages;->access$500(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {p1, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 179
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$4;->val$bottom:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPages$4;->val$bDone:Landroid/widget/TextView;

    invoke-static {v1, v2, v3}, Lcom/termux/app/ux/UxBrowserPages;->access$500(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 180
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$4;->val$act:Landroid/app/Activity;

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPages$4;->val$listHost:Landroid/widget/LinearLayout;

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Lcom/termux/app/ux/UxBrowserPages;->access$600(Landroid/app/Activity;Landroid/widget/LinearLayout;Z)V

    .line 181
    return-void
.end method
