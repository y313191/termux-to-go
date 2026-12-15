.class Lcom/termux/app/ux/UxBrowserPage$51$7;
.super Ljava/lang/Object;
.source "UxBrowserPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxBrowserPage$51;->onPopupPrompt(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PopupPrompt;)Lorg/mozilla/geckoview/GeckoResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/termux/app/ux/UxBrowserPage$51;

.field final synthetic val$prompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PopupPrompt;

.field final synthetic val$res:Lorg/mozilla/geckoview/GeckoResult;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxBrowserPage$51;Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PopupPrompt;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2635
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$51$7;->this$1:Lcom/termux/app/ux/UxBrowserPage$51;

    iput-object p2, p0, Lcom/termux/app/ux/UxBrowserPage$51$7;->val$res:Lorg/mozilla/geckoview/GeckoResult;

    iput-object p3, p0, Lcom/termux/app/ux/UxBrowserPage$51$7;->val$prompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PopupPrompt;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 2638
    :try_start_0
    new-instance v0, Lcom/termux/app/ux/UxDialog$Opts;

    invoke-direct {v0}, Lcom/termux/app/ux/UxDialog$Opts;-><init>()V

    .line 2639
    const-string v1, "\u5141\u8bb8"

    iput-object v1, v0, Lcom/termux/app/ux/UxDialog$Opts;->positive:Ljava/lang/String;

    .line 2640
    const-string v1, "\u7981\u6b62"

    iput-object v1, v0, Lcom/termux/app/ux/UxDialog$Opts;->negative:Ljava/lang/String;

    .line 2641
    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$51$7$1;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxBrowserPage$51$7$1;-><init>(Lcom/termux/app/ux/UxBrowserPage$51$7;)V

    iput-object v1, v0, Lcom/termux/app/ux/UxDialog$Opts;->onPositive:Landroid/content/DialogInterface$OnClickListener;

    .line 2646
    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$51$7$2;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxBrowserPage$51$7$2;-><init>(Lcom/termux/app/ux/UxBrowserPage$51$7;)V

    iput-object v1, v0, Lcom/termux/app/ux/UxDialog$Opts;->onNegative:Landroid/content/DialogInterface$OnClickListener;

    .line 2651
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage$51$7;->this$1:Lcom/termux/app/ux/UxBrowserPage$51;

    iget-object v1, v1, Lcom/termux/app/ux/UxBrowserPage$51;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    iget-object v1, v1, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v2, "\u5141\u8bb8\u6253\u5f00\u5f39\u7a97\uff1f"

    .line 2652
    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage$51$7;->val$prompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PopupPrompt;

    iget-object v3, v3, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PopupPrompt;->targetUri:Ljava/lang/String;

    if-nez v3, :cond_0

    const-string v3, ""

    goto :goto_0

    :cond_0
    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage$51$7;->val$prompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PopupPrompt;

    iget-object v3, v3, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PopupPrompt;->targetUri:Ljava/lang/String;

    .line 2651
    :goto_0
    invoke-static {v1, v2, v3, v0}, Lcom/termux/app/ux/UxDialog;->message(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lcom/termux/app/ux/UxDialog$Opts;)Landroid/app/Dialog;

    move-result-object v0

    .line 2653
    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$51$7$3;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxBrowserPage$51$7$3;-><init>(Lcom/termux/app/ux/UxBrowserPage$51$7;)V

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2660
    goto :goto_1

    .line 2658
    :catchall_0
    move-exception v0

    .line 2659
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$51$7;->val$res:Lorg/mozilla/geckoview/GeckoResult;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage$51$7;->val$prompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PopupPrompt;

    sget-object v2, Lorg/mozilla/geckoview/AllowOrDeny;->DENY:Lorg/mozilla/geckoview/AllowOrDeny;

    invoke-virtual {v1, v2}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PopupPrompt;->confirm(Lorg/mozilla/geckoview/AllowOrDeny;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxBrowserPage;->access$4800(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;)V

    .line 2661
    :goto_1
    return-void
.end method
