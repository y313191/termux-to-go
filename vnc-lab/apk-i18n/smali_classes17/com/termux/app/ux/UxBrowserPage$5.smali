.class Lcom/termux/app/ux/UxBrowserPage$5;
.super Ljava/lang/Object;
.source "UxBrowserPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxBrowserPage;->onCreate(Landroid/content/Context;Landroid/view/ViewGroup;)V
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

    .line 214
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$5;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 216
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$5;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->access$300(Lcom/termux/app/ux/UxBrowserPage;)Lorg/mozilla/geckoview/GeckoSession;

    move-result-object p1

    if-nez p1, :cond_0

    .line 217
    return-void

    .line 219
    :cond_0
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$5;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->access$600(Lcom/termux/app/ux/UxBrowserPage;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 220
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$5;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->access$300(Lcom/termux/app/ux/UxBrowserPage;)Lorg/mozilla/geckoview/GeckoSession;

    move-result-object p1

    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->stop()V

    goto :goto_0

    .line 222
    :cond_1
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$5;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->access$300(Lcom/termux/app/ux/UxBrowserPage;)Lorg/mozilla/geckoview/GeckoSession;

    move-result-object p1

    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->reload()V

    .line 224
    :goto_0
    return-void
.end method
