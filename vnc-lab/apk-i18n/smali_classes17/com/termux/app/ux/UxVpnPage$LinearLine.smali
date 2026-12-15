.class final Lcom/termux/app/ux/UxVpnPage$LinearLine;
.super Landroid/widget/LinearLayout;
.source "UxVpnPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/UxVpnPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "LinearLine"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxVpnPage;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxVpnPage;)V
    .locals 0

    .line 1005
    iput-object p1, p0, Lcom/termux/app/ux/UxVpnPage$LinearLine;->this$0:Lcom/termux/app/ux/UxVpnPage;

    .line 1006
    iget-object p1, p1, Lcom/termux/app/ux/UxVpnPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1007
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/termux/app/ux/UxVpnPage$LinearLine;->setOrientation(I)V

    .line 1008
    const/16 p1, 0x10

    invoke-virtual {p0, p1}, Lcom/termux/app/ux/UxVpnPage$LinearLine;->setGravity(I)V

    .line 1009
    return-void
.end method


# virtual methods
.method add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V
    .locals 0

    .line 1012
    invoke-virtual {p0, p1, p2}, Lcom/termux/app/ux/UxVpnPage$LinearLine;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1013
    return-void
.end method
