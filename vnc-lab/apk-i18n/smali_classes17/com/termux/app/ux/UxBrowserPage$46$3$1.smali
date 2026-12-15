.class Lcom/termux/app/ux/UxBrowserPage$46$3$1;
.super Ljava/lang/Object;
.source "UxBrowserPage.java"

# interfaces
.implements Lcom/termux/app/ux/UxDialog$InputsClick;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxBrowserPage$46$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/termux/app/ux/UxBrowserPage$46$3;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxBrowserPage$46$3;)V
    .locals 0

    .line 2096
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$46$3$1;->this$2:Lcom/termux/app/ux/UxBrowserPage$46$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onOk([Ljava/lang/String;)V
    .locals 4

    .line 2098
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$46$3$1;->this$2:Lcom/termux/app/ux/UxBrowserPage$46$3;

    iget-object v0, v0, Lcom/termux/app/ux/UxBrowserPage$46$3;->val$res:Lorg/mozilla/geckoview/GeckoResult;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage$46$3$1;->this$2:Lcom/termux/app/ux/UxBrowserPage$46$3;

    iget-object v1, v1, Lcom/termux/app/ux/UxBrowserPage$46$3;->val$prompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$TextPrompt;

    .line 2099
    if-eqz p1, :cond_0

    array-length v2, p1

    if-lez v2, :cond_0

    const/4 v2, 0x0

    aget-object v3, p1, v2

    if-eqz v3, :cond_0

    .line 2100
    aget-object p1, p1, v2

    goto :goto_0

    :cond_0
    const-string p1, ""

    .line 2098
    :goto_0
    invoke-virtual {v1, p1}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$TextPrompt;->confirm(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/termux/app/ux/UxBrowserPage;->access$4000(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;)V

    .line 2101
    return-void
.end method
