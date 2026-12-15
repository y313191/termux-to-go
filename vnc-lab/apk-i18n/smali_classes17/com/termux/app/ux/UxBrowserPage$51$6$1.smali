.class Lcom/termux/app/ux/UxBrowserPage$51$6$1;
.super Ljava/lang/Object;
.source "UxBrowserPage.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxBrowserPage$51$6;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/termux/app/ux/UxBrowserPage$51$6;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxBrowserPage$51$6;)V
    .locals 0

    .line 2606
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$51$6$1;->this$2:Lcom/termux/app/ux/UxBrowserPage$51$6;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 2608
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$51$6$1;->this$2:Lcom/termux/app/ux/UxBrowserPage$51$6;

    iget-object p1, p1, Lcom/termux/app/ux/UxBrowserPage$51$6;->val$res:Lorg/mozilla/geckoview/GeckoResult;

    iget-object p2, p0, Lcom/termux/app/ux/UxBrowserPage$51$6$1;->this$2:Lcom/termux/app/ux/UxBrowserPage$51$6;

    iget-object p2, p2, Lcom/termux/app/ux/UxBrowserPage$51$6;->val$prompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$RepostConfirmPrompt;

    sget-object v0, Lorg/mozilla/geckoview/AllowOrDeny;->ALLOW:Lorg/mozilla/geckoview/AllowOrDeny;

    invoke-virtual {p2, v0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$RepostConfirmPrompt;->confirm(Lorg/mozilla/geckoview/AllowOrDeny;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxBrowserPage;->access$4800(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;)V

    .line 2609
    return-void
.end method
