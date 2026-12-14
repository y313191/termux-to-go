.class Lcom/termux/app/ux/UxBrowserPage$17$1;
.super Ljava/lang/Object;
.source "UxBrowserPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxBrowserPage$17;->onNewSession(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/termux/app/ux/UxBrowserPage$17;

.field final synthetic val$target:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxBrowserPage$17;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 712
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$17$1;->this$1:Lcom/termux/app/ux/UxBrowserPage$17;

    iput-object p2, p0, Lcom/termux/app/ux/UxBrowserPage$17$1;->val$target:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 715
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$17$1;->this$1:Lcom/termux/app/ux/UxBrowserPage$17;

    iget-object v0, v0, Lcom/termux/app/ux/UxBrowserPage$17;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {v0}, Lcom/termux/app/ux/UxBrowserPage;->access$500(Lcom/termux/app/ux/UxBrowserPage;)Lorg/mozilla/geckoview/GeckoSession;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 716
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$17$1;->this$1:Lcom/termux/app/ux/UxBrowserPage$17;

    iget-object v0, v0, Lcom/termux/app/ux/UxBrowserPage$17;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {v0}, Lcom/termux/app/ux/UxBrowserPage;->access$500(Lcom/termux/app/ux/UxBrowserPage;)Lorg/mozilla/geckoview/GeckoSession;

    move-result-object v0

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage$17$1;->val$target:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession;->loadUri(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 719
    :cond_0
    goto :goto_0

    .line 718
    :catchall_0
    move-exception v0

    .line 720
    :goto_0
    return-void
.end method
