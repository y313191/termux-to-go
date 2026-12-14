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

    .line 728
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$16;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageStop(Lorg/mozilla/geckoview/GeckoSession;Z)V
    .locals 0

    .line 732
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$16;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxBrowserPage;->access$1300(Lcom/termux/app/ux/UxBrowserPage;Z)V

    .line 733
    return-void
.end method

.method public onProgressChange(Lorg/mozilla/geckoview/GeckoSession;I)V
    .locals 0

    .line 737
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$16;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxBrowserPage;->access$1400(Lcom/termux/app/ux/UxBrowserPage;I)V

    .line 738
    return-void
.end method
