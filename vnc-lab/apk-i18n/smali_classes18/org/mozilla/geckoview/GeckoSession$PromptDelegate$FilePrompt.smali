.class public Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;
.super Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;
.source "GeckoSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "FilePrompt"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt$Type;,
        Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt$Capture;,
        Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt$CaptureType;,
        Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt$FileType;
    }
.end annotation


# instance fields
.field public final capture:I

.field public final mimeTypes:[Ljava/lang/String;

.field public final type:I


# direct methods
.method protected constructor <init>(Ljava/lang/String;Ljava/lang/String;II[Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;)V
    .locals 1

    .line 6342
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, p6, v0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt-IA;)V

    .line 6343
    iput p3, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;->type:I

    .line 6344
    iput p4, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;->capture:I

    .line 6345
    iput-object p5, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;->mimeTypes:[Ljava/lang/String;

    .line 6346
    return-void
.end method

.method private static getFile(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;
    .locals 3

    .line 6407
    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 6408
    return-object v0

    .line 6410
    :cond_0
    const-string v1, "file"

    invoke-virtual {p1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 6411
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 6413
    :cond_1
    const-string v1, "content"

    invoke-virtual {p1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 6414
    invoke-static {p1}, Landroid/provider/DocumentsContract;->isTreeUri(Landroid/net/Uri;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 6415
    invoke-static {p0, p1}, Lorg/mozilla/gecko/util/IntentUtils;->resolveTreeUri(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 6417
    :cond_2
    invoke-static {p0, p1}, Landroid/provider/DocumentsContract;->isDocumentUri(Landroid/content/Context;Landroid/net/Uri;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 6418
    invoke-static {p0, p1}, Lorg/mozilla/gecko/util/IntentUtils;->resolveDocumentUri(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 6420
    :cond_3
    invoke-static {p0, p1}, Lorg/mozilla/gecko/util/IntentUtils;->resolveContentUri(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 6422
    :cond_4
    return-object v0
.end method

.method static synthetic lambda$confirm$0(Lorg/mozilla/gecko/util/IntentUtils$ContentMetaData;)Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 0

    .line 6394
    invoke-virtual {p0}, Lorg/mozilla/gecko/util/IntentUtils$ContentMetaData;->toGeckoBundle()Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$confirm$1(I)[Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 0

    .line 6395
    new-array p0, p0, [Lorg/mozilla/gecko/util/GeckoBundle;

    return-object p0
.end method


# virtual methods
.method public confirm(Landroid/content/Context;Landroid/net/Uri;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;
    .locals 0

    .line 6359
    filled-new-array {p2}, [Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;->confirm(Landroid/content/Context;[Landroid/net/Uri;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object p1

    return-object p1
.end method

.method public confirm(Landroid/content/Context;[Landroid/net/Uri;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;
    .locals 6

    .line 6373
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;->type:I

    const/4 v1, 0x3

    const/4 v2, 0x1

    if-eq v2, v0, :cond_0

    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;->type:I

    if-ne v1, v0, :cond_1

    :cond_0
    if-eqz p2, :cond_6

    array-length v0, p2

    if-ne v0, v2, :cond_6

    .line 6377
    :cond_1
    const/4 v0, 0x0

    if-eqz p2, :cond_2

    array-length v2, p2

    goto :goto_0

    :cond_2
    move v2, v0

    :goto_0
    new-array v3, v2, [Ljava/lang/String;

    .line 6378
    move v4, v0

    :goto_1
    if-ge v4, v2, :cond_3

    .line 6379
    aget-object v5, p2, v4

    invoke-static {p1, v5}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;->getFile(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v4

    .line 6380
    aget-object v5, v3, v4

    .line 6378
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 6386
    :cond_3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;->ensureResult()Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v2

    const-string v4, "files"

    invoke-virtual {v2, v4, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 6388
    iget v2, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;->type:I

    if-ne v1, v2, :cond_5

    aget-object v1, p2, v0

    if-eqz v1, :cond_5

    .line 6389
    new-array v1, v0, [Lorg/mozilla/gecko/util/GeckoBundle;

    .line 6391
    :try_start_0
    aget-object v2, p2, v0

    invoke-static {v2}, Landroid/provider/DocumentsContract;->isTreeUri(Landroid/net/Uri;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 6392
    aget-object p2, p2, v0

    .line 6393
    invoke-static {p1, p2}, Lorg/mozilla/gecko/util/IntentUtils;->traverseTreeUri(Landroid/content/Context;Landroid/net/Uri;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/ArrayList;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt$$ExternalSyntheticLambda0;

    invoke-direct {p2}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt$$ExternalSyntheticLambda0;-><init>()V

    .line 6394
    invoke-interface {p1, p2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt$$ExternalSyntheticLambda1;

    invoke-direct {p2}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt$$ExternalSyntheticLambda1;-><init>()V

    .line 6395
    invoke-interface {p1, p2}, Ljava/util/stream/Stream;->toArray(Ljava/util/function/IntFunction;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lorg/mozilla/gecko/util/GeckoBundle;
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, p1

    .line 6399
    :cond_4
    goto :goto_2

    .line 6397
    :catch_0
    move-exception p1

    .line 6398
    const-string p2, "GeckoSession"

    const-string v0, "Cannot traverse child directories"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 6400
    :goto_2
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;->ensureResult()Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    const-string p2, "filesInWebKitDirectory"

    invoke-virtual {p1, p2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->putBundleArray(Ljava/lang/String;[Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 6403
    :cond_5
    invoke-super {p0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->confirm()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object p1

    return-object p1

    .line 6374
    :cond_6
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method
