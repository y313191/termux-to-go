.class Lcom/termux/app/ux/UxBrowserPages$23;
.super Ljava/lang/Object;
.source "UxBrowserPages.java"

# interfaces
.implements Lcom/termux/app/ux/UxSiteIcon$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxBrowserPages;->row(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$letter:Landroid/widget/TextView;

.field final synthetic val$siteIcon:Landroid/widget/ImageView;


# direct methods
.method constructor <init>(Landroid/widget/ImageView;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 630
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$23;->val$siteIcon:Landroid/widget/ImageView;

    iput-object p2, p0, Lcom/termux/app/ux/UxBrowserPages$23;->val$letter:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onIcon(Landroid/graphics/Bitmap;)V
    .locals 1

    .line 632
    if-nez p1, :cond_0

    .line 633
    return-void

    .line 635
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPages$23;->val$siteIcon:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 636
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$23;->val$siteIcon:Landroid/widget/ImageView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 637
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPages$23;->val$letter:Landroid/widget/TextView;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 638
    return-void
.end method
