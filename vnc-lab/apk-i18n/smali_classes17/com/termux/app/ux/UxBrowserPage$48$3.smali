.class Lcom/termux/app/ux/UxBrowserPage$48$3;
.super Ljava/lang/Object;
.source "UxBrowserPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxBrowserPage$48;->onTextPrompt(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$TextPrompt;)Lorg/mozilla/geckoview/GeckoResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/termux/app/ux/UxBrowserPage$48;

.field final synthetic val$prompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$TextPrompt;

.field final synthetic val$res:Lorg/mozilla/geckoview/GeckoResult;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxBrowserPage$48;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$TextPrompt;Lorg/mozilla/geckoview/GeckoResult;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2127
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$48$3;->this$1:Lcom/termux/app/ux/UxBrowserPage$48;

    iput-object p2, p0, Lcom/termux/app/ux/UxBrowserPage$48$3;->val$prompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$TextPrompt;

    iput-object p3, p0, Lcom/termux/app/ux/UxBrowserPage$48$3;->val$res:Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 13

    .line 2130
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$48$3;->val$prompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$TextPrompt;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$TextPrompt;->defaultValue:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v1, ""

    if-nez v0, :cond_0

    move-object v0, v1

    goto :goto_0

    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$48$3;->val$prompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$TextPrompt;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$TextPrompt;->defaultValue:Ljava/lang/String;

    .line 2131
    :goto_0
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage$48$3;->this$1:Lcom/termux/app/ux/UxBrowserPage$48;

    iget-object v2, v2, Lcom/termux/app/ux/UxBrowserPage$48;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    iget-object v3, v2, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage$48$3;->this$1:Lcom/termux/app/ux/UxBrowserPage$48;

    iget-object v2, v2, Lcom/termux/app/ux/UxBrowserPage$48;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    iget-object v4, p0, Lcom/termux/app/ux/UxBrowserPage$48$3;->val$prompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$TextPrompt;

    iget-object v4, v4, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$TextPrompt;->title:Ljava/lang/String;

    invoke-static {v2, v4}, Lcom/termux/app/ux/UxBrowserPage;->access$4100(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage$48$3;->val$prompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$TextPrompt;

    iget-object v5, v2, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$TextPrompt;->message:Ljava/lang/String;

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v6

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v7

    const/4 v0, 0x1

    new-array v8, v0, [Z

    const/4 v0, 0x0

    aput-boolean v0, v8, v0

    const-string v9, "\u786e\u5b9a"

    const-string v10, "\u53d6\u6d88"

    new-instance v11, Lcom/termux/app/ux/UxBrowserPage$48$3$1;

    invoke-direct {v11, p0}, Lcom/termux/app/ux/UxBrowserPage$48$3$1;-><init>(Lcom/termux/app/ux/UxBrowserPage$48$3;)V

    new-instance v12, Lcom/termux/app/ux/UxBrowserPage$48$3$2;

    invoke-direct {v12, p0}, Lcom/termux/app/ux/UxBrowserPage$48$3$2;-><init>(Lcom/termux/app/ux/UxBrowserPage$48$3;)V

    invoke-static/range {v3 .. v12}, Lcom/termux/app/ux/UxDialog;->inputs(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[ZLjava/lang/String;Ljava/lang/String;Lcom/termux/app/ux/UxDialog$InputsClick;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2148
    goto :goto_1

    .line 2146
    :catchall_0
    move-exception v0

    .line 2147
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$48$3;->val$res:Lorg/mozilla/geckoview/GeckoResult;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage$48$3;->val$prompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$TextPrompt;

    invoke-virtual {v1}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$TextPrompt;->dismiss()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxBrowserPage;->access$4000(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;)V

    .line 2149
    :goto_1
    return-void
.end method
