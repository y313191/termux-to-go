.class Lcom/termux/app/ux/UxClickOverlay$MenuRoot;
.super Landroid/widget/LinearLayout;
.source "UxClickOverlay.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/UxClickOverlay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MenuRoot"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxClickOverlay;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxClickOverlay;Landroid/content/Context;)V
    .locals 0

    .line 1979
    iput-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$MenuRoot;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    .line 1980
    invoke-direct {p0, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1981
    return-void
.end method


# virtual methods
.method public onWindowFocusChanged(Z)V
    .locals 0

    .line 1985
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onWindowFocusChanged(Z)V

    .line 1986
    if-eqz p1, :cond_0

    .line 1987
    iget-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$MenuRoot;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    invoke-static {p1}, Lcom/termux/app/ux/UxClickOverlay;->access$4200(Lcom/termux/app/ux/UxClickOverlay;)V

    .line 1989
    :cond_0
    return-void
.end method
