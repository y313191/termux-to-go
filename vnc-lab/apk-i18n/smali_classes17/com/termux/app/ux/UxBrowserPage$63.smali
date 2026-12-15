.class Lcom/termux/app/ux/UxBrowserPage$63;
.super Ljava/lang/Object;
.source "UxBrowserPage.java"

# interfaces
.implements Lcom/termux/app/ux/UxWebDebug$Host;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxBrowserPage;->showDevTools()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxBrowserPage;

.field final synthetic val$s:Lorg/mozilla/geckoview/GeckoSession;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxBrowserPage;Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3464
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$63;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    iput-object p2, p0, Lcom/termux/app/ux/UxBrowserPage$63;->val$s:Lorg/mozilla/geckoview/GeckoSession;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public closePanel()V
    .locals 1

    .line 3470
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$63;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-static {v0}, Lcom/termux/app/ux/UxBrowserPage;->access$6700(Lcom/termux/app/ux/UxBrowserPage;)V

    .line 3471
    return-void
.end method

.method public session()Lorg/mozilla/geckoview/GeckoSession;
    .locals 1

    .line 3466
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$63;->val$s:Lorg/mozilla/geckoview/GeckoSession;

    return-object v0
.end method
