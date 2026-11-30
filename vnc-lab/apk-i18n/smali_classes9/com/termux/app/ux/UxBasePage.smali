.class public abstract Lcom/termux/app/ux/UxBasePage;
.super Ljava/lang/Object;
.source "UxBasePage.java"

# interfaces
.implements Lcom/termux/app/ux/UxPage;


# instance fields
.field protected final activity:Lcom/termux/app/ux/UxShellActivity;

.field protected root:Landroid/view/View;


# direct methods
.method protected constructor <init>(Lcom/termux/app/ux/UxShellActivity;)V
    .locals 0
    .param p1, "activity"    # Lcom/termux/app/ux/UxShellActivity;

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    iput-object p1, p0, Lcom/termux/app/ux/UxBasePage;->activity:Lcom/termux/app/ux/UxShellActivity;

    .line 15
    return-void
.end method


# virtual methods
.method public synthetic dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/termux/app/ux/UxPage$-CC;->$default$dispatchKeyEvent(Lcom/termux/app/ux/UxPage;Landroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public getView()Landroid/view/View;
    .locals 1

    .line 19
    iget-object v0, p0, Lcom/termux/app/ux/UxBasePage;->root:Landroid/view/View;

    return-object v0
.end method

.method public onBackPressed()Z
    .locals 1

    .line 32
    const/4 v0, 0x0

    return v0
.end method

.method public onHide()V
    .locals 0

    .line 28
    return-void
.end method

.method public synthetic onSessionsChanged()V
    .locals 0

    invoke-static {p0}, Lcom/termux/app/ux/UxPage$-CC;->$default$onSessionsChanged(Lcom/termux/app/ux/UxPage;)V

    return-void
.end method

.method public onShow()V
    .locals 0

    .line 24
    return-void
.end method
