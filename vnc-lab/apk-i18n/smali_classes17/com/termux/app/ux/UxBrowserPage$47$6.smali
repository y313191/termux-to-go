.class Lcom/termux/app/ux/UxBrowserPage$47$6;
.super Ljava/lang/Object;
.source "UxBrowserPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxBrowserPage$47;->onRepostConfirmPrompt(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$RepostConfirmPrompt;)Lorg/mozilla/geckoview/GeckoResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/termux/app/ux/UxBrowserPage$47;

.field final synthetic val$prompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$RepostConfirmPrompt;

.field final synthetic val$res:Lorg/mozilla/geckoview/GeckoResult;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxBrowserPage$47;Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$RepostConfirmPrompt;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2256
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$47$6;->this$1:Lcom/termux/app/ux/UxBrowserPage$47;

    iput-object p2, p0, Lcom/termux/app/ux/UxBrowserPage$47$6;->val$res:Lorg/mozilla/geckoview/GeckoResult;

    iput-object p3, p0, Lcom/termux/app/ux/UxBrowserPage$47$6;->val$prompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$RepostConfirmPrompt;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 2259
    :try_start_0
    new-instance v0, Lcom/termux/app/ux/UxDialog$Opts;

    invoke-direct {v0}, Lcom/termux/app/ux/UxDialog$Opts;-><init>()V

    .line 2260
    const-string v1, "\u7ee7\u7eed"

    iput-object v1, v0, Lcom/termux/app/ux/UxDialog$Opts;->positive:Ljava/lang/String;

    .line 2261
    const-string v1, "\u53d6\u6d88"

    iput-object v1, v0, Lcom/termux/app/ux/UxDialog$Opts;->negative:Ljava/lang/String;

    .line 2262
    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$47$6$1;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxBrowserPage$47$6$1;-><init>(Lcom/termux/app/ux/UxBrowserPage$47$6;)V

    iput-object v1, v0, Lcom/termux/app/ux/UxDialog$Opts;->onPositive:Landroid/content/DialogInterface$OnClickListener;

    .line 2267
    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$47$6$2;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxBrowserPage$47$6$2;-><init>(Lcom/termux/app/ux/UxBrowserPage$47$6;)V

    iput-object v1, v0, Lcom/termux/app/ux/UxDialog$Opts;->onNegative:Landroid/content/DialogInterface$OnClickListener;

    .line 2272
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage$47$6;->this$1:Lcom/termux/app/ux/UxBrowserPage$47;

    iget-object v1, v1, Lcom/termux/app/ux/UxBrowserPage$47;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    iget-object v1, v1, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v2, "\u91cd\u65b0\u63d0\u4ea4\u8868\u5355\uff1f"

    const-string v3, "\u5237\u65b0\u9875\u9762\u4f1a\u518d\u6b21\u63d0\u4ea4\u4e4b\u524d\u586b\u5199\u7684\u6570\u636e\uff0c\u662f\u5426\u7ee7\u7eed\uff1f"

    invoke-static {v1, v2, v3, v0}, Lcom/termux/app/ux/UxDialog;->message(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lcom/termux/app/ux/UxDialog$Opts;)Landroid/app/Dialog;

    move-result-object v0

    .line 2274
    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$47$6$3;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxBrowserPage$47$6$3;-><init>(Lcom/termux/app/ux/UxBrowserPage$47$6;)V

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2281
    goto :goto_0

    .line 2279
    :catchall_0
    move-exception v0

    .line 2280
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$47$6;->val$res:Lorg/mozilla/geckoview/GeckoResult;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage$47$6;->val$prompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$RepostConfirmPrompt;

    sget-object v2, Lorg/mozilla/geckoview/AllowOrDeny;->DENY:Lorg/mozilla/geckoview/AllowOrDeny;

    invoke-virtual {v1, v2}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$RepostConfirmPrompt;->confirm(Lorg/mozilla/geckoview/AllowOrDeny;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxBrowserPage;->access$4000(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;)V

    .line 2282
    :goto_0
    return-void
.end method
