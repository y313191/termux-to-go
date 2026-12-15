.class Lcom/termux/app/ux/UxBrowserPage$19$1;
.super Ljava/lang/Object;
.source "UxBrowserPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxBrowserPage$19;->onLoadRequest(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;)Lorg/mozilla/geckoview/GeckoResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/termux/app/ux/UxBrowserPage$19;

.field final synthetic val$dlUrl:Ljava/lang/String;

.field final synthetic val$name:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxBrowserPage$19;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1251
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$19$1;->this$1:Lcom/termux/app/ux/UxBrowserPage$19;

    iput-object p2, p0, Lcom/termux/app/ux/UxBrowserPage$19$1;->val$dlUrl:Ljava/lang/String;

    iput-object p3, p0, Lcom/termux/app/ux/UxBrowserPage$19$1;->val$name:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1253
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$19$1;->this$1:Lcom/termux/app/ux/UxBrowserPage$19;

    iget-object v0, v0, Lcom/termux/app/ux/UxBrowserPage$19;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage$19$1;->val$dlUrl:Ljava/lang/String;

    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage$19$1;->val$name:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/termux/app/ux/UxBrowserPage;->access$3100(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;Ljava/lang/String;)V

    .line 1254
    return-void
.end method
