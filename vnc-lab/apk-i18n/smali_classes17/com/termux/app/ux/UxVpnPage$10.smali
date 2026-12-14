.class Lcom/termux/app/ux/UxVpnPage$10;
.super Ljava/lang/Object;
.source "UxVpnPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxVpnPage;->onCreate(Landroid/content/Context;Landroid/view/ViewGroup;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxVpnPage;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxVpnPage;)V
    .locals 0

    .line 426
    iput-object p1, p0, Lcom/termux/app/ux/UxVpnPage$10;->this$0:Lcom/termux/app/ux/UxVpnPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 429
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnPage$10;->this$0:Lcom/termux/app/ux/UxVpnPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxVpnPage;->access$900(Lcom/termux/app/ux/UxVpnPage;)Landroid/widget/LinearLayout;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    move p1, v0

    .line 430
    :goto_0
    iget-object v1, p0, Lcom/termux/app/ux/UxVpnPage$10;->this$0:Lcom/termux/app/ux/UxVpnPage;

    invoke-static {v1}, Lcom/termux/app/ux/UxVpnPage;->access$900(Lcom/termux/app/ux/UxVpnPage;)Landroid/widget/LinearLayout;

    move-result-object v1

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    const/16 v0, 0x8

    :goto_1
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 431
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnPage$10;->this$0:Lcom/termux/app/ux/UxVpnPage;

    invoke-static {v0}, Lcom/termux/app/ux/UxVpnPage;->access$1000(Lcom/termux/app/ux/UxVpnPage;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz p1, :cond_2

    const-string p1, "\u2304"

    goto :goto_2

    :cond_2
    const-string p1, "\u203a"

    :goto_2
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 432
    return-void
.end method
