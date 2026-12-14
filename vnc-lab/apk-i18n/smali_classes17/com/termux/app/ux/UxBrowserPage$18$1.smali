.class Lcom/termux/app/ux/UxBrowserPage$18$1;
.super Ljava/lang/Object;
.source "UxBrowserPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxBrowserPage$18;->onNewSession(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/termux/app/ux/UxBrowserPage$18;

.field final synthetic val$target:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxBrowserPage$18;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 851
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$18$1;->this$1:Lcom/termux/app/ux/UxBrowserPage$18;

    iput-object p2, p0, Lcom/termux/app/ux/UxBrowserPage$18$1;->val$target:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 853
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$18$1;->this$1:Lcom/termux/app/ux/UxBrowserPage$18;

    iget-object v0, v0, Lcom/termux/app/ux/UxBrowserPage$18;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage$18$1;->val$target:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxBrowserPage;->access$2300(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;)V

    .line 854
    return-void
.end method
