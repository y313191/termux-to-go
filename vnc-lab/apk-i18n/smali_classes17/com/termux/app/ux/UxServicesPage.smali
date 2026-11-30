.class public Lcom/termux/app/ux/UxServicesPage;
.super Lcom/termux/app/ux/UxBasePage;
.source "UxServicesPage.java"


# instance fields
.field private panel:Lcom/termux/app/ux/ServicePanelView;


# direct methods
.method public constructor <init>(Lcom/termux/app/ux/UxShellActivity;)V
    .locals 0

    .line 16
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBasePage;-><init>(Lcom/termux/app/ux/UxShellActivity;)V

    .line 17
    return-void
.end method


# virtual methods
.method public onCreate(Landroid/content/Context;Landroid/view/ViewGroup;)V
    .locals 3

    .line 21
    new-instance v0, Lcom/termux/app/ux/ServicePanelView;

    move-object v1, p1

    check-cast v1, Landroid/app/Activity;

    invoke-direct {v0, v1}, Lcom/termux/app/ux/ServicePanelView;-><init>(Landroid/app/Activity;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxServicesPage;->panel:Lcom/termux/app/ux/ServicePanelView;

    .line 22
    iget-object v0, p0, Lcom/termux/app/ux/UxServicesPage;->panel:Lcom/termux/app/ux/ServicePanelView;

    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p2, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 24
    iget-object p2, p0, Lcom/termux/app/ux/UxServicesPage;->panel:Lcom/termux/app/ux/ServicePanelView;

    iput-object p2, p0, Lcom/termux/app/ux/UxServicesPage;->root:Landroid/view/View;

    .line 27
    :try_start_0
    check-cast p1, Landroid/app/Activity;

    invoke-static {p1}, Lcom/termux/app/ux/ServicePanelView;->restoreAsync(Landroid/app/Activity;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 29
    goto :goto_0

    .line 28
    :catchall_0
    move-exception p1

    .line 30
    :goto_0
    return-void
.end method

.method public onShow()V
    .locals 1

    .line 34
    iget-object v0, p0, Lcom/termux/app/ux/UxServicesPage;->panel:Lcom/termux/app/ux/ServicePanelView;

    if-eqz v0, :cond_0

    .line 35
    iget-object v0, p0, Lcom/termux/app/ux/UxServicesPage;->panel:Lcom/termux/app/ux/ServicePanelView;

    invoke-virtual {v0}, Lcom/termux/app/ux/ServicePanelView;->applyTheme()V

    .line 36
    iget-object v0, p0, Lcom/termux/app/ux/UxServicesPage;->panel:Lcom/termux/app/ux/ServicePanelView;

    invoke-virtual {v0}, Lcom/termux/app/ux/ServicePanelView;->refresh()V

    .line 38
    :cond_0
    return-void
.end method
