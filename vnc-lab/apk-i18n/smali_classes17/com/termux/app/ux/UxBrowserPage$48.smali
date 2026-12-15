.class Lcom/termux/app/ux/UxBrowserPage$48;
.super Ljava/lang/Object;
.source "UxBrowserPage.java"

# interfaces
.implements Lcom/termux/app/ux/UxSiteIcon$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxBrowserPage;->refreshTabSheet()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxBrowserPage;

.field final synthetic val$icon:Landroid/widget/ImageView;

.field final synthetic val$letter:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxBrowserPage;Landroid/widget/ImageView;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2639
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$48;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    iput-object p2, p0, Lcom/termux/app/ux/UxBrowserPage$48;->val$icon:Landroid/widget/ImageView;

    iput-object p3, p0, Lcom/termux/app/ux/UxBrowserPage$48;->val$letter:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onIcon(Landroid/graphics/Bitmap;)V
    .locals 1

    .line 2641
    if-eqz p1, :cond_0

    .line 2642
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$48;->val$icon:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 2643
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$48;->val$icon:Landroid/widget/ImageView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 2644
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$48;->val$letter:Landroid/widget/TextView;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2646
    :cond_0
    return-void
.end method
