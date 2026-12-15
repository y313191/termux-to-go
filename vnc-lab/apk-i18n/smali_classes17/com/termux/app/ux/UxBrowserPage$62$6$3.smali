.class Lcom/termux/app/ux/UxBrowserPage$62$6$3;
.super Ljava/lang/Object;
.source "UxBrowserPage.java"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxBrowserPage$62$6;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/termux/app/ux/UxBrowserPage$62$6;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxBrowserPage$62$6;)V
    .locals 0

    .line 3353
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$62$6$3;->this$2:Lcom/termux/app/ux/UxBrowserPage$62$6;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 2

    .line 3355
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$62$6$3;->this$2:Lcom/termux/app/ux/UxBrowserPage$62$6;

    iget-object p1, p1, Lcom/termux/app/ux/UxBrowserPage$62$6;->val$res:Lorg/mozilla/geckoview/GeckoResult;

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$62$6$3;->this$2:Lcom/termux/app/ux/UxBrowserPage$62$6;

    iget-object v0, v0, Lcom/termux/app/ux/UxBrowserPage$62$6;->val$prompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$RepostConfirmPrompt;

    sget-object v1, Lorg/mozilla/geckoview/AllowOrDeny;->DENY:Lorg/mozilla/geckoview/AllowOrDeny;

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$RepostConfirmPrompt;->confirm(Lorg/mozilla/geckoview/AllowOrDeny;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxBrowserPage;->access$6400(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;)V

    .line 3356
    return-void
.end method
