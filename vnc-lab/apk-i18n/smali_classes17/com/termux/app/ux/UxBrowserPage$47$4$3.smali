.class Lcom/termux/app/ux/UxBrowserPage$47$4$3;
.super Ljava/lang/Object;
.source "UxBrowserPage.java"

# interfaces
.implements Lcom/termux/app/ux/UxDialog$RowClick;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxBrowserPage$47$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/termux/app/ux/UxBrowserPage$47$4;

.field final synthetic val$choices:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxBrowserPage$47$4;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2197
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$47$4$3;->this$2:Lcom/termux/app/ux/UxBrowserPage$47$4;

    iput-object p2, p0, Lcom/termux/app/ux/UxBrowserPage$47$4$3;->val$choices:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/app/Dialog;I)V
    .locals 2

    .line 2199
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$47$4$3;->this$2:Lcom/termux/app/ux/UxBrowserPage$47$4;

    iget-object p1, p1, Lcom/termux/app/ux/UxBrowserPage$47$4;->val$res:Lorg/mozilla/geckoview/GeckoResult;

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$47$4$3;->this$2:Lcom/termux/app/ux/UxBrowserPage$47$4;

    iget-object v0, v0, Lcom/termux/app/ux/UxBrowserPage$47$4;->val$prompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage$47$4$3;->val$choices:Ljava/util/List;

    .line 2200
    invoke-interface {v1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt$Choice;

    invoke-virtual {v0, p2}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt;->confirm(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt$Choice;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object p2

    .line 2199
    invoke-static {p1, p2}, Lcom/termux/app/ux/UxBrowserPage;->access$4000(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;)V

    .line 2201
    return-void
.end method
