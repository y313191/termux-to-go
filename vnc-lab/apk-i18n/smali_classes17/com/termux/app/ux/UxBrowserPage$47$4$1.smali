.class Lcom/termux/app/ux/UxBrowserPage$47$4$1;
.super Ljava/lang/Object;
.source "UxBrowserPage.java"

# interfaces
.implements Lcom/termux/app/ux/UxDialog$MultiClick;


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

    .line 2176
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$47$4$1;->this$2:Lcom/termux/app/ux/UxBrowserPage$47$4;

    iput-object p2, p0, Lcom/termux/app/ux/UxBrowserPage$47$4$1;->val$choices:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onOk([I)V
    .locals 4

    .line 2178
    array-length v0, p1

    new-array v0, v0, [Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt$Choice;

    .line 2180
    const/4 v1, 0x0

    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_0

    .line 2181
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage$47$4$1;->val$choices:Ljava/util/List;

    aget v3, p1, v1

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt$Choice;

    aput-object v2, v0, v1

    .line 2180
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 2183
    :cond_0
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$47$4$1;->this$2:Lcom/termux/app/ux/UxBrowserPage$47$4;

    iget-object p1, p1, Lcom/termux/app/ux/UxBrowserPage$47$4;->val$res:Lorg/mozilla/geckoview/GeckoResult;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage$47$4$1;->this$2:Lcom/termux/app/ux/UxBrowserPage$47$4;

    iget-object v1, v1, Lcom/termux/app/ux/UxBrowserPage$47$4;->val$prompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt;

    invoke-virtual {v1, v0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt;->confirm([Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt$Choice;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxBrowserPage;->access$4000(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;)V

    .line 2184
    return-void
.end method
