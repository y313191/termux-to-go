.class Lcom/termux/app/ux/UxBrowserPage$47$4;
.super Ljava/lang/Object;
.source "UxBrowserPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxBrowserPage$47;->onChoicePrompt(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt;)Lorg/mozilla/geckoview/GeckoResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/termux/app/ux/UxBrowserPage$47;

.field final synthetic val$prompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt;

.field final synthetic val$res:Lorg/mozilla/geckoview/GeckoResult;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxBrowserPage$47;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt;Lorg/mozilla/geckoview/GeckoResult;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2150
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$47$4;->this$1:Lcom/termux/app/ux/UxBrowserPage$47;

    iput-object p2, p0, Lcom/termux/app/ux/UxBrowserPage$47$4;->val$prompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt;

    iput-object p3, p0, Lcom/termux/app/ux/UxBrowserPage$47$4;->val$res:Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 12

    .line 2153
    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2155
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage$47$4;->val$prompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt;

    iget-object v1, v1, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt;->choices:[Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt$Choice;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 2156
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage$47$4;->val$prompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt;

    iget-object v1, v1, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt;->choices:[Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt$Choice;

    array-length v3, v1

    move v4, v2

    :goto_0
    if-ge v4, v3, :cond_1

    aget-object v5, v1, v4

    .line 2157
    if-eqz v5, :cond_0

    iget-boolean v6, v5, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt$Choice;->separator:Z

    if-nez v6, :cond_0

    iget-boolean v6, v5, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt$Choice;->disabled:Z

    if-nez v6, :cond_0

    .line 2158
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2156
    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 2162
    :cond_1
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 2163
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$47$4;->val$res:Lorg/mozilla/geckoview/GeckoResult;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage$47$4;->val$prompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt;

    invoke-virtual {v1}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt;->dismiss()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxBrowserPage;->access$4000(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;)V

    .line 2164
    return-void

    .line 2166
    :cond_2
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage$47$4;->this$1:Lcom/termux/app/ux/UxBrowserPage$47;

    iget-object v1, v1, Lcom/termux/app/ux/UxBrowserPage$47;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage$47$4;->val$prompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt;

    iget-object v3, v3, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt;->title:Ljava/lang/String;

    invoke-static {v1, v3}, Lcom/termux/app/ux/UxBrowserPage;->access$4100(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 2167
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage$47$4;->val$prompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt;

    iget v1, v1, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt;->type:I

    const/4 v3, 0x3

    if-ne v1, v3, :cond_4

    .line 2168
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    new-array v6, v1, [Ljava/lang/String;

    .line 2169
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    new-array v7, v1, [Z

    .line 2170
    nop

    :goto_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-ge v2, v1, :cond_3

    .line 2171
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt$Choice;

    iget-object v1, v1, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt$Choice;->label:Ljava/lang/String;

    aput-object v1, v6, v2

    .line 2172
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt$Choice;

    iget-boolean v1, v1, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt$Choice;->selected:Z

    aput-boolean v1, v7, v2

    .line 2170
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 2174
    :cond_3
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage$47$4;->this$1:Lcom/termux/app/ux/UxBrowserPage$47;

    iget-object v1, v1, Lcom/termux/app/ux/UxBrowserPage$47;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    iget-object v4, v1, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v8, "\u786e\u5b9a"

    const-string v9, "\u53d6\u6d88"

    new-instance v10, Lcom/termux/app/ux/UxBrowserPage$47$4$1;

    invoke-direct {v10, p0, v0}, Lcom/termux/app/ux/UxBrowserPage$47$4$1;-><init>(Lcom/termux/app/ux/UxBrowserPage$47$4;Ljava/util/List;)V

    new-instance v11, Lcom/termux/app/ux/UxBrowserPage$47$4$2;

    invoke-direct {v11, p0}, Lcom/termux/app/ux/UxBrowserPage$47$4$2;-><init>(Lcom/termux/app/ux/UxBrowserPage$47$4;)V

    invoke-static/range {v4 .. v11}, Lcom/termux/app/ux/UxDialog;->multiChoice(Landroid/app/Activity;Ljava/lang/String;[Ljava/lang/String;[ZLjava/lang/String;Ljava/lang/String;Lcom/termux/app/ux/UxDialog$MultiClick;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    .line 2191
    goto :goto_3

    .line 2192
    :cond_4
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    new-array v6, v1, [Ljava/lang/String;

    .line 2193
    nop

    :goto_2
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-ge v2, v1, :cond_5

    .line 2194
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt$Choice;

    iget-object v1, v1, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt$Choice;->label:Ljava/lang/String;

    aput-object v1, v6, v2

    .line 2193
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 2196
    :cond_5
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage$47$4;->this$1:Lcom/termux/app/ux/UxBrowserPage$47;

    iget-object v1, v1, Lcom/termux/app/ux/UxBrowserPage$47;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    iget-object v4, v1, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    new-instance v8, Lcom/termux/app/ux/UxBrowserPage$47$4$3;

    invoke-direct {v8, p0, v0}, Lcom/termux/app/ux/UxBrowserPage$47$4$3;-><init>(Lcom/termux/app/ux/UxBrowserPage$47$4;Ljava/util/List;)V

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v7, 0x0

    const/4 v9, 0x0

    invoke-static/range {v4 .. v11}, Lcom/termux/app/ux/UxDialog;->list(Landroid/app/Activity;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Lcom/termux/app/ux/UxDialog$RowClick;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v0

    .line 2203
    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$47$4$4;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxBrowserPage$47$4$4;-><init>(Lcom/termux/app/ux/UxBrowserPage$47$4;)V

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2211
    :goto_3
    goto :goto_4

    .line 2209
    :catchall_0
    move-exception v0

    .line 2210
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$47$4;->val$res:Lorg/mozilla/geckoview/GeckoResult;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage$47$4;->val$prompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt;

    invoke-virtual {v1}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt;->dismiss()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxBrowserPage;->access$4000(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;)V

    .line 2212
    :goto_4
    return-void
.end method
