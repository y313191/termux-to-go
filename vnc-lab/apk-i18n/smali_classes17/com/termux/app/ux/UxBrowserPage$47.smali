.class Lcom/termux/app/ux/UxBrowserPage$47;
.super Ljava/lang/Object;
.source "UxBrowserPage.java"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/termux/app/ux/UxBrowserPage;->bindPromptDelegate()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/termux/app/ux/UxBrowserPage;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 2048
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage$47;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAlertPrompt(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AlertPrompt;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSession;",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AlertPrompt;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;",
            ">;"
        }
    .end annotation

    .line 2053
    new-instance p1, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {p1}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 2054
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$47;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    iget-object v0, v0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$47$1;

    invoke-direct {v1, p0, p1, p2}, Lcom/termux/app/ux/UxBrowserPage$47$1;-><init>(Lcom/termux/app/ux/UxBrowserPage$47;Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AlertPrompt;)V

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxShellActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2077
    return-object p1
.end method

.method public onAuthPrompt(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AuthPrompt;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSession;",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AuthPrompt;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;",
            ">;"
        }
    .end annotation

    .line 2325
    new-instance p1, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {p1}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 2326
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$47;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    iget-object v0, v0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$47$8;

    invoke-direct {v1, p0, p2, p1}, Lcom/termux/app/ux/UxBrowserPage$47$8;-><init>(Lcom/termux/app/ux/UxBrowserPage$47;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AuthPrompt;Lorg/mozilla/geckoview/GeckoResult;)V

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxShellActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2352
    return-object p1
.end method

.method public onBeforeUnloadPrompt(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BeforeUnloadPrompt;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSession;",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BeforeUnloadPrompt;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;",
            ">;"
        }
    .end annotation

    .line 2220
    new-instance p1, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {p1}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 2221
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$47;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    iget-object v0, v0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$47$5;

    invoke-direct {v1, p0, p1, p2}, Lcom/termux/app/ux/UxBrowserPage$47$5;-><init>(Lcom/termux/app/ux/UxBrowserPage$47;Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BeforeUnloadPrompt;)V

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxShellActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2249
    return-object p1
.end method

.method public onButtonPrompt(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ButtonPrompt;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSession;",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ButtonPrompt;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;",
            ">;"
        }
    .end annotation

    .line 2083
    new-instance p1, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {p1}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 2084
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$47;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    iget-object v0, v0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$47$2;

    invoke-direct {v1, p0, p1, p2}, Lcom/termux/app/ux/UxBrowserPage$47$2;-><init>(Lcom/termux/app/ux/UxBrowserPage$47;Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ButtonPrompt;)V

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxShellActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2112
    return-object p1
.end method

.method public onChoicePrompt(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSession;",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;",
            ">;"
        }
    .end annotation

    .line 2149
    new-instance p1, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {p1}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 2150
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$47;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    iget-object v0, v0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$47$4;

    invoke-direct {v1, p0, p2, p1}, Lcom/termux/app/ux/UxBrowserPage$47$4;-><init>(Lcom/termux/app/ux/UxBrowserPage$47;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt;Lorg/mozilla/geckoview/GeckoResult;)V

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxShellActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2214
    return-object p1
.end method

.method public onFilePrompt(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSession;",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;",
            ">;"
        }
    .end annotation

    .line 2358
    new-instance p1, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {p1}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 2359
    iget v0, p2, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;->type:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    .line 2360
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;->dismiss()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxBrowserPage;->access$4000(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;)V

    .line 2361
    return-object p1

    .line 2363
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 2364
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 2365
    const-string v1, "*/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 2366
    iget v1, p2, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;->type:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-ne v1, v2, :cond_1

    .line 2367
    const-string v1, "android.intent.extra.ALLOW_MULTIPLE"

    invoke-virtual {v0, v1, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 2369
    :cond_1
    iget-object v1, p2, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;->mimeTypes:[Ljava/lang/String;

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    iget-object v1, p2, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;->mimeTypes:[Ljava/lang/String;

    array-length v1, v1

    if-lez v1, :cond_3

    .line 2370
    iget-object v1, p2, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;->mimeTypes:[Ljava/lang/String;

    array-length v1, v1

    if-ne v1, v3, :cond_2

    iget-object v1, p2, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;->mimeTypes:[Ljava/lang/String;

    aget-object v1, v1, v2

    if-eqz v1, :cond_2

    const-string v1, "*/*"

    iget-object v3, p2, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;->mimeTypes:[Ljava/lang/String;

    aget-object v3, v3, v2

    .line 2371
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 2372
    iget-object v1, p2, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;->mimeTypes:[Ljava/lang/String;

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 2374
    :cond_2
    const-string v1, "android.intent.extra.MIME_TYPES"

    iget-object v3, p2, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;->mimeTypes:[Ljava/lang/String;

    invoke-virtual {v0, v1, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    .line 2378
    :cond_3
    const-class v1, Lcom/termux/app/ux/UxBrowserPage;

    monitor-enter v1

    .line 2379
    :try_start_0
    invoke-static {}, Lcom/termux/app/ux/UxBrowserPage;->access$4200()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v3

    .line 2380
    invoke-static {}, Lcom/termux/app/ux/UxBrowserPage;->access$4300()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;

    move-result-object v4

    .line 2381
    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->access$4202(Lorg/mozilla/geckoview/GeckoResult;)Lorg/mozilla/geckoview/GeckoResult;

    .line 2382
    invoke-static {p2}, Lcom/termux/app/ux/UxBrowserPage;->access$4302(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;

    .line 2383
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 2384
    if-eqz v3, :cond_4

    if-eqz v4, :cond_4

    .line 2385
    invoke-virtual {v4}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;->dismiss()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object v1

    invoke-static {v3, v1}, Lcom/termux/app/ux/UxBrowserPage;->access$4000(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;)V

    .line 2388
    :cond_4
    :try_start_1
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage$47;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    iget-object v1, v1, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const/16 v3, 0x5650

    invoke-virtual {v1, v0, v3}, Lcom/termux/app/ux/UxShellActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2398
    goto :goto_0

    .line 2389
    :catchall_0
    move-exception v0

    .line 2390
    const-class v0, Lcom/termux/app/ux/UxBrowserPage;

    monitor-enter v0

    .line 2391
    :try_start_2
    invoke-static {}, Lcom/termux/app/ux/UxBrowserPage;->access$4200()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v1

    if-ne v1, p1, :cond_5

    .line 2392
    const/4 v1, 0x0

    invoke-static {v1}, Lcom/termux/app/ux/UxBrowserPage;->access$4202(Lorg/mozilla/geckoview/GeckoResult;)Lorg/mozilla/geckoview/GeckoResult;

    .line 2393
    invoke-static {v1}, Lcom/termux/app/ux/UxBrowserPage;->access$4302(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;

    .line 2395
    :cond_5
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 2396
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$47;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    iget-object v0, v0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "\u65e0\u6cd5\u6253\u5f00\u6587\u4ef6\u9009\u62e9\u5668"

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 2397
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;->dismiss()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxBrowserPage;->access$4000(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;)V

    .line 2399
    :goto_0
    return-object p1

    .line 2395
    :catchall_1
    move-exception p1

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p1

    .line 2383
    :catchall_2
    move-exception p1

    :try_start_4
    monitor-exit v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    throw p1
.end method

.method public onPopupPrompt(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PopupPrompt;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSession;",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PopupPrompt;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;",
            ">;"
        }
    .end annotation

    .line 2290
    new-instance p1, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {p1}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 2291
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$47;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    iget-object v0, v0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$47$7;

    invoke-direct {v1, p0, p1, p2}, Lcom/termux/app/ux/UxBrowserPage$47$7;-><init>(Lcom/termux/app/ux/UxBrowserPage$47;Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PopupPrompt;)V

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxShellActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2319
    return-object p1
.end method

.method public onRepostConfirmPrompt(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$RepostConfirmPrompt;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSession;",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$RepostConfirmPrompt;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;",
            ">;"
        }
    .end annotation

    .line 2255
    new-instance p1, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {p1}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 2256
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$47;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    iget-object v0, v0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$47$6;

    invoke-direct {v1, p0, p1, p2}, Lcom/termux/app/ux/UxBrowserPage$47$6;-><init>(Lcom/termux/app/ux/UxBrowserPage$47;Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$RepostConfirmPrompt;)V

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxShellActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2284
    return-object p1
.end method

.method public onTextPrompt(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$TextPrompt;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSession;",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$TextPrompt;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;",
            ">;"
        }
    .end annotation

    .line 2118
    new-instance p1, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {p1}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 2119
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage$47;->this$0:Lcom/termux/app/ux/UxBrowserPage;

    iget-object v0, v0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$47$3;

    invoke-direct {v1, p0, p2, p1}, Lcom/termux/app/ux/UxBrowserPage$47$3;-><init>(Lcom/termux/app/ux/UxBrowserPage$47;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$TextPrompt;Lorg/mozilla/geckoview/GeckoResult;)V

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxShellActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2143
    return-object p1
.end method
