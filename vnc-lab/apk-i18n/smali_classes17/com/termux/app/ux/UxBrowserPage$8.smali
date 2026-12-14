.class Lcom/termux/app/ux/UxBrowserPage$8;
.super Ljava/lang/Object;
.source "UxBrowserPage.java"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate;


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

    .line 348
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$8;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageStart(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;)V
    .locals 0

    .line 351
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$8;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxBrowserPage;->access$1000(Lcom/termux/app/ux/UxBrowserPage;Z)V

    .line 352
    return-void
.end method

.method public onPageStop(Lorg/mozilla/geckoview/GeckoSession;Z)V
    .locals 0

    .line 356
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$8;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxBrowserPage;->access$1000(Lcom/termux/app/ux/UxBrowserPage;Z)V

    .line 357
    return-void
.end method

.method public onProgressChange(Lorg/mozilla/geckoview/GeckoSession;I)V
    .locals 0

    .line 361
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$8;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxBrowserPage;->access$1100(Lcom/termux/app/ux/UxBrowserPage;I)V

    .line 362
    return-void
.end method
