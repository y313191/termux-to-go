.class public final Lcom/termux/app/ux/UxAskAi;
.super Ljava/lang/Object;
.source "UxAskAi.java"


# static fields
.field private static final BASE:Ljava/lang/String; = "/data/data/com.termux/files/home/.ux-ask-ai"

.field private static final DEFAULT_PROMPT:Ljava/lang/String; = "\u89e3\u91ca\u6211\u9644\u52a0\u7684\u8fd9\u6bb5\u5185\u5bb9\uff1b\u5982\u679c\u662f\u4ee3\u7801\uff0c\u8bf4\u660e\u5b83\u7684\u4f5c\u7528\u3001\u5173\u952e\u70b9\u548c\u53ef\u80fd\u7684\u95ee\u9898\u3002\u8bf7\u7528\u4e2d\u6587\u56de\u7b54\u3002"

.field private static final HOME:Ljava/lang/String; = "/data/data/com.termux/files/home"

.field private static final KEY_PROMPT:Ljava/lang/String; = "last_prompt"

.field private static final OPENCODE:Ljava/lang/String; = "/data/data/com.termux/files/usr/bin/opencode"

.field private static final OPENCODE_CONFIG:Ljava/lang/String; = "/data/data/com.termux/files/home/.config/opencode/opencode.json"

.field private static final PREFIX:Ljava/lang/String; = "/data/data/com.termux/files/usr"

.field private static final PREFS:Ljava/lang/String; = "ux_ask_ai"

.field private static final PRESETS:[[Ljava/lang/String;

.field private static final PROMPT_FILE:Ljava/lang/String; = "/data/data/com.termux/files/home/.ux-ask-ai.q"

.field private static final SELECTION_FILE:Ljava/lang/String; = "/data/data/com.termux/files/home/.ux-ask-ai.in"

.field private static final TAG:Ljava/lang/String; = "UxAskAi"

.field private static final WRAPPER_FILE:Ljava/lang/String; = "/data/data/com.termux/files/home/.ux-ask-ai.sh"


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 67
    const/4 v0, 0x4

    new-array v0, v0, [[Ljava/lang/String;

    const-string v1, "\u89e3\u91ca"

    const-string v2, "\u89e3\u91ca\u6211\u9644\u52a0\u7684\u8fd9\u6bb5\u5185\u5bb9\uff1b\u5982\u679c\u662f\u4ee3\u7801\uff0c\u8bf4\u660e\u5b83\u7684\u4f5c\u7528\u3001\u5173\u952e\u70b9\u548c\u53ef\u80fd\u7684\u95ee\u9898\u3002\u8bf7\u7528\u4e2d\u6587\u56de\u7b54\u3002"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "\u627e\u95ee\u9898"

    const-string v2, "\u68c0\u67e5\u6211\u9644\u52a0\u7684\u8fd9\u6bb5\u5185\u5bb9\u6709\u6ca1\u6709 bug\u3001\u8fb9\u754c\u95ee\u9898\u6216\u5b89\u5168\u9690\u60a3\uff0c\u6307\u51fa\u5177\u4f53\u4f4d\u7f6e\u5e76\u7ed9\u51fa\u4fee\u6539\u5efa\u8bae\u3002\u8bf7\u7528\u4e2d\u6587\u56de\u7b54\u3002"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const-string v1, "\u4f18\u5316"

    const-string v2, "\u4f18\u5316\u6211\u9644\u52a0\u7684\u8fd9\u6bb5\u5185\u5bb9\uff1b\u82e5\u662f\u4ee3\u7801\u8bf7\u7ed9\u51fa\u6539\u5199\u540e\u7684\u5b8c\u6574\u7248\u672c\uff0c\u5e76\u8bf4\u660e\u4f18\u5316\u70b9\u548c\u7406\u7531\u3002\u8bf7\u7528\u4e2d\u6587\u56de\u7b54\u3002"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    const-string v1, "\u7ffb\u8bd1"

    const-string v2, "\u628a\u6211\u9644\u52a0\u7684\u8fd9\u6bb5\u5185\u5bb9\u7ffb\u8bd1\u6210\u4e2d\u6587\uff1b\u539f\u6587\u5df2\u7ecf\u662f\u4e2d\u6587\u5c31\u7ffb\u8bd1\u6210\u82f1\u6587\u3002\u53ea\u8f93\u51fa\u8bd1\u6587\u3002"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x3

    aput-object v1, v0, v2

    sput-object v0, Lcom/termux/app/ux/UxAskAi;->PRESETS:[[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 75
    return-void
.end method

.method static synthetic access$000(Lcom/termux/app/TermuxActivity;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 43
    invoke-static {p0, p1, p2, p3}, Lcom/termux/app/ux/UxAskAi;->send(Lcom/termux/app/TermuxActivity;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static ask(Ljava/lang/String;)V
    .locals 4

    .line 78
    invoke-static {}, Lcom/termux/app/TermuxActivity;->getLastInstance()Lcom/termux/app/TermuxActivity;

    move-result-object v0

    .line 79
    if-nez v0, :cond_0

    .line 80
    return-void

    .line 82
    :cond_0
    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 84
    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_0

    .line 88
    :cond_1
    new-instance v2, Ljava/io/File;

    const-string v3, "/data/data/com.termux/files/usr/bin/opencode"

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_2

    .line 89
    const-string p0, "\u8fd8\u6ca1\u5b89\u88c5 OpenCode\uff1a\u62c9\u5f00\u4fa7\u8fb9\u680f\u70b9\u4e00\u4e0b\u300c\u5b89\u88c5\u300d"

    invoke-static {v1, p0}, Lcom/termux/app/ux/UxAskAi;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 90
    return-void

    .line 92
    :cond_2
    invoke-static {v0, v1, p0}, Lcom/termux/app/ux/UxAskAi;->showPromptDialog(Lcom/termux/app/TermuxActivity;Landroid/content/Context;Ljava/lang/String;)V

    .line 93
    return-void

    .line 85
    :cond_3
    :goto_0
    const-string p0, "\u6ca1\u6709\u9009\u4e2d\u5185\u5bb9"

    invoke-static {v1, p0}, Lcom/termux/app/ux/UxAskAi;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 86
    return-void
.end method

.method private static dp(Landroid/content/Context;I)I
    .locals 0

    .line 422
    int-to-float p1, p1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float p1, p1, p0

    const/high16 p0, 0x3f000000    # 0.5f

    add-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method

.method private static ensureAskAgent()V
    .locals 3

    .line 285
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/data/com.termux/files/home/.config/opencode/opencode.json"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 286
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 288
    invoke-static {v0}, Lcom/termux/app/ux/UxAskAi;->readFile(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    .line 289
    if-eqz v0, :cond_0

    const-string v2, "\"ask\""

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    const-string v2, "\"*\": false"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 290
    :cond_0
    return-void

    .line 293
    :cond_1
    nop

    .line 323
    const-string v0, "{\n  \"$schema\": \"https://opencode.ai/config.json\",\n  \"agent\": {\n    \"ask\": {\n      \"description\": \"\u53ea\u56de\u7b54\u7528\u6237\u95ee\u9898\uff0c\u4e0d\u4f7f\u7528\u4efb\u4f55\u5de5\u5177\uff08\u7ec8\u7aef\u91cc\u9009\u4e2d\u6587\u672c\u63d0\u95ee\u7528\uff09\",\n      \"mode\": \"primary\",\n      \"prompt\": \"\u4f60\u662f\u7ec8\u7aef\u91cc\u7684\u95ee\u7b54\u52a9\u624b\uff0c\u7528\u6237\u4f1a\u7528 --file \u9644\u52a0\u4e00\u6bb5\u6750\u6599\u3002\u53ea\u4f9d\u636e\u8fd9\u6bb5\u6750\u6599\u56de\u7b54\u7528\u6237\u7684\u95ee\u9898\uff1a\u4e0d\u8981\u8bfb\u53d6\u5176\u5b83\u6587\u4ef6\u3001\u4e0d\u8981\u8054\u7f51\u641c\u7d22\u3001\u4e0d\u8981\u6267\u884c\u547d\u4ee4\u3002\u7528\u4e2d\u6587\u76f4\u63a5\u4f5c\u7b54\uff0c\u5148\u7ed9\u7ed3\u8bba\u518d\u89e3\u91ca\uff0c\u4e0d\u8981\u7f57\u5217\u4f60\u7684\u5de5\u4f5c\u8fc7\u7a0b\u3002\",\n      \"tools\": {\n        \"bash\": false,\n        \"read\": false,\n        \"write\": false,\n        \"edit\": false,\n        \"multiedit\": false,\n        \"patch\": false,\n        \"grep\": false,\n        \"glob\": false,\n        \"list\": false,\n        \"webfetch\": false,\n        \"websearch\": false,\n        \"task\": false,\n        \"todowrite\": false,\n        \"todoread\": false,\n        \"lsp\": false,\n        \"skill\": false\n      }\n    }\n  }\n}\n"

    invoke-static {v1, v0}, Lcom/termux/app/ux/UxAskAi;->writeFile(Ljava/lang/String;Ljava/lang/String;)Z

    .line 324
    return-void
.end method

.method private static excerpt(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 411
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

    .line 412
    :goto_0
    const-string v0, "  "

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 413
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 415
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x78

    if-le v0, v1, :cond_1

    .line 416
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

    .line 418
    :cond_1
    return-object p0
.end method

.method private static lastPrompt(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 379
    :try_start_0
    const-string v0, "ux_ask_ai"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 380
    const-string v0, "last_prompt"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 381
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    .line 382
    return-object p0

    .line 385
    :cond_0
    goto :goto_0

    .line 384
    :catchall_0
    move-exception p0

    .line 386
    :goto_0
    const-string p0, "\u89e3\u91ca\u6211\u9644\u52a0\u7684\u8fd9\u6bb5\u5185\u5bb9\uff1b\u5982\u679c\u662f\u4ee3\u7801\uff0c\u8bf4\u660e\u5b83\u7684\u4f5c\u7528\u3001\u5173\u952e\u70b9\u548c\u53ef\u80fd\u7684\u95ee\u9898\u3002\u8bf7\u7528\u4e2d\u6587\u56de\u7b54\u3002"

    return-object p0
.end method

.method private static lineCount(Ljava/lang/String;)I
    .locals 4

    .line 400
    nop

    .line 401
    const/4 v0, 0x1

    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 402
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0xa

    if-ne v2, v3, :cond_0

    .line 403
    add-int/lit8 v0, v0, 0x1

    .line 401
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 406
    :cond_1
    return v0
.end method

.method private static readFile(Ljava/io/File;)Ljava/lang/String;
    .locals 6

    .line 327
    nop

    .line 329
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 330
    :try_start_1
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v2

    long-to-int p0, v2

    new-array v2, p0, [B

    .line 331
    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 332
    :goto_0
    if-ge v4, p0, :cond_1

    .line 333
    sub-int v5, p0, v4

    invoke-virtual {v1, v2, v4, v5}, Ljava/io/FileInputStream;->read([BII)I

    move-result v5

    .line 334
    if-gtz v5, :cond_0

    .line 335
    goto :goto_1

    .line 337
    :cond_0
    add-int/2addr v4, v5

    .line 338
    goto :goto_0

    .line 339
    :cond_1
    :goto_1
    new-instance p0, Ljava/lang/String;

    const-string v5, "UTF-8"

    invoke-direct {p0, v2, v3, v4, v5}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 343
    nop

    .line 345
    :try_start_2
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 347
    goto :goto_2

    .line 346
    :catchall_0
    move-exception v0

    .line 339
    :goto_2
    return-object p0

    .line 340
    :catchall_1
    move-exception p0

    goto :goto_3

    :catchall_2
    move-exception p0

    move-object v1, v0

    .line 341
    :goto_3
    nop

    .line 343
    if-eqz v1, :cond_2

    .line 345
    :try_start_3
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 347
    goto :goto_4

    .line 346
    :catchall_3
    move-exception p0

    .line 341
    :cond_2
    :goto_4
    return-object v0
.end method

.method private static saveLastPrompt(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    .line 391
    :try_start_0
    const-string v0, "ux_ask_ai"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 392
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "last_prompt"

    .line 393
    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 394
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 396
    goto :goto_0

    .line 395
    :catchall_0
    move-exception p0

    .line 397
    :goto_0
    return-void
.end method

.method private static send(Lcom/termux/app/TermuxActivity;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 208
    const-string v0, "/data/data/com.termux/files/home/.ux-ask-ai.in"

    invoke-static {v0, p2}, Lcom/termux/app/ux/UxAskAi;->writeFile(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_0

    .line 209
    const-string p0, "\u5199\u5165\u9009\u4e2d\u5185\u5bb9\u5931\u8d25"

    invoke-static {p1, p0}, Lcom/termux/app/ux/UxAskAi;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 210
    return-void

    .line 212
    :cond_0
    const-string p2, "/data/data/com.termux/files/home/.ux-ask-ai.q"

    invoke-static {p2, p3}, Lcom/termux/app/ux/UxAskAi;->writeFile(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_1

    .line 213
    const-string p0, "\u5199\u5165\u63d0\u95ee\u5931\u8d25"

    invoke-static {p1, p0}, Lcom/termux/app/ux/UxAskAi;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 214
    return-void

    .line 216
    :cond_1
    const-string p2, "/data/data/com.termux/files/home/.ux-ask-ai.sh"

    invoke-static {}, Lcom/termux/app/ux/UxAskAi;->wrapperScript()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/termux/app/ux/UxAskAi;->writeFile(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_2

    .line 217
    const-string p0, "\u5199\u5165\u6267\u884c\u811a\u672c\u5931\u8d25"

    invoke-static {p1, p0}, Lcom/termux/app/ux/UxAskAi;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 218
    return-void

    .line 220
    :cond_2
    invoke-static {}, Lcom/termux/app/ux/UxAskAi;->ensureAskAgent()V

    .line 221
    invoke-static {p1, p3}, Lcom/termux/app/ux/UxAskAi;->saveLastPrompt(Landroid/content/Context;Ljava/lang/String;)V

    .line 223
    invoke-virtual {p0}, Lcom/termux/app/TermuxActivity;->getCurrentSession()Lcom/termux/terminal/TerminalSession;

    move-result-object p0

    .line 224
    if-eqz p0, :cond_4

    invoke-virtual {p0}, Lcom/termux/terminal/TerminalSession;->isRunning()Z

    move-result p2

    if-nez p2, :cond_3

    goto :goto_1

    .line 230
    :cond_3
    :try_start_0
    const-string p2, "\nsh /data/data/com.termux/files/home/.ux-ask-ai.sh\n"

    const-string p3, "UTF-8"

    invoke-virtual {p2, p3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p2

    .line 231
    array-length p3, p2

    const/4 v0, 0x0

    invoke-virtual {p0, p2, v0, p3}, Lcom/termux/terminal/TerminalSession;->write([BII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 235
    goto :goto_0

    .line 232
    :catchall_0
    move-exception p0

    .line 233
    const-string p2, "UxAskAi"

    const-string p3, "write command failed"

    invoke-static {p2, p3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 234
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

    .line 236
    :goto_0
    return-void

    .line 225
    :cond_4
    :goto_1
    const-string p0, "\u5f53\u524d\u7ec8\u7aef\u4f1a\u8bdd\u4e0d\u53ef\u7528"

    invoke-static {p1, p0}, Lcom/termux/app/ux/UxAskAi;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 226
    return-void
.end method

.method private static showPromptDialog(Lcom/termux/app/TermuxActivity;Landroid/content/Context;Ljava/lang/String;)V
    .locals 16

    .line 98
    move-object/from16 v0, p0

    new-instance v1, Landroid/widget/EditText;

    invoke-direct {v1, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 99
    invoke-static/range {p1 .. p1}, Lcom/termux/app/ux/UxAskAi;->lastPrompt(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 100
    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-interface {v2}, Landroid/text/Editable;->length()I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Landroid/widget/EditText;->setSelection(II)V

    .line 101
    const/high16 v2, 0x41600000    # 14.0f

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setTextSize(F)V

    .line 102
    const v2, 0x800033

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setGravity(I)V

    .line 103
    const v2, 0x24001

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setInputType(I)V

    .line 106
    const/4 v2, 0x3

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setMinLines(I)V

    .line 107
    const/4 v2, 0x6

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setMaxLines(I)V

    .line 108
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 109
    const/16 v5, 0xa

    invoke-static {v0, v5}, Lcom/termux/app/ux/UxAskAi;->dp(Landroid/content/Context;I)I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {v4, v6}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 110
    const v6, 0xf888888

    invoke-virtual {v4, v6}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 111
    const/4 v7, 0x1

    invoke-static {v0, v7}, Lcom/termux/app/ux/UxAskAi;->dp(Landroid/content/Context;I)I

    move-result v8

    const v9, 0x33888888

    invoke-virtual {v4, v8, v9}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 112
    invoke-virtual {v1, v4}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 113
    invoke-static {v0, v5}, Lcom/termux/app/ux/UxAskAi;->dp(Landroid/content/Context;I)I

    move-result v4

    const/16 v8, 0x8

    invoke-static {v0, v8}, Lcom/termux/app/ux/UxAskAi;->dp(Landroid/content/Context;I)I

    move-result v9

    invoke-static {v0, v5}, Lcom/termux/app/ux/UxAskAi;->dp(Landroid/content/Context;I)I

    move-result v10

    invoke-static {v0, v8}, Lcom/termux/app/ux/UxAskAi;->dp(Landroid/content/Context;I)I

    move-result v11

    invoke-virtual {v1, v4, v9, v10, v11}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 115
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 116
    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 117
    const/16 v7, 0x12

    invoke-static {v0, v7}, Lcom/termux/app/ux/UxAskAi;->dp(Landroid/content/Context;I)I

    move-result v7

    .line 118
    invoke-static {v0, v2}, Lcom/termux/app/ux/UxAskAi;->dp(Landroid/content/Context;I)I

    move-result v9

    invoke-virtual {v4, v7, v9, v7, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 120
    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 121
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "\u5df2\u9009\u4e2d "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-static/range {p2 .. p2}, Lcom/termux/app/ux/UxAskAi;->lineCount(Ljava/lang/String;)I

    move-result v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " \u884c \u00b7 "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->length()I

    move-result v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " \u5b57"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 122
    const/high16 v9, 0x41300000    # 11.0f

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 123
    const v10, 0x3f19999a    # 0.6f

    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setAlpha(F)V

    .line 124
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x1

    const/4 v12, -0x2

    invoke-direct {v10, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v7, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 127
    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 128
    invoke-static/range {p2 .. p2}, Lcom/termux/app/ux/UxAskAi;->excerpt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 129
    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 130
    const/high16 v10, 0x3f400000    # 0.75f

    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setAlpha(F)V

    .line 131
    const/4 v10, 0x2

    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 132
    sget-object v10, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 133
    invoke-static {v0, v8}, Lcom/termux/app/ux/UxAskAi;->dp(Landroid/content/Context;I)I

    move-result v10

    invoke-static {v0, v2}, Lcom/termux/app/ux/UxAskAi;->dp(Landroid/content/Context;I)I

    move-result v13

    invoke-static {v0, v8}, Lcom/termux/app/ux/UxAskAi;->dp(Landroid/content/Context;I)I

    move-result v14

    invoke-static {v0, v2}, Lcom/termux/app/ux/UxAskAi;->dp(Landroid/content/Context;I)I

    move-result v15

    invoke-virtual {v7, v10, v13, v14, v15}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 134
    new-instance v10, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v10}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 135
    invoke-static {v0, v8}, Lcom/termux/app/ux/UxAskAi;->dp(Landroid/content/Context;I)I

    move-result v13

    int-to-float v13, v13

    invoke-virtual {v10, v13}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 136
    invoke-virtual {v10, v6}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 137
    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 138
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 139
    invoke-static {v0, v8}, Lcom/termux/app/ux/UxAskAi;->dp(Landroid/content/Context;I)I

    move-result v10

    iput v10, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 140
    invoke-virtual {v4, v7, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 142
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 143
    invoke-static {v0, v5}, Lcom/termux/app/ux/UxAskAi;->dp(Landroid/content/Context;I)I

    move-result v5

    iput v5, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 144
    invoke-virtual {v4, v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 146
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 147
    const-string v6, "\u5e38\u7528\u95ee\u6cd5"

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 148
    invoke-virtual {v5, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 149
    const v6, 0x3f0ccccd    # 0.55f

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setAlpha(F)V

    .line 150
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 151
    const/16 v7, 0xc

    invoke-static {v0, v7}, Lcom/termux/app/ux/UxAskAi;->dp(Landroid/content/Context;I)I

    move-result v7

    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 152
    invoke-virtual {v4, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 154
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 155
    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 156
    sget-object v6, Lcom/termux/app/ux/UxAskAi;->PRESETS:[[Ljava/lang/String;

    array-length v7, v6

    const/4 v9, 0x0

    :goto_0
    if-ge v9, v7, :cond_0

    aget-object v10, v6, v9

    .line 157
    new-instance v13, Landroid/widget/TextView;

    invoke-direct {v13, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 158
    aget-object v14, v10, v3

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 159
    const/high16 v14, 0x41400000    # 12.0f

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setTextSize(F)V

    .line 160
    const/16 v14, 0x11

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setGravity(I)V

    .line 161
    const/16 v14, 0xb

    invoke-static {v0, v14}, Lcom/termux/app/ux/UxAskAi;->dp(Landroid/content/Context;I)I

    move-result v15

    invoke-static {v0, v2}, Lcom/termux/app/ux/UxAskAi;->dp(Landroid/content/Context;I)I

    move-result v11

    invoke-static {v0, v14}, Lcom/termux/app/ux/UxAskAi;->dp(Landroid/content/Context;I)I

    move-result v14

    invoke-static {v0, v2}, Lcom/termux/app/ux/UxAskAi;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v13, v15, v11, v14, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 162
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 163
    const/16 v11, 0xe

    invoke-static {v0, v11}, Lcom/termux/app/ux/UxAskAi;->dp(Landroid/content/Context;I)I

    move-result v11

    int-to-float v11, v11

    invoke-virtual {v3, v11}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 164
    const v11, 0x1f888888

    invoke-virtual {v3, v11}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 165
    invoke-virtual {v13, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 166
    new-instance v3, Lcom/termux/app/ux/UxAskAi$1;

    invoke-direct {v3, v1, v10}, Lcom/termux/app/ux/UxAskAi$1;-><init>(Landroid/widget/EditText;[Ljava/lang/String;)V

    invoke-virtual {v13, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 172
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v12, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 174
    invoke-static {v0, v8}, Lcom/termux/app/ux/UxAskAi;->dp(Landroid/content/Context;I)I

    move-result v10

    iput v10, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 175
    invoke-virtual {v5, v13, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 156
    add-int/lit8 v9, v9, 0x1

    const/4 v3, 0x0

    const/4 v11, -0x1

    goto :goto_0

    .line 177
    :cond_0
    new-instance v3, Landroid/widget/HorizontalScrollView;

    invoke-direct {v3, v0}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 178
    const/4 v6, 0x0

    invoke-virtual {v3, v6}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 179
    invoke-virtual {v3, v5}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 180
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    invoke-direct {v5, v6, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 181
    invoke-static {v0, v2}, Lcom/termux/app/ux/UxAskAi;->dp(Landroid/content/Context;I)I

    move-result v2

    iput v2, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 182
    invoke-virtual {v4, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 184
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 185
    const-string v3, "\u95ee AI"

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    .line 186
    invoke-virtual {v2, v4}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    new-instance v3, Lcom/termux/app/ux/UxAskAi$2;

    move-object/from16 v4, p1

    move-object/from16 v5, p2

    invoke-direct {v3, v1, v0, v4, v5}, Lcom/termux/app/ux/UxAskAi$2;-><init>(Landroid/widget/EditText;Lcom/termux/app/TermuxActivity;Landroid/content/Context;Ljava/lang/String;)V

    .line 187
    const-string v0, "\u53d1\u9001"

    invoke-virtual {v2, v0, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 196
    const-string v1, "\u53d6\u6d88"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 197
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 198
    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 199
    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 202
    :cond_1
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 203
    return-void
.end method

.method private static toast(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    .line 426
    if-nez p0, :cond_0

    .line 427
    return-void

    .line 430
    :cond_0
    const/4 v0, 0x0

    :try_start_0
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 432
    goto :goto_0

    .line 431
    :catchall_0
    move-exception p0

    .line 433
    :goto_0
    return-void
.end method

.method private static wrapperScript()Ljava/lang/String;
    .locals 1

    .line 248
    const-string v0, "#!/data/data/com.termux/files/usr/bin/sh\n# \u7531 UxAskAi \u751f\u6210\uff0c\u5220\u4e86\u4f1a\u81ea\u52a8\u91cd\u5efa\u3002\nD=/data/data/com.termux/files/home/.ux-ask-ai\n[ -s \"$D.q\" ] || printf \'%s\' \'\u89e3\u91ca\u6211\u9644\u52a0\u7684\u8fd9\u6bb5\u5185\u5bb9\uff1b\u5982\u679c\u662f\u4ee3\u7801\uff0c\u8bf4\u660e\u5b83\u7684\u4f5c\u7528\u3001\u5173\u952e\u70b9\u548c\u53ef\u80fd\u7684\u95ee\u9898\u3002\u8bf7\u7528\u4e2d\u6587\u56de\u7b54\u3002\' > \"$D.q\"\nA=\nif [ -f /data/data/com.termux/files/home/.config/opencode/opencode.json ] && grep -q \'\"ask\"\' /data/data/com.termux/files/home/.config/opencode/opencode.json; then\n  A=\"--agent ask\"\nfi\nprintf \'\\033[2m\u8be2\u95ee\u4e2d\u2026\uff08Ctrl+C \u53ef\u4e2d\u65ad\uff09\\033[0m\\n\'\n{\n  opencode run $A --file \"$D.in\" \"$(cat \"$D.q\")\" 2>\"$D.err\"\n  echo $? > \"$D.rc\"\n} | tee \"$D.out\"\nrc=$(cat \"$D.rc\" 2>/dev/null)\nif [ \"${rc:-0}\" -ne 0 ]; then\n  printf \'\\n\\033[31mopencode \u9000\u51fa\u7801 %s\\033[0m\\n\' \"$rc\"\n  sed -e \'s/^/    /\' \"$D.err\" 2>/dev/null | tail -n 30\nelif [ ! -s \"$D.out\" ]; then\n  printf \'\\n\\033[33mAI \u6ca1\u6709\u8fd4\u56de\u4efb\u4f55\u5185\u5bb9\\033[0m\uff08\u53ef\u80fd\u989d\u5ea6\u7528\u5b8c\u6216\u7f51\u7edc\u5f02\u5e38\uff0c\u91cd\u8bd5\u6216\u6362\u6a21\u578b\uff09\\n\'\n  sed -e \'s/^/    /\' \"$D.err\" 2>/dev/null | grep -v \'^ *> \' | tail -n 12\nfi\nrm -f \"$D.out\" \"$D.err\" \"$D.rc\"\n"

    return-object v0
.end method

.method private static writeFile(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 5

    .line 353
    nop

    .line 355
    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_0
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 356
    invoke-virtual {v2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v3

    .line 357
    if-eqz v3, :cond_0

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_0

    .line 358
    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    .line 360
    :cond_0
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v2, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 361
    :try_start_1
    const-string v1, "UTF-8"

    invoke-virtual {p1, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/io/FileOutputStream;->write([B)V

    .line 362
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->flush()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 363
    nop

    .line 368
    nop

    .line 370
    :try_start_2
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 372
    goto :goto_0

    .line 371
    :catchall_0
    move-exception p0

    .line 363
    :goto_0
    const/4 p0, 0x1

    return p0

    .line 364
    :catchall_1
    move-exception p1

    move-object v1, v3

    goto :goto_1

    :catchall_2
    move-exception p1

    .line 365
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

    .line 366
    nop

    .line 368
    if-eqz v1, :cond_1

    .line 370
    :try_start_4
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 372
    goto :goto_2

    .line 371
    :catchall_3
    move-exception p0

    .line 366
    :cond_1
    :goto_2
    return v0

    .line 368
    :catchall_4
    move-exception p0

    if-eqz v1, :cond_2

    .line 370
    :try_start_5
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    .line 372
    goto :goto_3

    .line 371
    :catchall_5
    move-exception p1

    .line 374
    :cond_2
    :goto_3
    throw p0
.end method
