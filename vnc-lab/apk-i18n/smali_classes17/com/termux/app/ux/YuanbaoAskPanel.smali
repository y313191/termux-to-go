.class public final Lcom/termux/app/ux/YuanbaoAskPanel;
.super Ljava/lang/Object;
.source "YuanbaoAskPanel.java"


# static fields
.field private static final CHAT_URL:Ljava/lang/String; = "https://yuanbao.tencent.com/chat/naQivTmsDa"

.field private static final POLL_MS:J = 0x4b0L

.field private static final STABLE_NEEDED:I = 0x3

.field private static final TAG:Ljava/lang/String; = "YuanbaoAskPanel"

.field private static final TIMEOUT_MS:J = 0x124f8L

.field private static sActivity:Landroid/app/Activity;

.field private static sAppCtxRef:Landroid/content/Context;

.field private static sAskSeq:I

.field private static sBusy:Z

.field private static sDeadline:J

.field private static sEngineReady:Z

.field private static sMain:Landroid/os/Handler;

.field private static sSendFallbackTried:Z

.field private static sSnapshot:Ljava/lang/String;

.field private static sStable:I

.field private static sWeb:Landroid/webkit/WebView;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 43
    const/4 v0, 0x0

    sput-boolean v0, Lcom/termux/app/ux/YuanbaoAskPanel;->sEngineReady:Z

    .line 44
    sput-boolean v0, Lcom/termux/app/ux/YuanbaoAskPanel;->sBusy:Z

    .line 45
    sput-boolean v0, Lcom/termux/app/ux/YuanbaoAskPanel;->sSendFallbackTried:Z

    .line 49
    const-string v1, ""

    sput-object v1, Lcom/termux/app/ux/YuanbaoAskPanel;->sSnapshot:Ljava/lang/String;

    .line 50
    sput v0, Lcom/termux/app/ux/YuanbaoAskPanel;->sStable:I

    .line 51
    const-wide/16 v1, 0x0

    sput-wide v1, Lcom/termux/app/ux/YuanbaoAskPanel;->sDeadline:J

    .line 52
    sput v0, Lcom/termux/app/ux/YuanbaoAskPanel;->sAskSeq:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    return-void
.end method

.method static synthetic access$000(ILjava/lang/String;)V
    .locals 0

    .line 27
    invoke-static {p0, p1}, Lcom/termux/app/ux/YuanbaoAskPanel;->sendFollowUp(ILjava/lang/String;)V

    return-void
.end method

.method static synthetic access$100(Landroid/content/Context;Ljava/lang/String;I)V
    .locals 0

    .line 27
    invoke-static {p0, p1, p2}, Lcom/termux/app/ux/YuanbaoAskPanel;->startEngine(Landroid/content/Context;Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic access$1000()V
    .locals 0

    .line 27
    invoke-static {}, Lcom/termux/app/ux/YuanbaoAskPanel;->checkAutoSent()V

    return-void
.end method

.method static synthetic access$1100()J
    .locals 2

    .line 27
    sget-wide v0, Lcom/termux/app/ux/YuanbaoAskPanel;->sDeadline:J

    return-wide v0
.end method

.method static synthetic access$1200(Landroid/content/Context;)V
    .locals 0

    .line 27
    invoke-static {p0}, Lcom/termux/app/ux/YuanbaoAskPanel;->diagThenFinish(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$1300(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 27
    invoke-static {p0}, Lcom/termux/app/ux/YuanbaoAskPanel;->unquote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1400()V
    .locals 0

    .line 27
    invoke-static {}, Lcom/termux/app/ux/YuanbaoAskPanel;->schedulePoll()V

    return-void
.end method

.method static synthetic access$1500()Ljava/lang/String;
    .locals 1

    .line 27
    sget-object v0, Lcom/termux/app/ux/YuanbaoAskPanel;->sSnapshot:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1502(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 27
    sput-object p0, Lcom/termux/app/ux/YuanbaoAskPanel;->sSnapshot:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1600()I
    .locals 1

    .line 27
    sget v0, Lcom/termux/app/ux/YuanbaoAskPanel;->sStable:I

    return v0
.end method

.method static synthetic access$1602(I)I
    .locals 0

    .line 27
    sput p0, Lcom/termux/app/ux/YuanbaoAskPanel;->sStable:I

    return p0
.end method

.method static synthetic access$1608()I
    .locals 2

    .line 27
    sget v0, Lcom/termux/app/ux/YuanbaoAskPanel;->sStable:I

    add-int/lit8 v1, v0, 0x1

    sput v1, Lcom/termux/app/ux/YuanbaoAskPanel;->sStable:I

    return v0
.end method

.method static synthetic access$1700(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 27
    invoke-static {p0, p1, p2}, Lcom/termux/app/ux/YuanbaoAskPanel;->finish(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$200()Landroid/content/Context;
    .locals 1

    .line 27
    invoke-static {}, Lcom/termux/app/ux/YuanbaoAskPanel;->appCtxDebug()Landroid/content/Context;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$300(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .line 27
    invoke-static {p0, p1}, Lcom/termux/app/ux/YuanbaoAskPanel;->marker(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$400()Z
    .locals 1

    .line 27
    sget-boolean v0, Lcom/termux/app/ux/YuanbaoAskPanel;->sEngineReady:Z

    return v0
.end method

.method static synthetic access$402(Z)Z
    .locals 0

    .line 27
    sput-boolean p0, Lcom/termux/app/ux/YuanbaoAskPanel;->sEngineReady:Z

    return p0
.end method

.method static synthetic access$500(I)V
    .locals 0

    .line 27
    invoke-static {p0}, Lcom/termux/app/ux/YuanbaoAskPanel;->beginPolling(I)V

    return-void
.end method

.method static synthetic access$600()Landroid/os/Handler;
    .locals 1

    .line 27
    sget-object v0, Lcom/termux/app/ux/YuanbaoAskPanel;->sMain:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$700()Landroid/webkit/WebView;
    .locals 1

    .line 27
    sget-object v0, Lcom/termux/app/ux/YuanbaoAskPanel;->sWeb:Landroid/webkit/WebView;

    return-object v0
.end method

.method static synthetic access$702(Landroid/webkit/WebView;)Landroid/webkit/WebView;
    .locals 0

    .line 27
    sput-object p0, Lcom/termux/app/ux/YuanbaoAskPanel;->sWeb:Landroid/webkit/WebView;

    return-object p0
.end method

.method static synthetic access$800()V
    .locals 0

    .line 27
    invoke-static {}, Lcom/termux/app/ux/YuanbaoAskPanel;->clickSend()V

    return-void
.end method

.method static synthetic access$900()V
    .locals 0

    .line 27
    invoke-static {}, Lcom/termux/app/ux/YuanbaoAskPanel;->pollOnce()V

    return-void
.end method

.method private static appCtxDebug()Landroid/content/Context;
    .locals 1

    .line 215
    sget-object v0, Lcom/termux/app/ux/YuanbaoAskPanel;->sAppCtxRef:Landroid/content/Context;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/termux/app/ux/YuanbaoAskPanel;->sAppCtxRef:Landroid/content/Context;

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/termux/app/ux/YuanbaoAskPanel;->sActivity:Landroid/app/Activity;

    :goto_0
    return-object v0
.end method

.method private static beginPolling(I)V
    .locals 4

    .line 291
    const-string p0, ""

    sput-object p0, Lcom/termux/app/ux/YuanbaoAskPanel;->sSnapshot:Ljava/lang/String;

    .line 292
    const/4 p0, 0x0

    sput p0, Lcom/termux/app/ux/YuanbaoAskPanel;->sStable:I

    .line 293
    sput-boolean p0, Lcom/termux/app/ux/YuanbaoAskPanel;->sSendFallbackTried:Z

    .line 294
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/32 v2, 0x124f8

    add-long/2addr v0, v2

    sput-wide v0, Lcom/termux/app/ux/YuanbaoAskPanel;->sDeadline:J

    .line 295
    invoke-static {}, Lcom/termux/app/ux/YuanbaoAskPanel;->schedulePoll()V

    .line 296
    return-void
.end method

.method private static checkAutoSent()V
    .locals 3

    .line 396
    :try_start_0
    sget-object v0, Lcom/termux/app/ux/YuanbaoAskPanel;->sWeb:Landroid/webkit/WebView;

    if-nez v0, :cond_0

    .line 397
    return-void

    .line 399
    :cond_0
    const-string v0, "(function(){var e=document.querySelector(\'div.ql-editor\');var n=document.querySelectorAll(\'.hyc-common-markdown\').length;return \'ed=\'+((e&&e.innerText)||\'\').trim().length+\' md=\'+n;})();"

    .line 402
    sget-object v1, Lcom/termux/app/ux/YuanbaoAskPanel;->sWeb:Landroid/webkit/WebView;

    new-instance v2, Lcom/termux/app/ux/YuanbaoAskPanel$11;

    invoke-direct {v2}, Lcom/termux/app/ux/YuanbaoAskPanel$11;-><init>()V

    invoke-virtual {v1, v0, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 415
    goto :goto_0

    .line 414
    :catchall_0
    move-exception v0

    .line 416
    :goto_0
    return-void
.end method

.method private static clickSend()V
    .locals 3

    .line 271
    :try_start_0
    const-string v0, "(function(){try{var sels=[\'button[class*=\"send\"]\',\'[class*=\"send\" i] .send-btn\',\'.send-btn\',\'button[aria-label*=\"send\" i]\'];for(var i=0;i<sels.length;i++){var b=document.querySelector(sels[i]);if(b){b.click();return \'clicked:\'+i;}}var ed=document.querySelector(\'div.ql-editor\');if(ed){var kd=new KeyboardEvent(\'keydown\',{key:\'Enter\',code:\'Enter\',keyCode:13,which:13,bubbles:true});ed.dispatchEvent(kd);return \'enter\';}return \'no-btn\';}catch(e){return \'err:\'+e;}})();"

    .line 279
    sget-object v1, Lcom/termux/app/ux/YuanbaoAskPanel;->sWeb:Landroid/webkit/WebView;

    new-instance v2, Lcom/termux/app/ux/YuanbaoAskPanel$6;

    invoke-direct {v2}, Lcom/termux/app/ux/YuanbaoAskPanel$6;-><init>()V

    invoke-virtual {v1, v0, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 286
    goto :goto_0

    .line 285
    :catchall_0
    move-exception v0

    .line 287
    :goto_0
    return-void
.end method

.method private static diagThenFinish(Landroid/content/Context;)V
    .locals 3

    .line 374
    :try_start_0
    const-string v0, "(function(){var n=document.querySelectorAll(\'.hyc-common-markdown\').length;var e=document.querySelector(\'div.ql-editor\');var b=document.querySelector(\'[class*=\"send\"]\');return \'answers=\'+n+\' editorChars=\'+((e&&e.innerText)||\'\').trim().length+\' sendBtn=\'+(b?\'yes\':\'no\');})();"

    .line 379
    sget-object v1, Lcom/termux/app/ux/YuanbaoAskPanel;->sWeb:Landroid/webkit/WebView;

    new-instance v2, Lcom/termux/app/ux/YuanbaoAskPanel$10;

    invoke-direct {v2, p0}, Lcom/termux/app/ux/YuanbaoAskPanel$10;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v0, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 390
    goto :goto_0

    .line 388
    :catchall_0
    move-exception v0

    .line 389
    const/4 v0, 0x0

    const-string v1, "timeout"

    invoke-static {p0, v0, v1}, Lcom/termux/app/ux/YuanbaoAskPanel;->finish(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 391
    :goto_0
    return-void
.end method

.method private static finish(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    .line 466
    const/4 v0, 0x0

    sput-boolean v0, Lcom/termux/app/ux/YuanbaoAskPanel;->sBusy:Z

    .line 468
    if-nez p0, :cond_0

    .line 469
    :try_start_0
    invoke-static {}, Lcom/termux/app/ux/YuanbaoAskPanel;->nullSafeCtx()Landroid/content/Context;

    move-result-object p0

    const-string p1, "finish no-ctx"

    invoke-static {p0, p1}, Lcom/termux/app/ux/YuanbaoAskPanel;->marker(Landroid/content/Context;Ljava/lang/String;)V

    .line 470
    return-void

    .line 472
    :cond_0
    if-eqz p2, :cond_1

    .line 473
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "--- yuanbao failed: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " (engine kept, ask again) ---"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/termux/app/ux/YuanbaoAskPanel;->writeTerm(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 474
    return-void

    .line 476
    :cond_1
    const-string p2, ""

    if-nez p1, :cond_2

    move-object p1, p2

    goto :goto_0

    :cond_2
    :try_start_1
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 477
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_3

    .line 478
    const-string p1, "--- yuanbao: no answer received; check network or try again ---"

    invoke-static {p0, p1}, Lcom/termux/app/ux/YuanbaoAskPanel;->writeTerm(Landroid/content/Context;Ljava/lang/String;)V

    .line 479
    return-void

    .line 481
    :cond_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 482
    const-string v2, "\r\n\u001b[36m--- yuanbao answer ---\u001b[0m\r\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 483
    const-string v2, "\n"

    invoke-virtual {p1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 484
    nop

    :goto_1
    array-length v3, v2

    if-ge v0, v3, :cond_5

    .line 485
    aget-object v3, v2, v0

    const-string v4, "\r"

    invoke-virtual {v3, v4, p2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 486
    array-length v3, v2

    add-int/lit8 v3, v3, -0x1

    if-ge v0, v3, :cond_4

    .line 487
    const-string v3, "\r\n"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 484
    :cond_4
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 490
    :cond_5
    const-string p2, "\r\n\u001b[36m--- end (select text + ask yuanbao again to follow up) ---\u001b[0m\r\n"

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 491
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/termux/app/ux/YuanbaoAskPanel;->writeTerm(Landroid/content/Context;Ljava/lang/String;)V

    .line 492
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "answer#len="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/termux/app/ux/YuanbaoAskPanel;->marker(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 495
    goto :goto_2

    .line 493
    :catchall_0
    move-exception p0

    .line 494
    invoke-static {}, Lcom/termux/app/ux/YuanbaoAskPanel;->nullSafeCtx()Landroid/content/Context;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "finish-failed "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/termux/app/ux/YuanbaoAskPanel;->marker(Landroid/content/Context;Ljava/lang/String;)V

    .line 496
    :goto_2
    return-void
.end method

.method private static marker(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    .line 59
    :try_start_0
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "yuanbao_marker.txt"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 60
    new-instance p0, Ljava/io/FileWriter;

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Ljava/io/FileWriter;-><init>(Ljava/io/File;Z)V

    .line 61
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\n"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/FileWriter;->write(Ljava/lang/String;)V

    .line 62
    invoke-virtual {p0}, Ljava/io/FileWriter;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 64
    goto :goto_0

    .line 63
    :catchall_0
    move-exception p0

    .line 65
    :goto_0
    return-void
.end method

.method private static nullSafeCtx()Landroid/content/Context;
    .locals 1

    .line 499
    sget-object v0, Lcom/termux/app/ux/YuanbaoAskPanel;->sAppCtxRef:Landroid/content/Context;

    return-object v0
.end method

.method private static oneLine(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 119
    const-string v0, "\r"

    const-string v1, " "

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\n"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static pollOnce()V
    .locals 6

    .line 311
    invoke-static {}, Lcom/termux/app/ux/YuanbaoAskPanel;->appCtxDebug()Landroid/content/Context;

    move-result-object v0

    .line 313
    :try_start_0
    sget-object v1, Lcom/termux/app/ux/YuanbaoAskPanel;->sWeb:Landroid/webkit/WebView;

    if-eqz v1, :cond_2

    sget-boolean v1, Lcom/termux/app/ux/YuanbaoAskPanel;->sEngineReady:Z

    if-nez v1, :cond_0

    goto :goto_0

    .line 321
    :cond_0
    sget-boolean v1, Lcom/termux/app/ux/YuanbaoAskPanel;->sSendFallbackTried:Z

    if-nez v1, :cond_1

    .line 322
    const/4 v1, 0x1

    sput-boolean v1, Lcom/termux/app/ux/YuanbaoAskPanel;->sSendFallbackTried:Z

    .line 323
    sget-object v1, Lcom/termux/app/ux/YuanbaoAskPanel;->sMain:Landroid/os/Handler;

    new-instance v2, Lcom/termux/app/ux/YuanbaoAskPanel$8;

    invoke-direct {v2}, Lcom/termux/app/ux/YuanbaoAskPanel$8;-><init>()V

    const-wide/16 v3, 0x1770

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 329
    :cond_1
    const-string v1, "(function(){try{var nodes=document.querySelectorAll(\'.hyc-common-markdown,[class*=\"agent-chat__answer\"] [class*=\"markdown\"],[class*=\"agent-chat__answer\"]\');if(!nodes.length)return \'\';var last=nodes[nodes.length-1];return (last.innerText||\'\').trim();}catch(e){return \'\';}})();"

    .line 335
    sget-object v2, Lcom/termux/app/ux/YuanbaoAskPanel;->sWeb:Landroid/webkit/WebView;

    new-instance v3, Lcom/termux/app/ux/YuanbaoAskPanel$9;

    invoke-direct {v3, v0}, Lcom/termux/app/ux/YuanbaoAskPanel$9;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v1, v3}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    .line 368
    goto :goto_2

    .line 314
    :cond_2
    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sget-wide v3, Lcom/termux/app/ux/YuanbaoAskPanel;->sDeadline:J

    cmp-long v5, v1, v3

    if-lez v5, :cond_3

    .line 315
    const-string v1, "timeout before page ready"

    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Lcom/termux/app/ux/YuanbaoAskPanel;->finish(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 317
    :cond_3
    invoke-static {}, Lcom/termux/app/ux/YuanbaoAskPanel;->schedulePoll()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 319
    :goto_1
    return-void

    .line 365
    :catchall_0
    move-exception v1

    .line 366
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "poll-failed "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/termux/app/ux/YuanbaoAskPanel;->marker(Landroid/content/Context;Ljava/lang/String;)V

    .line 367
    invoke-static {}, Lcom/termux/app/ux/YuanbaoAskPanel;->schedulePoll()V

    .line 369
    :goto_2
    return-void
.end method

.method private static schedulePoll()V
    .locals 4

    .line 299
    sget-object v0, Lcom/termux/app/ux/YuanbaoAskPanel;->sMain:Landroid/os/Handler;

    if-nez v0, :cond_0

    .line 300
    const/4 v0, 0x0

    sput-boolean v0, Lcom/termux/app/ux/YuanbaoAskPanel;->sBusy:Z

    .line 301
    return-void

    .line 303
    :cond_0
    sget-object v0, Lcom/termux/app/ux/YuanbaoAskPanel;->sMain:Landroid/os/Handler;

    new-instance v1, Lcom/termux/app/ux/YuanbaoAskPanel$7;

    invoke-direct {v1}, Lcom/termux/app/ux/YuanbaoAskPanel$7;-><init>()V

    const-wide/16 v2, 0x4b0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 308
    return-void
.end method

.method private static sendFollowUp(ILjava/lang/String;)V
    .locals 5

    .line 221
    const-string v0, ""

    :try_start_0
    sput-object v0, Lcom/termux/app/ux/YuanbaoAskPanel;->sSnapshot:Ljava/lang/String;

    .line 222
    const/4 v1, 0x0

    sput v1, Lcom/termux/app/ux/YuanbaoAskPanel;->sStable:I

    .line 223
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const-wide/32 v3, 0x124f8

    add-long/2addr v1, v3

    sput-wide v1, Lcom/termux/app/ux/YuanbaoAskPanel;->sDeadline:J

    .line 224
    const-string v1, "\\"

    const-string v2, "\\\\"

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "\""

    const-string v3, "\\\""

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "\n"

    const-string v3, "\\n"

    .line 225
    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "\r"

    invoke-virtual {v1, v2, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 226
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "(function(){try{var ed=document.querySelector(\'div.ql-editor\');if(!ed){return \'no-editor\';}ed.focus();var dt=new DataTransfer();dt.setData(\'text/plain\',\'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\');var ev=new ClipboardEvent(\'paste\',{clipboardData:dt,bubbles:true,cancelable:true});ed.dispatchEvent(ev);return \'ok\';}catch(e){return \'err:\'+e;}})();"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 233
    sget-object v1, Lcom/termux/app/ux/YuanbaoAskPanel;->sWeb:Landroid/webkit/WebView;

    new-instance v2, Lcom/termux/app/ux/YuanbaoAskPanel$5;

    invoke-direct {v2, p0, p1}, Lcom/termux/app/ux/YuanbaoAskPanel$5;-><init>(ILjava/lang/String;)V

    invoke-virtual {v1, v0, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 266
    goto :goto_0

    .line 263
    :catchall_0
    move-exception p1

    .line 264
    invoke-static {}, Lcom/termux/app/ux/YuanbaoAskPanel;->appCtxDebug()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "followup-failed "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/termux/app/ux/YuanbaoAskPanel;->marker(Landroid/content/Context;Ljava/lang/String;)V

    .line 265
    invoke-static {p0}, Lcom/termux/app/ux/YuanbaoAskPanel;->beginPolling(I)V

    .line 267
    :goto_0
    return-void
.end method

.method public static show(Landroid/content/Context;Ljava/lang/String;)V
    .locals 4

    .line 70
    const/4 v0, 0x0

    :try_start_0
    instance-of v1, p0, Landroid/app/Activity;

    if-eqz v1, :cond_0

    .line 71
    move-object v1, p0

    check-cast v1, Landroid/app/Activity;

    sput-object v1, Lcom/termux/app/ux/YuanbaoAskPanel;->sActivity:Landroid/app/Activity;

    .line 73
    :cond_0
    sget-boolean v1, Lcom/termux/app/ux/YuanbaoAskPanel;->sBusy:Z

    if-eqz v1, :cond_1

    .line 74
    const-string p1, "--- yuanbao: still working on previous question, please wait ---"

    invoke-static {p0, p1}, Lcom/termux/app/ux/YuanbaoAskPanel;->writeTerm(Landroid/content/Context;Ljava/lang/String;)V

    .line 75
    return-void

    .line 77
    :cond_1
    const/4 v1, 0x1

    sput-boolean v1, Lcom/termux/app/ux/YuanbaoAskPanel;->sBusy:Z

    .line 78
    sget-object v2, Lcom/termux/app/ux/YuanbaoAskPanel;->sMain:Landroid/os/Handler;

    if-nez v2, :cond_2

    .line 79
    new-instance v2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v2, Lcom/termux/app/ux/YuanbaoAskPanel;->sMain:Landroid/os/Handler;

    .line 81
    :cond_2
    if-nez p1, :cond_3

    const-string p1, ""

    goto :goto_0

    :cond_3
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 82
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_4

    .line 83
    const-string p1, "--- yuanbao: empty selection ---"

    invoke-static {p0, p1}, Lcom/termux/app/ux/YuanbaoAskPanel;->writeTerm(Landroid/content/Context;Ljava/lang/String;)V

    .line 84
    sput-boolean v0, Lcom/termux/app/ux/YuanbaoAskPanel;->sBusy:Z

    .line 85
    return-void

    .line 87
    :cond_4
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x4b0

    if-le v2, v3, :cond_5

    .line 88
    invoke-virtual {p1, v0, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 90
    :cond_5
    sget v2, Lcom/termux/app/ux/YuanbaoAskPanel;->sAskSeq:I

    add-int/2addr v2, v1

    sput v2, Lcom/termux/app/ux/YuanbaoAskPanel;->sAskSeq:I

    .line 91
    sget v1, Lcom/termux/app/ux/YuanbaoAskPanel;->sAskSeq:I

    .line 92
    nop

    .line 93
    nop

    .line 94
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "--- yuanbao ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "] asking: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {p1}, Lcom/termux/app/ux/YuanbaoAskPanel;->oneLine(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/termux/app/ux/YuanbaoAskPanel;->writeTerm(Landroid/content/Context;Ljava/lang/String;)V

    .line 95
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ask#"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " engine="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-boolean v3, Lcom/termux/app/ux/YuanbaoAskPanel;->sEngineReady:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " q="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {p1}, Lcom/termux/app/ux/YuanbaoAskPanel;->oneLine(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/termux/app/ux/YuanbaoAskPanel;->marker(Landroid/content/Context;Ljava/lang/String;)V

    .line 96
    sget-boolean v2, Lcom/termux/app/ux/YuanbaoAskPanel;->sEngineReady:Z

    if-eqz v2, :cond_6

    sget-object v2, Lcom/termux/app/ux/YuanbaoAskPanel;->sWeb:Landroid/webkit/WebView;

    if-eqz v2, :cond_6

    .line 98
    sget-object v2, Lcom/termux/app/ux/YuanbaoAskPanel;->sMain:Landroid/os/Handler;

    new-instance v3, Lcom/termux/app/ux/YuanbaoAskPanel$1;

    invoke-direct {v3, v1, p1}, Lcom/termux/app/ux/YuanbaoAskPanel$1;-><init>(ILjava/lang/String;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_1

    .line 105
    :cond_6
    nop

    .line 106
    sget-object v2, Lcom/termux/app/ux/YuanbaoAskPanel;->sMain:Landroid/os/Handler;

    new-instance v3, Lcom/termux/app/ux/YuanbaoAskPanel$2;

    invoke-direct {v3, p0, p1, v1}, Lcom/termux/app/ux/YuanbaoAskPanel$2;-><init>(Landroid/content/Context;Ljava/lang/String;I)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 115
    :goto_1
    goto :goto_2

    .line 112
    :catchall_0
    move-exception p1

    .line 113
    sput-boolean v0, Lcom/termux/app/ux/YuanbaoAskPanel;->sBusy:Z

    .line 114
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "show-failed "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/termux/app/ux/YuanbaoAskPanel;->marker(Landroid/content/Context;Ljava/lang/String;)V

    .line 116
    :goto_2
    return-void
.end method

.method private static startEngine(Landroid/content/Context;Ljava/lang/String;I)V
    .locals 4

    .line 125
    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Lcom/termux/app/ux/YuanbaoAskPanel;->sActivity:Landroid/app/Activity;

    if-eqz v1, :cond_0

    sget-object p0, Lcom/termux/app/ux/YuanbaoAskPanel;->sActivity:Landroid/app/Activity;

    .line 126
    :cond_0
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v1, Lcom/termux/app/ux/YuanbaoAskPanel;->sMain:Landroid/os/Handler;

    .line 127
    new-instance v1, Landroid/webkit/WebView;

    invoke-direct {v1, p0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    .line 128
    sput-object v1, Lcom/termux/app/ux/YuanbaoAskPanel;->sWeb:Landroid/webkit/WebView;

    .line 129
    invoke-virtual {v1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p0

    .line 130
    const/4 v2, 0x1

    invoke-virtual {p0, v2}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 131
    invoke-virtual {p0, v2}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 132
    invoke-virtual {p0, v2}, Landroid/webkit/WebSettings;->setDatabaseEnabled(Z)V

    .line 135
    invoke-virtual {p0, v0}, Landroid/webkit/WebSettings;->setBlockNetworkImage(Z)V

    .line 136
    invoke-virtual {p0, v2}, Landroid/webkit/WebSettings;->setAllowFileAccess(Z)V

    .line 137
    invoke-virtual {p0, v2}, Landroid/webkit/WebSettings;->setLoadWithOverviewMode(Z)V

    .line 138
    invoke-virtual {p0, v2}, Landroid/webkit/WebSettings;->setUseWideViewPort(Z)V

    .line 139
    invoke-virtual {p0, v0}, Landroid/webkit/WebSettings;->setSupportZoom(Z)V

    .line 140
    invoke-virtual {p0, v0}, Landroid/webkit/WebSettings;->setMediaPlaybackRequiresUserGesture(Z)V

    .line 141
    invoke-virtual {p0, v0}, Landroid/webkit/WebSettings;->setJavaScriptCanOpenWindowsAutomatically(Z)V

    .line 142
    invoke-virtual {p0, v0}, Landroid/webkit/WebSettings;->setSupportMultipleWindows(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 144
    :try_start_1
    const-string v3, "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Safari/537.36"

    invoke-virtual {p0, v3}, Landroid/webkit/WebSettings;->setUserAgentString(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 147
    goto :goto_0

    .line 146
    :catchall_0
    move-exception p0

    .line 148
    :goto_0
    :try_start_2
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object p0

    .line 149
    invoke-virtual {p0, v2}, Landroid/webkit/CookieManager;->setAcceptCookie(Z)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 151
    :try_start_3
    invoke-virtual {p0, v1, v2}, Landroid/webkit/CookieManager;->setAcceptThirdPartyCookies(Landroid/webkit/WebView;Z)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 153
    goto :goto_1

    .line 152
    :catchall_1
    move-exception p0

    .line 155
    :goto_1
    :try_start_4
    new-instance p0, Lcom/termux/app/ux/YuanbaoAskPanel$3;

    invoke-direct {p0}, Lcom/termux/app/ux/YuanbaoAskPanel$3;-><init>()V

    invoke-virtual {v1, p0}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 178
    new-instance p0, Lcom/termux/app/ux/YuanbaoAskPanel$4;

    invoke-direct {p0, p2}, Lcom/termux/app/ux/YuanbaoAskPanel$4;-><init>(I)V

    invoke-virtual {v1, p0}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 198
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "https://yuanbao.tencent.com/chat/naQivTmsDa?prompt="

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, "UTF-8"

    invoke-static {p1, p2}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "&autoSend=1"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 199
    invoke-static {}, Lcom/termux/app/ux/YuanbaoAskPanel;->appCtxDebug()Landroid/content/Context;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "load "

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/termux/app/ux/YuanbaoAskPanel;->marker(Landroid/content/Context;Ljava/lang/String;)V

    .line 200
    invoke-virtual {v1, p0}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 201
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p0

    const-wide/32 v1, 0x124f8

    add-long/2addr p0, v1

    sput-wide p0, Lcom/termux/app/ux/YuanbaoAskPanel;->sDeadline:J

    .line 202
    invoke-static {}, Lcom/termux/app/ux/YuanbaoAskPanel;->schedulePoll()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 208
    goto :goto_2

    .line 203
    :catchall_2
    move-exception p0

    .line 204
    sput-boolean v0, Lcom/termux/app/ux/YuanbaoAskPanel;->sBusy:Z

    .line 205
    invoke-static {}, Lcom/termux/app/ux/YuanbaoAskPanel;->appCtxDebug()Landroid/content/Context;

    move-result-object p1

    .line 206
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "startEngine-failed "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/termux/app/ux/YuanbaoAskPanel;->marker(Landroid/content/Context;Ljava/lang/String;)V

    .line 207
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "--- yuanbao failed: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, " ---"

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/termux/app/ux/YuanbaoAskPanel;->writeTerm(Landroid/content/Context;Ljava/lang/String;)V

    .line 209
    :goto_2
    return-void
.end method

.method private static unquote(Ljava/lang/String;)Ljava/lang/String;
    .locals 9

    .line 420
    if-nez p0, :cond_0

    .line 421
    const/4 p0, 0x0

    return-object p0

    .line 423
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 424
    const-string v0, "null"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    const-string v0, "\"\""

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto/16 :goto_3

    .line 427
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/16 v3, 0x22

    const/4 v4, 0x1

    if-lt v0, v2, :cond_2

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ne v0, v3, :cond_2

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v4

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ne v0, v3, :cond_2

    .line 428
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v4

    invoke-virtual {p0, v4, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 430
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 431
    nop

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_9

    .line 432
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 433
    const/16 v5, 0x5c

    if-ne v2, v5, :cond_8

    add-int/lit8 v6, v1, 0x1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v7

    if-ge v6, v7, :cond_8

    .line 434
    invoke-virtual {p0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v7

    .line 435
    const/16 v8, 0x6e

    if-ne v7, v8, :cond_3

    .line 436
    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 437
    move v1, v6

    goto :goto_1

    .line 438
    :cond_3
    const/16 v8, 0x74

    if-ne v7, v8, :cond_4

    .line 439
    const/16 v1, 0x9

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 440
    move v1, v6

    goto :goto_1

    .line 441
    :cond_4
    if-ne v7, v3, :cond_5

    .line 442
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 443
    move v1, v6

    goto :goto_1

    .line 444
    :cond_5
    if-ne v7, v5, :cond_6

    .line 445
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 446
    move v1, v6

    goto :goto_1

    .line 447
    :cond_6
    const/16 v5, 0x75

    if-ne v7, v5, :cond_7

    add-int/lit8 v5, v1, 0x5

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v6

    if-ge v5, v6, :cond_7

    .line 449
    add-int/lit8 v6, v1, 0x2

    add-int/lit8 v7, v1, 0x6

    :try_start_0
    invoke-virtual {p0, v6, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    const/16 v7, 0x10

    invoke-static {v6, v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v6

    int-to-char v6, v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 450
    nop

    .line 453
    move v1, v5

    goto :goto_1

    .line 451
    :catch_0
    move-exception v5

    .line 452
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 453
    goto :goto_1

    .line 455
    :cond_7
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 457
    :goto_1
    goto :goto_2

    .line 458
    :cond_8
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 431
    :goto_2
    add-int/2addr v1, v4

    goto :goto_0

    .line 461
    :cond_9
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 425
    :cond_a
    :goto_3
    const-string p0, ""

    return-object p0
.end method

.method private static writeTerm(Landroid/content/Context;Ljava/lang/String;)V
    .locals 13

    .line 505
    :try_start_0
    sget-object v0, Lcom/termux/app/ux/YuanbaoAskPanel;->sActivity:Landroid/app/Activity;

    .line 506
    if-nez v0, :cond_0

    instance-of v1, p0, Landroid/app/Activity;

    if-eqz v1, :cond_0

    .line 507
    move-object v0, p0

    check-cast v0, Landroid/app/Activity;

    .line 509
    :cond_0
    if-nez v0, :cond_1

    .line 510
    return-void

    .line 512
    :cond_1
    sget-object v1, Lcom/termux/app/ux/YuanbaoAskPanel;->sAppCtxRef:Landroid/content/Context;

    if-nez v1, :cond_2

    .line 513
    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    sput-object v1, Lcom/termux/app/ux/YuanbaoAskPanel;->sAppCtxRef:Landroid/content/Context;

    .line 515
    :cond_2
    const-string v1, "com.termux.app.TermuxActivity"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 516
    const-string v2, "getCurrentSession"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 517
    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 518
    if-nez v1, :cond_3

    .line 519
    const-string p1, "writeTerm: session null"

    invoke-static {v0, p1}, Lcom/termux/app/ux/YuanbaoAskPanel;->marker(Landroid/content/Context;Ljava/lang/String;)V

    .line 520
    return-void

    .line 522
    :cond_3
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    .line 523
    nop

    .line 524
    invoke-virtual {v2}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v2

    array-length v4, v2

    const/4 v5, 0x0

    :goto_0
    const/4 v6, 0x2

    const/4 v7, 0x3

    const/4 v8, 0x1

    if-ge v5, v4, :cond_5

    aget-object v9, v2, v5

    .line 525
    invoke-virtual {v9}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v10

    .line 526
    invoke-virtual {v9}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v11

    const-string v12, "write"

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_4

    array-length v11, v10

    if-ne v11, v7, :cond_4

    aget-object v11, v10, v3

    const-class v12, [B

    if-ne v11, v12, :cond_4

    aget-object v11, v10, v8

    sget-object v12, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v11, v12, :cond_4

    aget-object v10, v10, v6

    sget-object v11, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v10, v11, :cond_4

    .line 528
    nop

    .line 529
    goto :goto_1

    .line 524
    :cond_4
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_5
    const/4 v9, 0x0

    .line 532
    :goto_1
    if-nez v9, :cond_6

    .line 533
    const-string p1, "writeTerm: no write(byte[],int,int) method"

    invoke-static {v0, p1}, Lcom/termux/app/ux/YuanbaoAskPanel;->marker(Landroid/content/Context;Ljava/lang/String;)V

    .line 534
    return-void

    .line 536
    :cond_6
    const-string v0, "UTF-8"

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    .line 537
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    array-length v2, p1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-array v4, v7, [Ljava/lang/Object;

    aput-object p1, v4, v3

    aput-object v0, v4, v8

    aput-object v2, v4, v6

    invoke-virtual {v9, v1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 543
    goto :goto_2

    .line 538
    :catchall_0
    move-exception p1

    .line 540
    :try_start_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "writeTerm-failed "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/termux/app/ux/YuanbaoAskPanel;->marker(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 542
    goto :goto_2

    .line 541
    :catchall_1
    move-exception p0

    .line 544
    :goto_2
    return-void
.end method
