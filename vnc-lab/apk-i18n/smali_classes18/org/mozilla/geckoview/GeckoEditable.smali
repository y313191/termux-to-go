.class final Lorg/mozilla/geckoview/GeckoEditable;
.super Lorg/mozilla/gecko/IGeckoEditableParent$Stub;
.source "GeckoEditable.java"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;
.implements Landroid/text/Editable;
.implements Lorg/mozilla/geckoview/SessionTextInput$EditableClient;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/GeckoEditable$Action;,
        Lorg/mozilla/geckoview/GeckoEditable$AsyncText;,
        Lorg/mozilla/geckoview/GeckoEditable$HideSoftInputTask;,
        Lorg/mozilla/geckoview/GeckoEditable$CompositionFlags;
    }
.end annotation


# static fields
.field private static final DEBUG:Z = false

.field private static final DISMISS_VKB_DELAY_MS:J = 0x64L

.field private static final IME_RANGE_BACKCOLOR:I = 0x4

.field private static final IME_RANGE_CARETPOSITION:I = 0x1

.field private static final IME_RANGE_CONVERTEDTEXT:I = 0x4

.field private static final IME_RANGE_FORECOLOR:I = 0x2

.field private static final IME_RANGE_LINECOLOR:I = 0x8

.field private static final IME_RANGE_LINE_DASHED:I = 0x3

.field private static final IME_RANGE_LINE_DOTTED:I = 0x2

.field private static final IME_RANGE_LINE_DOUBLE:I = 0x4

.field private static final IME_RANGE_LINE_NONE:I = 0x0

.field private static final IME_RANGE_LINE_SOLID:I = 0x1

.field private static final IME_RANGE_LINE_WAVY:I = 0x5

.field private static final IME_RANGE_RAWINPUT:I = 0x2

.field private static final IME_RANGE_SELECTEDCONVERTEDTEXT:I = 0x5

.field private static final IME_RANGE_SELECTEDRAWTEXT:I = 0x3

.field private static final IME_RANGE_UNDERLINE:I = 0x1

.field private static final LOGGING:Z = false

.field private static final LOGTAG:Ljava/lang/String; = "GeckoEditable"

.field private static final MOZLOGTAG:Ljava/lang/String; = "IMEHandler"

.field private static final SEND_COMPOSITION_KEEP_CURRENT:I = 0x4

.field private static final SEND_COMPOSITION_NOTIFY_GECKO:I = 0x2

.field private static final SEND_COMPOSITION_USE_ENTIRE_TEXT:I = 0x1

.field private static final SONY_XPERIA_GAMEPAD_DEVICE_ID:I = 0x30003


# instance fields
.field private final mActions:Ljava/util/concurrent/ConcurrentLinkedQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentLinkedQueue<",
            "Lorg/mozilla/geckoview/GeckoEditable$Action;",
            ">;"
        }
    .end annotation
.end field

.field mDefaultChild:Lorg/mozilla/gecko/IGeckoEditableChild;

.field private mFilters:[Landroid/text/InputFilter;

.field mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

.field mFocusedToken:Landroid/os/IBinder;

.field private mHasCompositionOnBeginningBatchMode:Z

.field private mHideSoftInputTask:Lorg/mozilla/geckoview/GeckoEditable$HideSoftInputTask;

.field private mIMEActionHint:Ljava/lang/String;

.field private mIMEAutocapitalize:Ljava/lang/String;

.field private mIMEAutocorrect:Z

.field private mIMEFlags:I

.field private mIMEModeHint:Ljava/lang/String;

.field private mIMEState:I

.field private mIMETypeHint:Ljava/lang/String;

.field private mIcPostHandler:Landroid/os/Handler;

.field private mIcRunHandler:Landroid/os/Handler;

.field private mIgnoreSelectionChange:Z

.field mInBatchMode:Z

.field private volatile mIsNewICCreated:Z

.field private mKeyMap:Landroid/view/KeyCharacterMap;

.field private mLastTextChangeNewEnd:I

.field private mLastTextChangeOldEnd:I

.field private mLastTextChangeReplacedSelection:Z

.field private mLastTextChangeStart:I

.field mListener:Lorg/mozilla/geckoview/SessionTextInput$EditableListener;

.field mNeedSync:Z

.field private mNeedUpdateComposition:Z

.field private final mProxy:Landroid/text/Editable;

.field final mSession:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lorg/mozilla/geckoview/GeckoSession;",
            ">;"
        }
    .end annotation
.end field

.field final mSoftInputReentrancyGuard:Ljava/util/concurrent/atomic/AtomicInteger;

.field private mSuppressKeyUp:Z

.field private final mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;


# direct methods
.method static bridge synthetic -$$Nest$fgetmHideSoftInputTask(Lorg/mozilla/geckoview/GeckoEditable;)Lorg/mozilla/geckoview/GeckoEditable$HideSoftInputTask;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mHideSoftInputTask:Lorg/mozilla/geckoview/GeckoEditable$HideSoftInputTask;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIMEState(Lorg/mozilla/geckoview/GeckoEditable;)I
    .locals 0

    iget p0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEState:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmIcRunHandler(Lorg/mozilla/geckoview/GeckoEditable;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIcRunHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsNewICCreated(Lorg/mozilla/geckoview/GeckoEditable;)Z
    .locals 0

    iget-boolean p0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIsNewICCreated:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fputmHideSoftInputTask(Lorg/mozilla/geckoview/GeckoEditable;Lorg/mozilla/geckoview/GeckoEditable$HideSoftInputTask;)V
    .locals 0

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mHideSoftInputTask:Lorg/mozilla/geckoview/GeckoEditable$HideSoftInputTask;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIcRunHandler(Lorg/mozilla/geckoview/GeckoEditable;Landroid/os/Handler;)V
    .locals 0

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIcRunHandler:Landroid/os/Handler;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIsNewICCreated(Lorg/mozilla/geckoview/GeckoEditable;Z)V
    .locals 0

    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIsNewICCreated:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$smisComposing(Landroid/text/Spanned;)Z
    .locals 0

    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoEditable;->isComposing(Landroid/text/Spanned;)Z

    move-result p0

    return p0
.end method

.method public constructor <init>(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 2

    .line 836
    invoke-direct {p0}, Lorg/mozilla/gecko/IGeckoEditableParent$Stub;-><init>()V

    .line 100
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mHasCompositionOnBeginningBatchMode:Z

    .line 105
    iput v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEState:I

    .line 109
    const-string v1, ""

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIMETypeHint:Ljava/lang/String;

    .line 110
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEModeHint:Ljava/lang/String;

    .line 111
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEActionHint:Ljava/lang/String;

    .line 112
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEAutocapitalize:Ljava/lang/String;

    .line 113
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEAutocorrect:Z

    .line 115
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIsNewICCreated:Z

    .line 120
    const v0, 0x7fffffff

    iput v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeStart:I

    .line 121
    const/4 v0, -0x1

    iput v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeOldEnd:I

    .line 122
    iput v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeNewEnd:I

    .line 163
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mSoftInputReentrancyGuard:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 842
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mSession:Ljava/lang/ref/WeakReference;

    .line 843
    new-instance p1, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;-><init>(Lorg/mozilla/geckoview/GeckoEditable;Lorg/mozilla/geckoview/GeckoEditable$AsyncText-IA;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    .line 844
    new-instance p1, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mActions:Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 846
    const-class p1, Landroid/text/Editable;

    filled-new-array {p1}, [Ljava/lang/Class;

    move-result-object p1

    .line 847
    const-class v0, Landroid/text/Editable;

    .line 848
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-static {v0, p1, p0}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/text/Editable;

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mProxy:Landroid/text/Editable;

    .line 850
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->getUiHandler()Landroid/os/Handler;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIcPostHandler:Landroid/os/Handler;

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIcRunHandler:Landroid/os/Handler;

    .line 851
    return-void
.end method

.method private static areSonyXperiaGamepadKeysSwapped()Z
    .locals 5

    .line 1331
    nop

    .line 1332
    invoke-static {}, Landroid/view/InputDevice;->getDeviceIds()[I

    move-result-object v0

    .line 1334
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-eqz v0, :cond_1

    array-length v3, v0

    if-ge v2, v3, :cond_1

    .line 1335
    aget v3, v0, v2

    invoke-static {v3}, Landroid/view/KeyCharacterMap;->load(I)Landroid/view/KeyCharacterMap;

    move-result-object v3

    .line 1336
    if-eqz v3, :cond_0

    .line 1338
    const/16 v4, 0x17

    invoke-virtual {v3, v4}, Landroid/view/KeyCharacterMap;->getDisplayLabel(I)C

    move-result v3

    const/16 v4, 0x25cb

    if-ne v4, v3, :cond_0

    .line 1339
    nop

    .line 1340
    const/4 v1, 0x1

    goto :goto_1

    .line 1334
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1343
    :cond_1
    :goto_1
    return v1
.end method

.method private assertOnIcThread()V
    .locals 2

    .line 887
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIcRunHandler:Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v0

    sget-object v1, Lorg/mozilla/gecko/util/ThreadUtils$AssertBehavior;->THROW:Lorg/mozilla/gecko/util/ThreadUtils$AssertBehavior;

    invoke-static {v0, v1}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnThread(Ljava/lang/Thread;Lorg/mozilla/gecko/util/ThreadUtils$AssertBehavior;)V

    .line 888
    return-void
.end method

.method private declared-synchronized binderCheckToken(Landroid/os/IBinder;Z)Z
    .locals 1

    monitor-enter p0

    .line 1639
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedToken:Landroid/os/IBinder;

    if-eq v0, p1, :cond_1

    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedToken:Landroid/os/IBinder;

    if-nez p1, :cond_0

    if-eqz p2, :cond_0

    goto :goto_0

    .line 1642
    :cond_0
    const-string p1, "GeckoEditable"

    const-string p2, "Invalid token"

    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1643
    monitor-exit p0

    const/4 p1, 0x0

    return p1

    .line 1640
    :cond_1
    :goto_0
    monitor-exit p0

    const/4 p1, 0x1

    return p1

    .line 1638
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private static checkEqualText(Landroid/text/Spanned;Landroid/text/Spanned;)Z
    .locals 9

    .line 491
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 492
    return v1

    .line 495
    :cond_0
    invoke-interface {p0}, Landroid/text/Spanned;->length()I

    move-result v0

    const-class v2, Ljava/lang/Object;

    invoke-interface {p0, v1, v0, v2}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v0

    .line 496
    invoke-interface {p1}, Landroid/text/Spanned;->length()I

    move-result v2

    const-class v3, Ljava/lang/Object;

    invoke-interface {p1, v1, v2, v3}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v2

    .line 498
    array-length v3, v0

    array-length v4, v2

    if-eq v3, v4, :cond_1

    .line 499
    return v1

    .line 503
    :cond_1
    array-length v3, v0

    move v4, v1

    :goto_0
    if-ge v4, v3, :cond_6

    aget-object v5, v0, v4

    .line 504
    array-length v6, v2

    move v7, v1

    :goto_1
    if-ge v7, v6, :cond_5

    aget-object v8, v2, v7

    .line 505
    if-eq v5, v8, :cond_2

    .line 506
    nop

    .line 504
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 508
    :cond_2
    invoke-interface {p0, v5}, Landroid/text/Spanned;->getSpanStart(Ljava/lang/Object;)I

    move-result v6

    invoke-interface {p1, v8}, Landroid/text/Spanned;->getSpanStart(Ljava/lang/Object;)I

    move-result v7

    if-ne v6, v7, :cond_4

    .line 509
    invoke-interface {p0, v5}, Landroid/text/Spanned;->getSpanEnd(Ljava/lang/Object;)I

    move-result v6

    invoke-interface {p1, v8}, Landroid/text/Spanned;->getSpanEnd(Ljava/lang/Object;)I

    move-result v7

    if-ne v6, v7, :cond_4

    .line 510
    invoke-interface {p0, v5}, Landroid/text/Spanned;->getSpanFlags(Ljava/lang/Object;)I

    move-result v5

    invoke-interface {p1, v8}, Landroid/text/Spanned;->getSpanFlags(Ljava/lang/Object;)I

    move-result v6

    if-eq v5, v6, :cond_3

    goto :goto_2

    .line 503
    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 511
    :cond_4
    :goto_2
    return v1

    .line 516
    :cond_5
    return v1

    .line 518
    :cond_6
    const/4 p0, 0x1

    return p0
.end method

.method static debugAppend(Ljava/lang/StringBuilder;Ljava/lang/Object;)Ljava/lang/StringBuilder;
    .locals 4

    .line 2454
    if-nez p1, :cond_0

    .line 2455
    const-string p1, "null"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_2

    .line 2456
    :cond_0
    instance-of v0, p1, Lorg/mozilla/geckoview/GeckoEditable;

    if-eqz v0, :cond_1

    .line 2457
    const-string p1, "GeckoEditable"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_2

    .line 2458
    :cond_1
    instance-of v0, p1, Lorg/mozilla/gecko/GeckoEditableChild;

    if-eqz v0, :cond_2

    .line 2459
    const-string p1, "GeckoEditableChild"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_2

    .line 2460
    :cond_2
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/reflect/Proxy;->isProxyClass(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 2461
    invoke-static {p1}, Ljava/lang/reflect/Proxy;->getInvocationHandler(Ljava/lang/Object;)Ljava/lang/reflect/InvocationHandler;

    move-result-object p1

    invoke-static {p0, p1}, Lorg/mozilla/geckoview/GeckoEditable;->debugAppend(Ljava/lang/StringBuilder;Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto/16 :goto_2

    .line 2462
    :cond_3
    instance-of v0, p1, Ljava/lang/Character;

    if-eqz v0, :cond_4

    .line 2463
    const/16 v0, 0x27

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    check-cast p1, Ljava/lang/Character;

    invoke-virtual {p1}, Ljava/lang/Character;->charValue()C

    move-result p1

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoEditable;->getPrintableChar(C)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 2464
    :cond_4
    instance-of v0, p1, Ljava/lang/CharSequence;

    if-eqz v0, :cond_7

    .line 2465
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2466
    const/16 v0, 0x22

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2467
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_6

    .line 2468
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 2469
    const/16 v3, 0x20

    if-lt v2, v3, :cond_5

    const/16 v3, 0x7e

    if-gt v2, v3, :cond_5

    .line 2470
    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 2472
    :cond_5
    invoke-static {v2}, Lorg/mozilla/geckoview/GeckoEditable;->getPrintableChar(C)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2467
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 2475
    :cond_6
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2476
    goto :goto_2

    :cond_7
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->isArray()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 2477
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getComponentType()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 2478
    const/16 v1, 0x5b

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 2479
    invoke-static {p1}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 2480
    const/16 v0, 0x5d

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 2482
    :cond_8
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 2484
    :goto_2
    return-object p0
.end method

.method private geckoActionReply(Lorg/mozilla/geckoview/GeckoEditable$Action;)V
    .locals 5

    .line 1548
    if-nez p1, :cond_0

    .line 1549
    const-string p1, "GeckoEditable"

    const-string v0, "Mismatched reply"

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1550
    return-void

    .line 1557
    :cond_0
    iget v0, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mType:I

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_0

    .line 1632
    :pswitch_0
    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mHandler:Landroid/os/Handler;

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoEditable;->geckoSetIcHandler(Landroid/os/Handler;)V

    goto/16 :goto_0

    .line 1628
    :pswitch_1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSpanObject:Ljava/lang/Object;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->currentRemoveSpan(Ljava/lang/Object;)V

    .line 1629
    goto/16 :goto_0

    .line 1606
    :pswitch_2
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getCurrentText()Landroid/text/Spanned;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Spanned;->length()I

    move-result v0

    .line 1607
    iget v1, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mStart:I

    if-gt v1, v0, :cond_9

    iget v1, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mEnd:I

    if-gt v1, v0, :cond_9

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    .line 1609
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getCurrentText()Landroid/text/Spanned;

    move-result-object v0

    iget v1, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mStart:I

    iget v2, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mEnd:I

    invoke-static {v0, v1, v2}, Landroid/text/TextUtils;->substring(Ljava/lang/CharSequence;II)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSequence:Ljava/lang/CharSequence;

    .line 1610
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1614
    goto/16 :goto_0

    .line 1616
    :cond_1
    iget-object v0, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSpanObject:Ljava/lang/Object;

    sget-object v1, Landroid/text/Selection;->SELECTION_START:Ljava/lang/Object;

    if-eq v0, v1, :cond_2

    iget-object v0, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSpanObject:Ljava/lang/Object;

    sget-object v1, Landroid/text/Selection;->SELECTION_END:Ljava/lang/Object;

    if-ne v0, v1, :cond_5

    :cond_2
    iget v0, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mStart:I

    iget v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeStart:I

    if-ge v0, v1, :cond_3

    iget v0, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mEnd:I

    iget v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeStart:I

    if-lt v0, v1, :cond_4

    :cond_3
    iget v0, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mStart:I

    iget v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeOldEnd:I

    if-le v0, v1, :cond_5

    iget v0, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mEnd:I

    iget v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeOldEnd:I

    if-le v0, v1, :cond_5

    .line 1622
    :cond_4
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeReplacedSelection:Z

    .line 1624
    :cond_5
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    iget-object v1, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSpanObject:Ljava/lang/Object;

    iget v2, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mStart:I

    iget v3, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mEnd:I

    iget p1, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSpanFlags:I

    invoke-virtual {v0, v1, v2, v3, p1}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->currentSetSpan(Ljava/lang/Object;III)V

    .line 1625
    goto/16 :goto_0

    .line 1560
    :pswitch_3
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getCurrentText()Landroid/text/Spanned;

    move-result-object v0

    .line 1561
    iget v1, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mStart:I

    iget-object v2, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSequence:Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    add-int/2addr v1, v2

    .line 1562
    iget v2, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeStart:I

    iget v3, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeNewEnd:I

    if-gt v2, v3, :cond_9

    iget v2, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeNewEnd:I

    .line 1563
    invoke-interface {v0}, Landroid/text/Spanned;->length()I

    move-result v3

    if-gt v2, v3, :cond_9

    iget v2, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mStart:I

    iget v3, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeStart:I

    if-lt v2, v3, :cond_9

    iget v2, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeNewEnd:I

    if-le v1, v2, :cond_6

    .line 1567
    goto :goto_0

    .line 1570
    :cond_6
    iget-object v2, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSequence:Ljava/lang/CharSequence;

    iget v3, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mStart:I

    iget v4, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeNewEnd:I

    .line 1571
    invoke-static {v0, v2, v3, v4}, Landroid/text/TextUtils;->indexOf(Ljava/lang/CharSequence;Ljava/lang/CharSequence;II)I

    move-result v2

    .line 1573
    if-gez v2, :cond_7

    iget v3, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mStart:I

    iget v4, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeStart:I

    if-eq v3, v4, :cond_7

    .line 1574
    iget v2, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeStart:I

    .line 1575
    invoke-static {v0, v2, v1}, Landroid/text/TextUtils;->substring(Ljava/lang/CharSequence;II)Ljava/lang/String;

    move-result-object v1

    .line 1576
    iget-object v2, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSequence:Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v2

    .line 1577
    if-ltz v2, :cond_7

    .line 1578
    iget v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeStart:I

    add-int/2addr v2, v1

    .line 1581
    :cond_7
    if-gez v2, :cond_8

    .line 1583
    goto :goto_0

    .line 1586
    :cond_8
    invoke-static {v0}, Landroid/text/Selection;->getSelectionStart(Ljava/lang/CharSequence;)I

    move-result v1

    .line 1587
    invoke-static {v0}, Landroid/text/Selection;->getSelectionEnd(Ljava/lang/CharSequence;)I

    move-result v0

    .line 1591
    iget-object v3, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    iget-object v4, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSequence:Ljava/lang/CharSequence;

    .line 1592
    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v4

    add-int/2addr v4, v2

    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSequence:Ljava/lang/CharSequence;

    .line 1591
    invoke-virtual {v3, v2, v4, p1}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->currentReplace(IILjava/lang/CharSequence;)V

    .line 1594
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    invoke-virtual {p1, v1, v0}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->currentSetSelection(II)V

    .line 1601
    iget-boolean p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeReplacedSelection:Z

    xor-int/lit8 p1, p1, 0x1

    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIgnoreSelectionChange:Z

    .line 1602
    nop

    .line 1635
    :cond_9
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private geckoIsSameText(IILjava/lang/CharSequence;)Z
    .locals 2

    .line 2272
    sub-int/2addr p2, p1

    invoke-interface {p3}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v1, 0x0

    if-ne p2, v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    .line 2273
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getCurrentText()Landroid/text/Spanned;

    move-result-object v0

    invoke-static {v0, p1, p3, v1, p2}, Landroid/text/TextUtils;->regionMatches(Ljava/lang/CharSequence;ILjava/lang/CharSequence;II)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    nop

    .line 2272
    :goto_0
    return v1
.end method

.method private geckoSetIcHandler(Landroid/os/Handler;)V
    .locals 2

    .line 1529
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIcPostHandler:Landroid/os/Handler;

    new-instance v1, Lorg/mozilla/geckoview/GeckoEditable$3;

    invoke-direct {v1, p0, p1}, Lorg/mozilla/geckoview/GeckoEditable$3;-><init>(Lorg/mozilla/geckoview/GeckoEditable;Landroid/os/Handler;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1543
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIcPostHandler:Landroid/os/Handler;

    .line 1544
    return-void
.end method

.method private static getCharKeyEvent(C)Landroid/view/KeyEvent;
    .locals 10

    .line 2750
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    .line 2753
    new-instance v9, Lorg/mozilla/geckoview/GeckoEditable$11;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v5, 0x2

    move-object v0, v9

    move-wide v1, v3

    move v8, p0

    invoke-direct/range {v0 .. v8}, Lorg/mozilla/geckoview/GeckoEditable$11;-><init>(JJIIIC)V

    return-object v9
.end method

.method private static getComposingEnd(Landroid/text/Spanned;)I
    .locals 6

    .line 2825
    nop

    .line 2826
    invoke-interface {p0}, Landroid/text/Spanned;->length()I

    move-result v0

    const-class v1, Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-interface {p0, v2, v0, v1}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v0

    .line 2827
    array-length v1, v0

    const/4 v3, -0x1

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v4, v0, v2

    .line 2828
    invoke-interface {p0, v4}, Landroid/text/Spanned;->getSpanFlags(Ljava/lang/Object;)I

    move-result v5

    and-int/lit16 v5, v5, 0x100

    if-eqz v5, :cond_0

    .line 2829
    invoke-interface {p0, v4}, Landroid/text/Spanned;->getSpanEnd(Ljava/lang/Object;)I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 2827
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 2833
    :cond_1
    return v3
.end method

.method private static getComposingStart(Landroid/text/Spanned;)I
    .locals 6

    .line 2813
    nop

    .line 2814
    invoke-interface {p0}, Landroid/text/Spanned;->length()I

    move-result v0

    const-class v1, Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-interface {p0, v2, v0, v1}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v0

    .line 2815
    array-length v1, v0

    const v3, 0x7fffffff

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v4, v0, v2

    .line 2816
    invoke-interface {p0, v4}, Landroid/text/Spanned;->getSpanFlags(Ljava/lang/Object;)I

    move-result v5

    and-int/lit16 v5, v5, 0x100

    if-eqz v5, :cond_0

    .line 2817
    invoke-interface {p0, v4}, Landroid/text/Spanned;->getSpanStart(Ljava/lang/Object;)I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 2815
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 2821
    :cond_1
    return v3
.end method

.method static getConstantName(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 2433
    invoke-virtual {p0}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object p0

    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p0, v1

    .line 2435
    :try_start_0
    invoke-virtual {v2}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 2436
    invoke-virtual {v2}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 2439
    :cond_0
    goto :goto_1

    .line 2438
    :catch_0
    move-exception v2

    .line 2433
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 2441
    :cond_1
    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 892
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    .line 893
    :catch_0
    move-exception p1

    .line 894
    return-object p3
.end method

.method private static getPrintableChar(C)Ljava/lang/String;
    .locals 1

    .line 2445
    const/16 v0, 0x20

    if-lt p0, v0, :cond_0

    const/16 v0, 0x7e

    if-gt p0, v0, :cond_0

    .line 2446
    invoke-static {p0}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 2447
    :cond_0
    const/16 v0, 0xa

    if-ne p0, v0, :cond_1

    .line 2448
    const-string p0, "\u21b2"

    return-object p0

    .line 2450
    :cond_1
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "\\u%04x"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private icMaybeSendComposition(Ljava/lang/CharSequence;I)Z
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 928
    move-object/from16 v6, p0

    move-object/from16 v0, p1

    and-int/lit8 v1, p2, 0x1

    const/4 v2, 0x0

    const/4 v7, 0x1

    if-eqz v1, :cond_0

    move v1, v7

    goto :goto_0

    :cond_0
    move v1, v2

    .line 929
    :goto_0
    and-int/lit8 v3, p2, 0x2

    if-eqz v3, :cond_1

    move v8, v7

    goto :goto_1

    :cond_1
    move v8, v2

    .line 930
    :goto_1
    and-int/lit8 v3, p2, 0x4

    if-eqz v3, :cond_2

    move v9, v7

    goto :goto_2

    :cond_2
    move v9, v2

    .line 931
    :goto_2
    nop

    .line 933
    if-nez v9, :cond_3

    .line 936
    iput-boolean v2, v6, Lorg/mozilla/geckoview/GeckoEditable;->mNeedUpdateComposition:Z

    .line 939
    :cond_3
    invoke-static/range {p1 .. p1}, Landroid/text/Selection;->getSelectionStart(Ljava/lang/CharSequence;)I

    move-result v3

    .line 940
    invoke-static/range {p1 .. p1}, Landroid/text/Selection;->getSelectionEnd(Ljava/lang/CharSequence;)I

    move-result v4

    .line 942
    instance-of v5, v0, Landroid/text/Spanned;

    if-eqz v5, :cond_e

    .line 943
    move-object v5, v0

    check-cast v5, Landroid/text/Spanned;

    .line 944
    invoke-interface {v5}, Landroid/text/Spanned;->length()I

    move-result v0

    const-class v10, Ljava/lang/Object;

    invoke-interface {v5, v2, v0, v10}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v0

    .line 945
    nop

    .line 946
    if-eqz v1, :cond_4

    move v10, v2

    goto :goto_3

    :cond_4
    const v10, 0x7fffffff

    .line 947
    :goto_3
    if-eqz v1, :cond_5

    invoke-interface {v5}, Landroid/text/Spanned;->length()I

    move-result v11

    goto :goto_4

    :cond_5
    move v11, v2

    .line 951
    :goto_4
    array-length v12, v0

    move v13, v2

    move v14, v13

    :goto_5
    if-ge v13, v12, :cond_8

    aget-object v15, v0, v13

    .line 952
    invoke-interface {v5, v15}, Landroid/text/Spanned;->getSpanFlags(Ljava/lang/Object;)I

    move-result v2

    and-int/lit16 v2, v2, 0x100

    if-nez v2, :cond_6

    .line 953
    goto :goto_6

    .line 955
    :cond_6
    nop

    .line 956
    if-eqz v1, :cond_7

    .line 957
    move v14, v7

    goto :goto_7

    .line 959
    :cond_7
    invoke-interface {v5, v15}, Landroid/text/Spanned;->getSpanStart(Ljava/lang/Object;)I

    move-result v2

    invoke-static {v10, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 960
    invoke-interface {v5, v15}, Landroid/text/Spanned;->getSpanEnd(Ljava/lang/Object;)I

    move-result v10

    invoke-static {v11, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    move v14, v7

    move v11, v10

    move v10, v2

    .line 951
    :goto_6
    add-int/lit8 v13, v13, 0x1

    const/4 v2, 0x0

    goto :goto_5

    .line 963
    :cond_8
    :goto_7
    if-eqz v1, :cond_a

    if-ltz v3, :cond_9

    if-gez v4, :cond_a

    .line 964
    :cond_9
    nop

    .line 965
    move v2, v11

    move v3, v2

    goto :goto_8

    .line 968
    :cond_a
    move v2, v3

    move v3, v4

    :goto_8
    if-eqz v14, :cond_d

    .line 969
    if-lt v2, v10, :cond_d

    if-le v3, v11, :cond_b

    goto :goto_9

    .line 989
    :cond_b
    move-object/from16 v0, p0

    move-object v1, v5

    move v4, v10

    move v5, v11

    invoke-direct/range {v0 .. v5}, Lorg/mozilla/geckoview/GeckoEditable;->icSendComposition(Landroid/text/Spanned;IIII)V

    .line 990
    if-eqz v8, :cond_c

    .line 991
    iget-object v0, v6, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    invoke-interface {v0, v10, v11, v9}, Lorg/mozilla/gecko/IGeckoEditableChild;->onImeUpdateComposition(III)V

    .line 993
    :cond_c
    return v7

    .line 998
    :cond_d
    :goto_9
    move v4, v3

    move v3, v2

    :cond_e
    if-eqz v8, :cond_f

    .line 1000
    iget-object v0, v6, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    invoke-interface {v0, v3, v4, v9}, Lorg/mozilla/gecko/IGeckoEditableChild;->onImeUpdateComposition(III)V

    .line 1006
    :cond_f
    const/4 v0, 0x0

    return v0
.end method

.method private icOfferAction(Lorg/mozilla/geckoview/GeckoEditable$Action;)V
    .locals 5

    .line 637
    iget v0, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mType:I

    packed-switch v0, :pswitch_data_0

    .line 658
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Action not processed"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 649
    :pswitch_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getShadowText()Landroid/text/Spanned;

    move-result-object v0

    iget-object v1, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSpanObject:Ljava/lang/Object;

    invoke-interface {v0, v1}, Landroid/text/Spanned;->getSpanFlags(Ljava/lang/Object;)I

    move-result v0

    iput v0, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSpanFlags:I

    .line 650
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    iget-object v1, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSpanObject:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->shadowRemoveSpan(Ljava/lang/Object;)V

    .line 651
    goto :goto_0

    .line 643
    :pswitch_1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    iget-object v1, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSpanObject:Ljava/lang/Object;

    iget v2, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mStart:I

    iget v3, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mEnd:I

    iget v4, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSpanFlags:I

    invoke-virtual {v0, v1, v2, v3, v4}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->shadowSetSpan(Ljava/lang/Object;III)V

    .line 646
    goto :goto_0

    .line 654
    :pswitch_2
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    iget v1, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mStart:I

    iget v2, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mEnd:I

    iget-object v3, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSequence:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1, v2, v3}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->shadowReplace(IILjava/lang/CharSequence;)V

    .line 655
    goto :goto_0

    .line 640
    :pswitch_3
    nop

    .line 664
    :goto_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mListener:Lorg/mozilla/geckoview/SessionTextInput$EditableListener;

    if-nez v0, :cond_0

    goto :goto_2

    .line 668
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mActions:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->offer(Ljava/lang/Object;)Z

    .line 671
    :try_start_0
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoEditable;->icPerformAction(Lorg/mozilla/geckoview/GeckoEditable$Action;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 676
    goto :goto_1

    .line 672
    :catch_0
    move-exception v0

    .line 673
    const-string v1, "GeckoEditable"

    const-string v2, "Remote call failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 675
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mActions:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->remove(Ljava/lang/Object;)Z

    .line 677
    :goto_1
    return-void

    .line 665
    :cond_1
    :goto_2
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_3
    .end packed-switch
.end method

.method private icPerformAction(Lorg/mozilla/geckoview/GeckoEditable$Action;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 680
    iget v0, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mType:I

    const/4 v1, 0x6

    const/4 v2, 0x0

    const/4 v3, 0x1

    packed-switch v0, :pswitch_data_0

    .line 782
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Action not processed"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 718
    :pswitch_0
    iget v0, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSpanFlags:I

    and-int/lit16 v0, v0, 0x100

    if-eqz v0, :cond_0

    move v0, v3

    goto :goto_0

    :cond_0
    move v0, v2

    .line 719
    :goto_0
    iget p1, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSpanFlags:I

    and-int/lit16 p1, p1, 0x200

    if-nez p1, :cond_1

    if-eqz v0, :cond_1

    move v2, v3

    .line 722
    :cond_1
    iget-boolean p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mNeedUpdateComposition:Z

    or-int/2addr p1, v2

    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mNeedUpdateComposition:Z

    .line 723
    if-eqz v2, :cond_3

    .line 724
    iget-boolean p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mInBatchMode:Z

    if-eqz p1, :cond_2

    if-eqz v0, :cond_2

    goto :goto_1

    .line 732
    :cond_2
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    .line 733
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getShadowText()Landroid/text/Spanned;

    move-result-object p1

    .line 732
    invoke-direct {p0, p1, v1}, Lorg/mozilla/geckoview/GeckoEditable;->icMaybeSendComposition(Ljava/lang/CharSequence;I)Z

    .line 738
    :cond_3
    :goto_1
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    invoke-interface {p1}, Lorg/mozilla/gecko/IGeckoEditableChild;->onImeSynchronize()V

    .line 739
    goto/16 :goto_4

    .line 688
    :pswitch_1
    iget v0, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSpanFlags:I

    and-int/lit16 v0, v0, 0x100

    if-eqz v0, :cond_4

    move v0, v3

    goto :goto_2

    :cond_4
    move v0, v2

    .line 689
    :goto_2
    iget v4, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSpanFlags:I

    and-int/lit16 v4, v4, 0x200

    if-nez v4, :cond_6

    if-nez v0, :cond_5

    iget-object v4, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSpanObject:Ljava/lang/Object;

    sget-object v5, Landroid/text/Selection;->SELECTION_START:Ljava/lang/Object;

    if-eq v4, v5, :cond_5

    iget-object v4, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSpanObject:Ljava/lang/Object;

    sget-object v5, Landroid/text/Selection;->SELECTION_END:Ljava/lang/Object;

    if-ne v4, v5, :cond_6

    :cond_5
    move v2, v3

    .line 695
    :cond_6
    iget-object v3, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    invoke-virtual {v3}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getShadowText()Landroid/text/Spanned;

    move-result-object v3

    iget v4, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mStart:I

    iget v5, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mEnd:I

    invoke-static {v3, v4, v5}, Landroid/text/TextUtils;->substring(Ljava/lang/CharSequence;II)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSequence:Ljava/lang/CharSequence;

    .line 697
    iget-boolean p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mNeedUpdateComposition:Z

    or-int/2addr p1, v2

    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mNeedUpdateComposition:Z

    .line 698
    if-eqz v2, :cond_8

    .line 699
    iget-boolean p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mInBatchMode:Z

    if-eqz p1, :cond_7

    if-eqz v0, :cond_7

    goto :goto_3

    .line 707
    :cond_7
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    .line 708
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getShadowText()Landroid/text/Spanned;

    move-result-object p1

    .line 707
    invoke-direct {p0, p1, v1}, Lorg/mozilla/geckoview/GeckoEditable;->icMaybeSendComposition(Ljava/lang/CharSequence;I)Z

    .line 713
    :cond_8
    :goto_3
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    invoke-interface {p1}, Lorg/mozilla/gecko/IGeckoEditableChild;->onImeSynchronize()V

    .line 714
    goto :goto_4

    .line 744
    :pswitch_2
    iput-boolean v3, p0, Lorg/mozilla/geckoview/GeckoEditable;->mNeedSync:Z

    .line 748
    iget-object v0, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSequence:Ljava/lang/CharSequence;

    invoke-direct {p0, v0, v3}, Lorg/mozilla/geckoview/GeckoEditable;->icMaybeSendComposition(Ljava/lang/CharSequence;I)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 749
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    iget v1, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mStart:I

    iget v2, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mEnd:I

    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSequence:Ljava/lang/CharSequence;

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, v2, p1}, Lorg/mozilla/gecko/IGeckoEditableChild;->onImeReplaceText(IILjava/lang/String;)V

    .line 750
    goto :goto_4

    .line 754
    :cond_9
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoEditable;->sendCharKeyEvents(Lorg/mozilla/geckoview/GeckoEditable$Action;)V

    .line 761
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getShadowText()Landroid/text/Spanned;

    move-result-object v0

    invoke-static {v0}, Landroid/text/Selection;->getSelectionStart(Ljava/lang/CharSequence;)I

    move-result v0

    .line 762
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    invoke-virtual {v1}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getShadowText()Landroid/text/Spanned;

    move-result-object v1

    invoke-static {v1}, Landroid/text/Selection;->getSelectionEnd(Ljava/lang/CharSequence;)I

    move-result v1

    .line 763
    iget v2, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mStart:I

    .line 764
    iget v3, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mEnd:I

    .line 770
    iget v4, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mStart:I

    iget v5, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mEnd:I

    if-ne v4, v5, :cond_a

    if-ne v0, v1, :cond_a

    iget v1, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mStart:I

    iget-object v4, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSequence:Ljava/lang/CharSequence;

    .line 772
    invoke-interface {v4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    add-int/2addr v0, v4

    if-ne v1, v0, :cond_a

    .line 775
    nop

    .line 776
    const/4 v2, -0x1

    move v3, v2

    .line 778
    :cond_a
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSequence:Ljava/lang/CharSequence;

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v2, v3, p1}, Lorg/mozilla/gecko/IGeckoEditableChild;->onImeReplaceText(IILjava/lang/String;)V

    .line 779
    goto :goto_4

    .line 683
    :pswitch_3
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    invoke-interface {p1}, Lorg/mozilla/gecko/IGeckoEditableChild;->onImeSynchronize()V

    .line 684
    nop

    .line 784
    :goto_4
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_3
    .end packed-switch
.end method

.method private icRestartInput(IZ)V
    .locals 1

    .line 1928
    new-instance v0, Lorg/mozilla/geckoview/GeckoEditable$6;

    invoke-direct {v0, p0, p1, p2}, Lorg/mozilla/geckoview/GeckoEditable$6;-><init>(Lorg/mozilla/geckoview/GeckoEditable;IZ)V

    invoke-static {v0}, Lorg/mozilla/gecko/util/ThreadUtils;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1986
    return-void
.end method

.method private icSendComposition(Landroid/text/Spanned;IIII)V
    .locals 28
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1034
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    if-lt v3, v4, :cond_0

    if-gt v3, v5, :cond_0

    .line 1035
    iget-object v6, v0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    sub-int v8, v3, v4

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/4 v9, 0x1

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    move v7, v8

    invoke-interface/range {v6 .. v15}, Lorg/mozilla/gecko/IGeckoEditableChild;->onImeAddCompositionRange(IIIIIZIII)V

    .line 1047
    :cond_0
    nop

    .line 1048
    new-instance v6, Landroid/text/TextPaint;

    invoke-direct {v6}, Landroid/text/TextPaint;-><init>()V

    .line 1049
    new-instance v7, Landroid/text/TextPaint;

    invoke-direct {v7}, Landroid/text/TextPaint;-><init>()V

    .line 1052
    const/4 v8, 0x0

    invoke-virtual {v7, v8}, Landroid/text/TextPaint;->setColor(I)V

    move v9, v4

    .line 1055
    :goto_0
    nop

    .line 1056
    nop

    .line 1057
    nop

    .line 1058
    nop

    .line 1059
    const-class v10, Ljava/lang/Object;

    invoke-interface {v1, v9, v5, v10}, Landroid/text/Spanned;->nextSpanTransition(IILjava/lang/Class;)I

    move-result v10

    .line 1061
    if-le v2, v9, :cond_1

    if-ge v2, v10, :cond_1

    .line 1062
    move v10, v2

    goto :goto_1

    .line 1063
    :cond_1
    if-le v3, v9, :cond_2

    if-ge v3, v10, :cond_2

    .line 1064
    move v10, v3

    .line 1066
    :cond_2
    :goto_1
    const-class v11, Landroid/text/style/CharacterStyle;

    invoke-interface {v1, v9, v10, v11}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v11

    check-cast v11, [Landroid/text/style/CharacterStyle;

    .line 1078
    array-length v12, v11

    if-nez v12, :cond_4

    .line 1080
    if-ne v2, v9, :cond_3

    if-ne v3, v10, :cond_3

    .line 1081
    const/4 v13, 0x3

    goto :goto_2

    .line 1082
    :cond_3
    const/4 v13, 0x2

    :goto_2
    move/from16 v22, v8

    move/from16 v23, v22

    move/from16 v24, v23

    move/from16 v25, v24

    move/from16 v26, v25

    move/from16 v27, v26

    move/from16 v21, v13

    goto/16 :goto_8

    .line 1085
    :cond_4
    if-ne v2, v9, :cond_5

    if-ne v3, v10, :cond_5

    .line 1086
    const/4 v12, 0x5

    goto :goto_3

    .line 1087
    :cond_5
    const/4 v12, 0x4

    .line 1088
    :goto_3
    invoke-virtual {v6, v7}, Landroid/text/TextPaint;->set(Landroid/text/TextPaint;)V

    .line 1089
    array-length v14, v11

    move v15, v8

    :goto_4
    if-ge v15, v14, :cond_6

    aget-object v13, v11, v15

    .line 1090
    invoke-virtual {v13, v6}, Landroid/text/style/CharacterStyle;->updateDrawState(Landroid/text/TextPaint;)V

    .line 1089
    add-int/lit8 v15, v15, 0x1

    goto :goto_4

    .line 1096
    :cond_6
    sget v11, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v13, 0x1d

    if-lt v11, v13, :cond_7

    .line 1097
    iget v11, v6, Landroid/text/TextPaint;->underlineColor:I

    .line 1098
    iget v13, v6, Landroid/text/TextPaint;->underlineThickness:F

    goto :goto_5

    .line 1101
    :cond_7
    const-string v11, "underlineColor"

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-direct {v0, v6, v11, v13}, Lorg/mozilla/geckoview/GeckoEditable;->getField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Integer;

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v11

    .line 1102
    const/4 v13, 0x0

    invoke-static {v13}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v13

    const-string v14, "underlineThickness"

    invoke-direct {v0, v6, v14, v13}, Lorg/mozilla/geckoview/GeckoEditable;->getField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Float;

    invoke-virtual {v13}, Ljava/lang/Float;->floatValue()F

    move-result v13

    .line 1104
    :goto_5
    const/4 v14, 0x1

    if-eqz v11, :cond_a

    .line 1105
    nop

    .line 1106
    nop

    .line 1108
    const/high16 v15, 0x3f000000    # 0.5f

    cmpg-float v15, v13, v15

    const/16 v17, 0x9

    if-gtz v15, :cond_8

    .line 1109
    move v15, v8

    move/from16 v14, v17

    const/4 v13, 0x2

    goto :goto_6

    .line 1111
    :cond_8
    nop

    .line 1112
    const/high16 v15, 0x40000000    # 2.0f

    cmpl-float v13, v13, v15

    if-ltz v13, :cond_9

    .line 1113
    move v13, v14

    move v15, v13

    move/from16 v14, v17

    goto :goto_6

    .line 1112
    :cond_9
    move v15, v8

    move v13, v14

    move/from16 v14, v17

    goto :goto_6

    .line 1116
    :cond_a
    invoke-virtual {v6}, Landroid/text/TextPaint;->isUnderlineText()Z

    move-result v11

    if-eqz v11, :cond_b

    .line 1117
    nop

    .line 1118
    move v11, v8

    move v15, v11

    move v13, v14

    goto :goto_6

    .line 1116
    :cond_b
    move v11, v8

    move v13, v11

    move v14, v13

    move v15, v14

    .line 1120
    :goto_6
    invoke-virtual {v6}, Landroid/text/TextPaint;->getColor()I

    move-result v16

    if-eqz v16, :cond_c

    .line 1121
    or-int/lit8 v14, v14, 0x2

    .line 1122
    invoke-virtual {v6}, Landroid/text/TextPaint;->getColor()I

    move-result v16

    goto :goto_7

    .line 1120
    :cond_c
    move/from16 v16, v8

    .line 1124
    :goto_7
    iget v8, v6, Landroid/text/TextPaint;->bgColor:I

    if-eqz v8, :cond_d

    .line 1125
    or-int/lit8 v14, v14, 0x4

    .line 1126
    iget v8, v6, Landroid/text/TextPaint;->bgColor:I

    move/from16 v26, v8

    move/from16 v27, v11

    move/from16 v21, v12

    move/from16 v23, v13

    move/from16 v22, v14

    move/from16 v24, v15

    move/from16 v25, v16

    goto :goto_8

    .line 1124
    :cond_d
    move/from16 v27, v11

    move/from16 v21, v12

    move/from16 v23, v13

    move/from16 v22, v14

    move/from16 v24, v15

    move/from16 v25, v16

    const/16 v26, 0x0

    .line 1129
    :goto_8
    iget-object v8, v0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    sub-int v19, v9, v4

    sub-int v20, v10, v4

    move-object/from16 v18, v8

    invoke-interface/range {v18 .. v27}, Lorg/mozilla/gecko/IGeckoEditableChild;->onImeAddCompositionRange(IIIIIZIII)V

    .line 1139
    nop

    .line 1152
    if-lt v10, v5, :cond_e

    .line 1153
    return-void

    .line 1152
    :cond_e
    move v9, v10

    const/4 v8, 0x0

    goto/16 :goto_0
.end method

.method private static isComposing(Landroid/text/Spanned;)Z
    .locals 5

    .line 2802
    invoke-interface {p0}, Landroid/text/Spanned;->length()I

    move-result v0

    const-class v1, Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-interface {p0, v2, v0, v1}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v0

    .line 2803
    array-length v1, v0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    .line 2804
    invoke-interface {p0, v4}, Landroid/text/Spanned;->getSpanFlags(Ljava/lang/Object;)I

    move-result v4

    and-int/lit16 v4, v4, 0x100

    if-eqz v4, :cond_0

    .line 2805
    const/4 p0, 0x1

    return p0

    .line 2803
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 2809
    :cond_1
    return v2
.end method

.method private static isSonyXperiaGamepadKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 1

    .line 1320
    invoke-virtual {p0}, Landroid/view/KeyEvent;->getDeviceId()I

    move-result p0

    const v0, 0x30003

    if-ne p0, v0, :cond_1

    sget-object p0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    .line 1321
    const-string v0, "Sony Ericsson"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    sget-object p0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    .line 1322
    const-string v0, "R800"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    const-string p0, "R800i"

    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    :cond_0
    const/4 p0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    .line 1320
    :goto_0
    return p0
.end method

.method private onIcThread()Z
    .locals 2

    .line 883
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIcRunHandler:Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private onKeyEvent(Lorg/mozilla/gecko/IGeckoEditableChild;Landroid/view/KeyEvent;IIZ)V
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 198
    move-object/from16 v13, p2

    invoke-virtual/range {p2 .. p2}, Landroid/view/KeyEvent;->getMetaState()I

    move-result v0

    or-int v0, v0, p4

    .line 199
    const v1, -0x77033

    and-int/2addr v1, v0

    .line 202
    invoke-virtual {v13, v0}, Landroid/view/KeyEvent;->getUnicodeChar(I)I

    move-result v2

    .line 203
    invoke-virtual {v13, v1}, Landroid/view/KeyEvent;->getUnicodeChar(I)I

    move-result v3

    .line 205
    const/16 v4, 0x20

    if-lt v2, v4, :cond_0

    .line 206
    move v8, v2

    goto :goto_0

    .line 207
    :cond_0
    if-eq v1, v0, :cond_1

    move v8, v3

    goto :goto_0

    :cond_1
    const/4 v5, 0x0

    move v8, v5

    .line 208
    :goto_0
    invoke-static/range {p2 .. p2}, Lorg/mozilla/geckoview/GeckoInputConnection;->isMediaKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v12

    .line 213
    if-lt v2, v4, :cond_2

    if-eq v2, v3, :cond_2

    .line 214
    move v5, v1

    goto :goto_1

    .line 215
    :cond_2
    move v5, v0

    .line 223
    :goto_1
    if-eqz p5, :cond_3

    or-int v0, v1, p4

    :cond_3
    move v4, v0

    .line 225
    nop

    .line 227
    invoke-virtual/range {p2 .. p2}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v2

    .line 228
    invoke-virtual/range {p2 .. p2}, Landroid/view/KeyEvent;->getScanCode()I

    move-result v3

    .line 231
    invoke-virtual/range {p2 .. p2}, Landroid/view/KeyEvent;->getEventTime()J

    move-result-wide v6

    .line 233
    invoke-virtual/range {p2 .. p2}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v9

    .line 234
    invoke-virtual/range {p2 .. p2}, Landroid/view/KeyEvent;->getFlags()I

    move-result v10

    .line 225
    move-object v0, p1

    move/from16 v1, p3

    move/from16 v11, p5

    move-object/from16 v13, p2

    invoke-interface/range {v0 .. v13}, Lorg/mozilla/gecko/IGeckoEditableChild;->onKeyEvent(IIIIIJIIIZZLandroid/view/KeyEvent;)V

    .line 238
    return-void
.end method

.method private processKey(Landroid/view/View;IILandroid/view/KeyEvent;)Z
    .locals 1

    .line 2771
    invoke-static {}, Landroid/view/KeyEvent;->getMaxKeyCode()I

    move-result v0

    if-gt p3, v0, :cond_1

    invoke-static {p3, p4}, Lorg/mozilla/geckoview/GeckoEditable;->shouldProcessKey(ILandroid/view/KeyEvent;)Z

    move-result p3

    if-nez p3, :cond_0

    goto :goto_0

    .line 2775
    :cond_0
    new-instance p3, Lorg/mozilla/geckoview/GeckoEditable$12;

    invoke-direct {p3, p0, p1, p2, p4}, Lorg/mozilla/geckoview/GeckoEditable$12;-><init>(Lorg/mozilla/geckoview/GeckoEditable;Landroid/view/View;ILandroid/view/KeyEvent;)V

    invoke-virtual {p0, p3}, Lorg/mozilla/geckoview/GeckoEditable;->postToInputConnection(Ljava/lang/Runnable;)V

    .line 2782
    const/4 p1, 0x1

    return p1

    .line 2772
    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method private sendCharKeyEvents(Lorg/mozilla/geckoview/GeckoEditable$Action;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 805
    iget-object v0, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSequence:Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_5

    iget-object v0, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSequence:Ljava/lang/CharSequence;

    instance-of v0, v0, Landroid/text/Spannable;

    if-eqz v0, :cond_0

    iget-object v0, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSequence:Ljava/lang/CharSequence;

    check-cast v0, Landroid/text/Spannable;

    .line 807
    const/4 v2, -0x1

    const v3, 0x7fffffff

    const/4 v4, 0x0

    invoke-interface {v0, v2, v3, v4}, Landroid/text/Spannable;->nextSpanTransition(IILjava/lang/Class;)I

    move-result v0

    if-ge v0, v3, :cond_0

    goto :goto_2

    .line 813
    :cond_0
    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSequence:Ljava/lang/CharSequence;

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoEditable;->synthesizeKeyEvents(Ljava/lang/CharSequence;)[Landroid/view/KeyEvent;

    move-result-object p1

    .line 814
    if-nez p1, :cond_1

    .line 815
    return-void

    .line 817
    :cond_1
    array-length v0, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_4

    aget-object v5, p1, v2

    .line 818
    invoke-virtual {v5}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v3

    invoke-static {v3}, Landroid/view/KeyEvent;->isModifierKey(I)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 819
    goto :goto_1

    .line 821
    :cond_2
    invoke-virtual {v5}, Landroid/view/KeyEvent;->getAction()I

    move-result v3

    if-ne v3, v1, :cond_3

    iget-boolean v3, p0, Lorg/mozilla/geckoview/GeckoEditable;->mSuppressKeyUp:Z

    if-eqz v3, :cond_3

    .line 822
    goto :goto_1

    .line 827
    :cond_3
    iget-object v4, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    .line 830
    invoke-virtual {v5}, Landroid/view/KeyEvent;->getAction()I

    move-result v6

    .line 827
    const/4 v7, 0x0

    const/4 v8, 0x1

    move-object v3, p0

    invoke-direct/range {v3 .. v8}, Lorg/mozilla/geckoview/GeckoEditable;->onKeyEvent(Lorg/mozilla/gecko/IGeckoEditableChild;Landroid/view/KeyEvent;IIZ)V

    .line 817
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 834
    :cond_4
    return-void

    .line 811
    :cond_5
    :goto_2
    return-void
.end method

.method private sendKeyEvent(Landroid/view/KeyEvent;II)V
    .locals 9

    .line 1211
    const-string v0, "GeckoEditable"

    :try_start_0
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    if-nez v1, :cond_1

    .line 1212
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mDefaultChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    if-nez v1, :cond_0

    .line 1213
    const-string p1, "Discarding key event"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1214
    return-void

    .line 1217
    :cond_0
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoEditable;->mDefaultChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    const/4 v6, 0x0

    move-object v1, p0

    move-object v3, p1

    move v4, p2

    move v5, p3

    invoke-direct/range {v1 .. v6}, Lorg/mozilla/geckoview/GeckoEditable;->onKeyEvent(Lorg/mozilla/gecko/IGeckoEditableChild;Landroid/view/KeyEvent;IIZ)V

    .line 1218
    return-void

    .line 1226
    :cond_1
    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez p2, :cond_2

    move v3, v1

    goto :goto_0

    :cond_2
    move v3, v2

    .line 1227
    :goto_0
    iget-object v4, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    invoke-virtual {v4}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getShadowText()Landroid/text/Spanned;

    move-result-object v4

    invoke-static {v4}, Lorg/mozilla/geckoview/GeckoEditable;->isComposing(Landroid/text/Spanned;)Z

    move-result v4

    if-eqz v4, :cond_5

    if-nez p2, :cond_5

    .line 1229
    invoke-virtual {p1}, Landroid/view/KeyEvent;->hasNoModifiers()Z

    move-result v4

    if-eqz v4, :cond_5

    .line 1230
    iget-object v4, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    invoke-virtual {v4}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getShadowText()Landroid/text/Spanned;

    move-result-object v4

    invoke-static {v4}, Landroid/text/Selection;->getSelectionStart(Ljava/lang/CharSequence;)I

    move-result v4

    .line 1231
    iget-object v5, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    invoke-virtual {v5}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getShadowText()Landroid/text/Spanned;

    move-result-object v5

    invoke-static {v5}, Landroid/text/Selection;->getSelectionEnd(Ljava/lang/CharSequence;)I

    move-result v5

    .line 1232
    if-ne v4, v5, :cond_5

    .line 1235
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v6

    packed-switch v6, :pswitch_data_0

    goto :goto_1

    .line 1247
    :pswitch_0
    iget-object v6, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    invoke-virtual {v6}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getShadowText()Landroid/text/Spanned;

    move-result-object v6

    invoke-static {v6}, Lorg/mozilla/geckoview/GeckoEditable;->getComposingEnd(Landroid/text/Spanned;)I

    move-result v6

    if-le v6, v5, :cond_3

    .line 1248
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoEditable;->getEditable()Landroid/text/Editable;

    move-result-object v3

    add-int/2addr v4, v1

    invoke-static {v3, v4, v4}, Landroid/text/Selection;->setSelection(Landroid/text/Spannable;II)V

    .line 1249
    iput-boolean v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mNeedUpdateComposition:Z

    .line 1250
    move v3, v2

    goto :goto_1

    .line 1251
    :cond_3
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    invoke-virtual {v1}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getShadowText()Landroid/text/Spanned;

    move-result-object v1

    invoke-interface {v1}, Landroid/text/Spanned;->length()I

    move-result v1

    if-ne v5, v1, :cond_5

    .line 1253
    move v3, v2

    goto :goto_1

    .line 1237
    :pswitch_1
    iget-object v5, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    invoke-virtual {v5}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getShadowText()Landroid/text/Spanned;

    move-result-object v5

    invoke-static {v5}, Lorg/mozilla/geckoview/GeckoEditable;->getComposingStart(Landroid/text/Spanned;)I

    move-result v5

    if-ge v5, v4, :cond_4

    .line 1238
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoEditable;->getEditable()Landroid/text/Editable;

    move-result-object v3

    sub-int/2addr v4, v1

    invoke-static {v3, v4, v4}, Landroid/text/Selection;->setSelection(Landroid/text/Spannable;II)V

    .line 1239
    iput-boolean v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mNeedUpdateComposition:Z

    .line 1240
    move v3, v2

    goto :goto_1

    .line 1241
    :cond_4
    if-nez v4, :cond_5

    .line 1243
    move v3, v2

    .line 1261
    :cond_5
    :goto_1
    iget-boolean v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mNeedUpdateComposition:Z

    if-eqz v1, :cond_6

    .line 1262
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    invoke-virtual {v1}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getShadowText()Landroid/text/Spanned;

    move-result-object v1

    const/4 v4, 0x2

    invoke-direct {p0, v1, v4}, Lorg/mozilla/geckoview/GeckoEditable;->icMaybeSendComposition(Ljava/lang/CharSequence;I)Z

    .line 1265
    :cond_6
    if-eqz v3, :cond_7

    .line 1266
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    invoke-interface {v1}, Lorg/mozilla/gecko/IGeckoEditableChild;->onImeRequestCommit()V

    .line 1268
    :cond_7
    iget-object v4, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    const/4 v8, 0x0

    move-object v3, p0

    move-object v5, p1

    move v6, p2

    move v7, p3

    invoke-direct/range {v3 .. v8}, Lorg/mozilla/geckoview/GeckoEditable;->onKeyEvent(Lorg/mozilla/gecko/IGeckoEditableChild;Landroid/view/KeyEvent;IIZ)V

    .line 1269
    new-instance p1, Lorg/mozilla/geckoview/GeckoEditable$Action;

    invoke-direct {p1, v2}, Lorg/mozilla/geckoview/GeckoEditable$Action;-><init>(I)V

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoEditable;->icOfferAction(Lorg/mozilla/geckoview/GeckoEditable$Action;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1272
    goto :goto_2

    .line 1270
    :catch_0
    move-exception p1

    .line 1271
    const-string p2, "Remote call failed"

    invoke-static {v0, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1273
    :goto_2
    return-void

    :pswitch_data_0
    .packed-switch 0x15
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private setSuppressKeyUp(Z)V
    .locals 0

    .line 1454
    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mSuppressKeyUp:Z

    .line 1455
    return-void
.end method

.method private static shouldProcessKey(ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 2786
    sparse-switch p0, :sswitch_data_0

    .line 2798
    const/4 p0, 0x1

    return p0

    .line 2796
    :sswitch_0
    const/4 p0, 0x0

    return p0

    nop

    :sswitch_data_0
    .sparse-switch
        0x4 -> :sswitch_0
        0x18 -> :sswitch_0
        0x19 -> :sswitch_0
        0x4f -> :sswitch_0
        0x52 -> :sswitch_0
        0x54 -> :sswitch_0
        0x7d -> :sswitch_0
        0xa4 -> :sswitch_0
    .end sparse-switch
.end method

.method private shouldSkipKeyListener(ILandroid/view/KeyEvent;)Z
    .locals 1

    .line 1276
    iget p2, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEState:I

    const/4 v0, 0x1

    if-nez p2, :cond_0

    .line 1277
    return v0

    .line 1281
    :cond_0
    const/16 p2, 0x42

    if-eq p1, p2, :cond_4

    const/16 p2, 0xa0

    if-eq p1, p2, :cond_4

    const/16 p2, 0x3d

    if-ne p1, p2, :cond_1

    goto :goto_1

    .line 1288
    :cond_1
    const/16 p2, 0x43

    if-eq p1, p2, :cond_3

    const/16 p2, 0x70

    if-ne p1, p2, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :cond_3
    :goto_0
    return v0

    .line 1284
    :cond_4
    :goto_1
    return v0
.end method

.method private synthesizeKeyEvents(Ljava/lang/CharSequence;)[Landroid/view/KeyEvent;
    .locals 2

    .line 788
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mKeyMap:Landroid/view/KeyCharacterMap;

    if-nez v1, :cond_0

    .line 789
    const/4 v1, -0x1

    invoke-static {v1}, Landroid/view/KeyCharacterMap;->load(I)Landroid/view/KeyCharacterMap;

    move-result-object v1

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mKeyMap:Landroid/view/KeyCharacterMap;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 796
    :cond_0
    nop

    .line 797
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mKeyMap:Landroid/view/KeyCharacterMap;

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->toCharArray()[C

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/view/KeyCharacterMap;->getEvents([C)[Landroid/view/KeyEvent;

    move-result-object p1

    .line 798
    if-eqz p1, :cond_2

    array-length v1, p1

    if-nez v1, :cond_1

    goto :goto_0

    .line 801
    :cond_1
    return-object p1

    .line 799
    :cond_2
    :goto_0
    return-object v0

    .line 791
    :catch_0
    move-exception p1

    .line 795
    return-object v0
.end method

.method private translateKey(ILandroid/view/KeyEvent;)Landroid/view/KeyEvent;
    .locals 1

    .line 1347
    invoke-static {p2}, Lorg/mozilla/geckoview/GeckoEditable;->isSonyXperiaGamepadKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1348
    invoke-static {p1, p2}, Lorg/mozilla/geckoview/GeckoEditable;->translateSonyXperiaGamepadKeys(ILandroid/view/KeyEvent;)Landroid/view/KeyEvent;

    move-result-object p1

    return-object p1

    .line 1350
    :cond_0
    return-object p2
.end method

.method private static translateSonyXperiaGamepadKeys(ILandroid/view/KeyEvent;)Landroid/view/KeyEvent;
    .locals 3

    .line 1294
    invoke-static {}, Lorg/mozilla/geckoview/GeckoEditable;->areSonyXperiaGamepadKeysSwapped()Z

    move-result v0

    .line 1296
    nop

    .line 1299
    const/16 v1, 0x60

    const/16 v2, 0x61

    sparse-switch p0, :sswitch_data_0

    .line 1311
    return-object p1

    .line 1307
    :sswitch_0
    if-eqz v0, :cond_0

    move v1, v2

    .line 1308
    :cond_0
    goto :goto_1

    .line 1302
    :sswitch_1
    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    move v1, v2

    .line 1303
    :goto_0
    nop

    .line 1314
    :goto_1
    new-instance p0, Landroid/view/KeyEvent;

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    invoke-direct {p0, p1, v1}, Landroid/view/KeyEvent;-><init>(II)V

    return-object p0

    :sswitch_data_0
    .sparse-switch
        0x4 -> :sswitch_1
        0x17 -> :sswitch_0
    .end sparse-switch
.end method


# virtual methods
.method public append(C)Landroid/text/Editable;
    .locals 7

    .line 2561
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mProxy:Landroid/text/Editable;

    invoke-interface {v0}, Landroid/text/Editable;->length()I

    move-result v2

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mProxy:Landroid/text/Editable;

    invoke-interface {v0}, Landroid/text/Editable;->length()I

    move-result v3

    invoke-static {p1}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x1

    move-object v1, p0

    invoke-virtual/range {v1 .. v6}, Lorg/mozilla/geckoview/GeckoEditable;->replace(IILjava/lang/CharSequence;II)Landroid/text/Editable;

    move-result-object p1

    return-object p1
.end method

.method public append(Ljava/lang/CharSequence;)Landroid/text/Editable;
    .locals 7

    .line 2551
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mProxy:Landroid/text/Editable;

    invoke-interface {v0}, Landroid/text/Editable;->length()I

    move-result v2

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mProxy:Landroid/text/Editable;

    invoke-interface {v0}, Landroid/text/Editable;->length()I

    move-result v3

    const/4 v5, 0x0

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v6

    move-object v1, p0

    move-object v4, p1

    invoke-virtual/range {v1 .. v6}, Lorg/mozilla/geckoview/GeckoEditable;->replace(IILjava/lang/CharSequence;II)Landroid/text/Editable;

    move-result-object p1

    return-object p1
.end method

.method public append(Ljava/lang/CharSequence;II)Landroid/text/Editable;
    .locals 7

    .line 2556
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mProxy:Landroid/text/Editable;

    invoke-interface {v0}, Landroid/text/Editable;->length()I

    move-result v2

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mProxy:Landroid/text/Editable;

    invoke-interface {v0}, Landroid/text/Editable;->length()I

    move-result v3

    move-object v1, p0

    move-object v4, p1

    move v5, p2

    move v6, p3

    invoke-virtual/range {v1 .. v6}, Lorg/mozilla/geckoview/GeckoEditable;->replace(IILjava/lang/CharSequence;II)Landroid/text/Editable;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic append(C)Ljava/lang/Appendable;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 61
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoEditable;->append(C)Landroid/text/Editable;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 61
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoEditable;->append(Ljava/lang/CharSequence;)Landroid/text/Editable;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic append(Ljava/lang/CharSequence;II)Ljava/lang/Appendable;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 61
    invoke-virtual {p0, p1, p2, p3}, Lorg/mozilla/geckoview/GeckoEditable;->append(Ljava/lang/CharSequence;II)Landroid/text/Editable;

    move-result-object p1

    return-object p1
.end method

.method public charAt(I)C
    .locals 1

    .line 2681
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "method must be called through mProxy"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public clear()V
    .locals 7

    .line 2616
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mProxy:Landroid/text/Editable;

    invoke-interface {v0}, Landroid/text/Editable;->length()I

    move-result v3

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v2, 0x0

    const-string v4, ""

    move-object v1, p0

    invoke-virtual/range {v1 .. v6}, Lorg/mozilla/geckoview/GeckoEditable;->replace(IILjava/lang/CharSequence;II)Landroid/text/Editable;

    .line 2617
    return-void
.end method

.method public clearSpans()V
    .locals 2

    .line 2580
    const-string v0, "GeckoEditable"

    const-string v1, "selection cleared with clearSpans()"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2581
    const/4 v0, 0x0

    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoEditable$Action;->newRemoveSpan(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoEditable$Action;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoEditable;->icOfferAction(Lorg/mozilla/geckoview/GeckoEditable$Action;)V

    .line 2582
    return-void
.end method

.method public delete(II)Landroid/text/Editable;
    .locals 6

    .line 2621
    const/4 v4, 0x0

    const/4 v5, 0x0

    const-string v3, ""

    move-object v0, p0

    move v1, p1

    move v2, p2

    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/geckoview/GeckoEditable;->replace(IILjava/lang/CharSequence;II)Landroid/text/Editable;

    move-result-object p1

    return-object p1
.end method

.method public getChars(II[CI)V
    .locals 0

    .line 2646
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string p2, "method must be called through mProxy"

    invoke-direct {p1, p2}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getEditable()Landroid/text/Editable;
    .locals 2

    .line 1355
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoEditable;->onIcThread()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 1360
    return-object v1

    .line 1362
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mListener:Lorg/mozilla/geckoview/SessionTextInput$EditableListener;

    if-nez v0, :cond_1

    .line 1364
    return-object v1

    .line 1366
    :cond_1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mProxy:Landroid/text/Editable;

    return-object v0
.end method

.method public getFilters()[Landroid/text/InputFilter;
    .locals 1

    .line 2568
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFilters:[Landroid/text/InputFilter;

    return-object v0
.end method

.method public getSpanEnd(Ljava/lang/Object;)I
    .locals 1

    .line 2653
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "method must be called through mProxy"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getSpanFlags(Ljava/lang/Object;)I
    .locals 1

    .line 2658
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "method must be called through mProxy"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getSpanStart(Ljava/lang/Object;)I
    .locals 1

    .line 2663
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "method must be called through mProxy"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getSpans(IILjava/lang/Class;)[Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(II",
            "Ljava/lang/Class<",
            "TT;>;)[TT;"
        }
    .end annotation

    .line 2668
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string p2, "method must be called through mProxy"

    invoke-direct {p1, p2}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method icNotifyIME(Lorg/mozilla/gecko/IGeckoEditableChild;I)V
    .locals 5

    .line 1707
    const/4 v0, -0x1

    if-ne p2, v0, :cond_1

    .line 1708
    iget-boolean p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mNeedSync:Z

    if-eqz p1, :cond_0

    .line 1709
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoEditable;->icSyncShadowText()V

    .line 1711
    :cond_0
    return-void

    .line 1714
    :cond_1
    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x1

    sparse-switch p2, :sswitch_data_0

    .line 1777
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Invalid notifyIME type: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1762
    :sswitch_0
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getShadowText()Landroid/text/Spanned;

    move-result-object p1

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoEditable;->isComposing(Landroid/text/Spanned;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 1764
    return-void

    .line 1767
    :cond_2
    const/4 p1, 0x2

    invoke-direct {p0, p1, v2}, Lorg/mozilla/geckoview/GeckoEditable;->icRestartInput(IZ)V

    .line 1770
    return-void

    .line 1742
    :sswitch_1
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    if-eqz p1, :cond_6

    .line 1743
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    .line 1744
    invoke-direct {p0, v3, v3}, Lorg/mozilla/geckoview/GeckoEditable;->icRestartInput(IZ)V

    goto :goto_0

    .line 1716
    :sswitch_2
    iget-object v4, p0, Lorg/mozilla/geckoview/GeckoEditable;->mHideSoftInputTask:Lorg/mozilla/geckoview/GeckoEditable$HideSoftInputTask;

    if-eqz v4, :cond_3

    .line 1717
    iget-object v4, p0, Lorg/mozilla/geckoview/GeckoEditable;->mHideSoftInputTask:Lorg/mozilla/geckoview/GeckoEditable$HideSoftInputTask;

    invoke-virtual {v4}, Lorg/mozilla/geckoview/GeckoEditable$HideSoftInputTask;->cancel()V

    .line 1718
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mHideSoftInputTask:Lorg/mozilla/geckoview/GeckoEditable$HideSoftInputTask;

    .line 1720
    :cond_3
    iget-object v4, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    if-eqz v4, :cond_4

    .line 1722
    invoke-direct {p0, v3, v2}, Lorg/mozilla/geckoview/GeckoEditable;->icRestartInput(IZ)V

    .line 1726
    :cond_4
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    .line 1727
    iput-boolean v2, p0, Lorg/mozilla/geckoview/GeckoEditable;->mNeedSync:Z

    .line 1728
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    invoke-virtual {p1, v1}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->syncShadowText(Lorg/mozilla/geckoview/SessionTextInput$EditableListener;)V

    .line 1733
    iget p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEState:I

    if-nez p1, :cond_5

    .line 1734
    iput v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEState:I

    goto :goto_0

    .line 1736
    :cond_5
    invoke-direct {p0, v2, v3}, Lorg/mozilla/geckoview/GeckoEditable;->icRestartInput(IZ)V

    .line 1739
    nop

    .line 1780
    :cond_6
    :goto_0
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mListener:Lorg/mozilla/geckoview/SessionTextInput$EditableListener;

    if-eqz p1, :cond_7

    .line 1781
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mListener:Lorg/mozilla/geckoview/SessionTextInput$EditableListener;

    invoke-interface {p1, p2}, Lorg/mozilla/geckoview/SessionTextInput$EditableListener;->notifyIME(I)V

    .line 1783
    :cond_7
    return-void

    .line 1750
    :sswitch_3
    iget p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEState:I

    invoke-virtual {p0, v3, p1}, Lorg/mozilla/geckoview/GeckoEditable;->toggleSoftInput(ZI)V

    .line 1751
    return-void

    :sswitch_data_0
    .sparse-switch
        -0x2 -> :sswitch_3
        0x1 -> :sswitch_2
        0x2 -> :sswitch_1
        0x8 -> :sswitch_0
    .end sparse-switch
.end method

.method icNotifyIMEContext(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZI)V
    .locals 8

    .line 1847
    const/4 v0, 0x0

    if-eqz p2, :cond_0

    .line 1848
    const-string v1, "date"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 1849
    const-string v1, "time"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 1850
    const-string v1, "month"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 1851
    const-string v1, "week"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 1852
    const-string v1, "datetime-local"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    :cond_0
    if-eqz p3, :cond_2

    .line 1853
    const-string v1, "none"

    invoke-virtual {p3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1854
    :cond_1
    move p1, v0

    goto :goto_0

    .line 1856
    :cond_2
    nop

    .line 1859
    :goto_0
    iget v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEState:I

    .line 1860
    iput p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEState:I

    .line 1861
    const-string v2, ""

    if-nez p2, :cond_3

    move-object v3, v2

    goto :goto_1

    :cond_3
    move-object v3, p2

    :goto_1
    iput-object v3, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIMETypeHint:Ljava/lang/String;

    .line 1862
    if-nez p3, :cond_4

    move-object v3, v2

    goto :goto_2

    :cond_4
    move-object v3, p3

    :goto_2
    iput-object v3, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEModeHint:Ljava/lang/String;

    .line 1863
    if-nez p4, :cond_5

    move-object v3, v2

    goto :goto_3

    :cond_5
    move-object v3, p4

    :goto_3
    iput-object v3, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEActionHint:Ljava/lang/String;

    .line 1864
    if-nez p5, :cond_6

    move-object p5, v2

    :cond_6
    iput-object p5, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEAutocapitalize:Ljava/lang/String;

    .line 1865
    iput-boolean p6, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEAutocorrect:Z

    .line 1866
    iput p7, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEFlags:I

    .line 1868
    iget-object p5, p0, Lorg/mozilla/geckoview/GeckoEditable;->mListener:Lorg/mozilla/geckoview/SessionTextInput$EditableListener;

    if-eqz p5, :cond_7

    .line 1869
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoEditable;->mListener:Lorg/mozilla/geckoview/SessionTextInput$EditableListener;

    move v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move v7, p7

    invoke-interface/range {v2 .. v7}, Lorg/mozilla/geckoview/SessionTextInput$EditableListener;->notifyIMEContext(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 1872
    :cond_7
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    if-nez p2, :cond_8

    .line 1874
    return-void

    .line 1877
    :cond_8
    and-int/lit8 p2, p7, 0x4

    const/4 p3, 0x2

    const/4 p4, 0x1

    if-eqz p2, :cond_c

    .line 1886
    if-eq v1, p4, :cond_9

    if-ne v1, p3, :cond_a

    :cond_9
    if-eqz p1, :cond_b

    :cond_a
    if-nez v1, :cond_c

    if-eq p1, p4, :cond_b

    if-ne p1, p3, :cond_c

    .line 1894
    :cond_b
    invoke-direct {p0, p3, p4}, Lorg/mozilla/geckoview/GeckoEditable;->icRestartInput(IZ)V

    .line 1897
    return-void

    .line 1901
    :cond_c
    if-nez p1, :cond_d

    .line 1905
    return-void

    .line 1912
    :cond_d
    const/4 p1, -0x1

    if-ne v1, p1, :cond_e

    .line 1913
    invoke-direct {p0, v0, p4}, Lorg/mozilla/geckoview/GeckoEditable;->icRestartInput(IZ)V

    goto :goto_4

    .line 1915
    :cond_e
    if-eqz v1, :cond_f

    .line 1916
    invoke-direct {p0, p3, v0}, Lorg/mozilla/geckoview/GeckoEditable;->icRestartInput(IZ)V

    .line 1920
    :cond_f
    :goto_4
    return-void
.end method

.method icSyncShadowText()V
    .locals 2

    .line 1434
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mListener:Lorg/mozilla/geckoview/SessionTextInput$EditableListener;

    if-nez v0, :cond_0

    .line 1436
    return-void

    .line 1439
    :cond_0
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mInBatchMode:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mActions:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 1444
    :cond_1
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mNeedSync:Z

    .line 1445
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mListener:Lorg/mozilla/geckoview/SessionTextInput$EditableListener;

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->syncShadowText(Lorg/mozilla/geckoview/SessionTextInput$EditableListener;)V

    .line 1446
    return-void

    .line 1440
    :cond_2
    :goto_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mNeedSync:Z

    .line 1441
    return-void
.end method

.method public insert(ILjava/lang/CharSequence;)Landroid/text/Editable;
    .locals 6

    .line 2631
    const/4 v4, 0x0

    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v5

    move-object v0, p0

    move v1, p1

    move v2, p1

    move-object v3, p2

    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/geckoview/GeckoEditable;->replace(IILjava/lang/CharSequence;II)Landroid/text/Editable;

    move-result-object p1

    return-object p1
.end method

.method public insert(ILjava/lang/CharSequence;II)Landroid/text/Editable;
    .locals 6

    .line 2626
    move-object v0, p0

    move v1, p1

    move v2, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/geckoview/GeckoEditable;->replace(IILjava/lang/CharSequence;II)Landroid/text/Editable;

    move-result-object p1

    return-object p1
.end method

.method public insertImage([BLjava/lang/String;)V
    .locals 1

    .line 1516
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    if-nez v0, :cond_0

    .line 1517
    return-void

    .line 1521
    :cond_0
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    invoke-interface {v0, p1, p2}, Lorg/mozilla/gecko/IGeckoEditableChild;->onImeInsertImage([BLjava/lang/String;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1524
    goto :goto_0

    .line 1522
    :catch_0
    move-exception p1

    .line 1523
    const-string p2, "GeckoEditable"

    const-string v0, "Remote call to insert image failed"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1525
    :goto_0
    return-void
.end method

.method public invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 2491
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getDeclaringClass()Ljava/lang/Class;

    move-result-object p1

    .line 2496
    const-class v0, Landroid/text/Editable;

    if-eq p1, v0, :cond_1

    const-class v0, Ljava/lang/Appendable;

    if-eq p1, v0, :cond_1

    const-class v0, Landroid/text/Spannable;

    if-ne p1, v0, :cond_0

    goto :goto_0

    .line 2502
    :cond_0
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getShadowText()Landroid/text/Spanned;

    move-result-object p1

    goto :goto_1

    .line 2500
    :cond_1
    :goto_0
    move-object p1, p0

    .line 2505
    :goto_1
    invoke-virtual {p2, p1, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 2524
    return-object p1
.end method

.method public length()I
    .locals 2

    .line 2686
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "method must be called through mProxy"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public nextSpanTransition(IILjava/lang/Class;)I
    .locals 0

    .line 2674
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string p2, "method must be called through mProxy"

    invoke-direct {p1, p2}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public notifyIME(Lorg/mozilla/gecko/IGeckoEditableChild;I)V
    .locals 6

    .line 1660
    invoke-interface {p1}, Lorg/mozilla/gecko/IGeckoEditableChild;->asBinder()Landroid/os/IBinder;

    move-result-object v1

    .line 1661
    const/4 v0, -0x3

    if-ne p2, v0, :cond_1

    .line 1662
    monitor-enter p0

    .line 1663
    :try_start_0
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedToken:Landroid/os/IBinder;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedToken:Landroid/os/IBinder;

    if-eq p1, v1, :cond_0

    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedToken:Landroid/os/IBinder;

    invoke-interface {p1}, Landroid/os/IBinder;->pingBinder()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 1665
    const-string p1, "GeckoEditable"

    const-string p2, "Already focused"

    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1666
    monitor-exit p0

    return-void

    .line 1668
    :cond_0
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedToken:Landroid/os/IBinder;

    .line 1669
    monitor-exit p0

    return-void

    .line 1670
    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    .line 1671
    :cond_1
    const/4 v0, -0x2

    if-ne p2, v0, :cond_2

    .line 1673
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnGeckoThread()V

    goto :goto_0

    .line 1674
    :cond_2
    const/4 v0, 0x0

    invoke-direct {p0, v1, v0}, Lorg/mozilla/geckoview/GeckoEditable;->binderCheckToken(Landroid/os/IBinder;Z)Z

    move-result v0

    if-nez v0, :cond_3

    .line 1675
    return-void

    .line 1678
    :cond_3
    :goto_0
    const/4 v0, 0x2

    if-ne p2, v0, :cond_4

    .line 1679
    monitor-enter p0

    .line 1680
    :try_start_1
    const-string v2, ""

    const v4, 0x7fffffff

    const/4 v5, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/geckoview/GeckoEditable;->onTextChange(Landroid/os/IBinder;Ljava/lang/CharSequence;IIZ)V

    .line 1681
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mActions:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->clear()V

    .line 1682
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedToken:Landroid/os/IBinder;

    .line 1683
    monitor-exit p0

    goto :goto_1

    :catchall_1
    move-exception p1

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    throw p1

    .line 1684
    :cond_4
    const/4 v0, -0x1

    if-ne p2, v0, :cond_5

    .line 1685
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mActions:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoEditable$Action;

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoEditable;->geckoActionReply(Lorg/mozilla/geckoview/GeckoEditable$Action;)V

    .line 1686
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mActions:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5

    .line 1688
    return-void

    .line 1692
    :cond_5
    :goto_1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIcPostHandler:Landroid/os/Handler;

    new-instance v1, Lorg/mozilla/geckoview/GeckoEditable$4;

    invoke-direct {v1, p0, p1, p2}, Lorg/mozilla/geckoview/GeckoEditable$4;-><init>(Lorg/mozilla/geckoview/GeckoEditable;Lorg/mozilla/gecko/IGeckoEditableChild;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1699
    return-void
.end method

.method public notifyIMEContext(Landroid/os/IBinder;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZI)V
    .locals 12

    .line 1817
    move-object v9, p0

    move-object v0, p1

    iget-object v1, v9, Lorg/mozilla/geckoview/GeckoEditable;->mDefaultChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    invoke-interface {v1}, Lorg/mozilla/gecko/IGeckoEditableChild;->asBinder()Landroid/os/IBinder;

    move-result-object v1

    if-eq v0, v1, :cond_0

    const/4 v1, 0x0

    invoke-direct {p0, p1, v1}, Lorg/mozilla/geckoview/GeckoEditable;->binderCheckToken(Landroid/os/IBinder;Z)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1818
    return-void

    .line 1821
    :cond_0
    iget-object v10, v9, Lorg/mozilla/geckoview/GeckoEditable;->mIcPostHandler:Landroid/os/Handler;

    new-instance v11, Lorg/mozilla/geckoview/GeckoEditable$5;

    move-object v0, v11

    move-object v1, p0

    move v2, p2

    move-object v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    invoke-direct/range {v0 .. v8}, Lorg/mozilla/geckoview/GeckoEditable$5;-><init>(Lorg/mozilla/geckoview/GeckoEditable;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZI)V

    invoke-virtual {v10, v11}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1829
    return-void
.end method

.method public onCreateInputConnection(Landroid/view/inputmethod/EditorInfo;)V
    .locals 19

    .line 1989
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget v2, v0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEState:I

    .line 1990
    iget-object v3, v0, Lorg/mozilla/geckoview/GeckoEditable;->mIMETypeHint:Ljava/lang/String;

    .line 1991
    iget-object v4, v0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEModeHint:Ljava/lang/String;

    .line 1992
    iget-object v5, v0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEActionHint:Ljava/lang/String;

    .line 1993
    iget-object v6, v0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEAutocapitalize:Ljava/lang/String;

    .line 1994
    iget-boolean v7, v0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEAutocorrect:Z

    .line 1995
    iget v8, v0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEFlags:I

    .line 1998
    const/4 v9, 0x1

    iput-boolean v9, v0, Lorg/mozilla/geckoview/GeckoEditable;->mIsNewICCreated:Z

    .line 2001
    iput v9, v1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    .line 2002
    const/4 v10, 0x0

    iput-object v10, v1, Landroid/view/inputmethod/EditorInfo;->actionLabel:Ljava/lang/CharSequence;

    .line 2004
    const-string v10, "none"

    invoke-virtual {v4, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    const/4 v12, 0x0

    if-eqz v11, :cond_0

    .line 2006
    iput v12, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    .line 2007
    invoke-virtual {v0, v9, v12}, Lorg/mozilla/geckoview/GeckoEditable;->toggleSoftInput(ZI)V

    .line 2008
    return-void

    .line 2011
    :cond_0
    if-nez v2, :cond_1

    .line 2012
    iput v12, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    .line 2013
    invoke-virtual {v0, v12, v2}, Lorg/mozilla/geckoview/GeckoEditable;->toggleSoftInput(ZI)V

    .line 2014
    return-void

    .line 2020
    :cond_1
    iput v9, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    .line 2021
    const/4 v14, 0x3

    const/16 v15, 0x20

    const/4 v12, 0x2

    if-eq v2, v12, :cond_e

    .line 2022
    const-string v9, "password"

    invoke-virtual {v9, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_2

    goto/16 :goto_2

    .line 2024
    :cond_2
    const-string v9, "url"

    invoke-virtual {v3, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v16

    if-nez v16, :cond_d

    const-string v13, "mozAwesomebar"

    invoke-virtual {v4, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_3

    goto/16 :goto_1

    .line 2026
    :cond_3
    const-string v13, "email"

    invoke-virtual {v3, v13}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v17

    if-eqz v17, :cond_4

    .line 2027
    iget v9, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    or-int/2addr v9, v15

    iput v9, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    const/16 v11, 0x80

    goto/16 :goto_3

    .line 2028
    :cond_4
    const-string v11, "tel"

    invoke-virtual {v3, v11}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v18

    if-eqz v18, :cond_5

    .line 2029
    iput v14, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    const/16 v11, 0x80

    goto/16 :goto_3

    .line 2030
    :cond_5
    const-string v12, "number"

    invoke-virtual {v3, v12}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v12

    const/16 v15, 0x2002

    if-nez v12, :cond_c

    const-string v12, "range"

    invoke-virtual {v3, v12}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_6

    goto :goto_0

    .line 2037
    :cond_6
    invoke-virtual {v4, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_7

    .line 2038
    iput v14, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    const/16 v11, 0x80

    goto :goto_3

    .line 2039
    :cond_7
    invoke-virtual {v4, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_8

    .line 2040
    const/16 v9, 0x11

    iput v9, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    const/16 v11, 0x80

    goto :goto_3

    .line 2041
    :cond_8
    invoke-virtual {v4, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_9

    .line 2042
    iget v9, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    const/16 v11, 0x20

    or-int/2addr v9, v11

    iput v9, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    const/16 v11, 0x80

    goto :goto_3

    .line 2043
    :cond_9
    const-string v9, "numeric"

    invoke-virtual {v4, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_a

    .line 2044
    const/4 v9, 0x2

    iput v9, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    const/16 v11, 0x80

    goto :goto_3

    .line 2045
    :cond_a
    const-string v9, "decimal"

    invoke-virtual {v4, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_b

    .line 2046
    iput v15, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    const/16 v11, 0x80

    goto :goto_3

    .line 2049
    :cond_b
    iget v9, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    const v11, 0x400a0

    or-int/2addr v9, v11

    iput v9, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    const/16 v11, 0x80

    goto :goto_3

    .line 2031
    :cond_c
    :goto_0
    iput v15, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    const/16 v11, 0x80

    goto :goto_3

    .line 2025
    :cond_d
    :goto_1
    iget v9, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    const/16 v11, 0x10

    or-int/2addr v9, v11

    iput v9, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    const/16 v11, 0x80

    goto :goto_3

    .line 2023
    :cond_e
    :goto_2
    iget v9, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    const/16 v11, 0x80

    or-int/2addr v9, v11

    iput v9, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    .line 2056
    :goto_3
    iget v9, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    and-int/lit16 v9, v9, 0xff0

    .line 2057
    if-eq v9, v11, :cond_f

    const/16 v11, 0x10

    if-eq v9, v11, :cond_f

    const/16 v11, 0x20

    if-ne v9, v11, :cond_10

    .line 2060
    :cond_f
    const/4 v7, 0x0

    .line 2063
    :cond_10
    if-eqz v7, :cond_11

    iget v7, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    and-int/lit8 v7, v7, 0xf

    const/4 v9, 0x1

    if-ne v7, v9, :cond_11

    .line 2065
    iget v7, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    const v9, 0x8000

    or-int/2addr v7, v9

    iput v7, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    .line 2068
    :cond_11
    const-string v7, "characters"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_12

    .line 2069
    iget v4, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    or-int/lit16 v4, v4, 0x1000

    iput v4, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    goto :goto_4

    .line 2070
    :cond_12
    invoke-virtual {v6, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_13

    goto :goto_4

    .line 2072
    :cond_13
    const-string v7, "sentences"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_14

    .line 2073
    iget v4, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    or-int/lit16 v4, v4, 0x4000

    iput v4, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    goto :goto_4

    .line 2074
    :cond_14
    const-string v7, "words"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_15

    .line 2075
    iget v4, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    or-int/lit16 v4, v4, 0x2000

    iput v4, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    goto :goto_4

    .line 2076
    :cond_15
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_16

    iget v4, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    const/high16 v6, 0x40000

    and-int/2addr v4, v6

    if-eqz v4, :cond_16

    .line 2078
    const-string v4, "text"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_16

    .line 2081
    iget v4, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    or-int/lit16 v4, v4, 0x4000

    iput v4, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    .line 2084
    :cond_16
    :goto_4
    const-string v4, "enter"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_17

    .line 2085
    const/4 v4, 0x1

    iput v4, v1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    goto :goto_6

    .line 2086
    :cond_17
    const-string v4, "go"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_18

    .line 2087
    const/4 v4, 0x2

    iput v4, v1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    goto :goto_6

    .line 2088
    :cond_18
    const-string v4, "done"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_19

    .line 2089
    const/4 v4, 0x6

    iput v4, v1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    goto :goto_6

    .line 2090
    :cond_19
    const-string v4, "next"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v6, 0x5

    if-eqz v4, :cond_1a

    .line 2091
    iput v6, v1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    goto :goto_6

    .line 2092
    :cond_1a
    const-string v4, "previous"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1b

    .line 2093
    const/4 v4, 0x7

    iput v4, v1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    goto :goto_6

    .line 2094
    :cond_1b
    const-string v4, "search"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_1f

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1c

    goto :goto_5

    .line 2096
    :cond_1c
    const-string v4, "send"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1d

    .line 2097
    const/4 v4, 0x4

    iput v4, v1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    goto :goto_6

    .line 2098
    :cond_1d
    const-string v4, "maybenext"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1e

    .line 2100
    iput v6, v1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    goto :goto_6

    .line 2101
    :cond_1e
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_20

    .line 2103
    iput-object v5, v1, Landroid/view/inputmethod/EditorInfo;->actionLabel:Ljava/lang/CharSequence;

    goto :goto_6

    .line 2095
    :cond_1f
    :goto_5
    iput v14, v1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    .line 2106
    :cond_20
    :goto_6
    const/4 v4, 0x1

    and-int/2addr v4, v8

    if-eqz v4, :cond_21

    .line 2107
    iget v4, v1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    const/high16 v5, 0x1000000

    or-int/2addr v4, v5

    iput v4, v1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    .line 2110
    :cond_21
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_22

    .line 2112
    const-string v3, "image/jpeg"

    const-string v4, "image/png"

    const-string v5, "image/gif"

    filled-new-array {v5, v3, v4}, [Ljava/lang/String;

    move-result-object v3

    iput-object v3, v1, Landroid/view/inputmethod/EditorInfo;->contentMimeTypes:[Ljava/lang/String;

    .line 2115
    :cond_22
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1e

    if-lt v3, v4, :cond_23

    .line 2116
    iget-object v3, v0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    invoke-virtual {v3}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getCurrentText()Landroid/text/Spanned;

    move-result-object v3

    .line 2117
    invoke-static {v3}, Landroid/text/Selection;->getSelectionStart(Ljava/lang/CharSequence;)I

    move-result v4

    iput v4, v1, Landroid/view/inputmethod/EditorInfo;->initialSelStart:I

    .line 2118
    invoke-static {v3}, Landroid/text/Selection;->getSelectionEnd(Ljava/lang/CharSequence;)I

    move-result v4

    iput v4, v1, Landroid/view/inputmethod/EditorInfo;->initialSelEnd:I

    .line 2119
    invoke-virtual {v1, v3}, Landroid/view/inputmethod/EditorInfo;->setInitialSurroundingText(Ljava/lang/CharSequence;)V

    .line 2122
    :cond_23
    const/4 v1, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/geckoview/GeckoEditable;->toggleSoftInput(ZI)V

    .line 2123
    return-void
.end method

.method public onDefaultKeyEvent(Landroid/os/IBinder;Landroid/view/KeyEvent;)V
    .locals 1

    .line 2390
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lorg/mozilla/geckoview/GeckoEditable;->binderCheckToken(Landroid/os/IBinder;Z)Z

    move-result p1

    if-nez p1, :cond_0

    .line 2391
    return-void

    .line 2394
    :cond_0
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIcPostHandler:Landroid/os/Handler;

    new-instance v0, Lorg/mozilla/geckoview/GeckoEditable$9;

    invoke-direct {v0, p0, p2}, Lorg/mozilla/geckoview/GeckoEditable$9;-><init>(Lorg/mozilla/geckoview/GeckoEditable;Landroid/view/KeyEvent;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2404
    return-void
.end method

.method public onKeyDown(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 1

    .line 2706
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, p2, p3}, Lorg/mozilla/geckoview/GeckoEditable;->processKey(Landroid/view/View;IILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public onKeyLongPress(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 2745
    const/4 p1, 0x0

    return p1
.end method

.method public onKeyMultiple(Landroid/view/View;IILandroid/view/KeyEvent;)Z
    .locals 4

    .line 2719
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p2, :cond_3

    .line 2722
    invoke-virtual {p4}, Landroid/view/KeyEvent;->getCharacters()Ljava/lang/String;

    move-result-object p2

    .line 2723
    move p3, v1

    :goto_0
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p4

    if-ge p3, p4, :cond_2

    .line 2724
    invoke-virtual {p2, p3}, Ljava/lang/String;->charAt(I)C

    move-result p4

    invoke-static {p4}, Lorg/mozilla/geckoview/GeckoEditable;->getCharKeyEvent(C)Landroid/view/KeyEvent;

    move-result-object p4

    .line 2725
    invoke-direct {p0, p1, v1, v1, p4}, Lorg/mozilla/geckoview/GeckoEditable;->processKey(Landroid/view/View;IILandroid/view/KeyEvent;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 2726
    invoke-direct {p0, p1, v0, v1, p4}, Lorg/mozilla/geckoview/GeckoEditable;->processKey(Landroid/view/View;IILandroid/view/KeyEvent;)Z

    move-result p4

    if-nez p4, :cond_0

    goto :goto_1

    .line 2723
    :cond_0
    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    .line 2727
    :cond_1
    :goto_1
    return v1

    .line 2730
    :cond_2
    return v0

    .line 2733
    :cond_3
    move v2, v1

    :goto_2
    if-ge v2, p3, :cond_6

    .line 2734
    invoke-direct {p0, p1, v1, p2, p4}, Lorg/mozilla/geckoview/GeckoEditable;->processKey(Landroid/view/View;IILandroid/view/KeyEvent;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 2735
    invoke-direct {p0, p1, v0, p2, p4}, Lorg/mozilla/geckoview/GeckoEditable;->processKey(Landroid/view/View;IILandroid/view/KeyEvent;)Z

    move-result v3

    if-nez v3, :cond_4

    goto :goto_3

    .line 2733
    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 2736
    :cond_5
    :goto_3
    return v1

    .line 2740
    :cond_6
    return v0
.end method

.method public onKeyPreIme(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 2701
    const/4 p1, 0x0

    return p1
.end method

.method public onKeyUp(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 1

    .line 2711
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0, p2, p3}, Lorg/mozilla/geckoview/GeckoEditable;->processKey(Landroid/view/View;IILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public onSelectionChange(Landroid/os/IBinder;IIZ)V
    .locals 1

    .line 2231
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lorg/mozilla/geckoview/GeckoEditable;->binderCheckToken(Landroid/os/IBinder;Z)Z

    move-result p1

    if-nez p1, :cond_0

    .line 2232
    return-void

    .line 2235
    :cond_0
    if-eq p2, p3, :cond_1

    if-nez p4, :cond_1

    .line 2238
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIgnoreSelectionChange:Z

    .line 2241
    :cond_1
    iget-boolean p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIgnoreSelectionChange:Z

    if-eqz p1, :cond_2

    .line 2242
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIgnoreSelectionChange:Z

    goto :goto_0

    .line 2244
    :cond_2
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    invoke-virtual {p1, p2, p3}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->currentSetSelection(II)V

    .line 2249
    :goto_0
    const p1, 0x7fffffff

    iput p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeStart:I

    .line 2250
    const/4 p1, -0x1

    iput p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeOldEnd:I

    .line 2251
    iput p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeNewEnd:I

    .line 2252
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeReplacedSelection:Z

    .line 2254
    if-eqz p4, :cond_3

    .line 2257
    return-void

    .line 2262
    :cond_3
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIcPostHandler:Landroid/os/Handler;

    new-instance p2, Lorg/mozilla/geckoview/GeckoEditable$8;

    invoke-direct {p2, p0}, Lorg/mozilla/geckoview/GeckoEditable$8;-><init>(Lorg/mozilla/geckoview/GeckoEditable;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2269
    return-void
.end method

.method public onTextChange(Landroid/os/IBinder;Ljava/lang/CharSequence;IIZ)V
    .locals 5

    .line 2295
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lorg/mozilla/geckoview/GeckoEditable;->binderCheckToken(Landroid/os/IBinder;Z)Z

    move-result p1

    if-nez p1, :cond_0

    .line 2296
    return-void

    .line 2299
    :cond_0
    const p1, 0x3fffffff    # 1.9999999f

    if-lt p4, p1, :cond_1

    .line 2303
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mActions:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->clear()V

    .line 2306
    :cond_1
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getCurrentText()Landroid/text/Spanned;

    move-result-object p1

    invoke-interface {p1}, Landroid/text/Spanned;->length()I

    move-result p1

    .line 2307
    if-le p4, p1, :cond_2

    move v1, p1

    goto :goto_0

    :cond_2
    move v1, p4

    .line 2308
    :goto_0
    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    add-int/2addr v2, p3

    .line 2310
    const-string v3, ""

    if-nez p3, :cond_3

    if-le p4, p1, :cond_3

    if-nez p5, :cond_3

    .line 2314
    iget-object p3, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    invoke-virtual {p3, v0, p1, v3}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->currentReplace(IILjava/lang/CharSequence;)V

    .line 2315
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    invoke-virtual {p1, v0, v0, p2}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->currentReplace(IILjava/lang/CharSequence;)V

    .line 2318
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIgnoreSelectionChange:Z

    .line 2320
    const p1, 0x7fffffff

    iput p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeStart:I

    .line 2321
    const/4 p1, -0x1

    iput p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeOldEnd:I

    .line 2322
    iput p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeNewEnd:I

    .line 2323
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeReplacedSelection:Z

    goto/16 :goto_1

    .line 2325
    :cond_3
    invoke-direct {p0, p3, v1, p2}, Lorg/mozilla/geckoview/GeckoEditable;->geckoIsSameText(IILjava/lang/CharSequence;)Z

    move-result p1

    const/4 p4, 0x1

    if-nez p1, :cond_7

    .line 2326
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getCurrentText()Landroid/text/Spanned;

    move-result-object p1

    .line 2327
    invoke-static {p1}, Landroid/text/Selection;->getSelectionStart(Ljava/lang/CharSequence;)I

    move-result p5

    .line 2328
    invoke-static {p1}, Landroid/text/Selection;->getSelectionEnd(Ljava/lang/CharSequence;)I

    move-result p1

    .line 2333
    iget-boolean v4, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeReplacedSelection:Z

    if-lt p5, p3, :cond_4

    if-le p5, v1, :cond_5

    :cond_4
    if-lt p1, p3, :cond_6

    if-gt p1, v1, :cond_6

    :cond_5
    move v0, p4

    :cond_6
    or-int p1, v4, v0

    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeReplacedSelection:Z

    .line 2338
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    invoke-virtual {p1, p3, v1, v3}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->currentReplace(IILjava/lang/CharSequence;)V

    .line 2339
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    invoke-virtual {p1, p3, p3, p2}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->currentReplace(IILjava/lang/CharSequence;)V

    .line 2341
    iget p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeStart:I

    invoke-static {p3, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeStart:I

    .line 2342
    iget p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeOldEnd:I

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeOldEnd:I

    .line 2343
    iget p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeNewEnd:I

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeNewEnd:I

    .line 2345
    goto :goto_1

    .line 2349
    :cond_7
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mActions:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->peek()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/geckoview/GeckoEditable$Action;

    .line 2350
    iget-boolean p2, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIgnoreSelectionChange:Z

    if-nez p2, :cond_8

    if-eqz p1, :cond_9

    iget p2, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mType:I

    if-eq p2, p4, :cond_8

    iget p2, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mType:I

    const/4 p5, 0x2

    if-eq p2, p5, :cond_8

    iget p1, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mType:I

    const/4 p2, 0x3

    if-ne p1, p2, :cond_9

    :cond_8
    move v0, p4

    :cond_9
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIgnoreSelectionChange:Z

    .line 2357
    iget p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeStart:I

    invoke-static {p3, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeStart:I

    .line 2358
    iget p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeOldEnd:I

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeOldEnd:I

    .line 2359
    iget p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeNewEnd:I

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeNewEnd:I

    .line 2364
    :goto_1
    return-void
.end method

.method public postToInputConnection(Ljava/lang/Runnable;)V
    .locals 1

    .line 1500
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIcPostHandler:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1501
    return-void
.end method

.method public removeSpan(Ljava/lang/Object;)V
    .locals 2

    .line 2531
    if-nez p1, :cond_0

    .line 2532
    return-void

    .line 2535
    :cond_0
    sget-object v0, Landroid/text/Selection;->SELECTION_START:Ljava/lang/Object;

    if-eq p1, v0, :cond_1

    sget-object v0, Landroid/text/Selection;->SELECTION_END:Ljava/lang/Object;

    if-ne p1, v0, :cond_2

    .line 2536
    :cond_1
    const-string v0, "GeckoEditable"

    const-string v1, "selection removed with removeSpan()"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2539
    :cond_2
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoEditable$Action;->newRemoveSpan(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoEditable$Action;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoEditable;->icOfferAction(Lorg/mozilla/geckoview/GeckoEditable$Action;)V

    .line 2540
    return-void
.end method

.method public replace(IILjava/lang/CharSequence;)Landroid/text/Editable;
    .locals 6

    .line 2636
    const/4 v4, 0x0

    invoke-interface {p3}, Ljava/lang/CharSequence;->length()I

    move-result v5

    move-object v0, p0

    move v1, p1

    move v2, p2

    move-object v3, p3

    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/geckoview/GeckoEditable;->replace(IILjava/lang/CharSequence;II)Landroid/text/Editable;

    move-result-object p1

    return-object p1
.end method

.method public replace(IILjava/lang/CharSequence;II)Landroid/text/Editable;
    .locals 7

    .line 2587
    nop

    .line 2588
    if-ltz p4, :cond_5

    if-gt p4, p5, :cond_5

    invoke-interface {p3}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-gt p5, v0, :cond_5

    .line 2594
    if-nez p4, :cond_1

    invoke-interface {p3}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-eq p5, v0, :cond_0

    goto :goto_0

    :cond_0
    move-object p4, p3

    goto :goto_1

    .line 2595
    :cond_1
    :goto_0
    invoke-interface {p3, p4, p5}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p4

    .line 2597
    :goto_1
    iget-object p5, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFilters:[Landroid/text/InputFilter;

    if-eqz p5, :cond_3

    .line 2599
    const/4 p5, 0x0

    :goto_2
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFilters:[Landroid/text/InputFilter;

    array-length v0, v0

    if-ge p5, v0, :cond_3

    .line 2600
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFilters:[Landroid/text/InputFilter;

    aget-object v0, v0, p5

    invoke-interface {p4}, Ljava/lang/CharSequence;->length()I

    move-result v3

    iget-object v4, p0, Lorg/mozilla/geckoview/GeckoEditable;->mProxy:Landroid/text/Editable;

    const/4 v2, 0x0

    move-object v1, p4

    move v5, p1

    move v6, p2

    invoke-interface/range {v0 .. v6}, Landroid/text/InputFilter;->filter(Ljava/lang/CharSequence;IILandroid/text/Spanned;II)Ljava/lang/CharSequence;

    move-result-object v0

    .line 2601
    if-eqz v0, :cond_2

    .line 2602
    move-object p4, v0

    .line 2599
    :cond_2
    add-int/lit8 p5, p5, 0x1

    goto :goto_2

    .line 2606
    :cond_3
    if-ne p4, p3, :cond_4

    .line 2608
    new-instance p4, Landroid/text/SpannableString;

    invoke-direct {p4, p3}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 2610
    :cond_4
    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p3

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-static {p4, p3, p1}, Lorg/mozilla/geckoview/GeckoEditable$Action;->newReplaceText(Ljava/lang/CharSequence;II)Lorg/mozilla/geckoview/GeckoEditable$Action;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoEditable;->icOfferAction(Lorg/mozilla/geckoview/GeckoEditable$Action;)V

    .line 2611
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mProxy:Landroid/text/Editable;

    return-object p1

    .line 2589
    :cond_5
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "invalid replace offsets: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " to "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ", length: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 2591
    invoke-interface {p3}, Ljava/lang/CharSequence;->length()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2589
    const-string p2, "GeckoEditable"

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2592
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "invalid replace offsets"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public requestCursorUpdates(I)V
    .locals 2

    .line 1506
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    if-eqz v0, :cond_0

    .line 1507
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    invoke-interface {v0, p1}, Lorg/mozilla/gecko/IGeckoEditableChild;->onImeRequestCursorUpdates(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1511
    :cond_0
    goto :goto_0

    .line 1509
    :catch_0
    move-exception p1

    .line 1510
    const-string v0, "GeckoEditable"

    const-string v1, "Remote call failed"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1512
    :goto_0
    return-void
.end method

.method public sendKeyEvent(Landroid/view/View;ILandroid/view/KeyEvent;)V
    .locals 5

    .line 1158
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mProxy:Landroid/text/Editable;

    .line 1159
    invoke-static {}, Landroid/text/method/TextKeyListener;->getInstance()Landroid/text/method/TextKeyListener;

    move-result-object v1

    .line 1160
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v2

    invoke-direct {p0, v2, p3}, Lorg/mozilla/geckoview/GeckoEditable;->translateKey(ILandroid/view/KeyEvent;)Landroid/view/KeyEvent;

    move-result-object p3

    .line 1163
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->isOnUiThread()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 1164
    :goto_0
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v2

    .line 1167
    invoke-direct {p0, v2, p3}, Lorg/mozilla/geckoview/GeckoEditable;->shouldSkipKeyListener(ILandroid/view/KeyEvent;)Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_1

    .line 1168
    move p1, v4

    goto :goto_1

    .line 1169
    :cond_1
    const/4 v3, 0x1

    if-nez p2, :cond_2

    .line 1170
    invoke-direct {p0, v3}, Lorg/mozilla/geckoview/GeckoEditable;->setSuppressKeyUp(Z)V

    .line 1171
    invoke-interface {v1, p1, v0, v2, p3}, Landroid/text/method/KeyListener;->onKeyDown(Landroid/view/View;Landroid/text/Editable;ILandroid/view/KeyEvent;)Z

    move-result p1

    goto :goto_1

    .line 1172
    :cond_2
    if-ne p2, v3, :cond_3

    .line 1173
    invoke-interface {v1, p1, v0, v2, p3}, Landroid/text/method/KeyListener;->onKeyUp(Landroid/view/View;Landroid/text/Editable;ILandroid/view/KeyEvent;)Z

    move-result p1

    goto :goto_1

    .line 1175
    :cond_3
    invoke-interface {v1, p1, v0, p3}, Landroid/text/method/KeyListener;->onKeyOther(Landroid/view/View;Landroid/text/Editable;Landroid/view/KeyEvent;)Z

    move-result p1

    .line 1178
    :goto_1
    if-nez p1, :cond_4

    .line 1179
    invoke-static {v0}, Landroid/text/method/TextKeyListener;->getMetaState(Ljava/lang/CharSequence;)I

    move-result v1

    invoke-direct {p0, p3, p2, v1}, Lorg/mozilla/geckoview/GeckoEditable;->sendKeyEvent(Landroid/view/KeyEvent;II)V

    .line 1182
    :cond_4
    if-nez p2, :cond_6

    .line 1183
    if-nez p1, :cond_5

    .line 1187
    invoke-static {v0}, Landroid/text/method/TextKeyListener;->adjustMetaAfterKeypress(Landroid/text/Spannable;)V

    .line 1189
    :cond_5
    invoke-direct {p0, v4}, Lorg/mozilla/geckoview/GeckoEditable;->setSuppressKeyUp(Z)V

    .line 1191
    :cond_6
    return-void
.end method

.method public setBatchMode(Z)V
    .locals 6

    .line 1371
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoEditable;->onIcThread()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1376
    return-void

    .line 1379
    :cond_0
    const/4 v0, 0x0

    if-nez p1, :cond_1

    iget-boolean v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mNeedSync:Z

    if-eqz v1, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    move v1, v0

    .line 1381
    :goto_0
    iget-boolean v2, p0, Lorg/mozilla/geckoview/GeckoEditable;->mInBatchMode:Z

    const-string v3, "Remote call failed"

    const-string v4, "GeckoEditable"

    if-eq v2, p1, :cond_5

    .line 1382
    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mInBatchMode:Z

    .line 1384
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getShadowText()Landroid/text/Spanned;

    move-result-object v2

    invoke-static {v2}, Lorg/mozilla/geckoview/GeckoEditable;->isComposing(Landroid/text/Spanned;)Z

    move-result v2

    .line 1386
    if-eqz p1, :cond_2

    .line 1387
    iput-boolean v2, p0, Lorg/mozilla/geckoview/GeckoEditable;->mHasCompositionOnBeginningBatchMode:Z

    goto :goto_1

    .line 1391
    :cond_2
    iget-boolean v5, p0, Lorg/mozilla/geckoview/GeckoEditable;->mNeedUpdateComposition:Z

    if-eqz v5, :cond_5

    iget-object v5, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    if-eqz v5, :cond_5

    .line 1393
    :try_start_0
    iget-boolean v5, p0, Lorg/mozilla/geckoview/GeckoEditable;->mHasCompositionOnBeginningBatchMode:Z

    if-nez v5, :cond_3

    if-eqz v2, :cond_4

    .line 1394
    :cond_3
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    .line 1395
    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getShadowText()Landroid/text/Spanned;

    move-result-object v2

    .line 1394
    const/4 v5, 0x6

    invoke-direct {p0, v2, v5}, Lorg/mozilla/geckoview/GeckoEditable;->icMaybeSendComposition(Ljava/lang/CharSequence;I)Z
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1402
    :cond_4
    nop

    .line 1405
    goto :goto_2

    .line 1403
    :catch_0
    move-exception v0

    .line 1404
    invoke-static {v4, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1410
    :cond_5
    :goto_1
    move v0, v1

    :goto_2
    if-nez p1, :cond_6

    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    if-eqz p1, :cond_6

    .line 1417
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoEditable;->getEditable()Landroid/text/Editable;

    move-result-object p1

    .line 1418
    if-eqz p1, :cond_6

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoEditable;->isComposing(Landroid/text/Spanned;)Z

    move-result p1

    if-nez p1, :cond_6

    .line 1420
    :try_start_1
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    invoke-interface {p1}, Lorg/mozilla/gecko/IGeckoEditableChild;->onImeRequestCommit()V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_1

    .line 1423
    goto :goto_3

    .line 1421
    :catch_1
    move-exception p1

    .line 1422
    invoke-static {v4, v3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1428
    :cond_6
    :goto_3
    if-eqz v0, :cond_7

    .line 1429
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoEditable;->icSyncShadowText()V

    .line 1431
    :cond_7
    return-void
.end method

.method public setDefaultChild(Lorg/mozilla/gecko/IGeckoEditableChild;)V
    .locals 0

    .line 859
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mDefaultChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    .line 860
    return-void
.end method

.method public setFilters([Landroid/text/InputFilter;)V
    .locals 0

    .line 2573
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFilters:[Landroid/text/InputFilter;

    .line 2574
    return-void
.end method

.method public setInputConnectionHandler(Landroid/os/Handler;)Landroid/os/Handler;
    .locals 1

    .line 1459
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIcRunHandler:Landroid/os/Handler;

    if-ne p1, v0, :cond_0

    .line 1460
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIcRunHandler:Landroid/os/Handler;

    return-object p1

    .line 1479
    :cond_0
    new-instance v0, Lorg/mozilla/geckoview/GeckoEditable$2;

    invoke-direct {v0, p0, p1}, Lorg/mozilla/geckoview/GeckoEditable$2;-><init>(Lorg/mozilla/geckoview/GeckoEditable;Landroid/os/Handler;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1494
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoEditable$Action;->newSetHandler(Landroid/os/Handler;)Lorg/mozilla/geckoview/GeckoEditable$Action;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoEditable;->icOfferAction(Lorg/mozilla/geckoview/GeckoEditable$Action;)V

    .line 1495
    return-object p1
.end method

.method public setListener(Lorg/mozilla/geckoview/SessionTextInput$EditableListener;)V
    .locals 2

    .line 869
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIcPostHandler:Landroid/os/Handler;

    new-instance v1, Lorg/mozilla/geckoview/GeckoEditable$1;

    invoke-direct {v1, p0, p1}, Lorg/mozilla/geckoview/GeckoEditable$1;-><init>(Lorg/mozilla/geckoview/GeckoEditable;Lorg/mozilla/geckoview/SessionTextInput$EditableListener;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 880
    return-void
.end method

.method public setSpan(Ljava/lang/Object;III)V
    .locals 0

    .line 2544
    invoke-static {p1, p2, p3, p4}, Lorg/mozilla/geckoview/GeckoEditable$Action;->newSetSpan(Ljava/lang/Object;III)Lorg/mozilla/geckoview/GeckoEditable$Action;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoEditable;->icOfferAction(Lorg/mozilla/geckoview/GeckoEditable$Action;)V

    .line 2545
    return-void
.end method

.method public subSequence(II)Ljava/lang/CharSequence;
    .locals 0

    .line 2691
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string p2, "method must be called through mProxy"

    invoke-direct {p1, p2}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 2696
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "method must be called through mProxy"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method toggleSoftInput(ZI)V
    .locals 2

    .line 2136
    iget v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEFlags:I

    .line 2148
    new-instance v1, Lorg/mozilla/geckoview/GeckoEditable$7;

    invoke-direct {v1, p0, v0, p1, p2}, Lorg/mozilla/geckoview/GeckoEditable$7;-><init>(Lorg/mozilla/geckoview/GeckoEditable;IZI)V

    invoke-static {v1}, Lorg/mozilla/gecko/util/ThreadUtils;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2214
    return-void
.end method

.method public updateCompositionRects(Landroid/os/IBinder;[Landroid/graphics/RectF;Landroid/graphics/RectF;)V
    .locals 1

    .line 2414
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lorg/mozilla/geckoview/GeckoEditable;->binderCheckToken(Landroid/os/IBinder;Z)Z

    move-result p1

    if-nez p1, :cond_0

    .line 2415
    return-void

    .line 2418
    :cond_0
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIcPostHandler:Landroid/os/Handler;

    new-instance v0, Lorg/mozilla/geckoview/GeckoEditable$10;

    invoke-direct {v0, p0, p2, p3}, Lorg/mozilla/geckoview/GeckoEditable$10;-><init>(Lorg/mozilla/geckoview/GeckoEditable;[Landroid/graphics/RectF;Landroid/graphics/RectF;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2428
    return-void
.end method
