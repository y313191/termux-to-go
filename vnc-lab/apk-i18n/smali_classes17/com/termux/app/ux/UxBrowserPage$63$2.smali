.class Lcom/termux/app/ux/UxBrowserPage$63$2;
.super Ljava/lang/Object;
.source "UxBrowserPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxBrowserPage$63;->onButtonPrompt(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ButtonPrompt;)Lorg/mozilla/geckoview/GeckoResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/termux/app/ux/UxBrowserPage$63;

.field final synthetic val$prompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ButtonPrompt;

.field final synthetic val$res:Lorg/mozilla/geckoview/GeckoResult;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxBrowserPage$63;Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ButtonPrompt;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3184
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$63$2;->this$1:Lcom/termux/app/ux/UxBrowserPage$63;

    iput-object p2, p0, Lcom/termux/app/ux/UxBrowserPage$63$2;->val$res:Lorg/mozilla/geckoview/GeckoResult;

    iput-object p3, p0, Lcom/termux/app/ux/UxBrowserPage$63$2;->val$prompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ButtonPrompt;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 3187
    :try_start_0
    new-instance v0, Lcom/termux/app/ux/UxDialog$Opts;

    invoke-direct {v0}, Lcom/termux/app/ux/UxDialog$Opts;-><init>()V

    .line 3188
    const-string v1, "\u786e\u5b9a"

    iput-object v1, v0, Lcom/termux/app/ux/UxDialog$Opts;->positive:Ljava/lang/String;

    .line 3189
    const-string v1, "\u53d6\u6d88"

    iput-object v1, v0, Lcom/termux/app/ux/UxDialog$Opts;->negative:Ljava/lang/String;

    .line 3190
    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$63$2$1;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxBrowserPage$63$2$1;-><init>(Lcom/termux/app/ux/UxBrowserPage$63$2;)V

    iput-object v1, v0, Lcom/termux/app/ux/UxDialog$Opts;->onPositive:Landroid/content/DialogInterface$OnClickListener;

    .line 3195
    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$63$2$2;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxBrowserPage$63$2$2;-><init>(Lcom/termux/app/ux/UxBrowserPage$63$2;)V

    iput-object v1, v0, Lcom/termux/app/ux/UxDialog$Opts;->onNegative:Landroid/content/DialogInterface$OnClickListener;

    .line 3200
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage$63$2;->this$1:Lcom/termux/app/ux/UxBrowserPage$63;

    iget-object v1, v1, Lcom/termux/app/ux/UxBrowserPage$63;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    iget-object v1, v1, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage$63$2;->this$1:Lcom/termux/app/ux/UxBrowserPage$63;

    iget-object v2, v2, Lcom/termux/app/ux/UxBrowserPage$63;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage$63$2;->val$prompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ButtonPrompt;

    iget-object v3, v3, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ButtonPrompt;->title:Ljava/lang/String;

    .line 3201
    invoke-static {v2, v3}, Lcom/termux/app/ux/UxBrowserPage;->access$6500(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage$63$2;->val$prompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ButtonPrompt;

    iget-object v3, v3, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ButtonPrompt;->message:Ljava/lang/String;

    .line 3200
    invoke-static {v1, v2, v3, v0}, Lcom/termux/app/ux/UxDialog;->message(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lcom/termux/app/ux/UxDialog$Opts;)Landroid/app/Dialog;

    move-result-object v0

    .line 3202
    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$63$2$3;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxBrowserPage$63$2$3;-><init>(Lcom/termux/app/ux/UxBrowserPage$63$2;)V

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3209
    goto :goto_0

    .line 3207
    :catchall_0
    move-exception v0

    .line 3208
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$63$2;->val$res:Lorg/mozilla/geckoview/GeckoResult;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage$63$2;->val$prompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ButtonPrompt;

    invoke-virtual {v1}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ButtonPrompt;->dismiss()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxBrowserPage;->access$6400(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;)V

    .line 3210
    :goto_0
    return-void
.end method
