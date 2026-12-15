.class Lcom/termux/app/ux/UxBrowserPage$51$2;
.super Ljava/lang/Object;
.source "UxBrowserPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxBrowserPage$51;->onButtonPrompt(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ButtonPrompt;)Lorg/mozilla/geckoview/GeckoResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/termux/app/ux/UxBrowserPage$51;

.field final synthetic val$prompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ButtonPrompt;

.field final synthetic val$res:Lorg/mozilla/geckoview/GeckoResult;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxBrowserPage$51;Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ButtonPrompt;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2428
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$51$2;->this$1:Lcom/termux/app/ux/UxBrowserPage$51;

    iput-object p2, p0, Lcom/termux/app/ux/UxBrowserPage$51$2;->val$res:Lorg/mozilla/geckoview/GeckoResult;

    iput-object p3, p0, Lcom/termux/app/ux/UxBrowserPage$51$2;->val$prompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ButtonPrompt;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 2431
    :try_start_0
    new-instance v0, Lcom/termux/app/ux/UxDialog$Opts;

    invoke-direct {v0}, Lcom/termux/app/ux/UxDialog$Opts;-><init>()V

    .line 2432
    const-string v1, "\u786e\u5b9a"

    iput-object v1, v0, Lcom/termux/app/ux/UxDialog$Opts;->positive:Ljava/lang/String;

    .line 2433
    const-string v1, "\u53d6\u6d88"

    iput-object v1, v0, Lcom/termux/app/ux/UxDialog$Opts;->negative:Ljava/lang/String;

    .line 2434
    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$51$2$1;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxBrowserPage$51$2$1;-><init>(Lcom/termux/app/ux/UxBrowserPage$51$2;)V

    iput-object v1, v0, Lcom/termux/app/ux/UxDialog$Opts;->onPositive:Landroid/content/DialogInterface$OnClickListener;

    .line 2439
    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$51$2$2;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxBrowserPage$51$2$2;-><init>(Lcom/termux/app/ux/UxBrowserPage$51$2;)V

    iput-object v1, v0, Lcom/termux/app/ux/UxDialog$Opts;->onNegative:Landroid/content/DialogInterface$OnClickListener;

    .line 2444
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage$51$2;->this$1:Lcom/termux/app/ux/UxBrowserPage$51;

    iget-object v1, v1, Lcom/termux/app/ux/UxBrowserPage$51;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    iget-object v1, v1, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage$51$2;->this$1:Lcom/termux/app/ux/UxBrowserPage$51;

    iget-object v2, v2, Lcom/termux/app/ux/UxBrowserPage$51;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage$51$2;->val$prompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ButtonPrompt;

    iget-object v3, v3, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ButtonPrompt;->title:Ljava/lang/String;

    .line 2445
    invoke-static {v2, v3}, Lcom/termux/app/ux/UxBrowserPage;->access$4900(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage$51$2;->val$prompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ButtonPrompt;

    iget-object v3, v3, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ButtonPrompt;->message:Ljava/lang/String;

    .line 2444
    invoke-static {v1, v2, v3, v0}, Lcom/termux/app/ux/UxDialog;->message(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lcom/termux/app/ux/UxDialog$Opts;)Landroid/app/Dialog;

    move-result-object v0

    .line 2446
    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$51$2$3;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxBrowserPage$51$2$3;-><init>(Lcom/termux/app/ux/UxBrowserPage$51$2;)V

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2453
    goto :goto_0

    .line 2451
    :catchall_0
    move-exception v0

    .line 2452
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$51$2;->val$res:Lorg/mozilla/geckoview/GeckoResult;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage$51$2;->val$prompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ButtonPrompt;

    invoke-virtual {v1}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ButtonPrompt;->dismiss()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxBrowserPage;->access$4800(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;)V

    .line 2454
    :goto_0
    return-void
.end method
