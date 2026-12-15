.class Lcom/termux/app/ux/UxBrowserPage$51$8$1;
.super Ljava/lang/Object;
.source "UxBrowserPage.java"

# interfaces
.implements Lcom/termux/app/ux/UxDialog$InputsClick;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxBrowserPage$51$8;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/termux/app/ux/UxBrowserPage$51$8;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxBrowserPage$51$8;)V
    .locals 0

    .line 2695
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$51$8$1;->this$2:Lcom/termux/app/ux/UxBrowserPage$51$8;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onOk([Ljava/lang/String;)V
    .locals 4

    .line 2697
    const-string v0, ""

    if-eqz p1, :cond_0

    array-length v1, p1

    if-lez v1, :cond_0

    const/4 v1, 0x0

    aget-object v2, p1, v1

    if-eqz v2, :cond_0

    aget-object v1, p1, v1

    goto :goto_0

    :cond_0
    move-object v1, v0

    .line 2698
    :goto_0
    if-eqz p1, :cond_1

    array-length v2, p1

    const/4 v3, 0x1

    if-le v2, v3, :cond_1

    aget-object v2, p1, v3

    if-eqz v2, :cond_1

    aget-object v0, p1, v3

    .line 2699
    :cond_1
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$51$8$1;->this$2:Lcom/termux/app/ux/UxBrowserPage$51$8;

    iget-object p1, p1, Lcom/termux/app/ux/UxBrowserPage$51$8;->val$res:Lorg/mozilla/geckoview/GeckoResult;

    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage$51$8$1;->this$2:Lcom/termux/app/ux/UxBrowserPage$51$8;

    iget-object v2, v2, Lcom/termux/app/ux/UxBrowserPage$51$8;->val$prompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AuthPrompt;

    invoke-virtual {v2, v1, v0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AuthPrompt;->confirm(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxBrowserPage;->access$4800(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;)V

    .line 2700
    return-void
.end method
