.class Lcom/termux/app/ux/UxBrowserPages$2;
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

.field final synthetic val$idx:I

.field final synthetic val$listHost:Landroid/widget/LinearLayout;

.field final synthetic val$tabs:[Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/app/Activity;[Landroid/widget/TextView;ILandroid/widget/LinearLayout;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 106
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$2;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lcom/termux/app/ux/UxBrowserPages$2;->val$tabs:[Landroid/widget/TextView;

    iput p3, p0, Lcom/termux/app/ux/UxBrowserPages$2;->val$idx:I

    iput-object p4, p0, Lcom/termux/app/ux/UxBrowserPages$2;->val$listHost:Landroid/widget/LinearLayout;

    iput-object p5, p0, Lcom/termux/app/ux/UxBrowserPages$2;->val$close:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 108
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$2;->val$act:Landroid/app/Activity;

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPages$2;->val$tabs:[Landroid/widget/TextView;

    iget v1, p0, Lcom/termux/app/ux/UxBrowserPages$2;->val$idx:I

    invoke-static {p1, v0, v1}, Lcom/termux/app/ux/UxBrowserPages;->access$000(Landroid/app/Activity;[Landroid/widget/TextView;I)V

    .line 109
    iget p1, p0, Lcom/termux/app/ux/UxBrowserPages$2;->val$idx:I

    packed-switch p1, :pswitch_data_0

    .line 117
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$2;->val$act:Landroid/app/Activity;

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPages$2;->val$listHost:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPages$2;->val$close:Ljava/lang/Runnable;

    invoke-static {p1, v0, v1}, Lcom/termux/app/ux/UxBrowserPages;->access$300(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/Runnable;)V

    goto :goto_0

    .line 114
    :pswitch_0
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$2;->val$act:Landroid/app/Activity;

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPages$2;->val$listHost:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPages$2;->val$close:Ljava/lang/Runnable;

    invoke-static {p1, v0, v1}, Lcom/termux/app/ux/UxBrowserPages;->access$200(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/Runnable;)V

    .line 115
    goto :goto_0

    .line 111
    :pswitch_1
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$2;->val$act:Landroid/app/Activity;

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPages$2;->val$listHost:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPages$2;->val$close:Ljava/lang/Runnable;

    const-string v2, ""

    invoke-static {p1, v0, v1, v2}, Lcom/termux/app/ux/UxBrowserPages;->access$100(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 112
    nop

    .line 120
    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
