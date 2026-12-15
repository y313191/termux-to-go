.class Lcom/termux/app/ux/UxBrowserPage$60$8;
.super Ljava/lang/Object;
.source "UxBrowserPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxBrowserPage$60;->onAuthPrompt(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AuthPrompt;)Lorg/mozilla/geckoview/GeckoResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/termux/app/ux/UxBrowserPage$60;

.field final synthetic val$prompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AuthPrompt;

.field final synthetic val$res:Lorg/mozilla/geckoview/GeckoResult;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxBrowserPage$60;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AuthPrompt;Lorg/mozilla/geckoview/GeckoResult;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3284
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$60$8;->this$1:Lcom/termux/app/ux/UxBrowserPage$60;

    iput-object p2, p0, Lcom/termux/app/ux/UxBrowserPage$60$8;->val$prompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AuthPrompt;

    iput-object p3, p0, Lcom/termux/app/ux/UxBrowserPage$60$8;->val$res:Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 13

    .line 3288
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$60$8;->val$prompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AuthPrompt;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AuthPrompt;->authOptions:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AuthPrompt$AuthOptions;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v1, ""

    if-eqz v0, :cond_0

    :try_start_1
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$60$8;->val$prompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AuthPrompt;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AuthPrompt;->authOptions:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AuthPrompt$AuthOptions;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AuthPrompt$AuthOptions;->username:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 3289
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$60$8;->val$prompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AuthPrompt;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AuthPrompt;->authOptions:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AuthPrompt$AuthOptions;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AuthPrompt$AuthOptions;->username:Ljava/lang/String;

    goto :goto_0

    :cond_0
    move-object v0, v1

    .line 3290
    :goto_0
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage$60$8;->this$1:Lcom/termux/app/ux/UxBrowserPage$60;

    iget-object v2, v2, Lcom/termux/app/ux/UxBrowserPage$60;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    iget-object v3, v2, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage$60$8;->this$1:Lcom/termux/app/ux/UxBrowserPage$60;

    iget-object v2, v2, Lcom/termux/app/ux/UxBrowserPage$60;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    iget-object v4, p0, Lcom/termux/app/ux/UxBrowserPage$60$8;->val$prompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AuthPrompt;

    iget-object v4, v4, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AuthPrompt;->title:Ljava/lang/String;

    invoke-static {v2, v4}, Lcom/termux/app/ux/UxBrowserPage;->access$6300(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage$60$8;->val$prompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AuthPrompt;

    iget-object v5, v2, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AuthPrompt;->message:Ljava/lang/String;

    const-string v2, "\u7528\u6237\u540d"

    const-string v6, "\u5bc6\u7801"

    filled-new-array {v2, v6}, [Ljava/lang/String;

    move-result-object v6

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v7

    const/4 v0, 0x2

    new-array v8, v0, [Z

    fill-array-data v8, :array_0

    const-string v9, "\u767b\u5f55"

    const-string v10, "\u53d6\u6d88"

    new-instance v11, Lcom/termux/app/ux/UxBrowserPage$60$8$1;

    invoke-direct {v11, p0}, Lcom/termux/app/ux/UxBrowserPage$60$8$1;-><init>(Lcom/termux/app/ux/UxBrowserPage$60$8;)V

    new-instance v12, Lcom/termux/app/ux/UxBrowserPage$60$8$2;

    invoke-direct {v12, p0}, Lcom/termux/app/ux/UxBrowserPage$60$8$2;-><init>(Lcom/termux/app/ux/UxBrowserPage$60$8;)V

    invoke-static/range {v3 .. v12}, Lcom/termux/app/ux/UxDialog;->inputs(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[ZLjava/lang/String;Ljava/lang/String;Lcom/termux/app/ux/UxDialog$InputsClick;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 3307
    goto :goto_1

    .line 3305
    :catchall_0
    move-exception v0

    .line 3306
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$60$8;->val$res:Lorg/mozilla/geckoview/GeckoResult;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage$60$8;->val$prompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AuthPrompt;

    invoke-virtual {v1}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AuthPrompt;->dismiss()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxBrowserPage;->access$6200(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;)V

    .line 3308
    :goto_1
    return-void

    nop

    :array_0
    .array-data 1
        0x0t
        0x1t
    .end array-data
.end method
