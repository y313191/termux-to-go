.class Lcom/termux/app/ux/UxBrowserPage$17;
.super Ljava/lang/Object;
.source "UxBrowserPage.java"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxBrowserPage;->initGecko(Landroid/content/Context;)V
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

    .line 704
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$17;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onNewSession(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSession;",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/GeckoSession;",
            ">;"
        }
    .end annotation

    .line 710
    if-eqz p2, :cond_0

    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$17;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->access$2000(Lcom/termux/app/ux/UxBrowserPage;)Lorg/mozilla/geckoview/GeckoView;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 711
    nop

    .line 712
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$17;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->access$2000(Lcom/termux/app/ux/UxBrowserPage;)Lorg/mozilla/geckoview/GeckoView;

    move-result-object p1

    new-instance v0, Lcom/termux/app/ux/UxBrowserPage$17$1;

    invoke-direct {v0, p0, p2}, Lcom/termux/app/ux/UxBrowserPage$17$1;-><init>(Lcom/termux/app/ux/UxBrowserPage$17;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoView;->post(Ljava/lang/Runnable;)Z

    .line 723
    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method
