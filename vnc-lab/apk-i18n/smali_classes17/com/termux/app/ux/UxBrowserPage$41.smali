.class Lcom/termux/app/ux/UxBrowserPage$41;
.super Ljava/lang/Object;
.source "UxBrowserPage.java"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$Consumer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxBrowserPage;->runFind(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lorg/mozilla/geckoview/GeckoResult$Consumer<",
        "Lorg/mozilla/geckoview/GeckoSession$FinderResult;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxBrowserPage;

.field final synthetic val$seq:I


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxBrowserPage;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2178
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$41;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    iput p2, p0, Lcom/termux/app/ux/UxBrowserPage$41;->val$seq:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic accept(Ljava/lang/Object;)V
    .locals 0

    .line 2178
    check-cast p1, Lorg/mozilla/geckoview/GeckoSession$FinderResult;

    invoke-virtual {p0, p1}, Lcom/termux/app/ux/UxBrowserPage$41;->accept(Lorg/mozilla/geckoview/GeckoSession$FinderResult;)V

    return-void
.end method

.method public accept(Lorg/mozilla/geckoview/GeckoSession$FinderResult;)V
    .locals 2

    .line 2181
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$41;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {v0}, Lcom/termux/app/ux/UxBrowserPage;->access$3300(Lcom/termux/app/ux/UxBrowserPage;)Lorg/mozilla/geckoview/GeckoView;

    move-result-object v0

    if-nez v0, :cond_0

    .line 2182
    return-void

    .line 2184
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$41;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {v0}, Lcom/termux/app/ux/UxBrowserPage;->access$3300(Lcom/termux/app/ux/UxBrowserPage;)Lorg/mozilla/geckoview/GeckoView;

    move-result-object v0

    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$41$1;

    invoke-direct {v1, p0, p1}, Lcom/termux/app/ux/UxBrowserPage$41$1;-><init>(Lcom/termux/app/ux/UxBrowserPage$41;Lorg/mozilla/geckoview/GeckoSession$FinderResult;)V

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoView;->post(Ljava/lang/Runnable;)Z

    .line 2199
    return-void
.end method
