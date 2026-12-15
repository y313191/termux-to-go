.class public final Lcom/termux/app/ux/UxWebDebug;
.super Ljava/lang/Object;
.source "UxWebDebug.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/termux/app/ux/UxWebDebug$Channel;,
        Lcom/termux/app/ux/UxWebDebug$Entry;,
        Lcom/termux/app/ux/UxWebDebug$Reply;,
        Lcom/termux/app/ux/UxWebDebug$Panel;,
        Lcom/termux/app/ux/UxWebDebug$Host;
    }
.end annotation


# static fields
.field private static final CHANNELS:Ljava/util/IdentityHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/IdentityHashMap<",
            "Lorg/mozilla/geckoview/GeckoSession;",
            "Lcom/termux/app/ux/UxWebDebug$Channel;",
            ">;"
        }
    .end annotation
.end field

.field private static final DELEGATE:Lorg/mozilla/geckoview/WebExtension$MessageDelegate;

.field private static final LOCK:Ljava/lang/Object;

.field private static final MAIN:Landroid/os/Handler;

.field private static final MAX_LOGS:I = 0x1f4

.field private static final MAX_NET:I = 0xc8

.field private static final NEXT_ID:Ljava/util/concurrent/atomic/AtomicInteger;

.field private static final PANELS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/termux/app/ux/UxWebDebug$Panel;",
            ">;"
        }
    .end annotation
.end field

.field private static final PENDING:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Lcom/termux/app/ux/UxWebDebug$Reply;",
            ">;"
        }
    .end annotation
.end field

.field private static final SESSIONS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/ref/WeakReference<",
            "Lorg/mozilla/geckoview/GeckoSession;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final TAG:Ljava/lang/String; = "UXWEBDEBUG"

.field private static volatile sExt:Lorg/mozilla/geckoview/WebExtension;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 80
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/termux/app/ux/UxWebDebug;->LOCK:Ljava/lang/Object;

    .line 81
    new-instance v0, Ljava/util/IdentityHashMap;

    invoke-direct {v0}, Ljava/util/IdentityHashMap;-><init>()V

    sput-object v0, Lcom/termux/app/ux/UxWebDebug;->CHANNELS:Ljava/util/IdentityHashMap;

    .line 82
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/termux/app/ux/UxWebDebug;->PANELS:Ljava/util/List;

    .line 83
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/termux/app/ux/UxWebDebug;->MAIN:Landroid/os/Handler;

    .line 84
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    sput-object v0, Lcom/termux/app/ux/UxWebDebug;->NEXT_ID:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 85
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/termux/app/ux/UxWebDebug;->PENDING:Ljava/util/HashMap;

    .line 90
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/termux/app/ux/UxWebDebug;->SESSIONS:Ljava/util/List;

    .line 91
    new-instance v0, Lcom/termux/app/ux/UxWebDebug$1;

    invoke-direct {v0}, Lcom/termux/app/ux/UxWebDebug$1;-><init>()V

    sput-object v0, Lcom/termux/app/ux/UxWebDebug;->DELEGATE:Lorg/mozilla/geckoview/WebExtension$MessageDelegate;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 98
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 99
    return-void
.end method

.method static synthetic access$000(Lorg/mozilla/geckoview/WebExtension$Port;)V
    .locals 0

    .line 74
    invoke-static {p0}, Lcom/termux/app/ux/UxWebDebug;->handleConnect(Lorg/mozilla/geckoview/WebExtension$Port;)V

    return-void
.end method

.method static synthetic access$102(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/WebExtension;
    .locals 0

    .line 74
    sput-object p0, Lcom/termux/app/ux/UxWebDebug;->sExt:Lorg/mozilla/geckoview/WebExtension;

    return-object p0
.end method

.method static synthetic access$1300(II)I
    .locals 0

    .line 74
    invoke-static {p0, p1}, Lcom/termux/app/ux/UxWebDebug;->withAlpha(II)I

    move-result p0

    return p0
.end method

.method static synthetic access$1900(Ljava/lang/String;III)I
    .locals 0

    .line 74
    invoke-static {p0, p1, p2, p3}, Lcom/termux/app/ux/UxWebDebug;->colorFor(Ljava/lang/String;III)I

    move-result p0

    return p0
.end method

.method static synthetic access$200()Lorg/mozilla/geckoview/WebExtension$MessageDelegate;
    .locals 1

    .line 74
    sget-object v0, Lcom/termux/app/ux/UxWebDebug;->DELEGATE:Lorg/mozilla/geckoview/WebExtension$MessageDelegate;

    return-object v0
.end method

.method static synthetic access$2000(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 0

    .line 74
    invoke-static {p0}, Lcom/termux/app/ux/UxWebDebug;->clearLogs(Lorg/mozilla/geckoview/GeckoSession;)V

    return-void
.end method

.method static synthetic access$2600()Ljava/util/IdentityHashMap;
    .locals 1

    .line 74
    sget-object v0, Lcom/termux/app/ux/UxWebDebug;->CHANNELS:Ljava/util/IdentityHashMap;

    return-object v0
.end method

.method static synthetic access$2900(J)Ljava/lang/String;
    .locals 0

    .line 74
    invoke-static {p0, p1}, Lcom/termux/app/ux/UxWebDebug;->humanSize(J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300()V
    .locals 0

    .line 74
    invoke-static {}, Lcom/termux/app/ux/UxWebDebug;->bindPendingSessions()V

    return-void
.end method

.method static synthetic access$3000(D)Ljava/lang/String;
    .locals 0

    .line 74
    invoke-static {p0, p1}, Lcom/termux/app/ux/UxWebDebug;->humanDuration(D)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$3500(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 74
    invoke-static {p0}, Lcom/termux/app/ux/UxWebDebug;->shortUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$400(Lcom/termux/app/ux/UxWebDebug$Channel;Ljava/lang/Object;)V
    .locals 0

    .line 74
    invoke-static {p0, p1}, Lcom/termux/app/ux/UxWebDebug;->handlePortMessage(Lcom/termux/app/ux/UxWebDebug$Channel;Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$500()Ljava/lang/Object;
    .locals 1

    .line 74
    sget-object v0, Lcom/termux/app/ux/UxWebDebug;->LOCK:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$600(Lcom/termux/app/ux/UxWebDebug$Channel;Lcom/termux/app/ux/UxWebDebug$Entry;Z)V
    .locals 0

    .line 74
    invoke-static {p0, p1, p2}, Lcom/termux/app/ux/UxWebDebug;->dispatch(Lcom/termux/app/ux/UxWebDebug$Channel;Lcom/termux/app/ux/UxWebDebug$Entry;Z)V

    return-void
.end method

.method static synthetic access$700()Ljava/util/List;
    .locals 1

    .line 74
    sget-object v0, Lcom/termux/app/ux/UxWebDebug;->PANELS:Ljava/util/List;

    return-object v0
.end method

.method private static applySessionDelegate(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 3

    .line 213
    const-string v0, "UXWEBDEBUG"

    :try_start_0
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getWebExtensionController()Lorg/mozilla/geckoview/WebExtension$SessionController;

    move-result-object p1

    sget-object v1, Lcom/termux/app/ux/UxWebDebug;->DELEGATE:Lorg/mozilla/geckoview/WebExtension$MessageDelegate;

    const-string v2, "webdebug"

    invoke-virtual {p1, p0, v1, v2}, Lorg/mozilla/geckoview/WebExtension$SessionController;->setMessageDelegate(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/WebExtension$MessageDelegate;Ljava/lang/String;)V

    .line 214
    const-string p0, "bound session delegate"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 217
    goto :goto_0

    .line 215
    :catchall_0
    move-exception p0

    .line 216
    const-string p1, "bind session err"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 218
    :goto_0
    return-void
.end method

.method private static bindPendingSessions()V
    .locals 5

    .line 190
    sget-object v0, Lcom/termux/app/ux/UxWebDebug;->sExt:Lorg/mozilla/geckoview/WebExtension;

    .line 191
    if-nez v0, :cond_0

    .line 192
    return-void

    .line 194
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 195
    sget-object v2, Lcom/termux/app/ux/UxWebDebug;->LOCK:Ljava/lang/Object;

    monitor-enter v2

    .line 196
    :try_start_0
    sget-object v3, Lcom/termux/app/ux/UxWebDebug;->SESSIONS:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    .line 197
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 198
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/ref/WeakReference;

    invoke-virtual {v4}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/mozilla/geckoview/GeckoSession;

    .line 199
    if-nez v4, :cond_1

    .line 200
    invoke-interface {v3}, Ljava/util/Iterator;->remove()V

    goto :goto_1

    .line 202
    :cond_1
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 204
    :goto_1
    goto :goto_0

    .line 205
    :cond_2
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 206
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/geckoview/GeckoSession;

    .line 207
    invoke-static {v0, v2}, Lcom/termux/app/ux/UxWebDebug;->applySessionDelegate(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 208
    goto :goto_2

    .line 209
    :cond_3
    return-void

    .line 205
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public static bindSession(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 5

    .line 165
    if-nez p0, :cond_0

    .line 166
    return-void

    .line 168
    :cond_0
    sget-object v0, Lcom/termux/app/ux/UxWebDebug;->sExt:Lorg/mozilla/geckoview/WebExtension;

    .line 169
    sget-object v1, Lcom/termux/app/ux/UxWebDebug;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 170
    nop

    .line 171
    :try_start_0
    sget-object v2, Lcom/termux/app/ux/UxWebDebug;->SESSIONS:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    .line 172
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    .line 173
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/ref/WeakReference;

    invoke-virtual {v4}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/mozilla/geckoview/GeckoSession;

    .line 174
    if-nez v4, :cond_1

    .line 175
    invoke-interface {v2}, Ljava/util/Iterator;->remove()V

    goto :goto_1

    .line 176
    :cond_1
    if-ne v4, p0, :cond_2

    .line 177
    const/4 v3, 0x1

    .line 179
    :cond_2
    :goto_1
    goto :goto_0

    .line 180
    :cond_3
    if-nez v3, :cond_4

    .line 181
    sget-object v2, Lcom/termux/app/ux/UxWebDebug;->SESSIONS:Ljava/util/List;

    new-instance v3, Ljava/lang/ref/WeakReference;

    invoke-direct {v3, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 183
    :cond_4
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 184
    if-eqz v0, :cond_5

    .line 185
    invoke-static {v0, p0}, Lcom/termux/app/ux/UxWebDebug;->applySessionDelegate(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 187
    :cond_5
    return-void

    .line 183
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static buildPanel(Landroid/app/Activity;Lcom/termux/app/ux/UxWebDebug$Host;IIIIII)Landroid/view/View;
    .locals 9

    .line 639
    new-instance v0, Lcom/termux/app/ux/UxWebDebug$Panel;

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    move v7, p6

    move/from16 v8, p7

    invoke-direct/range {v0 .. v8}, Lcom/termux/app/ux/UxWebDebug$Panel;-><init>(Landroid/app/Activity;Lcom/termux/app/ux/UxWebDebug$Host;IIIIII)V

    .line 640
    iget-object p0, v0, Lcom/termux/app/ux/UxWebDebug$Panel;->wrapper:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method private static clearLogs(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 2

    .line 554
    sget-object v0, Lcom/termux/app/ux/UxWebDebug;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 555
    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    :try_start_0
    sget-object v1, Lcom/termux/app/ux/UxWebDebug;->CHANNELS:Ljava/util/IdentityHashMap;

    invoke-virtual {v1, p0}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/termux/app/ux/UxWebDebug$Channel;

    .line 556
    :goto_0
    if-eqz p0, :cond_1

    .line 557
    iget-object p0, p0, Lcom/termux/app/ux/UxWebDebug$Channel;->logs:Ljava/util/ArrayDeque;

    invoke-virtual {p0}, Ljava/util/ArrayDeque;->clear()V

    .line 559
    :cond_1
    monitor-exit v0

    .line 560
    return-void

    .line 559
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private static colorFor(Ljava/lang/String;III)I
    .locals 1

    .line 589
    const-string v0, "error"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 590
    invoke-static {}, Lcom/termux/app/ux/UxTokens;->isNight()Z

    move-result p0

    if-eqz p0, :cond_0

    const p0, -0x8586

    goto :goto_0

    :cond_0
    const p0, -0x26cfdb

    :goto_0
    return p0

    .line 592
    :cond_1
    const-string v0, "warn"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 593
    invoke-static {}, Lcom/termux/app/ux/UxTokens;->isNight()Z

    move-result p0

    if-eqz p0, :cond_2

    const/16 p0, -0x3b95

    goto :goto_1

    :cond_2
    const p0, -0x4d9600

    :goto_1
    return p0

    .line 595
    :cond_3
    const-string v0, "system"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    const-string v0, "debug"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_3

    .line 598
    :cond_4
    const-string p2, "input"

    invoke-virtual {p2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_5

    .line 599
    return p3

    .line 601
    :cond_5
    const-string p2, "result"

    invoke-virtual {p2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7

    .line 602
    invoke-static {}, Lcom/termux/app/ux/UxTokens;->isNight()Z

    move-result p0

    if-eqz p0, :cond_6

    const p0, -0x702e75

    goto :goto_2

    :cond_6
    const p0, -0xe185cc

    :goto_2
    return p0

    .line 604
    :cond_7
    return p1

    .line 596
    :cond_8
    :goto_3
    return p2
.end method

.method private static dispatch(Lcom/termux/app/ux/UxWebDebug$Channel;Lcom/termux/app/ux/UxWebDebug$Entry;Z)V
    .locals 3

    .line 349
    sget-object v0, Lcom/termux/app/ux/UxWebDebug;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 350
    :try_start_0
    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Channel;->logs:Ljava/util/ArrayDeque;

    invoke-virtual {v1, p1}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    .line 351
    :goto_0
    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Channel;->logs:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->size()I

    move-result v1

    const/16 v2, 0x1f4

    if-le v1, v2, :cond_0

    .line 352
    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Channel;->logs:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    goto :goto_0

    .line 354
    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 355
    sget-object v0, Lcom/termux/app/ux/UxWebDebug;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/termux/app/ux/UxWebDebug$6;

    invoke-direct {v1, p0, p1, p2}, Lcom/termux/app/ux/UxWebDebug$6;-><init>(Lcom/termux/app/ux/UxWebDebug$Channel;Lcom/termux/app/ux/UxWebDebug$Entry;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 371
    return-void

    .line 354
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private static dispatchNet(Lcom/termux/app/ux/UxWebDebug$Channel;)V
    .locals 2

    .line 374
    sget-object v0, Lcom/termux/app/ux/UxWebDebug;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/termux/app/ux/UxWebDebug$7;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxWebDebug$7;-><init>(Lcom/termux/app/ux/UxWebDebug$Channel;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 387
    return-void
.end method

.method public static eval(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;)Z
    .locals 7

    .line 529
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 530
    return v0

    .line 533
    :cond_0
    sget-object v1, Lcom/termux/app/ux/UxWebDebug;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 534
    :try_start_0
    sget-object v2, Lcom/termux/app/ux/UxWebDebug;->CHANNELS:Ljava/util/IdentityHashMap;

    invoke-virtual {v2, p0}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/termux/app/ux/UxWebDebug$Channel;

    .line 535
    if-nez p0, :cond_1

    const/4 p0, 0x0

    goto :goto_0

    :cond_1
    iget-object p0, p0, Lcom/termux/app/ux/UxWebDebug$Channel;->port:Lorg/mozilla/geckoview/WebExtension$Port;

    .line 536
    :goto_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 537
    if-nez p0, :cond_2

    .line 538
    return v0

    .line 541
    :cond_2
    :try_start_1
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 542
    const-string v2, "cmd"

    const-string v3, "eval"

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 543
    const-string v2, "id"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    const-wide/32 v5, 0x7fffffff

    and-long/2addr v3, v5

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 544
    const-string v2, "code"

    if-nez p1, :cond_3

    const-string p1, ""

    :cond_3
    invoke-virtual {v1, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 545
    invoke-virtual {p0, v1}, Lorg/mozilla/geckoview/WebExtension$Port;->postMessage(Lorg/json/JSONObject;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 546
    const/4 p0, 0x1

    return p0

    .line 547
    :catchall_0
    move-exception p0

    .line 548
    const-string p1, "UXWEBDEBUG"

    const-string v1, "eval send err"

    invoke-static {p1, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 549
    return v0

    .line 536
    :catchall_1
    move-exception p0

    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p0
.end method

.method private static handleConnect(Lorg/mozilla/geckoview/WebExtension$Port;)V
    .locals 6

    .line 222
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Port;->sender:Lorg/mozilla/geckoview/WebExtension$MessageSender;

    .line 223
    if-nez v0, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    iget-object v1, v0, Lorg/mozilla/geckoview/WebExtension$MessageSender;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 224
    :goto_0
    if-eqz v0, :cond_2

    iget-object v2, v0, Lorg/mozilla/geckoview/WebExtension$MessageSender;->url:Ljava/lang/String;

    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    iget-object v0, v0, Lorg/mozilla/geckoview/WebExtension$MessageSender;->url:Ljava/lang/String;

    goto :goto_2

    :cond_2
    :goto_1
    const-string v0, ""

    .line 225
    :goto_2
    const-string v2, "UXWEBDEBUG"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "connect session="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/4 v4, 0x1

    if-eqz v1, :cond_3

    move v5, v4

    goto :goto_3

    :cond_3
    const/4 v5, 0x0

    :goto_3
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " url="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 226
    if-nez v1, :cond_4

    .line 228
    :try_start_1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/WebExtension$Port;->disconnect()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 230
    goto :goto_4

    .line 229
    :catchall_0
    move-exception p0

    .line 231
    :goto_4
    return-void

    .line 234
    :cond_4
    :try_start_2
    sget-object v2, Lcom/termux/app/ux/UxWebDebug;->LOCK:Ljava/lang/Object;

    monitor-enter v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    .line 235
    :try_start_3
    sget-object v3, Lcom/termux/app/ux/UxWebDebug;->CHANNELS:Ljava/util/IdentityHashMap;

    invoke-virtual {v3, v1}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/termux/app/ux/UxWebDebug$Channel;

    .line 236
    if-nez v3, :cond_5

    .line 237
    new-instance v3, Lcom/termux/app/ux/UxWebDebug$Channel;

    invoke-direct {v3, v1}, Lcom/termux/app/ux/UxWebDebug$Channel;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 238
    sget-object v5, Lcom/termux/app/ux/UxWebDebug;->CHANNELS:Ljava/util/IdentityHashMap;

    invoke-virtual {v5, v1, v3}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 240
    :cond_5
    nop

    .line 241
    iget-object v1, v3, Lcom/termux/app/ux/UxWebDebug$Channel;->port:Lorg/mozilla/geckoview/WebExtension$Port;

    if-eqz v1, :cond_6

    iget-object v1, v3, Lcom/termux/app/ux/UxWebDebug$Channel;->port:Lorg/mozilla/geckoview/WebExtension$Port;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eq v1, p0, :cond_6

    .line 243
    :try_start_4
    iget-object v1, v3, Lcom/termux/app/ux/UxWebDebug$Channel;->port:Lorg/mozilla/geckoview/WebExtension$Port;

    invoke-virtual {v1}, Lorg/mozilla/geckoview/WebExtension$Port;->disconnect()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 245
    goto :goto_5

    .line 244
    :catchall_1
    move-exception v1

    .line 247
    :cond_6
    :goto_5
    :try_start_5
    iput-object p0, v3, Lcom/termux/app/ux/UxWebDebug$Channel;->port:Lorg/mozilla/geckoview/WebExtension$Port;

    .line 248
    iput-object v0, v3, Lcom/termux/app/ux/UxWebDebug$Channel;->url:Ljava/lang/String;

    .line 249
    monitor-exit v2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 250
    :try_start_6
    new-instance v1, Lcom/termux/app/ux/UxWebDebug$4;

    invoke-direct {v1, v3}, Lcom/termux/app/ux/UxWebDebug$4;-><init>(Lcom/termux/app/ux/UxWebDebug$Channel;)V

    invoke-virtual {p0, v1}, Lorg/mozilla/geckoview/WebExtension$Port;->setDelegate(Lorg/mozilla/geckoview/WebExtension$PortDelegate;)V

    .line 267
    new-instance p0, Lcom/termux/app/ux/UxWebDebug$Entry;

    const-string v1, "system"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u8c03\u8bd5\u901a\u9053\u5df2\u8fde\u63a5 \u00b7 "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v0}, Lcom/termux/app/ux/UxWebDebug;->shortUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v1, v0}, Lcom/termux/app/ux/UxWebDebug$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v3, p0, v4}, Lcom/termux/app/ux/UxWebDebug;->dispatch(Lcom/termux/app/ux/UxWebDebug$Channel;Lcom/termux/app/ux/UxWebDebug$Entry;Z)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 270
    goto :goto_6

    .line 249
    :catchall_2
    move-exception p0

    :try_start_7
    monitor-exit v2
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :try_start_8
    throw p0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    .line 268
    :catchall_3
    move-exception p0

    .line 269
    const-string v0, "UXWEBDEBUG"

    const-string v1, "connect err"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 271
    :goto_6
    return-void
.end method

.method private static handlePortMessage(Lcom/termux/app/ux/UxWebDebug$Channel;Ljava/lang/Object;)V
    .locals 5

    .line 288
    :try_start_0
    invoke-static {p1}, Lcom/termux/app/ux/UxWebDebug;->toJson(Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    .line 289
    if-nez p1, :cond_0

    .line 290
    return-void

    .line 292
    :cond_0
    const-string v0, "type"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 293
    const-string v1, "log"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 294
    const-string v0, "level"

    const-string v1, "log"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 295
    const-string v1, "text"

    const-string v3, ""

    invoke-virtual {p1, v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 296
    new-instance v1, Lcom/termux/app/ux/UxWebDebug$Entry;

    invoke-direct {v1, v0, p1}, Lcom/termux/app/ux/UxWebDebug$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0, v1, v2}, Lcom/termux/app/ux/UxWebDebug;->dispatch(Lcom/termux/app/ux/UxWebDebug$Channel;Lcom/termux/app/ux/UxWebDebug$Entry;Z)V

    .line 297
    goto/16 :goto_3

    :cond_1
    const-string v1, "result"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 298
    const-string v0, "ok"

    invoke-virtual {p1, v0, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 299
    const-string v1, "value"

    const-string v3, ""

    invoke-virtual {p1, v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 300
    if-eqz v0, :cond_2

    new-instance v0, Lcom/termux/app/ux/UxWebDebug$Entry;

    const-string v1, "result"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u2190 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Lcom/termux/app/ux/UxWebDebug$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    new-instance v0, Lcom/termux/app/ux/UxWebDebug$Entry;

    const-string v1, "error"

    invoke-direct {v0, v1, p1}, Lcom/termux/app/ux/UxWebDebug$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 301
    :goto_0
    invoke-static {p0, v0, v2}, Lcom/termux/app/ux/UxWebDebug;->dispatch(Lcom/termux/app/ux/UxWebDebug$Channel;Lcom/termux/app/ux/UxWebDebug$Entry;Z)V

    .line 302
    goto/16 :goto_3

    :cond_3
    const-string v1, "ready"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v3, 0x1

    if-eqz v1, :cond_6

    .line 303
    const-string v0, "url"

    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Channel;->url:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 304
    sget-object v0, Lcom/termux/app/ux/UxWebDebug;->LOCK:Ljava/lang/Object;

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 305
    :try_start_1
    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Channel;->url:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "about:blank"

    iget-object v2, p0, Lcom/termux/app/ux/UxWebDebug$Channel;->url:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 306
    :cond_4
    iput-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Channel;->url:Ljava/lang/String;

    .line 308
    :cond_5
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 309
    :try_start_2
    new-instance v0, Lcom/termux/app/ux/UxWebDebug$Entry;

    const-string v1, "system"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u9875\u9762\u5df2\u63a5\u5165 \u00b7 "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {p1}, Lcom/termux/app/ux/UxWebDebug;->shortUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Lcom/termux/app/ux/UxWebDebug$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0, v0, v3}, Lcom/termux/app/ux/UxWebDebug;->dispatch(Lcom/termux/app/ux/UxWebDebug$Channel;Lcom/termux/app/ux/UxWebDebug$Entry;Z)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    .line 310
    goto/16 :goto_3

    .line 308
    :catchall_0
    move-exception p0

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw p0

    .line 310
    :cond_6
    const-string v1, "net"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 311
    const-string v0, "entry"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    .line 312
    if-eqz p1, :cond_9

    .line 313
    sget-object v0, Lcom/termux/app/ux/UxWebDebug;->LOCK:Ljava/lang/Object;

    monitor-enter v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 314
    :try_start_5
    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Channel;->net:Ljava/util/ArrayList;

    invoke-virtual {v1, v2, p1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 315
    :goto_1
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Channel;->net:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/16 v1, 0xc8

    if-le p1, v1, :cond_7

    .line 316
    iget-object p1, p0, Lcom/termux/app/ux/UxWebDebug$Channel;->net:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/termux/app/ux/UxWebDebug$Channel;->net:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    sub-int/2addr v1, v3

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_1

    .line 318
    :cond_7
    monitor-exit v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 319
    :try_start_6
    invoke-static {p0}, Lcom/termux/app/ux/UxWebDebug;->dispatchNet(Lcom/termux/app/ux/UxWebDebug$Channel;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    goto :goto_2

    .line 318
    :catchall_1
    move-exception p0

    :try_start_7
    monitor-exit v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    :try_start_8
    throw p0

    .line 321
    :cond_8
    const-string p0, "reply"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_9

    .line 322
    const-string p0, "id"

    const/4 v0, -0x1

    invoke-virtual {p1, p0, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    .line 324
    sget-object v0, Lcom/termux/app/ux/UxWebDebug;->LOCK:Ljava/lang/Object;

    monitor-enter v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    .line 325
    :try_start_9
    sget-object v1, Lcom/termux/app/ux/UxWebDebug;->PENDING:Ljava/util/HashMap;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/termux/app/ux/UxWebDebug$Reply;

    .line 326
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    .line 327
    if-eqz p0, :cond_a

    .line 328
    :try_start_a
    const-string v0, "ok"

    invoke-virtual {p1, v0, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 329
    const-string v1, "value"

    const-string v2, ""

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 330
    nop

    .line 331
    sget-object v1, Lcom/termux/app/ux/UxWebDebug;->MAIN:Landroid/os/Handler;

    new-instance v2, Lcom/termux/app/ux/UxWebDebug$5;

    invoke-direct {v2, p0, v0, p1}, Lcom/termux/app/ux/UxWebDebug$5;-><init>(Lcom/termux/app/ux/UxWebDebug$Reply;ZLjava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    goto :goto_3

    .line 326
    :catchall_2
    move-exception p0

    :try_start_b
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_2

    :try_start_c
    throw p0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_3

    .line 321
    :cond_9
    :goto_2
    nop

    .line 344
    :cond_a
    :goto_3
    goto :goto_4

    .line 342
    :catchall_3
    move-exception p0

    .line 343
    const-string p1, "UXWEBDEBUG"

    const-string v0, "port msg err"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 345
    :goto_4
    return-void
.end method

.method private static humanDuration(D)Ljava/lang/String;
    .locals 3

    .line 623
    const-wide/16 v0, 0x0

    cmpg-double v2, p0, v0

    if-gez v2, :cond_0

    .line 624
    move-wide p0, v0

    .line 626
    :cond_0
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    cmpg-double v0, p0, v0

    if-gez v0, :cond_1

    .line 627
    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%.1f ms"

    invoke-static {p1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 629
    :cond_1
    const-wide v0, 0x408f400000000000L    # 1000.0

    cmpg-double v2, p0, v0

    if-gez v2, :cond_2

    .line 630
    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%.0f ms"

    invoke-static {p1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 632
    :cond_2
    div-double/2addr p0, v0

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%.2f s"

    invoke-static {p1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static humanSize(J)Ljava/lang/String;
    .locals 7

    .line 608
    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-gtz v0, :cond_0

    .line 609
    const-string p0, "\u2014"

    return-object p0

    .line 611
    :cond_0
    const-wide/16 v0, 0x400

    cmp-long v0, p0, v0

    if-gez v0, :cond_1

    .line 612
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " B"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 614
    :cond_1
    long-to-double p0, p0

    const-wide/high16 v0, 0x4090000000000000L    # 1024.0

    div-double/2addr p0, v0

    .line 615
    cmpg-double v2, p0, v0

    const-string v3, "%.0f"

    const-string v4, "%.1f"

    const-wide/high16 v5, 0x4059000000000000L    # 100.0

    if-gez v2, :cond_3

    .line 616
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    cmpl-double v1, p0, v5

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    if-ltz v1, :cond_2

    invoke-static {v3, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_2
    invoke-static {v4, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    :goto_0
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " KB"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 618
    :cond_3
    div-double/2addr p0, v0

    .line 619
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    cmpl-double v1, p0, v5

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    if-ltz v1, :cond_4

    invoke-static {v3, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_4
    invoke-static {v4, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    :goto_1
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " MB"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static install(Lorg/mozilla/geckoview/GeckoRuntime;)V
    .locals 2

    .line 135
    :try_start_0
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoRuntime;->getWebExtensionController()Lorg/mozilla/geckoview/WebExtensionController;

    move-result-object p0

    const-string v0, "resource://android/assets/webdebug/"

    .line 136
    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/WebExtensionController;->installBuiltIn(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    new-instance v0, Lcom/termux/app/ux/UxWebDebug$2;

    invoke-direct {v0}, Lcom/termux/app/ux/UxWebDebug$2;-><init>()V

    new-instance v1, Lcom/termux/app/ux/UxWebDebug$3;

    invoke-direct {v1}, Lcom/termux/app/ux/UxWebDebug$3;-><init>()V

    .line 137
    invoke-virtual {p0, v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 156
    goto :goto_0

    .line 154
    :catchall_0
    move-exception p0

    .line 155
    const-string v0, "UXWEBDEBUG"

    const-string v1, "install err"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 157
    :goto_0
    return-void
.end method

.method public static isConnected(Lorg/mozilla/geckoview/GeckoSession;)Z
    .locals 3

    .line 488
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 489
    return v0

    .line 491
    :cond_0
    sget-object v1, Lcom/termux/app/ux/UxWebDebug;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 492
    :try_start_0
    sget-object v2, Lcom/termux/app/ux/UxWebDebug;->CHANNELS:Ljava/util/IdentityHashMap;

    invoke-virtual {v2, p0}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/termux/app/ux/UxWebDebug$Channel;

    .line 493
    if-eqz p0, :cond_1

    iget-object p0, p0, Lcom/termux/app/ux/UxWebDebug$Channel;->port:Lorg/mozilla/geckoview/WebExtension$Port;

    if-eqz p0, :cond_1

    const/4 v0, 0x1

    :cond_1
    monitor-exit v1

    return v0

    .line 494
    :catchall_0
    move-exception p0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static logsFor(Lorg/mozilla/geckoview/GeckoSession;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSession;",
            ")",
            "Ljava/util/List<",
            "Lcom/termux/app/ux/UxWebDebug$Entry;",
            ">;"
        }
    .end annotation

    .line 508
    sget-object v0, Lcom/termux/app/ux/UxWebDebug;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 509
    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    :try_start_0
    sget-object v1, Lcom/termux/app/ux/UxWebDebug;->CHANNELS:Ljava/util/IdentityHashMap;

    invoke-virtual {v1, p0}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/termux/app/ux/UxWebDebug$Channel;

    .line 510
    :goto_0
    if-nez p0, :cond_1

    .line 511
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    monitor-exit v0

    return-object p0

    .line 513
    :cond_1
    new-instance v1, Ljava/util/ArrayList;

    iget-object p0, p0, Lcom/termux/app/ux/UxWebDebug$Channel;->logs:Ljava/util/ArrayDeque;

    invoke-direct {v1, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    monitor-exit v0

    return-object v1

    .line 514
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static netFor(Lorg/mozilla/geckoview/GeckoSession;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSession;",
            ")",
            "Ljava/util/List<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation

    .line 518
    sget-object v0, Lcom/termux/app/ux/UxWebDebug;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 519
    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    :try_start_0
    sget-object v1, Lcom/termux/app/ux/UxWebDebug;->CHANNELS:Ljava/util/IdentityHashMap;

    invoke-virtual {v1, p0}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/termux/app/ux/UxWebDebug$Channel;

    .line 520
    :goto_0
    if-nez p0, :cond_1

    .line 521
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    monitor-exit v0

    return-object p0

    .line 523
    :cond_1
    new-instance v1, Ljava/util/ArrayList;

    iget-object p0, p0, Lcom/termux/app/ux/UxWebDebug$Channel;->net:Ljava/util/ArrayList;

    invoke-direct {v1, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    monitor-exit v0

    return-object v1

    .line 524
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static requestDom(Lorg/mozilla/geckoview/GeckoSession;Lcom/termux/app/ux/UxWebDebug$Reply;)Z
    .locals 3

    .line 425
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 426
    const-string v1, "cmd"

    const-string v2, "dom"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 427
    invoke-static {p0, v0, p1}, Lcom/termux/app/ux/UxWebDebug;->sendCmd(Lorg/mozilla/geckoview/GeckoSession;Lorg/json/JSONObject;Lcom/termux/app/ux/UxWebDebug$Reply;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 428
    :catchall_0
    move-exception p0

    .line 429
    const/4 p0, 0x0

    return p0
.end method

.method public static requestNet(Lorg/mozilla/geckoview/GeckoSession;Lcom/termux/app/ux/UxWebDebug$Reply;)Z
    .locals 3

    .line 446
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 447
    const-string v1, "cmd"

    const-string v2, "net"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 448
    invoke-static {p0, v0, p1}, Lcom/termux/app/ux/UxWebDebug;->sendCmd(Lorg/mozilla/geckoview/GeckoSession;Lorg/json/JSONObject;Lcom/termux/app/ux/UxWebDebug$Reply;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 449
    :catchall_0
    move-exception p0

    .line 450
    const/4 p0, 0x0

    return p0
.end method

.method public static requestSource(Lorg/mozilla/geckoview/GeckoSession;ILcom/termux/app/ux/UxWebDebug$Reply;)Z
    .locals 3

    .line 476
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 477
    const-string v1, "cmd"

    const-string v2, "source"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 478
    const-string v1, "index"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 479
    invoke-static {p0, v0, p2}, Lcom/termux/app/ux/UxWebDebug;->sendCmd(Lorg/mozilla/geckoview/GeckoSession;Lorg/json/JSONObject;Lcom/termux/app/ux/UxWebDebug$Reply;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 480
    :catchall_0
    move-exception p0

    .line 481
    const/4 p0, 0x0

    return p0
.end method

.method public static requestSources(Lorg/mozilla/geckoview/GeckoSession;Lcom/termux/app/ux/UxWebDebug$Reply;)Z
    .locals 3

    .line 466
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 467
    const-string v1, "cmd"

    const-string v2, "sources"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 468
    invoke-static {p0, v0, p1}, Lcom/termux/app/ux/UxWebDebug;->sendCmd(Lorg/mozilla/geckoview/GeckoSession;Lorg/json/JSONObject;Lcom/termux/app/ux/UxWebDebug$Reply;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 469
    :catchall_0
    move-exception p0

    .line 470
    const/4 p0, 0x0

    return p0
.end method

.method public static requestStorage(Lorg/mozilla/geckoview/GeckoSession;Lcom/termux/app/ux/UxWebDebug$Reply;)Z
    .locals 3

    .line 456
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 457
    const-string v1, "cmd"

    const-string v2, "storage"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 458
    invoke-static {p0, v0, p1}, Lcom/termux/app/ux/UxWebDebug;->sendCmd(Lorg/mozilla/geckoview/GeckoSession;Lorg/json/JSONObject;Lcom/termux/app/ux/UxWebDebug$Reply;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 459
    :catchall_0
    move-exception p0

    .line 460
    const/4 p0, 0x0

    return p0
.end method

.method public static requestStyles(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lcom/termux/app/ux/UxWebDebug$Reply;)Z
    .locals 3

    .line 435
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 436
    const-string v1, "cmd"

    const-string v2, "styles"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 437
    const-string v1, "path"

    if-nez p1, :cond_0

    const-string p1, ""

    :cond_0
    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 438
    invoke-static {p0, v0, p2}, Lcom/termux/app/ux/UxWebDebug;->sendCmd(Lorg/mozilla/geckoview/GeckoSession;Lorg/json/JSONObject;Lcom/termux/app/ux/UxWebDebug$Reply;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 439
    :catchall_0
    move-exception p0

    .line 440
    const/4 p0, 0x0

    return p0
.end method

.method private static sendCmd(Lorg/mozilla/geckoview/GeckoSession;Lorg/json/JSONObject;Lcom/termux/app/ux/UxWebDebug$Reply;)Z
    .locals 5

    .line 392
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 393
    return v0

    .line 396
    :cond_0
    sget-object v1, Lcom/termux/app/ux/UxWebDebug;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 397
    :try_start_0
    sget-object v2, Lcom/termux/app/ux/UxWebDebug;->CHANNELS:Ljava/util/IdentityHashMap;

    invoke-virtual {v2, p0}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/termux/app/ux/UxWebDebug$Channel;

    .line 398
    if-nez p0, :cond_1

    const/4 p0, 0x0

    goto :goto_0

    :cond_1
    iget-object p0, p0, Lcom/termux/app/ux/UxWebDebug$Channel;->port:Lorg/mozilla/geckoview/WebExtension$Port;

    .line 399
    :goto_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 400
    if-nez p0, :cond_2

    .line 401
    return v0

    .line 404
    :cond_2
    :try_start_1
    sget-object v1, Lcom/termux/app/ux/UxWebDebug;->NEXT_ID:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    move-result v1

    .line 405
    const/4 v2, 0x1

    if-gtz v1, :cond_3

    .line 406
    sget-object v1, Lcom/termux/app/ux/UxWebDebug;->NEXT_ID:Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v3, 0x2

    invoke-virtual {v1, v3}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 407
    move v1, v2

    .line 409
    :cond_3
    const-string v3, "id"

    invoke-virtual {p1, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 410
    if-eqz p2, :cond_4

    .line 411
    sget-object v3, Lcom/termux/app/ux/UxWebDebug;->LOCK:Ljava/lang/Object;

    monitor-enter v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 412
    :try_start_2
    sget-object v4, Lcom/termux/app/ux/UxWebDebug;->PENDING:Ljava/util/HashMap;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v4, v1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 413
    monitor-exit v3

    goto :goto_1

    :catchall_0
    move-exception p0

    monitor-exit v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    throw p0

    .line 415
    :cond_4
    :goto_1
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/WebExtension$Port;->postMessage(Lorg/json/JSONObject;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 416
    return v2

    .line 417
    :catchall_1
    move-exception p0

    .line 418
    const-string p1, "UXWEBDEBUG"

    const-string p2, "cmd send err"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 419
    return v0

    .line 399
    :catchall_2
    move-exception p0

    :try_start_4
    monitor-exit v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    throw p0
.end method

.method private static shortUrl(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 572
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 576
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x48

    if-le v0, v1, :cond_1

    .line 577
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    const/16 v2, 0x45

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\u2026"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 580
    :cond_1
    goto :goto_0

    .line 579
    :catchall_0
    move-exception v0

    .line 581
    :goto_0
    return-object p0

    .line 573
    :cond_2
    :goto_1
    const-string p0, "about:blank"

    return-object p0
.end method

.method private static toJson(Ljava/lang/Object;)Lorg/json/JSONObject;
    .locals 1

    .line 275
    :try_start_0
    instance-of v0, p0, Lorg/json/JSONObject;

    if-eqz v0, :cond_0

    .line 276
    check-cast p0, Lorg/json/JSONObject;

    return-object p0

    .line 278
    :cond_0
    instance-of v0, p0, Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 279
    new-instance v0, Lorg/json/JSONObject;

    check-cast p0, Ljava/lang/String;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 282
    :cond_1
    goto :goto_0

    .line 281
    :catchall_0
    move-exception p0

    .line 283
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static urlFor(Lorg/mozilla/geckoview/GeckoSession;)Ljava/lang/String;
    .locals 2

    .line 498
    if-nez p0, :cond_0

    .line 499
    const-string p0, ""

    return-object p0

    .line 501
    :cond_0
    sget-object v0, Lcom/termux/app/ux/UxWebDebug;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 502
    :try_start_0
    sget-object v1, Lcom/termux/app/ux/UxWebDebug;->CHANNELS:Ljava/util/IdentityHashMap;

    invoke-virtual {v1, p0}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/termux/app/ux/UxWebDebug$Channel;

    .line 503
    if-nez p0, :cond_1

    const-string p0, ""

    goto :goto_0

    :cond_1
    iget-object p0, p0, Lcom/termux/app/ux/UxWebDebug$Channel;->url:Ljava/lang/String;

    :goto_0
    monitor-exit v0

    return-object p0

    .line 504
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private static withAlpha(II)I
    .locals 1

    .line 585
    const v0, 0xffffff

    and-int/2addr p0, v0

    and-int/lit16 p1, p1, 0xff

    shl-int/lit8 p1, p1, 0x18

    or-int/2addr p0, p1

    return p0
.end method
