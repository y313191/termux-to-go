.class Lcom/termux/app/ux/UxBrowserPage$16;
.super Ljava/lang/Object;
.source "UxBrowserPage.java"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxBrowserPage;->bindDelegates()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxBrowserPage;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 770
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$16;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageStart(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;)V
    .locals 0

    .line 776
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$16;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->access$1200(Lcom/termux/app/ux/UxBrowserPage;)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    const-string p1, "about:blank"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 777
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$16;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->access$1200(Lcom/termux/app/ux/UxBrowserPage;)Landroid/view/View;

    move-result-object p1

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    .line 779
    :cond_0
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$16;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    const-string p2, ""

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxBrowserPage;->access$1302(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;)Ljava/lang/String;

    .line 780
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$16;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxBrowserPage;->access$1400(Lcom/termux/app/ux/UxBrowserPage;Z)V

    .line 781
    return-void
.end method

.method public onPageStop(Lorg/mozilla/geckoview/GeckoSession;Z)V
    .locals 0

    .line 785
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$16;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxBrowserPage;->access$1400(Lcom/termux/app/ux/UxBrowserPage;Z)V

    .line 786
    return-void
.end method

.method public onProgressChange(Lorg/mozilla/geckoview/GeckoSession;I)V
    .locals 0

    .line 790
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$16;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxBrowserPage;->access$1500(Lcom/termux/app/ux/UxBrowserPage;I)V

    .line 791
    return-void
.end method
