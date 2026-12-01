.class public final Lcom/termux/app/ux/UxAdSkipEngine;
.super Ljava/lang/Object;
.source "UxAdSkipEngine.java"


# static fields
.field private static final BLOCK_WORDS:[Ljava/lang/String;

.field private static final IGNORED:[Ljava/lang/String;

.field private static final MAX_DEPTH:I = 0xe

.field private static final MAX_NODES:I = 0x190

.field private static final SKIP_WORDS:[Ljava/lang/String;

.field private static final SPLASH_ACTIVITY_HINTS:[Ljava/lang/String;


# instance fields
.field private final handler:Landroid/os/Handler;

.field private lastDiagAt:J

.field private lastEventAt:J

.field private lastScanAt:J

.field private pressedThisWindow:Z

.field private scanCfg:Lcom/termux/app/ux/UxAdSkipStore$Config;

.field private scanQueued:Z

.field private final scanRunnable:Ljava/lang/Runnable;

.field private scanUntil:J

.field private selfClickUntil:J

.field private final service:Landroid/accessibilityservice/AccessibilityService;

.field private windowPkg:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 17

    .line 38
    const-string v15, "tt_splash_skip_btn"

    const-string v16, "pangle_skip"

    const-string v1, "\u8df3\u8fc7"

    const-string v2, "\u8df3\u904e"

    const-string v3, "\u8df3\u8fc7\u5e7f\u544a"

    const-string v4, "\u8df3\u904e\u5ee3\u544a"

    const-string v5, "skip"

    const-string v6, "skip ad"

    const-string v7, "skip ads"

    const-string v8, "btn_skip"

    const-string v9, "tv_skip"

    const-string v10, "iv_skip"

    const-string v11, "ad_skip"

    const-string v12, "splash_skip"

    const-string v13, "skip_button"

    const-string v14, "skip_view"

    filled-new-array/range {v1 .. v16}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/termux/app/ux/UxAdSkipEngine;->SKIP_WORDS:[Ljava/lang/String;

    .line 49
    const-string v11, "not now"

    const-string v12, "no thanks"

    const-string v1, "\u53d6\u6d88"

    const-string v2, "\u5173\u95ed"

    const-string v3, "\u6682\u4e0d"

    const-string v4, "\u4ee5\u540e\u518d\u8bf4"

    const-string v5, "\u4e0d\u7528\u4e86"

    const-string v6, "\u8fd4\u56de"

    const-string v7, "\u8df3\u8fc7\u53d6\u6d88"

    const-string v8, "cancel"

    const-string v9, "close"

    const-string v10, "dismiss"

    filled-new-array/range {v1 .. v12}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/termux/app/ux/UxAdSkipEngine;->BLOCK_WORDS:[Ljava/lang/String;

    .line 54
    const-string v11, "com.google.android.gms"

    const-string v12, "com.google.android.googlequicksearchbox"

    const-string v1, "com.termux"

    const-string v2, "com.android.systemui"

    const-string v3, "com.android.launcher"

    const-string v4, "com.android.launcher3"

    const-string v5, "com.miui.home"

    const-string v6, "com.android.settings"

    const-string v7, "com.android.keyguard"

    const-string v8, "com.android.inputmethod"

    const-string v9, "com.sohu.inputmethod.sogou"

    const-string v10, "com.baidu.input"

    filled-new-array/range {v1 .. v12}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/termux/app/ux/UxAdSkipEngine;->IGNORED:[Ljava/lang/String;

    .line 72
    const-string v10, "loadpage"

    const-string v11, "opening"

    const-string v1, "splash"

    const-string v2, "launch"

    const-string v3, "welcome"

    const-string v4, "startup"

    const-string v5, "startactivity"

    const-string v6, "adactivity"

    const-string v7, "adsactivity"

    const-string v8, "flash"

    const-string v9, "guide"

    filled-new-array/range {v1 .. v11}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/termux/app/ux/UxAdSkipEngine;->SPLASH_ACTIVITY_HINTS:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/accessibilityservice/AccessibilityService;)V
    .locals 3

    .line 110
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 81
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxAdSkipEngine;->handler:Landroid/os/Handler;

    .line 82
    new-instance v0, Lcom/termux/app/ux/UxAdSkipEngine$1;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/UxAdSkipEngine$1;-><init>(Lcom/termux/app/ux/UxAdSkipEngine;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxAdSkipEngine;->scanRunnable:Ljava/lang/Runnable;

    .line 95
    const-string v0, ""

    iput-object v0, p0, Lcom/termux/app/ux/UxAdSkipEngine;->windowPkg:Ljava/lang/String;

    .line 96
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/termux/app/ux/UxAdSkipEngine;->scanUntil:J

    .line 98
    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/termux/app/ux/UxAdSkipEngine;->pressedThisWindow:Z

    .line 99
    iput-wide v0, p0, Lcom/termux/app/ux/UxAdSkipEngine;->lastScanAt:J

    .line 100
    iput-wide v0, p0, Lcom/termux/app/ux/UxAdSkipEngine;->lastDiagAt:J

    .line 101
    iput-wide v0, p0, Lcom/termux/app/ux/UxAdSkipEngine;->lastEventAt:J

    .line 103
    iput-boolean v2, p0, Lcom/termux/app/ux/UxAdSkipEngine;->scanQueued:Z

    .line 108
    iput-wide v0, p0, Lcom/termux/app/ux/UxAdSkipEngine;->selfClickUntil:J

    .line 111
    iput-object p1, p0, Lcom/termux/app/ux/UxAdSkipEngine;->service:Landroid/accessibilityservice/AccessibilityService;

    .line 112
    invoke-virtual {p0}, Lcom/termux/app/ux/UxAdSkipEngine;->reload()V

    .line 113
    return-void
.end method

.method static synthetic access$000(Lcom/termux/app/ux/UxAdSkipEngine;)V
    .locals 0

    .line 31
    invoke-direct {p0}, Lcom/termux/app/ux/UxAdSkipEngine;->scan()V

    return-void
.end method

.method static synthetic access$100(Lcom/termux/app/ux/UxAdSkipEngine;)Lcom/termux/app/ux/UxAdSkipStore$Config;
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/termux/app/ux/UxAdSkipEngine;->scanCfg:Lcom/termux/app/ux/UxAdSkipStore$Config;

    return-object p0
.end method

.method static synthetic access$200(Lcom/termux/app/ux/UxAdSkipEngine;JZ)V
    .locals 0

    .line 31
    invoke-direct {p0, p1, p2, p3}, Lcom/termux/app/ux/UxAdSkipEngine;->arm(JZ)V

    return-void
.end method

.method public static applyServiceInfo(Landroid/accessibilityservice/AccessibilityService;)V
    .locals 3

    .line 137
    :try_start_0
    new-instance v0, Landroid/accessibilityservice/AccessibilityServiceInfo;

    invoke-direct {v0}, Landroid/accessibilityservice/AccessibilityServiceInfo;-><init>()V

    .line 142
    const/16 v1, 0x821

    iput v1, v0, Landroid/accessibilityservice/AccessibilityServiceInfo;->eventTypes:I

    .line 145
    const/16 v1, 0x10

    iput v1, v0, Landroid/accessibilityservice/AccessibilityServiceInfo;->feedbackType:I

    .line 149
    const/16 v1, 0x50

    iput v1, v0, Landroid/accessibilityservice/AccessibilityServiceInfo;->flags:I

    .line 151
    const-wide/16 v1, 0x64

    iput-wide v1, v0, Landroid/accessibilityservice/AccessibilityServiceInfo;->notificationTimeout:J

    .line 152
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/16 v2, 0x1a

    if-lt v1, v2, :cond_0

    .line 156
    :try_start_1
    const-class v1, Landroid/accessibilityservice/AccessibilityServiceInfo;

    const-string v2, "canPerformGestures"

    .line 157
    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 158
    const/4 v2, 0x1

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Field;->setBoolean(Ljava/lang/Object;Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 160
    goto :goto_0

    .line 159
    :catchall_0
    move-exception v1

    .line 162
    :cond_0
    :goto_0
    :try_start_2
    invoke-virtual {p0, v0}, Landroid/accessibilityservice/AccessibilityService;->setServiceInfo(Landroid/accessibilityservice/AccessibilityServiceInfo;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 164
    goto :goto_1

    .line 163
    :catchall_1
    move-exception p0

    .line 165
    :goto_1
    return-void
.end method

.method private arm(JZ)V
    .locals 6

    .line 329
    iget-boolean v0, p0, Lcom/termux/app/ux/UxAdSkipEngine;->pressedThisWindow:Z

    const/4 v1, 0x0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipEngine;->scanCfg:Lcom/termux/app/ux/UxAdSkipStore$Config;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipEngine;->scanCfg:Lcom/termux/app/ux/UxAdSkipStore$Config;

    iget-boolean v0, v0, Lcom/termux/app/ux/UxAdSkipStore$Config;->enabled:Z

    if-nez v0, :cond_0

    goto :goto_0

    .line 334
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 335
    iget-wide v4, p0, Lcom/termux/app/ux/UxAdSkipEngine;->scanUntil:J

    cmp-long v0, v2, v4

    if-ltz v0, :cond_1

    .line 336
    iget-object p1, p0, Lcom/termux/app/ux/UxAdSkipEngine;->handler:Landroid/os/Handler;

    iget-object p2, p0, Lcom/termux/app/ux/UxAdSkipEngine;->scanRunnable:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 337
    iput-boolean v1, p0, Lcom/termux/app/ux/UxAdSkipEngine;->scanQueued:Z

    .line 338
    return-void

    .line 340
    :cond_1
    if-nez p3, :cond_2

    iget-boolean p3, p0, Lcom/termux/app/ux/UxAdSkipEngine;->scanQueued:Z

    if-eqz p3, :cond_2

    .line 342
    return-void

    .line 344
    :cond_2
    iget-object p3, p0, Lcom/termux/app/ux/UxAdSkipEngine;->handler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipEngine;->scanRunnable:Ljava/lang/Runnable;

    invoke-virtual {p3, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 345
    const/4 p3, 0x1

    iput-boolean p3, p0, Lcom/termux/app/ux/UxAdSkipEngine;->scanQueued:Z

    .line 346
    iget-object p3, p0, Lcom/termux/app/ux/UxAdSkipEngine;->handler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipEngine;->scanRunnable:Ljava/lang/Runnable;

    const-wide/16 v1, 0x0

    invoke-static {v1, v2, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    invoke-virtual {p3, v0, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 347
    return-void

    .line 330
    :cond_3
    :goto_0
    iget-object p1, p0, Lcom/termux/app/ux/UxAdSkipEngine;->handler:Landroid/os/Handler;

    iget-object p2, p0, Lcom/termux/app/ux/UxAdSkipEngine;->scanRunnable:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 331
    iput-boolean v1, p0, Lcom/termux/app/ux/UxAdSkipEngine;->scanQueued:Z

    .line 332
    return-void
.end method

.method private canStealWindow(Ljava/lang/String;)Z
    .locals 3

    .line 269
    const/4 v0, 0x1

    :try_start_0
    iget-object v1, p0, Lcom/termux/app/ux/UxAdSkipEngine;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-virtual {v1}, Landroid/accessibilityservice/AccessibilityService;->getRootInActiveWindow()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v1

    .line 270
    if-nez v1, :cond_0

    .line 271
    return v0

    .line 273
    :cond_0
    invoke-virtual {v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v2

    .line 274
    if-nez v2, :cond_1

    const-string v2, ""

    goto :goto_0

    :cond_1
    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    .line 275
    :goto_0
    invoke-virtual {v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    .line 276
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_1

    .line 280
    :cond_2
    invoke-static {v2}, Lcom/termux/app/ux/UxAdSkipEngine;->ignored(Ljava/lang/String;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    .line 277
    :cond_3
    :goto_1
    return v0

    .line 281
    :catchall_0
    move-exception p1

    .line 282
    return v0
.end method

.method private find(Landroid/view/accessibility/AccessibilityNodeInfo;)Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 8

    .line 428
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    .line 429
    new-instance v1, Ljava/util/ArrayDeque;

    invoke-direct {v1}, Ljava/util/ArrayDeque;-><init>()V

    .line 430
    invoke-virtual {v0, p1}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    .line 431
    const/4 p1, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    .line 432
    const/4 v2, 0x0

    .line 433
    :goto_0
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_4

    const/16 v3, 0x190

    if-ge v2, v3, :cond_4

    .line 434
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->poll()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 435
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->poll()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    .line 436
    if-nez v4, :cond_0

    .line 437
    goto :goto_0

    .line 439
    :cond_0
    add-int/lit8 v2, v2, 0x1

    .line 441
    :try_start_0
    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxAdSkipEngine;->skipTarget(Landroid/view/accessibility/AccessibilityNodeInfo;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v6

    .line 442
    if-eqz v6, :cond_1

    .line 443
    return-object v6

    .line 445
    :cond_1
    const/16 v6, 0xe

    if-ge v5, v6, :cond_3

    .line 446
    const/4 v6, 0x0

    :goto_1
    invoke-virtual {v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChildCount()I

    move-result v7

    if-ge v6, v7, :cond_3

    if-ge v2, v3, :cond_3

    .line 447
    invoke-virtual {v4, v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChild(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v7

    .line 448
    if-eqz v7, :cond_2

    .line 449
    invoke-virtual {v0, v7}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    .line 450
    add-int/lit8 v7, v5, 0x1

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v1, v7}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 446
    :cond_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 455
    :cond_3
    goto :goto_2

    .line 454
    :catchall_0
    move-exception v3

    .line 456
    :goto_2
    goto :goto_0

    .line 457
    :cond_4
    const/4 p1, 0x0

    return-object p1
.end method

.method private static ignored(Ljava/lang/String;)Z
    .locals 3

    .line 611
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    sget-object v2, Lcom/termux/app/ux/UxAdSkipEngine;->IGNORED:[Ljava/lang/String;

    array-length v2, v2

    if-ge v1, v2, :cond_1

    .line 612
    sget-object v2, Lcom/termux/app/ux/UxAdSkipEngine;->IGNORED:[Ljava/lang/String;

    aget-object v2, v2, v1

    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 613
    const/4 p0, 0x1

    return p0

    .line 611
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 616
    :cond_1
    return v0
.end method

.method private isTargetWindowPackage(Ljava/lang/CharSequence;)Z
    .locals 4

    .line 413
    const/4 v0, 0x0

    if-eqz p1, :cond_3

    iget-object v1, p0, Lcom/termux/app/ux/UxAdSkipEngine;->windowPkg:Ljava/lang/String;

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/termux/app/ux/UxAdSkipEngine;->windowPkg:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 416
    :cond_0
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    .line 417
    iget-object v1, p0, Lcom/termux/app/ux/UxAdSkipEngine;->windowPkg:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    .line 418
    return v2

    .line 420
    :cond_1
    const-string v1, "com.coolapk.market"

    iget-object v3, p0, Lcom/termux/app/ux/UxAdSkipEngine;->windowPkg:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v1, "com.byted.pangle"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 v0, 0x1

    :cond_2
    return v0

    .line 414
    :cond_3
    :goto_0
    return v0
.end method

.method private static looksLikeInAppActivity(Ljava/lang/String;)Z
    .locals 25

    .line 293
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    move-object/from16 v1, p0

    invoke-virtual {v1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 296
    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    sget-object v3, Lcom/termux/app/ux/UxAdSkipEngine;->SPLASH_ACTIVITY_HINTS:[Ljava/lang/String;

    array-length v3, v3

    if-ge v2, v3, :cond_1

    .line 297
    sget-object v3, Lcom/termux/app/ux/UxAdSkipEngine;->SPLASH_ACTIVITY_HINTS:[Ljava/lang/String;

    aget-object v3, v3, v2

    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 298
    return v1

    .line 296
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 301
    :cond_1
    const-string v23, "folder"

    const-string v24, "document"

    const-string v3, "setting"

    const-string v4, "preference"

    const-string v5, "profile"

    const-string v6, "file"

    const-string v7, "browser"

    const-string v8, "remote"

    const-string v9, "manager"

    const-string v10, "detail"

    const-string v11, "list"

    const-string v12, "chat"

    const-string v13, "contact"

    const-string v14, "album"

    const-string v15, "gallery"

    const-string v16, "player"

    const-string v17, "reader"

    const-string v18, "search"

    const-string v19, "download"

    const-string v20, "transfer"

    const-string v21, "camera"

    const-string v22, "editor"

    filled-new-array/range {v3 .. v24}, [Ljava/lang/String;

    move-result-object v2

    .line 306
    const/4 v3, 0x0

    :goto_1
    const/16 v4, 0x16

    if-ge v3, v4, :cond_3

    .line 307
    aget-object v4, v2, v3

    invoke-virtual {v0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 308
    const/4 v0, 0x1

    return v0

    .line 306
    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 311
    :cond_3
    return v1
.end method

.method private press(Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .locals 5

    .line 579
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x4b0

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/termux/app/ux/UxAdSkipEngine;->selfClickUntil:J

    .line 580
    nop

    .line 582
    const/16 v0, 0x10

    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->performAction(I)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 584
    goto :goto_0

    .line 583
    :catchall_0
    move-exception v0

    const/4 v0, 0x0

    .line 585
    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "PRESS actionClick="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "UxAdSkip"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 586
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    .line 587
    invoke-virtual {p1, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 588
    if-nez v0, :cond_0

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result p1

    if-lez p1, :cond_0

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result p1

    if-lez p1, :cond_0

    .line 591
    invoke-static {}, Lcom/termux/app/ux/UxClickService;->get()Lcom/termux/app/ux/UxClickService;

    move-result-object p1

    .line 592
    if-eqz p1, :cond_0

    .line 593
    invoke-virtual {v2}, Landroid/graphics/Rect;->centerX()I

    move-result v0

    invoke-virtual {v2}, Landroid/graphics/Rect;->centerY()I

    move-result v4

    invoke-virtual {p1, v0, v4}, Lcom/termux/app/ux/UxClickService;->tapAt(II)Z

    move-result v0

    .line 594
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "TAP fallback x="

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {v2}, Landroid/graphics/Rect;->centerX()I

    move-result v4

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v4, " y="

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 595
    invoke-virtual {v2}, Landroid/graphics/Rect;->centerY()I

    move-result v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " ok="

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 594
    invoke-static {v3, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 598
    :cond_0
    if-nez v0, :cond_1

    .line 599
    return-void

    .line 601
    :cond_1
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/termux/app/ux/UxAdSkipEngine;->pressedThisWindow:Z

    .line 602
    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipEngine;->handler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/termux/app/ux/UxAdSkipEngine;->scanRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 603
    iput-boolean v1, p0, Lcom/termux/app/ux/UxAdSkipEngine;->scanQueued:Z

    .line 604
    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipEngine;->scanCfg:Lcom/termux/app/ux/UxAdSkipStore$Config;

    iget v1, v0, Lcom/termux/app/ux/UxAdSkipStore$Config;->skippedCount:I

    add-int/2addr v1, p1

    iput v1, v0, Lcom/termux/app/ux/UxAdSkipStore$Config;->skippedCount:I

    .line 605
    iget-object p1, p0, Lcom/termux/app/ux/UxAdSkipEngine;->scanCfg:Lcom/termux/app/ux/UxAdSkipStore$Config;

    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipEngine;->windowPkg:Ljava/lang/String;

    iput-object v0, p1, Lcom/termux/app/ux/UxAdSkipStore$Config;->lastSkipPkg:Ljava/lang/String;

    .line 606
    iget-object p1, p0, Lcom/termux/app/ux/UxAdSkipEngine;->scanCfg:Lcom/termux/app/ux/UxAdSkipStore$Config;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p1, Lcom/termux/app/ux/UxAdSkipStore$Config;->lastSkipAt:J

    .line 607
    iget-object p1, p0, Lcom/termux/app/ux/UxAdSkipEngine;->service:Landroid/accessibilityservice/AccessibilityService;

    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipEngine;->scanCfg:Lcom/termux/app/ux/UxAdSkipStore$Config;

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxAdSkipStore;->save(Landroid/content/Context;Lcom/termux/app/ux/UxAdSkipStore$Config;)V

    .line 608
    return-void
.end method

.method private scan()V
    .locals 12

    .line 350
    const-string v0, "UxAdSkip"

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/termux/app/ux/UxAdSkipEngine;->scanQueued:Z

    .line 351
    iget-object v2, p0, Lcom/termux/app/ux/UxAdSkipEngine;->scanCfg:Lcom/termux/app/ux/UxAdSkipStore$Config;

    if-eqz v2, :cond_d

    iget-object v2, p0, Lcom/termux/app/ux/UxAdSkipEngine;->scanCfg:Lcom/termux/app/ux/UxAdSkipStore$Config;

    iget-boolean v2, v2, Lcom/termux/app/ux/UxAdSkipStore$Config;->enabled:Z

    if-eqz v2, :cond_d

    iget-boolean v2, p0, Lcom/termux/app/ux/UxAdSkipEngine;->pressedThisWindow:Z

    if-eqz v2, :cond_0

    goto/16 :goto_6

    .line 354
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 355
    iget-wide v4, p0, Lcom/termux/app/ux/UxAdSkipEngine;->scanUntil:J

    cmp-long v6, v2, v4

    if-ltz v6, :cond_1

    .line 356
    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipEngine;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/termux/app/ux/UxAdSkipEngine;->scanRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 357
    return-void

    .line 359
    :cond_1
    iput-wide v2, p0, Lcom/termux/app/ux/UxAdSkipEngine;->lastScanAt:J

    .line 361
    nop

    .line 362
    :try_start_0
    iget-object v4, p0, Lcom/termux/app/ux/UxAdSkipEngine;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-virtual {v4}, Landroid/accessibilityservice/AccessibilityService;->getRootInActiveWindow()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v4

    .line 363
    if-eqz v4, :cond_2

    invoke-virtual {v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v5

    if-eqz v5, :cond_2

    .line 364
    invoke-virtual {v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v5

    invoke-interface {v5}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_0

    :cond_2
    const-string v5, "null"

    .line 370
    :goto_0
    iget-object v6, p0, Lcom/termux/app/ux/UxAdSkipEngine;->service:Landroid/accessibilityservice/AccessibilityService;

    .line 371
    invoke-virtual {v6}, Landroid/accessibilityservice/AccessibilityService;->getWindows()Ljava/util/List;

    move-result-object v6

    .line 372
    const/4 v7, 0x0

    if-eqz v6, :cond_7

    .line 373
    const/4 v8, 0x0

    :goto_1
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v9

    if-ge v8, v9, :cond_7

    if-nez v7, :cond_7

    .line 374
    invoke-interface {v6, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/view/accessibility/AccessibilityWindowInfo;

    .line 375
    if-eqz v9, :cond_6

    invoke-virtual {v9}, Landroid/view/accessibility/AccessibilityWindowInfo;->getType()I

    move-result v10

    const/4 v11, 0x2

    if-ne v10, v11, :cond_3

    .line 376
    goto :goto_2

    .line 378
    :cond_3
    invoke-virtual {v9}, Landroid/view/accessibility/AccessibilityWindowInfo;->getRoot()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v9

    .line 379
    if-nez v9, :cond_4

    .line 380
    goto :goto_2

    .line 382
    :cond_4
    invoke-virtual {v9}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v10

    invoke-direct {p0, v10}, Lcom/termux/app/ux/UxAdSkipEngine;->isTargetWindowPackage(Ljava/lang/CharSequence;)Z

    move-result v10

    .line 383
    if-eqz v10, :cond_5

    .line 384
    invoke-direct {p0, v9}, Lcom/termux/app/ux/UxAdSkipEngine;->find(Landroid/view/accessibility/AccessibilityNodeInfo;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v7

    .line 386
    :cond_5
    invoke-virtual {v9}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    .line 373
    :cond_6
    :goto_2
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 390
    :cond_7
    if-nez v7, :cond_8

    if-eqz v4, :cond_8

    invoke-virtual {v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v8

    invoke-direct {p0, v8}, Lcom/termux/app/ux/UxAdSkipEngine;->isTargetWindowPackage(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_8

    .line 391
    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxAdSkipEngine;->find(Landroid/view/accessibility/AccessibilityNodeInfo;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v7

    .line 393
    :cond_8
    if-eqz v4, :cond_9

    .line 394
    invoke-virtual {v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    .line 397
    :cond_9
    if-eqz v7, :cond_a

    .line 398
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "HIT node pkg="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/termux/app/ux/UxAdSkipEngine;->windowPkg:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 399
    invoke-direct {p0, v7}, Lcom/termux/app/ux/UxAdSkipEngine;->press(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    goto :goto_4

    .line 400
    :cond_a
    iget-wide v7, p0, Lcom/termux/app/ux/UxAdSkipEngine;->lastDiagAt:J

    sub-long v7, v2, v7

    const-wide/16 v9, 0x9c4

    cmp-long v4, v7, v9

    if-lez v4, :cond_c

    .line 402
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "SCAN target="

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v7, p0, Lcom/termux/app/ux/UxAdSkipEngine;->windowPkg:Ljava/lang/String;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, " active="

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " wins="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 403
    if-nez v6, :cond_b

    goto :goto_3

    :cond_b
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v1

    :goto_3
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 402
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 404
    iput-wide v2, p0, Lcom/termux/app/ux/UxAdSkipEngine;->lastDiagAt:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 408
    :cond_c
    :goto_4
    goto :goto_5

    .line 406
    :catchall_0
    move-exception v1

    .line 407
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "scan error: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 409
    :goto_5
    return-void

    .line 352
    :cond_d
    :goto_6
    return-void
.end method

.method private skipTarget(Landroid/view/accessibility/AccessibilityNodeInfo;)Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 13

    .line 462
    nop

    .line 463
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    .line 464
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v1

    .line 465
    const-string v2, " "

    const-string v3, ""

    if-eqz v0, :cond_0

    .line 466
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 465
    :cond_0
    move-object v0, v3

    .line 468
    :goto_0
    if-eqz v1, :cond_1

    .line 469
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 471
    :cond_1
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "\\s+"

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 472
    const-string v4, "\u8df3\u8fc7"

    invoke-virtual {v1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    const-string v5, " clickable="

    const-string v6, "] id="

    const-string v7, "UxAdSkip"

    if-nez v4, :cond_2

    const-string v4, "skip"

    invoke-virtual {v1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 473
    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "SEE text=["

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 474
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getViewIdResourceName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " visible="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->isVisibleToUser()Z

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 475
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->isClickable()Z

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 473
    invoke-static {v7, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 480
    :cond_3
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->isVisibleToUser()Z

    move-result v1

    const/4 v4, 0x0

    if-nez v1, :cond_4

    .line 481
    return-object v4

    .line 486
    :cond_4
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v8, 0x14

    if-le v1, v8, :cond_5

    .line 487
    return-object v4

    .line 489
    :cond_5
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 490
    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 493
    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_1
    sget-object v10, Lcom/termux/app/ux/UxAdSkipEngine;->BLOCK_WORDS:[Ljava/lang/String;

    array-length v10, v10

    if-ge v9, v10, :cond_8

    .line 494
    sget-object v10, Lcom/termux/app/ux/UxAdSkipEngine;->BLOCK_WORDS:[Ljava/lang/String;

    aget-object v10, v10, v9

    sget-object v11, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v10, v11}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v10

    .line 495
    invoke-virtual {v1, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_7

    invoke-virtual {v2, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_6

    goto :goto_2

    .line 493
    :cond_6
    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    .line 496
    :cond_7
    :goto_2
    return-object v4

    .line 499
    :cond_8
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getViewIdResourceName()Ljava/lang/String;

    move-result-object v9

    .line 500
    if-nez v9, :cond_9

    goto :goto_3

    :cond_9
    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v9, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    .line 501
    :goto_3
    nop

    .line 502
    const/4 v10, 0x0

    :goto_4
    sget-object v11, Lcom/termux/app/ux/UxAdSkipEngine;->SKIP_WORDS:[Ljava/lang/String;

    array-length v11, v11

    if-ge v10, v11, :cond_c

    .line 503
    sget-object v11, Lcom/termux/app/ux/UxAdSkipEngine;->SKIP_WORDS:[Ljava/lang/String;

    aget-object v11, v11, v10

    sget-object v12, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v11, v12}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v11

    .line 504
    invoke-virtual {v1, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_b

    invoke-virtual {v2, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_b

    .line 505
    invoke-virtual {v3, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_a

    goto :goto_5

    .line 502
    :cond_a
    add-int/lit8 v10, v10, 0x1

    goto :goto_4

    .line 506
    :cond_b
    :goto_5
    nop

    .line 507
    const/4 v1, 0x1

    goto :goto_6

    .line 502
    :cond_c
    const/4 v1, 0x0

    .line 510
    :goto_6
    if-eqz v1, :cond_d

    .line 511
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    .line 512
    invoke-virtual {p1, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 513
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "MATCH text=["

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 514
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->isClickable()Z

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " bounds="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v2}, Landroid/graphics/Rect;->toShortString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " zone="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 515
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxAdSkipEngine;->splashZoneBounds(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 513
    invoke-static {v7, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 517
    :cond_d
    if-eqz v1, :cond_12

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxAdSkipEngine;->splashZoneBounds(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v0

    if-nez v0, :cond_e

    goto :goto_8

    .line 520
    :cond_e
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->isClickable()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 521
    return-object p1

    .line 524
    :cond_f
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getParent()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    .line 525
    nop

    :goto_7
    const/4 v1, 0x4

    if-ge v8, v1, :cond_11

    if-eqz v0, :cond_11

    .line 526
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isClickable()Z

    move-result v1

    if-eqz v1, :cond_10

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxAdSkipEngine;->splashZoneBounds(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v1

    if-eqz v1, :cond_10

    .line 527
    return-object v0

    .line 529
    :cond_10
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getParent()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    .line 525
    add-int/lit8 v8, v8, 0x1

    goto :goto_7

    .line 534
    :cond_11
    return-object p1

    .line 518
    :cond_12
    :goto_8
    return-object v4
.end method

.method private splashZoneBounds(Landroid/view/accessibility/AccessibilityNodeInfo;)Z
    .locals 10

    .line 543
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 544
    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 545
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result p1

    const/4 v1, 0x0

    if-lez p1, :cond_d

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result p1

    if-gtz p1, :cond_0

    goto/16 :goto_6

    .line 548
    :cond_0
    iget-object p1, p0, Lcom/termux/app/ux/UxAdSkipEngine;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-virtual {p1}, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 549
    iget-object v2, p0, Lcom/termux/app/ux/UxAdSkipEngine;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-virtual {v2}, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 550
    if-lez p1, :cond_c

    if-gtz v2, :cond_1

    goto/16 :goto_5

    .line 554
    :cond_1
    iget v3, v0, Landroid/graphics/Rect;->right:I

    if-lez v3, :cond_b

    iget v3, v0, Landroid/graphics/Rect;->bottom:I

    if-lez v3, :cond_b

    iget v3, v0, Landroid/graphics/Rect;->left:I

    if-ge v3, p1, :cond_b

    iget v3, v0, Landroid/graphics/Rect;->top:I

    if-lt v3, v2, :cond_2

    goto/16 :goto_4

    .line 558
    :cond_2
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v3

    int-to-float v3, v3

    int-to-float p1, p1

    const v4, 0x3eb33333    # 0.35f

    mul-float v4, v4, p1

    cmpl-float v3, v3, v4

    if-gtz v3, :cond_a

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v3

    int-to-float v3, v3

    int-to-float v2, v2

    const v4, 0x3e3851ec    # 0.18f

    mul-float v5, v2, v4

    cmpl-float v3, v3, v5

    if-lez v3, :cond_3

    goto :goto_3

    .line 561
    :cond_3
    invoke-virtual {v0}, Landroid/graphics/Rect;->centerX()I

    move-result v3

    .line 562
    invoke-virtual {v0}, Landroid/graphics/Rect;->centerY()I

    move-result v5

    .line 563
    int-to-float v5, v5

    const v6, 0x3ee66666    # 0.45f

    mul-float v6, v6, v2

    const/4 v7, 0x1

    cmpg-float v6, v5, v6

    if-gez v6, :cond_4

    const/4 v6, 0x1

    goto :goto_0

    :cond_4
    const/4 v6, 0x0

    .line 564
    :goto_0
    int-to-float v3, v3

    const v8, 0x3f1eb852    # 0.62f

    mul-float v8, v8, p1

    cmpl-float v8, v3, v8

    if-lez v8, :cond_5

    const/4 v8, 0x1

    goto :goto_1

    :cond_5
    const/4 v8, 0x0

    .line 569
    :goto_1
    const v9, 0x3f333333    # 0.7f

    mul-float v9, v9, v2

    cmpl-float v5, v5, v9

    if-lez v5, :cond_7

    const/high16 v5, 0x3e800000    # 0.25f

    mul-float v5, v5, p1

    cmpg-float v5, v3, v5

    if-ltz v5, :cond_6

    const/high16 v5, 0x3f400000    # 0.75f

    mul-float v5, v5, p1

    cmpl-float v3, v3, v5

    if-lez v3, :cond_7

    .line 570
    :cond_6
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v3

    int-to-float v3, v3

    mul-float p1, p1, v4

    cmpg-float p1, v3, p1

    if-gez p1, :cond_7

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result p1

    int-to-float p1, p1

    const v0, 0x3dcccccd    # 0.1f

    mul-float v2, v2, v0

    cmpg-float p1, p1, v2

    if-gez p1, :cond_7

    const/4 p1, 0x1

    goto :goto_2

    :cond_7
    const/4 p1, 0x0

    .line 571
    :goto_2
    if-nez v6, :cond_8

    if-nez v8, :cond_8

    if-eqz p1, :cond_9

    :cond_8
    const/4 v1, 0x1

    :cond_9
    return v1

    .line 559
    :cond_a
    :goto_3
    return v1

    .line 555
    :cond_b
    :goto_4
    return v1

    .line 551
    :cond_c
    :goto_5
    return v1

    .line 546
    :cond_d
    :goto_6
    return v1
.end method

.method private stopWindow()V
    .locals 2

    .line 316
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/UxAdSkipEngine;->pressedThisWindow:Z

    .line 317
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/termux/app/ux/UxAdSkipEngine;->scanUntil:J

    .line 318
    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipEngine;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/termux/app/ux/UxAdSkipEngine;->scanRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 319
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxAdSkipEngine;->scanQueued:Z

    .line 320
    return-void
.end method


# virtual methods
.method public onEvent(Landroid/view/accessibility/AccessibilityEvent;)V
    .locals 10

    .line 169
    if-eqz p1, :cond_e

    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipEngine;->scanCfg:Lcom/termux/app/ux/UxAdSkipStore$Config;

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipEngine;->scanCfg:Lcom/termux/app/ux/UxAdSkipStore$Config;

    iget-boolean v0, v0, Lcom/termux/app/ux/UxAdSkipStore$Config;->enabled:Z

    if-nez v0, :cond_0

    goto/16 :goto_3

    .line 174
    :cond_0
    invoke-static {}, Lcom/termux/app/ux/UxClickService;->get()Lcom/termux/app/ux/UxClickService;

    move-result-object v0

    .line 175
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/termux/app/ux/UxClickService;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 176
    return-void

    .line 178
    :cond_1
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getEventType()I

    move-result v0

    .line 179
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v1

    .line 180
    if-nez v1, :cond_2

    .line 181
    return-void

    .line 183
    :cond_2
    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    .line 184
    invoke-static {v1}, Lcom/termux/app/ux/UxAdSkipEngine;->ignored(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_d

    iget-object v2, p0, Lcom/termux/app/ux/UxAdSkipEngine;->scanCfg:Lcom/termux/app/ux/UxAdSkipStore$Config;

    invoke-virtual {v2, v1}, Lcom/termux/app/ux/UxAdSkipStore$Config;->isBlacklisted(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    goto/16 :goto_2

    .line 187
    :cond_3
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 195
    const/4 v4, 0x1

    const-string v5, "UxAdSkip"

    if-ne v0, v4, :cond_5

    .line 196
    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipEngine;->windowPkg:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-wide v0, p0, Lcom/termux/app/ux/UxAdSkipEngine;->selfClickUntil:J

    cmp-long v4, v2, v0

    if-ltz v4, :cond_4

    iget-boolean v0, p0, Lcom/termux/app/ux/UxAdSkipEngine;->pressedThisWindow:Z

    if-nez v0, :cond_4

    iget-wide v0, p0, Lcom/termux/app/ux/UxAdSkipEngine;->scanUntil:J

    cmp-long v4, v2, v0

    if-gez v4, :cond_4

    .line 198
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CUT user click cls="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getClassName()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v5, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 199
    invoke-direct {p0}, Lcom/termux/app/ux/UxAdSkipEngine;->stopWindow()V

    .line 201
    :cond_4
    return-void

    .line 203
    :cond_5
    const/16 v6, 0x1000

    if-eq v0, v6, :cond_c

    const/4 v6, 0x2

    if-ne v0, v6, :cond_6

    goto/16 :goto_1

    .line 208
    :cond_6
    const/16 v6, 0x20

    if-eq v0, v6, :cond_7

    const/16 v7, 0x800

    if-eq v0, v7, :cond_7

    .line 210
    return-void

    .line 212
    :cond_7
    const/4 v7, 0x0

    if-ne v0, v6, :cond_a

    .line 216
    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipEngine;->windowPkg:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    .line 220
    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxAdSkipEngine;->canStealWindow(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 221
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "SKIP bg event pkg="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v5, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 222
    return-void

    .line 224
    :cond_8
    iput-object v1, p0, Lcom/termux/app/ux/UxAdSkipEngine;->windowPkg:Ljava/lang/String;

    .line 225
    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipEngine;->scanCfg:Lcom/termux/app/ux/UxAdSkipStore$Config;

    iget v0, v0, Lcom/termux/app/ux/UxAdSkipStore$Config;->scanWindowMs:I

    int-to-long v8, v0

    add-long/2addr v2, v8

    iput-wide v2, p0, Lcom/termux/app/ux/UxAdSkipEngine;->scanUntil:J

    .line 226
    iput-boolean v7, p0, Lcom/termux/app/ux/UxAdSkipEngine;->pressedThisWindow:Z

    .line 235
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getClassName()Ljava/lang/CharSequence;

    move-result-object p1

    .line 236
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "OPEN pkg="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " cls="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 237
    if-eqz p1, :cond_9

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/termux/app/ux/UxAdSkipEngine;->looksLikeInAppActivity(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_9

    .line 238
    const-string p1, "  FILTERED as in-app"

    invoke-static {v5, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 239
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/termux/app/ux/UxAdSkipEngine;->scanUntil:J

    .line 240
    return-void

    .line 244
    :cond_9
    const-wide/16 v0, 0x226

    invoke-direct {p0, v0, v1, v4}, Lcom/termux/app/ux/UxAdSkipEngine;->arm(JZ)V

    .line 245
    goto :goto_0

    .line 249
    :cond_a
    iget-object p1, p0, Lcom/termux/app/ux/UxAdSkipEngine;->windowPkg:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_b

    iget-boolean p1, p0, Lcom/termux/app/ux/UxAdSkipEngine;->pressedThisWindow:Z

    if-nez p1, :cond_b

    iget-wide v0, p0, Lcom/termux/app/ux/UxAdSkipEngine;->scanUntil:J

    cmp-long p1, v2, v0

    if-gez p1, :cond_b

    .line 254
    iget-wide v0, p0, Lcom/termux/app/ux/UxAdSkipEngine;->lastEventAt:J

    sub-long v0, v2, v0

    const-wide/16 v4, 0x78

    cmp-long p1, v0, v4

    if-ltz p1, :cond_b

    .line 255
    iput-wide v2, p0, Lcom/termux/app/ux/UxAdSkipEngine;->lastEventAt:J

    .line 256
    const-wide/16 v0, 0x50

    invoke-direct {p0, v0, v1, v7}, Lcom/termux/app/ux/UxAdSkipEngine;->arm(JZ)V

    .line 259
    :cond_b
    :goto_0
    return-void

    .line 205
    :cond_c
    :goto_1
    return-void

    .line 185
    :cond_d
    :goto_2
    return-void

    .line 170
    :cond_e
    :goto_3
    return-void
.end method

.method public reload()V
    .locals 1

    .line 117
    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipEngine;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-static {v0}, Lcom/termux/app/ux/UxAdSkipStore;->load(Landroid/content/Context;)Lcom/termux/app/ux/UxAdSkipStore$Config;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/app/ux/UxAdSkipEngine;->scanCfg:Lcom/termux/app/ux/UxAdSkipStore$Config;

    .line 118
    return-void
.end method

.method public shutdown()V
    .locals 2

    .line 122
    iget-object v0, p0, Lcom/termux/app/ux/UxAdSkipEngine;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/termux/app/ux/UxAdSkipEngine;->scanRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 123
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxAdSkipEngine;->scanQueued:Z

    .line 124
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/termux/app/ux/UxAdSkipEngine;->scanUntil:J

    .line 125
    return-void
.end method
