.class public final Lcom/termux/app/ux/UxAskAi;
.super Ljava/lang/Object;
.source "UxAskAi.java"


# static fields
.field private static final BASE:Ljava/lang/String; = "/data/data/com.termux/files/home/.ux-ask-ai"

.field private static final CONT_FILE:Ljava/lang/String; = "/data/data/com.termux/files/home/.ux-ask-ai.cont"

.field private static final DEFAULT_PROMPT:Ljava/lang/String; = "\u89e3\u91ca\u6211\u9644\u52a0\u7684\u8fd9\u6bb5\u5185\u5bb9\uff1b\u5982\u679c\u662f\u4ee3\u7801\uff0c\u8bf4\u660e\u5b83\u7684\u4f5c\u7528\u3001\u5173\u952e\u70b9\u548c\u53ef\u80fd\u7684\u95ee\u9898\u3002\u8bf7\u7528\u4e2d\u6587\u56de\u7b54\u3002"

.field private static final FILES_FILE:Ljava/lang/String; = "/data/data/com.termux/files/home/.ux-ask-ai.files"

.field private static final HOME:Ljava/lang/String; = "/data/data/com.termux/files/home"

.field private static final KEY_CONTINUE:Ljava/lang/String; = "continue_context"

.field private static final KEY_PROMPT:Ljava/lang/String; = "last_prompt"

.field private static final OPENCODE:Ljava/lang/String; = "/data/data/com.termux/files/usr/bin/opencode"

.field private static final OPENCODE_CONFIG:Ljava/lang/String; = "/data/data/com.termux/files/home/.config/opencode/opencode.json"

.field private static final PREFIX:Ljava/lang/String; = "/data/data/com.termux/files/usr"

.field private static final PREFS:Ljava/lang/String; = "ux_ask_ai"

.field private static final PRESETS:[[Ljava/lang/String;

.field private static final PROMPT_FILE:Ljava/lang/String; = "/data/data/com.termux/files/home/.ux-ask-ai.q"

.field private static final SELECTION_FILE:Ljava/lang/String; = "/data/data/com.termux/files/home/.ux-ask-ai.in"

.field private static final TAG:Ljava/lang/String; = "UxAskAi"

.field private static final WRAPPER_ASSET:Ljava/lang/String; = "ux-ask-ai.sh"

.field private static final WRAPPER_FILE:Ljava/lang/String; = "/data/data/com.termux/files/home/.ux-ask-ai.sh"


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 82
    const-string v0, "\u89e3\u91ca"

    const-string v1, "\u89e3\u91ca\u6211\u9644\u52a0\u7684\u8fd9\u6bb5\u5185\u5bb9\uff1b\u5982\u679c\u662f\u4ee3\u7801\uff0c\u8bf4\u660e\u5b83\u7684\u4f5c\u7528\u3001\u5173\u952e\u70b9\u548c\u53ef\u80fd\u7684\u95ee\u9898\u3002\u8bf7\u7528\u4e2d\u6587\u56de\u7b54\u3002"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u627e\u95ee\u9898"

    const-string v2, "\u68c0\u67e5\u6211\u9644\u52a0\u7684\u8fd9\u6bb5\u5185\u5bb9\u6709\u6ca1\u6709 bug\u3001\u8fb9\u754c\u95ee\u9898\u6216\u5b89\u5168\u9690\u60a3\uff0c\u6307\u51fa\u5177\u4f53\u4f4d\u7f6e\u5e76\u7ed9\u51fa\u4fee\u6539\u5efa\u8bae\u3002\u8bf7\u7528\u4e2d\u6587\u56de\u7b54\u3002"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u4f18\u5316"

    const-string v3, "\u4f18\u5316\u6211\u9644\u52a0\u7684\u8fd9\u6bb5\u5185\u5bb9\uff1b\u82e5\u662f\u4ee3\u7801\u8bf7\u7ed9\u51fa\u6539\u5199\u540e\u7684\u5b8c\u6574\u7248\u672c\uff0c\u5e76\u8bf4\u660e\u4f18\u5316\u70b9\u548c\u7406\u7531\u3002\u8bf7\u7528\u4e2d\u6587\u56de\u7b54\u3002"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "\u7ffb\u8bd1"

    const-string v4, "\u628a\u6211\u9644\u52a0\u7684\u8fd9\u6bb5\u5185\u5bb9\u7ffb\u8bd1\u6210\u4e2d\u6587\uff1b\u539f\u6587\u5df2\u7ecf\u662f\u4e2d\u6587\u5c31\u7ffb\u8bd1\u6210\u82f1\u6587\u3002\u53ea\u8f93\u51fa\u8bd1\u6587\u3002"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3

    filled-new-array {v0, v1, v2, v3}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/termux/app/ux/UxAskAi;->PRESETS:[[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 89
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 90
    return-void
.end method

.method static synthetic access$000(Lcom/termux/app/TermuxActivity;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)V
    .locals 0

    .line 51
    invoke-static/range {p0 .. p5}, Lcom/termux/app/ux/UxAskAi;->send(Lcom/termux/app/TermuxActivity;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)V

    return-void
.end method

.method public static ask(Ljava/lang/String;)V
    .locals 4

    .line 93
    invoke-static {}, Lcom/termux/app/TermuxActivity;->getLastInstance()Lcom/termux/app/TermuxActivity;

    move-result-object v0

    .line 94
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ask: activity="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-eqz v0, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " len="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 95
    if-nez p0, :cond_1

    const/4 v2, -0x1

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    :goto_1
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 94
    const-string v2, "UxAskAi"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 96
    if-nez v0, :cond_2

    .line 97
    return-void

    .line 99
    :cond_2
    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 101
    if-eqz p0, :cond_5

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_2

    .line 105
    :cond_3
    new-instance v2, Ljava/io/File;

    const-string v3, "/data/data/com.termux/files/usr/bin/opencode"

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_4

    .line 106
    const-string p0, "\u8fd8\u6ca1\u5b89\u88c5 OpenCode\uff1a\u62c9\u5f00\u4fa7\u8fb9\u680f\u70b9\u4e00\u4e0b\u300c\u5b89\u88c5\u300d"

    invoke-static {v1, p0}, Lcom/termux/app/ux/UxAskAi;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 107
    return-void

    .line 109
    :cond_4
    invoke-static {v0, v1, p0}, Lcom/termux/app/ux/UxAskAi;->showPromptDialog(Lcom/termux/app/TermuxActivity;Landroid/content/Context;Ljava/lang/String;)V

    .line 110
    return-void

    .line 102
    :cond_5
    :goto_2
    const-string p0, "\u6ca1\u6709\u9009\u4e2d\u5185\u5bb9"

    invoke-static {v1, p0}, Lcom/termux/app/ux/UxAskAi;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 103
    return-void
.end method

.method private static continueLast(Landroid/content/Context;)Z
    .locals 3

    .line 463
    const/4 v0, 0x1

    :try_start_0
    const-string v1, "ux_ask_ai"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "continue_context"

    .line 464
    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 463
    return p0

    .line 465
    :catchall_0
    move-exception p0

    .line 466
    return v0
.end method

.method private static dp(Landroid/content/Context;I)I
    .locals 0

    .line 504
    int-to-float p1, p1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    const/high16 p0, 0x3f000000    # 0.5f

    add-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method

.method private static ensureAskAgent()V
    .locals 3

    .line 325
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/data/com.termux/files/home/.config/opencode/opencode.json"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 326
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 328
    invoke-static {v0}, Lcom/termux/app/ux/UxAskAi;->readFile(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    .line 329
    if-eqz v0, :cond_0

    const-string v2, "\"ask\""

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    const-string v2, "\"*\": false"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 330
    :cond_0
    return-void

    .line 333
    :cond_1
    nop

    .line 363
    const-string v0, "{\n  \"$schema\": \"https://opencode.ai/config.json\",\n  \"agent\": {\n    \"ask\": {\n      \"description\": \"\u53ea\u56de\u7b54\u7528\u6237\u95ee\u9898\uff0c\u4e0d\u4f7f\u7528\u4efb\u4f55\u5de5\u5177\uff08\u7ec8\u7aef\u91cc\u9009\u4e2d\u6587\u672c\u63d0\u95ee\u7528\uff09\",\n      \"mode\": \"primary\",\n      \"prompt\": \"\u4f60\u662f\u7ec8\u7aef\u91cc\u7684\u95ee\u7b54\u52a9\u624b\uff0c\u7528\u6237\u4f1a\u7528 --file \u9644\u52a0\u4e00\u6bb5\u6216\u591a\u6bb5\u6750\u6599\u3002\u53ea\u4f9d\u636e\u8fd9\u4e9b\u6750\u6599\u548c\u672c\u4f1a\u8bdd\u4e4b\u524d\u7684\u5bf9\u8bdd\u56de\u7b54\uff1a\u4e0d\u8981\u8bfb\u53d6\u5176\u5b83\u6587\u4ef6\u3001\u4e0d\u8981\u8054\u7f51\u641c\u7d22\u3001\u4e0d\u8981\u6267\u884c\u547d\u4ee4\u3002\u7528\u4e2d\u6587\u76f4\u63a5\u4f5c\u7b54\uff0c\u5148\u7ed9\u7ed3\u8bba\u518d\u89e3\u91ca\uff0c\u4e0d\u8981\u7f57\u5217\u4f60\u7684\u5de5\u4f5c\u8fc7\u7a0b\u3002\",\n      \"tools\": {\n        \"bash\": false,\n        \"read\": false,\n        \"write\": false,\n        \"edit\": false,\n        \"multiedit\": false,\n        \"patch\": false,\n        \"grep\": false,\n        \"glob\": false,\n        \"list\": false,\n        \"webfetch\": false,\n        \"websearch\": false,\n        \"task\": false,\n        \"todowrite\": false,\n        \"todoread\": false,\n        \"lsp\": false,\n        \"skill\": false\n      }\n    }\n  }\n}\n"

    invoke-static {v1, v0}, Lcom/termux/app/ux/UxAskAi;->writeFile(Ljava/lang/String;Ljava/lang/String;)Z

    .line 364
    return-void
.end method

.method private static excerpt(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 493
    const-string v0, "\r"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\n"

    const-string v1, " "

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 494
    :goto_0
    const-string v0, "  "

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 495
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 497
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x78

    if-le v0, v1, :cond_1

    .line 498
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\u2026"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 500
    :cond_1
    return-object p0
.end method

.method private static lastPrompt(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 451
    :try_start_0
    const-string v0, "ux_ask_ai"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 452
    const-string v0, "last_prompt"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 453
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    .line 454
    return-object p0

    .line 457
    :cond_0
    goto :goto_0

    .line 456
    :catchall_0
    move-exception p0

    .line 458
    :goto_0
    const-string p0, "\u89e3\u91ca\u6211\u9644\u52a0\u7684\u8fd9\u6bb5\u5185\u5bb9\uff1b\u5982\u679c\u662f\u4ee3\u7801\uff0c\u8bf4\u660e\u5b83\u7684\u4f5c\u7528\u3001\u5173\u952e\u70b9\u548c\u53ef\u80fd\u7684\u95ee\u9898\u3002\u8bf7\u7528\u4e2d\u6587\u56de\u7b54\u3002"

    return-object p0
.end method

.method private static lineCount(Ljava/lang/String;)I
    .locals 4

    .line 482
    nop

    .line 483
    const/4 v0, 0x1

    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 484
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0xa

    if-ne v2, v3, :cond_0

    .line 485
    add-int/lit8 v0, v0, 0x1

    .line 483
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 488
    :cond_1
    return v0
.end method

.method private static normalizeFiles(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 301
    const-string v0, ""

    if-nez p0, :cond_0

    .line 302
    return-object v0

    .line 304
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 305
    const-string v2, "\r"

    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\n"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 306
    const/4 v0, 0x0

    :goto_0
    array-length v2, p0

    if-ge v0, v2, :cond_2

    .line 307
    aget-object v2, p0, v0

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 308
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 309
    goto :goto_1

    .line 311
    :cond_1
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0xa

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 306
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 313
    :cond_2
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static readAsset(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 368
    nop

    .line 369
    nop

    .line 371
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 372
    :try_start_1
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    .line 373
    const/16 v2, 0x2000

    :try_start_2
    new-array v2, v2, [B

    .line 375
    :goto_0
    invoke-virtual {p0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_0

    .line 376
    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 378
    :cond_0
    new-instance v2, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3

    const-string v4, "UTF-8"

    invoke-direct {v2, v3, v4}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 383
    if-eqz p0, :cond_1

    .line 385
    :try_start_3
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 387
    goto :goto_1

    .line 386
    :catchall_0
    move-exception p0

    .line 389
    :cond_1
    :goto_1
    nop

    .line 391
    :try_start_4
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 393
    goto :goto_2

    .line 392
    :catchall_1
    move-exception p0

    .line 378
    :goto_2
    return-object v2

    .line 379
    :catchall_2
    move-exception v2

    goto :goto_3

    :catchall_3
    move-exception v2

    move-object v1, v0

    goto :goto_3

    :catchall_4
    move-exception v2

    move-object p0, v0

    move-object v1, p0

    .line 380
    :goto_3
    :try_start_5
    const-string v3, "UxAskAi"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "read asset failed: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_7

    .line 381
    nop

    .line 383
    if-eqz p0, :cond_2

    .line 385
    :try_start_6
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    .line 387
    goto :goto_4

    .line 386
    :catchall_5
    move-exception p0

    .line 389
    :cond_2
    :goto_4
    if-eqz v1, :cond_3

    .line 391
    :try_start_7
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_6

    .line 393
    goto :goto_5

    .line 392
    :catchall_6
    move-exception p0

    .line 381
    :cond_3
    :goto_5
    return-object v0

    .line 383
    :catchall_7
    move-exception p1

    if-eqz p0, :cond_4

    .line 385
    :try_start_8
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_8

    .line 387
    goto :goto_6

    .line 386
    :catchall_8
    move-exception p0

    .line 389
    :cond_4
    :goto_6
    if-eqz v1, :cond_5

    .line 391
    :try_start_9
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_9

    .line 393
    goto :goto_7

    .line 392
    :catchall_9
    move-exception p0

    .line 395
    :cond_5
    :goto_7
    throw p1
.end method

.method private static readFile(Ljava/io/File;)Ljava/lang/String;
    .locals 6

    .line 399
    nop

    .line 401
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 402
    :try_start_1
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v2

    long-to-int p0, v2

    new-array v2, p0, [B

    .line 403
    const/4 v3, 0x0

    move v4, v3

    .line 404
    :goto_0
    if-ge v4, p0, :cond_1

    .line 405
    sub-int v5, p0, v4

    invoke-virtual {v1, v2, v4, v5}, Ljava/io/FileInputStream;->read([BII)I

    move-result v5

    .line 406
    if-gtz v5, :cond_0

    .line 407
    goto :goto_1

    .line 409
    :cond_0
    add-int/2addr v4, v5

    .line 410
    goto :goto_0

    .line 411
    :cond_1
    :goto_1
    new-instance p0, Ljava/lang/String;

    const-string v5, "UTF-8"

    invoke-direct {p0, v2, v3, v4, v5}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 415
    nop

    .line 417
    :try_start_2
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 419
    goto :goto_2

    .line 418
    :catchall_0
    move-exception v0

    .line 411
    :goto_2
    return-object p0

    .line 412
    :catchall_1
    move-exception p0

    goto :goto_3

    :catchall_2
    move-exception p0

    move-object v1, v0

    .line 413
    :goto_3
    nop

    .line 415
    if-eqz v1, :cond_2

    .line 417
    :try_start_3
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 419
    goto :goto_4

    .line 418
    :catchall_3
    move-exception p0

    .line 413
    :cond_2
    :goto_4
    return-object v0
.end method

.method private static saveLastPrompt(Landroid/content/Context;Ljava/lang/String;Z)V
    .locals 2

    .line 472
    :try_start_0
    const-string v0, "ux_ask_ai"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 473
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "last_prompt"

    .line 474
    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "continue_context"

    .line 475
    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 476
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 478
    goto :goto_0

    .line 477
    :catchall_0
    move-exception p0

    .line 479
    :goto_0
    return-void
.end method

.method private static send(Lcom/termux/app/TermuxActivity;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)V
    .locals 1

    .line 256
    const-string v0, "/data/data/com.termux/files/home/.ux-ask-ai.in"

    invoke-static {v0, p2}, Lcom/termux/app/ux/UxAskAi;->writeFile(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_0

    .line 257
    const-string p0, "\u5199\u5165\u9009\u4e2d\u5185\u5bb9\u5931\u8d25"

    invoke-static {p1, p0}, Lcom/termux/app/ux/UxAskAi;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 258
    return-void

    .line 260
    :cond_0
    const-string p2, "/data/data/com.termux/files/home/.ux-ask-ai.q"

    invoke-static {p2, p3}, Lcom/termux/app/ux/UxAskAi;->writeFile(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_1

    .line 261
    const-string p0, "\u5199\u5165\u63d0\u95ee\u5931\u8d25"

    invoke-static {p1, p0}, Lcom/termux/app/ux/UxAskAi;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 262
    return-void

    .line 264
    :cond_1
    const-string p2, "/data/data/com.termux/files/home/.ux-ask-ai.files"

    invoke-static {p5}, Lcom/termux/app/ux/UxAskAi;->normalizeFiles(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p5

    invoke-static {p2, p5}, Lcom/termux/app/ux/UxAskAi;->writeFile(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_2

    .line 265
    const-string p0, "\u5199\u5165\u9644\u4ef6\u8def\u5f84\u5931\u8d25"

    invoke-static {p1, p0}, Lcom/termux/app/ux/UxAskAi;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 266
    return-void

    .line 268
    :cond_2
    if-eqz p4, :cond_3

    const-string p2, "1"

    goto :goto_0

    :cond_3
    const-string p2, "0"

    :goto_0
    const-string p5, "/data/data/com.termux/files/home/.ux-ask-ai.cont"

    invoke-static {p5, p2}, Lcom/termux/app/ux/UxAskAi;->writeFile(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_4

    .line 269
    const-string p0, "\u5199\u5165\u4f1a\u8bdd\u72b6\u6001\u5931\u8d25"

    invoke-static {p1, p0}, Lcom/termux/app/ux/UxAskAi;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 270
    return-void

    .line 272
    :cond_4
    const-string p2, "ux-ask-ai.sh"

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxAskAi;->readAsset(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 273
    if-eqz p2, :cond_9

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p5

    if-nez p5, :cond_5

    goto :goto_3

    .line 277
    :cond_5
    const-string p5, "/data/data/com.termux/files/home/.ux-ask-ai.sh"

    invoke-static {p5, p2}, Lcom/termux/app/ux/UxAskAi;->writeFile(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_6

    .line 278
    const-string p0, "\u5199\u5165\u5305\u88c5\u811a\u672c\u5931\u8d25"

    invoke-static {p1, p0}, Lcom/termux/app/ux/UxAskAi;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 279
    return-void

    .line 281
    :cond_6
    invoke-static {}, Lcom/termux/app/ux/UxAskAi;->ensureAskAgent()V

    .line 282
    invoke-static {p1, p3, p4}, Lcom/termux/app/ux/UxAskAi;->saveLastPrompt(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 284
    invoke-virtual {p0}, Lcom/termux/app/TermuxActivity;->getCurrentSession()Lcom/termux/terminal/TerminalSession;

    move-result-object p0

    .line 285
    if-eqz p0, :cond_8

    invoke-virtual {p0}, Lcom/termux/terminal/TerminalSession;->isRunning()Z

    move-result p2

    if-nez p2, :cond_7

    goto :goto_2

    .line 291
    :cond_7
    :try_start_0
    const-string p2, "\nsh /data/data/com.termux/files/home/.ux-ask-ai.sh\n"

    const-string p3, "UTF-8"

    invoke-virtual {p2, p3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p2

    .line 292
    array-length p3, p2

    const/4 p4, 0x0

    invoke-virtual {p0, p2, p4, p3}, Lcom/termux/terminal/TerminalSession;->write([BII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 296
    goto :goto_1

    .line 293
    :catchall_0
    move-exception p0

    .line 294
    const-string p2, "UxAskAi"

    const-string p3, "write command failed"

    invoke-static {p2, p3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 295
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "\u53d1\u9001\u547d\u4ee4\u5931\u8d25\uff1a"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/termux/app/ux/UxAskAi;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 297
    :goto_1
    return-void

    .line 286
    :cond_8
    :goto_2
    const-string p0, "\u5f53\u524d\u7ec8\u7aef\u4f1a\u8bdd\u4e0d\u53ef\u7528"

    invoke-static {p1, p0}, Lcom/termux/app/ux/UxAskAi;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 287
    return-void

    .line 274
    :cond_9
    :goto_3
    const-string p0, "\u8bfb\u53d6\u95ee AI \u811a\u672c\u5931\u8d25"

    invoke-static {p1, p0}, Lcom/termux/app/ux/UxAskAi;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 275
    return-void
.end method

.method private static showPromptDialog(Lcom/termux/app/TermuxActivity;Landroid/content/Context;Ljava/lang/String;)V
    .locals 17

    .line 115
    move-object/from16 v2, p0

    new-instance v1, Landroid/widget/EditText;

    invoke-direct {v1, v2}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 116
    invoke-static/range {p1 .. p1}, Lcom/termux/app/ux/UxAskAi;->lastPrompt(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 117
    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->length()I

    move-result v0

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v0}, Landroid/widget/EditText;->setSelection(II)V

    .line 118
    const/high16 v0, 0x41600000    # 14.0f

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setTextSize(F)V

    .line 119
    const v4, 0x800033

    invoke-virtual {v1, v4}, Landroid/widget/EditText;->setGravity(I)V

    .line 120
    const v4, 0x24001

    invoke-virtual {v1, v4}, Landroid/widget/EditText;->setInputType(I)V

    .line 123
    const/4 v4, 0x3

    invoke-virtual {v1, v4}, Landroid/widget/EditText;->setMinLines(I)V

    .line 124
    const/4 v5, 0x6

    invoke-virtual {v1, v5}, Landroid/widget/EditText;->setMaxLines(I)V

    .line 125
    invoke-static {v2}, Lcom/termux/app/ux/UxTokens;->field(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-virtual {v1, v6}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 126
    const/16 v6, 0xc

    invoke-static {v2, v6}, Lcom/termux/app/ux/UxAskAi;->dp(Landroid/content/Context;I)I

    move-result v7

    const/16 v8, 0xa

    invoke-static {v2, v8}, Lcom/termux/app/ux/UxAskAi;->dp(Landroid/content/Context;I)I

    move-result v9

    invoke-static {v2, v6}, Lcom/termux/app/ux/UxAskAi;->dp(Landroid/content/Context;I)I

    move-result v10

    invoke-static {v2, v8}, Lcom/termux/app/ux/UxAskAi;->dp(Landroid/content/Context;I)I

    move-result v11

    invoke-virtual {v1, v7, v9, v10, v11}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 128
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 129
    const/4 v9, 0x1

    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 130
    const/16 v10, 0x12

    invoke-static {v2, v10}, Lcom/termux/app/ux/UxAskAi;->dp(Landroid/content/Context;I)I

    move-result v10

    .line 131
    invoke-static {v2, v5}, Lcom/termux/app/ux/UxAskAi;->dp(Landroid/content/Context;I)I

    move-result v11

    invoke-virtual {v7, v10, v11, v10, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 133
    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 134
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "\u5df2\u9009\u4e2d "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-static/range {p2 .. p2}, Lcom/termux/app/ux/UxAskAi;->lineCount(Ljava/lang/String;)I

    move-result v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, " \u884c \u00b7 "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->length()I

    move-result v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, " \u5b57"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 135
    const/high16 v11, 0x41400000    # 12.0f

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 136
    sget v12, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setTextColor(I)V

    .line 137
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x1

    const/4 v14, -0x2

    invoke-direct {v12, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v10, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 140
    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 141
    invoke-static/range {p2 .. p2}, Lcom/termux/app/ux/UxAskAi;->excerpt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 142
    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 143
    sget v12, Lcom/termux/app/ux/UxTokens;->INK_2:I

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setTextColor(I)V

    .line 144
    const/high16 v12, 0x3f800000    # 1.0f

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setAlpha(F)V

    .line 145
    const/4 v12, 0x2

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 146
    sget-object v15, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v10, v15}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 147
    invoke-static {v2, v8}, Lcom/termux/app/ux/UxAskAi;->dp(Landroid/content/Context;I)I

    move-result v15

    const/16 v5, 0x8

    invoke-static {v2, v5}, Lcom/termux/app/ux/UxAskAi;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-static {v2, v8}, Lcom/termux/app/ux/UxAskAi;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-static {v2, v5}, Lcom/termux/app/ux/UxAskAi;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {v10, v15, v3, v6, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 148
    sget v3, Lcom/termux/app/ux/UxTokens;->SURFACE_2:I

    invoke-static {v2, v3, v8}, Lcom/termux/app/ux/UxTokens;->solid(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    .line 149
    invoke-virtual {v10, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 150
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 151
    invoke-static {v2, v5}, Lcom/termux/app/ux/UxAskAi;->dp(Landroid/content/Context;I)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 152
    invoke-virtual {v7, v10, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 154
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 155
    invoke-static {v2, v8}, Lcom/termux/app/ux/UxAskAi;->dp(Landroid/content/Context;I)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 156
    invoke-virtual {v7, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 158
    new-instance v3, Landroid/widget/CheckBox;

    invoke-direct {v3, v2}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    .line 159
    const-string v4, "\u63a5\u7740\u4e0a\u6b21\u5bf9\u8bdd\uff08\u591a\u8f6e\uff09"

    invoke-virtual {v3, v4}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 160
    invoke-virtual {v3, v11}, Landroid/widget/CheckBox;->setTextSize(F)V

    .line 161
    sget v4, Lcom/termux/app/ux/UxTokens;->INK_2:I

    invoke-virtual {v3, v4}, Landroid/widget/CheckBox;->setTextColor(I)V

    .line 162
    invoke-static/range {p1 .. p1}, Lcom/termux/app/ux/UxAskAi;->continueLast(Landroid/content/Context;)Z

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 163
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 164
    invoke-static {v2, v12}, Lcom/termux/app/ux/UxAskAi;->dp(Landroid/content/Context;I)I

    move-result v6

    iput v6, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 165
    invoke-virtual {v7, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 167
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 168
    const-string v6, "\u9644\u52a0\u6587\u4ef6\uff08\u53ef\u9009\uff0c\u6bcf\u884c\u4e00\u4e2a\u8def\u5f84\uff09"

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 169
    invoke-virtual {v4, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 170
    sget v6, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 171
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 172
    invoke-static {v2, v8}, Lcom/termux/app/ux/UxAskAi;->dp(Landroid/content/Context;I)I

    move-result v10

    iput v10, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 173
    invoke-virtual {v7, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 175
    new-instance v6, Landroid/widget/EditText;

    invoke-direct {v6, v2}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 176
    invoke-virtual {v6, v0}, Landroid/widget/EditText;->setTextSize(F)V

    .line 177
    sget v0, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-virtual {v6, v0}, Landroid/widget/EditText;->setTextColor(I)V

    .line 178
    sget v0, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-virtual {v6, v0}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 179
    const-string v0, "/sdcard/Download/a.txt"

    invoke-virtual {v6, v0}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 180
    const v0, 0x20001

    invoke-virtual {v6, v0}, Landroid/widget/EditText;->setInputType(I)V

    .line 182
    invoke-virtual {v6, v9}, Landroid/widget/EditText;->setMinLines(I)V

    .line 183
    const/4 v0, 0x3

    invoke-virtual {v6, v0}, Landroid/widget/EditText;->setMaxLines(I)V

    .line 184
    invoke-static {v2}, Lcom/termux/app/ux/UxTokens;->field(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v6, v0}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 185
    const/16 v0, 0xc

    invoke-static {v2, v0}, Lcom/termux/app/ux/UxAskAi;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-static {v2, v8}, Lcom/termux/app/ux/UxAskAi;->dp(Landroid/content/Context;I)I

    move-result v9

    invoke-static {v2, v0}, Lcom/termux/app/ux/UxAskAi;->dp(Landroid/content/Context;I)I

    move-result v10

    invoke-static {v2, v8}, Lcom/termux/app/ux/UxAskAi;->dp(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {v6, v4, v9, v10, v0}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 186
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 187
    const/4 v4, 0x5

    invoke-static {v2, v4}, Lcom/termux/app/ux/UxAskAi;->dp(Landroid/content/Context;I)I

    move-result v4

    iput v4, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 188
    invoke-virtual {v7, v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 190
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 191
    const-string v4, "\u5e38\u7528\u95ee\u6cd5"

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 192
    invoke-virtual {v0, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 193
    sget v4, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 194
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 195
    const/16 v8, 0xc

    invoke-static {v2, v8}, Lcom/termux/app/ux/UxAskAi;->dp(Landroid/content/Context;I)I

    move-result v9

    iput v9, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 196
    invoke-virtual {v7, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 198
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 199
    const/4 v4, 0x0

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 200
    sget-object v4, Lcom/termux/app/ux/UxAskAi;->PRESETS:[[Ljava/lang/String;

    array-length v8, v4

    const/4 v9, 0x0

    :goto_0
    if-ge v9, v8, :cond_0

    aget-object v10, v4, v9

    .line 201
    new-instance v12, Landroid/widget/TextView;

    invoke-direct {v12, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 202
    const/16 v16, 0x0

    aget-object v15, v10, v16

    invoke-virtual {v12, v15}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 203
    invoke-virtual {v12, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 204
    sget v15, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-virtual {v12, v15}, Landroid/widget/TextView;->setTextColor(I)V

    .line 205
    const/16 v15, 0x11

    invoke-virtual {v12, v15}, Landroid/widget/TextView;->setGravity(I)V

    .line 206
    const/16 v15, 0xc

    invoke-static {v2, v15}, Lcom/termux/app/ux/UxAskAi;->dp(Landroid/content/Context;I)I

    move-result v11

    const/4 v13, 0x7

    invoke-static {v2, v13}, Lcom/termux/app/ux/UxAskAi;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-static {v2, v15}, Lcom/termux/app/ux/UxAskAi;->dp(Landroid/content/Context;I)I

    move-result v14

    invoke-static {v2, v13}, Lcom/termux/app/ux/UxAskAi;->dp(Landroid/content/Context;I)I

    move-result v13

    invoke-virtual {v12, v11, v5, v14, v13}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 207
    sget v5, Lcom/termux/app/ux/UxTokens;->SURFACE_2:I

    const/16 v11, 0x3e7

    invoke-static {v2, v5, v11}, Lcom/termux/app/ux/UxTokens;->solid(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v12, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 208
    new-instance v5, Lcom/termux/app/ux/UxAskAi$1;

    invoke-direct {v5, v1, v10}, Lcom/termux/app/ux/UxAskAi$1;-><init>(Landroid/widget/EditText;[Ljava/lang/String;)V

    invoke-virtual {v12, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 214
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x2

    invoke-direct {v5, v10, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 216
    const/16 v10, 0x8

    invoke-static {v2, v10}, Lcom/termux/app/ux/UxAskAi;->dp(Landroid/content/Context;I)I

    move-result v11

    iput v11, v5, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 217
    invoke-virtual {v0, v12, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 200
    add-int/lit8 v9, v9, 0x1

    move v5, v10

    const/high16 v11, 0x41400000    # 12.0f

    const/4 v13, -0x1

    const/4 v14, -0x2

    goto :goto_0

    .line 219
    :cond_0
    new-instance v4, Landroid/widget/HorizontalScrollView;

    invoke-direct {v4, v2}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 220
    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 221
    invoke-virtual {v4, v0}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 222
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v10, -0x2

    invoke-direct {v0, v5, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 223
    const/4 v5, 0x6

    invoke-static {v2, v5}, Lcom/termux/app/ux/UxAskAi;->dp(Landroid/content/Context;I)I

    move-result v5

    iput v5, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 224
    invoke-virtual {v7, v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 227
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, v2}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 228
    invoke-virtual {v0, v7}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 230
    new-instance v4, Landroid/app/AlertDialog$Builder;

    invoke-direct {v4, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 231
    const-string v5, "\u95ee AI"

    invoke-virtual {v4, v5}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    .line 232
    invoke-virtual {v4, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v7

    new-instance v0, Lcom/termux/app/ux/UxAskAi$2;

    move-object/from16 v4, p2

    move-object v5, v3

    move-object/from16 v3, p1

    invoke-direct/range {v0 .. v6}, Lcom/termux/app/ux/UxAskAi$2;-><init>(Landroid/widget/EditText;Lcom/termux/app/TermuxActivity;Landroid/content/Context;Ljava/lang/String;Landroid/widget/CheckBox;Landroid/widget/EditText;)V

    .line 233
    const-string v1, "\u53d1\u9001"

    invoke-virtual {v7, v1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 243
    const-string v1, "\u53d6\u6d88"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 244
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 245
    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 246
    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 249
    :cond_1
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 250
    return-void
.end method

.method private static toast(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    .line 508
    if-nez p0, :cond_0

    .line 509
    return-void

    .line 512
    :cond_0
    const/4 v0, 0x0

    :try_start_0
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 514
    goto :goto_0

    .line 513
    :catchall_0
    move-exception p0

    .line 515
    :goto_0
    return-void
.end method

.method private static writeFile(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 5

    .line 425
    nop

    .line 427
    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_0
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 428
    invoke-virtual {v2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v3

    .line 429
    if-eqz v3, :cond_0

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_0

    .line 430
    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    .line 432
    :cond_0
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v2, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 433
    :try_start_1
    const-string v1, "UTF-8"

    invoke-virtual {p1, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/io/FileOutputStream;->write([B)V

    .line 434
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->flush()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 435
    nop

    .line 440
    nop

    .line 442
    :try_start_2
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 444
    goto :goto_0

    .line 443
    :catchall_0
    move-exception p0

    .line 435
    :goto_0
    const/4 p0, 0x1

    return p0

    .line 436
    :catchall_1
    move-exception p1

    move-object v1, v3

    goto :goto_1

    :catchall_2
    move-exception p1

    .line 437
    :goto_1
    :try_start_3
    const-string v2, "UxAskAi"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "write failed: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    .line 438
    nop

    .line 440
    if-eqz v1, :cond_1

    .line 442
    :try_start_4
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 444
    goto :goto_2

    .line 443
    :catchall_3
    move-exception p0

    .line 438
    :cond_1
    :goto_2
    return v0

    .line 440
    :catchall_4
    move-exception p0

    if-eqz v1, :cond_2

    .line 442
    :try_start_5
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    .line 444
    goto :goto_3

    .line 443
    :catchall_5
    move-exception p1

    .line 446
    :cond_2
    :goto_3
    throw p0
.end method
