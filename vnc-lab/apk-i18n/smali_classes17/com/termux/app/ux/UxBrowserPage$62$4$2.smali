.class Lcom/termux/app/ux/UxBrowserPage$62$4$2;
.super Ljava/lang/Object;
.source "UxBrowserPage.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxBrowserPage$62$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/termux/app/ux/UxBrowserPage$62$4;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxBrowserPage$62$4;)V
    .locals 0

    .line 3265
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$62$4$2;->this$2:Lcom/termux/app/ux/UxBrowserPage$62$4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 3267
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$62$4$2;->this$2:Lcom/termux/app/ux/UxBrowserPage$62$4;

    iget-object p1, p1, Lcom/termux/app/ux/UxBrowserPage$62$4;->val$res:Lorg/mozilla/geckoview/GeckoResult;

    iget-object p2, p0, Lcom/termux/app/ux/UxBrowserPage$62$4$2;->this$2:Lcom/termux/app/ux/UxBrowserPage$62$4;

    iget-object p2, p2, Lcom/termux/app/ux/UxBrowserPage$62$4;->val$prompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt;

    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt;->dismiss()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxBrowserPage;->access$6400(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;)V

    .line 3268
    return-void
.end method
