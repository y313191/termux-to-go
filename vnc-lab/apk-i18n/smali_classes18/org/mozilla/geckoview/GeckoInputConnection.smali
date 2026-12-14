.class final Lorg/mozilla/geckoview/GeckoInputConnection;
.super Landroid/view/inputmethod/BaseInputConnection;
.source "GeckoInputConnection.java"

# interfaces
.implements Lorg/mozilla/geckoview/SessionTextInput$InputConnectionClient;
.implements Lorg/mozilla/geckoview/SessionTextInput$EditableListener;


# static fields
.field private static final CUSTOM_HANDLER_TEST_CLASS:Ljava/lang/String; = "org.mozilla.gecko.tests.components.GeckoViewComponent$TextInput"

.field private static final CUSTOM_HANDLER_TEST_METHOD:Ljava/lang/String; = "testInputConnection"

.field private static final DEBUG:Z = false

.field private static final INLINE_IME_MIN_DISPLAY_SIZE:I = 0x1e0

.field protected static final LOGTAG:Ljava/lang/String; = "GeckoInputConnection"

.field private static sBackgroundHandler:Landroid/os/Handler;


# instance fields
.field protected mBatchEditCount:I

.field private mCurrentInputMethod:Ljava/lang/String;

.field private mCursorAnchorInfoBuilder:Landroid/view/inputmethod/CursorAnchorInfo$Builder;

.field private final mEditableClient:Lorg/mozilla/geckoview/SessionTextInput$EditableClient;

.field private mIMEActionHint:Ljava/lang/String;

.field private mIMEState:I

.field private mIsPrivateBrowsing:Z

.field private final mKeyInputConnection:Landroid/view/inputmethod/InputConnection;

.field private mLastSelectionEnd:I

.field private mLastSelectionStart:I

.field private final mSession:Lorg/mozilla/geckoview/GeckoSession;

.field private mUpdateRequest:Landroid/view/inputmethod/ExtractedTextRequest;

.field private final mView:Landroid/view/View;


# direct methods
.method static bridge synthetic -$$Nest$fgetmSession(Lorg/mozilla/geckoview/GeckoInputConnection;)Lorg/mozilla/geckoview/GeckoSession;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$sfputsBackgroundHandler(Landroid/os/Handler;)V
    .locals 0

    sput-object p0, Lorg/mozilla/geckoview/GeckoInputConnection;->sBackgroundHandler:Landroid/os/Handler;

    return-void
.end method

.method protected constructor <init>(Lorg/mozilla/geckoview/GeckoSession;Landroid/view/View;Lorg/mozilla/geckoview/SessionTextInput$EditableClient;)V
    .locals 1

    .line 151
    const/4 v0, 0x1

    invoke-direct {p0, p2, v0}, Landroid/view/inputmethod/BaseInputConnection;-><init>(Landroid/view/View;Z)V

    .line 57
    const-string v0, ""

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mIMEActionHint:Ljava/lang/String;

    .line 61
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mCurrentInputMethod:Ljava/lang/String;

    .line 152
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 153
    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mView:Landroid/view/View;

    .line 154
    iput-object p3, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mEditableClient:Lorg/mozilla/geckoview/SessionTextInput$EditableClient;

    .line 155
    const/4 p1, 0x0

    iput p1, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mIMEState:I

    .line 157
    new-instance p3, Landroid/view/inputmethod/BaseInputConnection;

    invoke-direct {p3, p2, p1}, Landroid/view/inputmethod/BaseInputConnection;-><init>(Landroid/view/View;Z)V

    iput-object p3, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mKeyInputConnection:Landroid/view/inputmethod/InputConnection;

    .line 158
    return-void
.end method

.method private declared-synchronized canReturnCustomHandler()Z
    .locals 7

    monitor-enter p0

    .line 525
    :try_start_0
    iget v0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mIMEState:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 526
    monitor-exit p0

    return v1

    .line 528
    :cond_0
    :try_start_1
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    array-length v2, v0

    move v3, v1

    :goto_0
    if-ge v3, v2, :cond_3

    aget-object v4, v0, v3

    .line 535
    const-string v5, "startInputInner"

    invoke-virtual {v4}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    const-string v5, "android.view.inputmethod.InputMethodManager"

    .line 536
    invoke-virtual {v4}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v5, :cond_1

    .line 538
    monitor-exit p0

    return v1

    .line 540
    :cond_1
    :try_start_2
    const-string v5, "testInputConnection"

    invoke-virtual {v4}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    const-string v5, "org.mozilla.gecko.tests.components.GeckoViewComponent$TextInput"

    .line 541
    invoke-virtual {v4}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v4, :cond_2

    .line 543
    monitor-exit p0

    const/4 v0, 0x1

    return v0

    .line 528
    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 546
    :cond_3
    monitor-exit p0

    return v1

    .line 524
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public static create(Lorg/mozilla/geckoview/GeckoSession;Landroid/view/View;Lorg/mozilla/geckoview/SessionTextInput$EditableClient;)Lorg/mozilla/geckoview/SessionTextInput$InputConnectionClient;
    .locals 1

    .line 76
    new-instance v0, Lorg/mozilla/geckoview/GeckoInputConnection;

    invoke-direct {v0, p0, p1, p2}, Lorg/mozilla/geckoview/GeckoInputConnection;-><init>(Lorg/mozilla/geckoview/GeckoSession;Landroid/view/View;Lorg/mozilla/geckoview/SessionTextInput$EditableClient;)V

    .line 81
    return-object v0
.end method

.method private static declared-synchronized getBackgroundHandler()Landroid/os/Handler;
    .locals 4

    const-class v0, Lorg/mozilla/geckoview/GeckoInputConnection;

    monitor-enter v0

    .line 489
    :try_start_0
    sget-object v1, Lorg/mozilla/geckoview/GeckoInputConnection;->sBackgroundHandler:Landroid/os/Handler;

    if-eqz v1, :cond_0

    .line 490
    sget-object v1, Lorg/mozilla/geckoview/GeckoInputConnection;->sBackgroundHandler:Landroid/os/Handler;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    .line 496
    :cond_0
    :try_start_1
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lorg/mozilla/geckoview/GeckoInputConnection$9;

    invoke-direct {v2}, Lorg/mozilla/geckoview/GeckoInputConnection$9;-><init>()V

    const-string v3, "GeckoInputConnection"

    invoke-direct {v1, v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 512
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 513
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 514
    :goto_0
    sget-object v1, Lorg/mozilla/geckoview/GeckoInputConnection;->sBackgroundHandler:Landroid/os/Handler;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v1, :cond_1

    .line 517
    :try_start_2
    const-class v1, Lorg/mozilla/geckoview/GeckoInputConnection;

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    .line 518
    :catch_0
    move-exception v1

    .line 519
    :goto_1
    goto :goto_0

    .line 521
    :cond_1
    :try_start_3
    sget-object v1, Lorg/mozilla/geckoview/GeckoInputConnection;->sBackgroundHandler:Landroid/os/Handler;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit v0

    return-object v1

    .line 488
    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method static isMediaKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 0

    .line 774
    invoke-virtual {p0}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p0

    sparse-switch p0, :sswitch_data_0

    .line 790
    const/4 p0, 0x0

    return p0

    .line 788
    :sswitch_0
    const/4 p0, 0x1

    return p0

    nop

    :sswitch_data_0
    .sparse-switch
        0x4f -> :sswitch_0
        0x55 -> :sswitch_0
        0x56 -> :sswitch_0
        0x57 -> :sswitch_0
        0x58 -> :sswitch_0
        0x59 -> :sswitch_0
        0x5a -> :sswitch_0
        0x5b -> :sswitch_0
        0x7e -> :sswitch_0
        0x7f -> :sswitch_0
        0x80 -> :sswitch_0
        0x81 -> :sswitch_0
        0x82 -> :sswitch_0
    .end sparse-switch
.end method

.method private isPhysicalKeyboardPresent()Z
    .locals 3

    .line 550
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoInputConnection;->getView()Landroid/view/View;

    move-result-object v0

    .line 551
    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 552
    return v1

    .line 554
    :cond_0
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    .line 555
    iget v0, v0, Landroid/content/res/Configuration;->keyboard:I

    const/4 v2, 0x1

    if-eq v0, v2, :cond_1

    move v1, v2

    :cond_1
    return v1
.end method

.method private notifySelectionChange(II)V
    .locals 8

    .line 339
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoInputConnection;->getEditable()Landroid/text/Editable;

    move-result-object v0

    .line 340
    if-nez v0, :cond_0

    .line 341
    return-void

    .line 344
    :cond_0
    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoInputConnection;->getComposingSpanStart(Landroid/text/Spannable;)I

    move-result v5

    .line 345
    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoInputConnection;->getComposingSpanEnd(Landroid/text/Spannable;)I

    move-result v6

    .line 347
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoInputConnection;->getView()Landroid/view/View;

    move-result-object v0

    new-instance v7, Lorg/mozilla/geckoview/GeckoInputConnection$4;

    move-object v1, v7

    move-object v2, p0

    move v3, p1

    move v4, p2

    invoke-direct/range {v1 .. v6}, Lorg/mozilla/geckoview/GeckoInputConnection$4;-><init>(Lorg/mozilla/geckoview/GeckoInputConnection;IIII)V

    .line 348
    invoke-virtual {v0, v7}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 356
    return-void
.end method

.method private replaceComposingSpanWithSelection()Z
    .locals 4

    .line 632
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoInputConnection;->getEditable()Landroid/text/Editable;

    move-result-object v0

    .line 633
    if-nez v0, :cond_0

    .line 634
    const/4 v0, 0x0

    return v0

    .line 636
    :cond_0
    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoInputConnection;->getComposingSpanStart(Landroid/text/Spannable;)I

    move-result v1

    .line 637
    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoInputConnection;->getComposingSpanEnd(Landroid/text/Spannable;)I

    move-result v2

    .line 638
    const/4 v3, -0x1

    if-eq v1, v3, :cond_1

    if-eq v2, v3, :cond_1

    .line 642
    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoInputConnection;->removeComposingSpans(Landroid/text/Spannable;)V

    .line 643
    invoke-static {v0, v1, v2}, Landroid/text/Selection;->setSelection(Landroid/text/Spannable;II)V

    .line 645
    :cond_1
    const/4 v0, 0x1

    return v0
.end method

.method private translateKey(ILandroid/view/KeyEvent;)Landroid/view/KeyEvent;
    .locals 8

    .line 755
    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 757
    :pswitch_0
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getFlags()I

    move-result p1

    and-int/lit8 p1, p1, 0x10

    if-eqz p1, :cond_0

    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mIMEActionHint:Ljava/lang/String;

    .line 758
    const-string v0, "maybenext"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 761
    new-instance p1, Landroid/view/KeyEvent;

    .line 762
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getDownTime()J

    move-result-wide v1

    .line 763
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getEventTime()J

    move-result-wide v3

    .line 764
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getAction()I

    move-result v5

    const/16 v6, 0x3d

    const/4 v7, 0x0

    move-object v0, p1

    invoke-direct/range {v0 .. v7}, Landroid/view/KeyEvent;-><init>(JJIII)V

    .line 761
    return-object p1

    .line 770
    :cond_0
    :goto_0
    return-object p2

    nop

    :pswitch_data_0
    .packed-switch 0x42
        :pswitch_0
    .end packed-switch
.end method

.method private static wrapForDebug(Lorg/mozilla/geckoview/SessionTextInput$InputConnectionClient;)Lorg/mozilla/geckoview/SessionTextInput$InputConnectionClient;
    .locals 4

    .line 86
    new-instance v0, Lorg/mozilla/geckoview/GeckoInputConnection$1;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/GeckoInputConnection$1;-><init>(Lorg/mozilla/geckoview/SessionTextInput$InputConnectionClient;)V

    .line 136
    nop

    .line 138
    const-class p0, Lorg/mozilla/geckoview/GeckoInputConnection;

    invoke-virtual {p0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p0

    const-class v1, Landroid/view/inputmethod/InputConnection;

    const-class v2, Lorg/mozilla/geckoview/SessionTextInput$InputConnectionClient;

    const-class v3, Lorg/mozilla/geckoview/SessionTextInput$EditableListener;

    filled-new-array {v1, v2, v3}, [Ljava/lang/Class;

    move-result-object v1

    .line 137
    invoke-static {p0, v1, v0}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/mozilla/geckoview/SessionTextInput$InputConnectionClient;

    .line 136
    return-object p0
.end method


# virtual methods
.method public declared-synchronized beginBatchEdit()Z
    .locals 2

    monitor-enter p0

    .line 162
    :try_start_0
    iget v0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mBatchEditCount:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mBatchEditCount:I

    .line 163
    iget v0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mBatchEditCount:I

    if-ne v0, v1, :cond_0

    .line 164
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mEditableClient:Lorg/mozilla/geckoview/SessionTextInput$EditableClient;

    invoke-interface {v0, v1}, Lorg/mozilla/geckoview/SessionTextInput$EditableClient;->setBatchMode(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 166
    :cond_0
    monitor-exit p0

    return v1

    .line 161
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public closeConnection()V
    .locals 2

    .line 580
    iget v0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mBatchEditCount:I

    if-eqz v0, :cond_0

    .line 587
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mBatchEditCount:I

    .line 589
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mEditableClient:Lorg/mozilla/geckoview/SessionTextInput$EditableClient;

    invoke-interface {v1, v0}, Lorg/mozilla/geckoview/SessionTextInput$EditableClient;->setBatchMode(Z)V

    .line 591
    :cond_0
    invoke-super {p0}, Landroid/view/inputmethod/BaseInputConnection;->closeConnection()V

    .line 592
    return-void
.end method

.method public commitContent(Landroid/view/inputmethod/InputContentInfo;ILandroid/os/Bundle;)Z
    .locals 7

    .line 812
    const/4 p3, 0x1

    and-int/2addr p2, p3

    const/4 v0, 0x0

    if-eqz p2, :cond_0

    move p2, p3

    goto :goto_0

    :cond_0
    move p2, v0

    .line 814
    :goto_0
    const-string v1, "GeckoInputConnection"

    if-eqz p2, :cond_1

    .line 816
    :try_start_0
    invoke-virtual {p1}, Landroid/view/inputmethod/InputContentInfo;->requestPermission()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 820
    goto :goto_1

    .line 817
    :catch_0
    move-exception p1

    .line 818
    const-string p2, "InputContentInfo.requestPermission() failed."

    invoke-static {v1, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 819
    return v0

    .line 823
    :cond_1
    :goto_1
    nop

    .line 824
    :try_start_1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoInputConnection;->getView()Landroid/view/View;

    move-result-object v2

    .line 825
    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    .line 826
    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    .line 827
    invoke-virtual {p1}, Landroid/view/inputmethod/InputContentInfo;->getContentUri()Landroid/net/Uri;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v2
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    .line 828
    :try_start_2
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 829
    const/16 v4, 0x1000

    :try_start_3
    new-array v4, v4, [B

    .line 831
    :goto_2
    invoke-virtual {v2, v4}, Ljava/io/InputStream;->read([B)I

    move-result v5

    const/4 v6, -0x1

    if-eq v5, v6, :cond_2

    .line 832
    invoke-virtual {v3, v4, v0, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_2

    .line 834
    :cond_2
    iget-object v4, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mEditableClient:Lorg/mozilla/geckoview/SessionTextInput$EditableClient;

    .line 835
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v5

    invoke-virtual {p1}, Landroid/view/inputmethod/InputContentInfo;->getDescription()Landroid/content/ClipDescription;

    move-result-object v6

    invoke-virtual {v6, v0}, Landroid/content/ClipDescription;->getMimeType(I)Ljava/lang/String;

    move-result-object v6

    .line 834
    invoke-interface {v4, v5, v6}, Lorg/mozilla/geckoview/SessionTextInput$EditableClient;->insertImage([BLjava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 836
    :try_start_4
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    if-eqz v2, :cond_3

    :try_start_5
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catch Ljava/io/FileNotFoundException; {:try_start_5 .. :try_end_5} :catch_2
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_1
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    .line 843
    :cond_3
    if-eqz p2, :cond_4

    .line 844
    invoke-virtual {p1}, Landroid/view/inputmethod/InputContentInfo;->releasePermission()V

    .line 848
    :cond_4
    return p3

    .line 823
    :catchall_0
    move-exception p3

    :try_start_6
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v3

    :try_start_7
    invoke-virtual {p3, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw p3
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :catchall_2
    move-exception p3

    if-eqz v2, :cond_5

    :try_start_8
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    goto :goto_4

    :catchall_3
    move-exception v2

    :try_start_9
    invoke-virtual {p3, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5
    :goto_4
    throw p3
    :try_end_9
    .catch Ljava/io/FileNotFoundException; {:try_start_9 .. :try_end_9} :catch_2
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_1
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    .line 843
    :catchall_4
    move-exception p3

    goto :goto_5

    .line 839
    :catch_1
    move-exception p3

    .line 840
    :try_start_a
    const-string v2, "Cannot read/write provider URI."

    invoke-static {v1, v2, p3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    .line 841
    nop

    .line 843
    if-eqz p2, :cond_6

    .line 844
    invoke-virtual {p1}, Landroid/view/inputmethod/InputContentInfo;->releasePermission()V

    .line 841
    :cond_6
    return v0

    .line 836
    :catch_2
    move-exception p3

    .line 837
    :try_start_b
    const-string v2, "Cannot open provider URI."

    invoke-static {v1, v2, p3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    .line 838
    nop

    .line 843
    if-eqz p2, :cond_7

    .line 844
    invoke-virtual {p1}, Landroid/view/inputmethod/InputContentInfo;->releasePermission()V

    .line 838
    :cond_7
    return v0

    .line 843
    :goto_5
    if-eqz p2, :cond_8

    .line 844
    invoke-virtual {p1}, Landroid/view/inputmethod/InputContentInfo;->releasePermission()V

    .line 846
    :cond_8
    throw p3
.end method

.method public commitText(Ljava/lang/CharSequence;I)Z
    .locals 6

    .line 678
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mCurrentInputMethod:Ljava/lang/String;

    invoke-static {v0}, Lorg/mozilla/gecko/InputMethods;->shouldCommitCharAsKey(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    .line 679
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-ne v0, v2, :cond_1

    if-lez p2, :cond_1

    .line 688
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoInputConnection;->replaceComposingSpanWithSelection()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mKeyInputConnection:Landroid/view/inputmethod/InputConnection;

    .line 689
    invoke-interface {v0, p1, p2}, Landroid/view/inputmethod/InputConnection;->commitText(Ljava/lang/CharSequence;I)Z

    move-result p1

    if-eqz p1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    nop

    .line 688
    :goto_0
    return v1

    .line 704
    :cond_1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoInputConnection;->getEditable()Landroid/text/Editable;

    move-result-object v0

    .line 705
    if-eqz v0, :cond_5

    .line 706
    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoInputConnection;->getComposingSpanStart(Landroid/text/Spannable;)I

    move-result v3

    .line 707
    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoInputConnection;->getComposingSpanEnd(Landroid/text/Spannable;)I

    move-result v4

    .line 709
    if-ltz v3, :cond_2

    if-gez v4, :cond_5

    .line 711
    :cond_2
    invoke-static {v0}, Landroid/text/Selection;->getSelectionStart(Ljava/lang/CharSequence;)I

    move-result v3

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 712
    invoke-static {v0}, Landroid/text/Selection;->getSelectionEnd(Ljava/lang/CharSequence;)I

    move-result v4

    invoke-static {v4, v1}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 713
    if-le v3, v4, :cond_3

    .line 714
    nop

    .line 715
    nop

    .line 716
    move v5, v4

    move v4, v3

    move v3, v5

    .line 719
    :cond_3
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoInputConnection;->beginBatchEdit()Z

    .line 720
    invoke-interface {v0, v3, v4, p1}, Landroid/text/Editable;->replace(IILjava/lang/CharSequence;)Landroid/text/Editable;

    .line 723
    if-lez p2, :cond_4

    .line 724
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    add-int/2addr v3, p1

    add-int/2addr v3, p2

    sub-int/2addr v3, v2

    goto :goto_1

    .line 725
    :cond_4
    add-int/2addr v3, p2

    .line 726
    :goto_1
    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-interface {v0}, Landroid/text/Editable;->length()I

    move-result p2

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 727
    invoke-static {v0, p1}, Landroid/text/Selection;->setSelection(Landroid/text/Spannable;I)V

    .line 728
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoInputConnection;->endBatchEdit()Z

    .line 729
    return v2

    .line 733
    :cond_5
    invoke-super {p0, p1, p2}, Landroid/view/inputmethod/BaseInputConnection;->commitText(Ljava/lang/CharSequence;I)Z

    move-result p1

    return p1
.end method

.method public declared-synchronized endBatchEdit()Z
    .locals 3

    monitor-enter p0

    .line 171
    :try_start_0
    iget v0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mBatchEditCount:I

    const/4 v1, 0x1

    if-gtz v0, :cond_0

    .line 172
    const-string v0, "GeckoInputConnection"

    const-string v2, "endBatchEdit() called, but mBatchEditCount <= 0?!"

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 173
    monitor-exit p0

    return v1

    .line 176
    :cond_0
    :try_start_1
    iget v0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mBatchEditCount:I

    sub-int/2addr v0, v1

    iput v0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mBatchEditCount:I

    .line 177
    iget v0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mBatchEditCount:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v0, :cond_1

    .line 178
    monitor-exit p0

    return v1

    .line 182
    :cond_1
    :try_start_2
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mEditableClient:Lorg/mozilla/geckoview/SessionTextInput$EditableClient;

    const/4 v2, 0x0

    invoke-interface {v0, v2}, Lorg/mozilla/geckoview/SessionTextInput$EditableClient;->setBatchMode(Z)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 183
    monitor-exit p0

    return v1

    .line 170
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public getEditable()Landroid/text/Editable;
    .locals 1

    .line 188
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mEditableClient:Lorg/mozilla/geckoview/SessionTextInput$EditableClient;

    invoke-interface {v0}, Lorg/mozilla/geckoview/SessionTextInput$EditableClient;->getEditable()Landroid/text/Editable;

    move-result-object v0

    return-object v0
.end method

.method public getExtractedText(Landroid/view/inputmethod/ExtractedTextRequest;I)Landroid/view/inputmethod/ExtractedText;
    .locals 5

    .line 259
    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 261
    :cond_0
    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_1

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mUpdateRequest:Landroid/view/inputmethod/ExtractedTextRequest;

    .line 263
    :cond_1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoInputConnection;->getEditable()Landroid/text/Editable;

    move-result-object p2

    .line 264
    if-nez p2, :cond_2

    .line 265
    return-object v0

    .line 267
    :cond_2
    invoke-static {p2}, Landroid/text/Selection;->getSelectionStart(Ljava/lang/CharSequence;)I

    move-result v0

    .line 268
    invoke-static {p2}, Landroid/text/Selection;->getSelectionEnd(Ljava/lang/CharSequence;)I

    move-result v1

    .line 270
    new-instance v2, Landroid/view/inputmethod/ExtractedText;

    invoke-direct {v2}, Landroid/view/inputmethod/ExtractedText;-><init>()V

    .line 271
    const/4 v3, 0x0

    iput v3, v2, Landroid/view/inputmethod/ExtractedText;->flags:I

    .line 272
    const/4 v4, -0x1

    iput v4, v2, Landroid/view/inputmethod/ExtractedText;->partialStartOffset:I

    .line 273
    iput v4, v2, Landroid/view/inputmethod/ExtractedText;->partialEndOffset:I

    .line 274
    iput v0, v2, Landroid/view/inputmethod/ExtractedText;->selectionStart:I

    .line 275
    iput v1, v2, Landroid/view/inputmethod/ExtractedText;->selectionEnd:I

    .line 276
    iput v3, v2, Landroid/view/inputmethod/ExtractedText;->startOffset:I

    .line 277
    iget p1, p1, Landroid/view/inputmethod/ExtractedTextRequest;->flags:I

    and-int/lit8 p1, p1, 0x1

    if-eqz p1, :cond_3

    .line 278
    new-instance p1, Landroid/text/SpannableString;

    invoke-direct {p1, p2}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    iput-object p1, v2, Landroid/view/inputmethod/ExtractedText;->text:Ljava/lang/CharSequence;

    goto :goto_0

    .line 280
    :cond_3
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v2, Landroid/view/inputmethod/ExtractedText;->text:Ljava/lang/CharSequence;

    .line 282
    :goto_0
    return-object v2
.end method

.method public getHandler()Landroid/os/Handler;
    .locals 2

    .line 561
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoInputConnection;->isPhysicalKeyboardPresent()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 562
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->getUiHandler()Landroid/os/Handler;

    move-result-object v0

    goto :goto_0

    .line 564
    :cond_0
    invoke-static {}, Lorg/mozilla/geckoview/GeckoInputConnection;->getBackgroundHandler()Landroid/os/Handler;

    move-result-object v0

    .line 566
    :goto_0
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mEditableClient:Lorg/mozilla/geckoview/SessionTextInput$EditableClient;

    invoke-interface {v1, v0}, Lorg/mozilla/geckoview/SessionTextInput$EditableClient;->setInputConnectionHandler(Landroid/os/Handler;)Landroid/os/Handler;

    move-result-object v0

    return-object v0
.end method

.method public getHandler(Landroid/os/Handler;)Landroid/os/Handler;
    .locals 1

    .line 571
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoInputConnection;->canReturnCustomHandler()Z

    move-result v0

    if-nez v0, :cond_0

    .line 572
    return-object p1

    .line 575
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoInputConnection;->getHandler()Landroid/os/Handler;

    move-result-object p1

    return-object p1
.end method

.method getInputDelegate()Lorg/mozilla/geckoview/GeckoSession$TextInputDelegate;
    .locals 1

    .line 292
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getTextInput()Lorg/mozilla/geckoview/SessionTextInput;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/geckoview/SessionTextInput;->getDelegate()Lorg/mozilla/geckoview/GeckoSession$TextInputDelegate;

    move-result-object v0

    return-object v0
.end method

.method public getView()Landroid/view/View;
    .locals 1

    .line 287
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mView:Landroid/view/View;

    return-object v0
.end method

.method public notifyIME(I)V
    .locals 1

    .line 853
    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 863
    :pswitch_0
    goto :goto_0

    .line 856
    :pswitch_1
    iget p1, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mBatchEditCount:I

    if-eqz p1, :cond_0

    .line 857
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "resetting with mBatchEditCount = "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mBatchEditCount:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "GeckoInputConnection"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 858
    const/4 p1, 0x0

    iput p1, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mBatchEditCount:I

    .line 876
    :cond_0
    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public declared-synchronized notifyIMEContext(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    monitor-enter p0

    .line 894
    :try_start_0
    iput p1, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mIMEState:I

    .line 895
    if-nez p4, :cond_0

    const-string p4, ""

    :cond_0
    iput-object p4, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mIMEActionHint:Ljava/lang/String;

    .line 898
    const/4 p1, 0x0

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mUpdateRequest:Landroid/view/inputmethod/ExtractedTextRequest;

    .line 899
    const-string p1, ""

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mCurrentInputMethod:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 900
    monitor-exit p0

    return-void

    .line 893
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized onCreateInputConnection(Landroid/view/inputmethod/EditorInfo;)Landroid/view/inputmethod/InputConnection;
    .locals 3

    monitor-enter p0

    .line 596
    :try_start_0
    iget v0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mIMEState:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    .line 597
    monitor-exit p0

    const/4 p1, 0x0

    return-object p1

    .line 600
    :cond_0
    :try_start_1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoInputConnection;->getView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 601
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    .line 602
    iget v2, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/16 v2, 0x1e0

    if-le v1, v2, :cond_1

    .line 605
    iget v1, p1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    const/high16 v2, 0x12000000

    or-int/2addr v1, v2

    iput v1, p1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    .line 608
    :cond_1
    iget v1, p1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    const/high16 v2, 0x1000000

    and-int/2addr v1, v2

    if-eqz v1, :cond_2

    const/4 v1, 0x1

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :goto_0
    iput-boolean v1, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mIsPrivateBrowsing:Z

    .line 620
    nop

    .line 621
    invoke-static {v0}, Lorg/mozilla/gecko/InputMethods;->getCurrentInputMethod(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mCurrentInputMethod:Ljava/lang/String;

    .line 626
    iget v0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mLastSelectionStart:I

    iput v0, p1, Landroid/view/inputmethod/EditorInfo;->initialSelStart:I

    .line 627
    iget v0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mLastSelectionEnd:I

    iput v0, p1, Landroid/view/inputmethod/EditorInfo;->initialSelEnd:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 628
    monitor-exit p0

    return-object p0

    .line 595
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public onDefaultKeyEvent(Landroid/view/KeyEvent;)V
    .locals 1

    .line 479
    new-instance v0, Lorg/mozilla/geckoview/GeckoInputConnection$8;

    invoke-direct {v0, p0, p1}, Lorg/mozilla/geckoview/GeckoInputConnection$8;-><init>(Lorg/mozilla/geckoview/GeckoInputConnection;Landroid/view/KeyEvent;)V

    invoke-static {v0}, Lorg/mozilla/gecko/util/ThreadUtils;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 486
    return-void
.end method

.method public onDiscardComposition()V
    .locals 2

    .line 360
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoInputConnection;->getView()Landroid/view/View;

    move-result-object v0

    .line 361
    if-nez v0, :cond_0

    .line 362
    return-void

    .line 368
    :cond_0
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lorg/mozilla/gecko/InputMethods;->getCurrentInputMethod(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lorg/mozilla/gecko/InputMethods;->needsRestartInput(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 369
    return-void

    .line 372
    :cond_1
    new-instance v1, Lorg/mozilla/geckoview/GeckoInputConnection$5;

    invoke-direct {v1, p0}, Lorg/mozilla/geckoview/GeckoInputConnection$5;-><init>(Lorg/mozilla/geckoview/GeckoInputConnection;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 381
    return-void
.end method

.method public onSelectionChange()V
    .locals 2

    .line 330
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoInputConnection;->getEditable()Landroid/text/Editable;

    move-result-object v0

    .line 331
    if-eqz v0, :cond_0

    .line 332
    invoke-static {v0}, Landroid/text/Selection;->getSelectionStart(Ljava/lang/CharSequence;)I

    move-result v1

    iput v1, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mLastSelectionStart:I

    .line 333
    invoke-static {v0}, Landroid/text/Selection;->getSelectionEnd(Ljava/lang/CharSequence;)I

    move-result v0

    iput v0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mLastSelectionEnd:I

    .line 334
    iget v0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mLastSelectionStart:I

    iget v1, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mLastSelectionEnd:I

    invoke-direct {p0, v0, v1}, Lorg/mozilla/geckoview/GeckoInputConnection;->notifySelectionChange(II)V

    .line 336
    :cond_0
    return-void
.end method

.method public onTextChange()V
    .locals 5

    .line 297
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoInputConnection;->getEditable()Landroid/text/Editable;

    move-result-object v0

    .line 298
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mUpdateRequest:Landroid/view/inputmethod/ExtractedTextRequest;

    if-eqz v1, :cond_2

    if-nez v0, :cond_0

    goto :goto_1

    .line 302
    :cond_0
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mUpdateRequest:Landroid/view/inputmethod/ExtractedTextRequest;

    .line 303
    new-instance v2, Landroid/view/inputmethod/ExtractedText;

    invoke-direct {v2}, Landroid/view/inputmethod/ExtractedText;-><init>()V

    .line 304
    const/4 v3, 0x0

    iput v3, v2, Landroid/view/inputmethod/ExtractedText;->flags:I

    .line 306
    const/4 v4, -0x1

    iput v4, v2, Landroid/view/inputmethod/ExtractedText;->partialStartOffset:I

    .line 307
    iput v4, v2, Landroid/view/inputmethod/ExtractedText;->partialEndOffset:I

    .line 308
    invoke-static {v0}, Landroid/text/Selection;->getSelectionStart(Ljava/lang/CharSequence;)I

    move-result v4

    iput v4, v2, Landroid/view/inputmethod/ExtractedText;->selectionStart:I

    .line 309
    invoke-static {v0}, Landroid/text/Selection;->getSelectionEnd(Ljava/lang/CharSequence;)I

    move-result v4

    iput v4, v2, Landroid/view/inputmethod/ExtractedText;->selectionEnd:I

    .line 310
    iput v3, v2, Landroid/view/inputmethod/ExtractedText;->startOffset:I

    .line 311
    iget v3, v1, Landroid/view/inputmethod/ExtractedTextRequest;->flags:I

    and-int/lit8 v3, v3, 0x1

    if-eqz v3, :cond_1

    .line 312
    new-instance v3, Landroid/text/SpannableString;

    invoke-direct {v3, v0}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    iput-object v3, v2, Landroid/view/inputmethod/ExtractedText;->text:Ljava/lang/CharSequence;

    goto :goto_0

    .line 314
    :cond_1
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v2, Landroid/view/inputmethod/ExtractedText;->text:Ljava/lang/CharSequence;

    .line 317
    :goto_0
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoInputConnection;->getView()Landroid/view/View;

    move-result-object v0

    new-instance v3, Lorg/mozilla/geckoview/GeckoInputConnection$3;

    invoke-direct {v3, p0, v1, v2}, Lorg/mozilla/geckoview/GeckoInputConnection$3;-><init>(Lorg/mozilla/geckoview/GeckoInputConnection;Landroid/view/inputmethod/ExtractedTextRequest;Landroid/view/inputmethod/ExtractedText;)V

    .line 318
    invoke-virtual {v0, v3}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 325
    return-void

    .line 299
    :cond_2
    :goto_1
    return-void
.end method

.method public performContextMenuAction(I)Z
    .locals 6

    .line 193
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoInputConnection;->getView()Landroid/view/View;

    move-result-object v0

    .line 194
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoInputConnection;->getEditable()Landroid/text/Editable;

    move-result-object v1

    .line 195
    const/4 v2, 0x0

    if-eqz v0, :cond_4

    if-nez v1, :cond_0

    goto :goto_2

    .line 198
    :cond_0
    invoke-static {v1}, Landroid/text/Selection;->getSelectionStart(Ljava/lang/CharSequence;)I

    move-result v3

    .line 199
    invoke-static {v1}, Landroid/text/Selection;->getSelectionEnd(Ljava/lang/CharSequence;)I

    move-result v4

    .line 201
    const/4 v5, 0x1

    packed-switch p1, :pswitch_data_0

    goto :goto_1

    .line 220
    :pswitch_0
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lorg/mozilla/gecko/Clipboard;->getText(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    .line 221
    if-eqz p1, :cond_3

    .line 222
    invoke-virtual {p0, p1, v5}, Lorg/mozilla/geckoview/GeckoInputConnection;->commitText(Ljava/lang/CharSequence;I)Z

    goto :goto_1

    .line 228
    :pswitch_1
    if-ne v3, v4, :cond_1

    .line 229
    const-string p1, ""

    goto :goto_0

    .line 232
    :cond_1
    nop

    .line 231
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 232
    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 233
    :goto_0
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-boolean v1, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mIsPrivateBrowsing:Z

    invoke-static {v0, p1, v1}, Lorg/mozilla/gecko/Clipboard;->setText(Landroid/content/Context;Ljava/lang/CharSequence;Z)Z

    goto :goto_1

    .line 207
    :pswitch_2
    if-ne v3, v4, :cond_2

    .line 209
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mIsPrivateBrowsing:Z

    invoke-static {p1, v1, v0}, Lorg/mozilla/gecko/Clipboard;->setText(Landroid/content/Context;Ljava/lang/CharSequence;Z)Z

    .line 210
    invoke-interface {v1}, Landroid/text/Editable;->clear()V

    goto :goto_1

    .line 212
    :cond_2
    nop

    .line 213
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    .line 214
    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-interface {v1, v0, v2}, Landroid/text/Editable;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v0

    iget-boolean v2, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mIsPrivateBrowsing:Z

    .line 212
    invoke-static {p1, v0, v2}, Lorg/mozilla/gecko/Clipboard;->setText(Landroid/content/Context;Ljava/lang/CharSequence;Z)Z

    .line 216
    invoke-interface {v1, v3, v4}, Landroid/text/Editable;->delete(II)Landroid/text/Editable;

    .line 218
    goto :goto_1

    .line 203
    :pswitch_3
    invoke-interface {v1}, Landroid/text/Editable;->length()I

    move-result p1

    invoke-virtual {p0, v2, p1}, Lorg/mozilla/geckoview/GeckoInputConnection;->setSelection(II)Z

    .line 204
    nop

    .line 236
    :cond_3
    :goto_1
    return v5

    .line 196
    :cond_4
    :goto_2
    return v2

    :pswitch_data_0
    .packed-switch 0x102001f
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method performDefaultKeyAction(Landroid/view/KeyEvent;)V
    .locals 2

    .line 796
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoInputConnection;->isMediaKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 797
    return-void

    .line 804
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoInputConnection;->getView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 805
    const-string v1, "audio"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    .line 806
    invoke-virtual {v0, p1}, Landroid/media/AudioManager;->dispatchMediaKeyEvent(Landroid/view/KeyEvent;)V

    .line 807
    return-void
.end method

.method public performEditorAction(I)Z
    .locals 2

    .line 241
    const/4 v0, 0x7

    if-ne p1, v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mIMEActionHint:Ljava/lang/String;

    const-string v1, "previous"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 244
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoInputConnection;->getView()Landroid/view/View;

    move-result-object p1

    new-instance v0, Lorg/mozilla/geckoview/GeckoInputConnection$2;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/GeckoInputConnection$2;-><init>(Lorg/mozilla/geckoview/GeckoInputConnection;)V

    .line 245
    invoke-virtual {p1, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 252
    const/4 p1, 0x1

    return p1

    .line 254
    :cond_0
    invoke-super {p0, p1}, Landroid/view/inputmethod/BaseInputConnection;->performEditorAction(I)Z

    move-result p1

    return p1
.end method

.method public requestCursorUpdates(I)Z
    .locals 2

    .line 462
    and-int/lit8 v0, p1, 0x1

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 463
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mEditableClient:Lorg/mozilla/geckoview/SessionTextInput$EditableClient;

    invoke-interface {v0, v1}, Lorg/mozilla/geckoview/SessionTextInput$EditableClient;->requestCursorUpdates(I)V

    .line 466
    :cond_0
    const/4 v0, 0x2

    and-int/2addr p1, v0

    if-eqz p1, :cond_1

    .line 467
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mEditableClient:Lorg/mozilla/geckoview/SessionTextInput$EditableClient;

    invoke-interface {p1, v0}, Lorg/mozilla/geckoview/SessionTextInput$EditableClient;->requestCursorUpdates(I)V

    goto :goto_0

    .line 469
    :cond_1
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mEditableClient:Lorg/mozilla/geckoview/SessionTextInput$EditableClient;

    const/4 v0, 0x3

    invoke-interface {p1, v0}, Lorg/mozilla/geckoview/SessionTextInput$EditableClient;->requestCursorUpdates(I)V

    .line 471
    :goto_0
    return v1
.end method

.method public sendKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 3

    .line 749
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    invoke-direct {p0, v0, p1}, Lorg/mozilla/geckoview/GeckoInputConnection;->translateKey(ILandroid/view/KeyEvent;)Landroid/view/KeyEvent;

    move-result-object v0

    .line 750
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mEditableClient:Lorg/mozilla/geckoview/SessionTextInput$EditableClient;

    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoInputConnection;->getView()Landroid/view/View;

    move-result-object v2

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    invoke-interface {v1, v2, p1, v0}, Lorg/mozilla/geckoview/SessionTextInput$EditableClient;->sendKeyEvent(Landroid/view/View;ILandroid/view/KeyEvent;)V

    .line 751
    const/4 p1, 0x0

    return p1
.end method

.method public setComposingText(Ljava/lang/CharSequence;I)Z
    .locals 4

    .line 650
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoInputConnection;->getEditable()Landroid/text/Editable;

    move-result-object v0

    .line 651
    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-nez v1, :cond_1

    const/4 v1, 0x1

    if-ne p2, v1, :cond_1

    .line 652
    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoInputConnection;->getComposingSpanStart(Landroid/text/Spannable;)I

    move-result v2

    .line 653
    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoInputConnection;->getComposingSpanEnd(Landroid/text/Spannable;)I

    move-result v3

    .line 654
    if-ltz v2, :cond_0

    if-gez v3, :cond_1

    .line 655
    :cond_0
    invoke-static {v0}, Landroid/text/Selection;->getSelectionStart(Ljava/lang/CharSequence;)I

    move-result v2

    .line 656
    invoke-static {v0}, Landroid/text/Selection;->getSelectionEnd(Ljava/lang/CharSequence;)I

    move-result v0

    .line 657
    if-ne v2, v0, :cond_1

    .line 668
    return v1

    .line 673
    :cond_1
    invoke-super {p0, p1, p2}, Landroid/view/inputmethod/BaseInputConnection;->setComposingText(Ljava/lang/CharSequence;I)Z

    move-result p1

    return p1
.end method

.method public setSelection(II)Z
    .locals 0

    .line 738
    if-ltz p1, :cond_1

    if-gez p2, :cond_0

    goto :goto_0

    .line 744
    :cond_0
    invoke-super {p0, p1, p2}, Landroid/view/inputmethod/BaseInputConnection;->setSelection(II)Z

    move-result p1

    return p1

    .line 742
    :cond_1
    :goto_0
    const/4 p1, 0x1

    return p1
.end method

.method public updateCompositionRects([Landroid/graphics/RectF;Landroid/graphics/RectF;)V
    .locals 8

    .line 385
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoInputConnection;->getView()Landroid/view/View;

    move-result-object v6

    .line 386
    if-nez v6, :cond_0

    .line 387
    return-void

    .line 390
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoInputConnection;->getEditable()Landroid/text/Editable;

    move-result-object v0

    .line 391
    if-nez v0, :cond_1

    .line 392
    return-void

    .line 395
    :cond_1
    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoInputConnection;->getComposingSpanStart(Landroid/text/Spannable;)I

    move-result v1

    .line 396
    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoInputConnection;->getComposingSpanEnd(Landroid/text/Spannable;)I

    move-result v2

    .line 397
    if-ltz v1, :cond_3

    if-gez v2, :cond_2

    goto :goto_0

    .line 404
    :cond_2
    invoke-interface {v0, v1, v2}, Landroid/text/Editable;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v5

    .line 406
    new-instance v7, Lorg/mozilla/geckoview/GeckoInputConnection$6;

    move-object v0, v7

    move-object v1, p0

    move-object v2, v6

    move-object v3, p1

    move-object v4, p2

    invoke-direct/range {v0 .. v5}, Lorg/mozilla/geckoview/GeckoInputConnection$6;-><init>(Lorg/mozilla/geckoview/GeckoInputConnection;Landroid/view/View;[Landroid/graphics/RectF;Landroid/graphics/RectF;Ljava/lang/CharSequence;)V

    invoke-virtual {v6, v7}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 413
    return-void

    .line 401
    :cond_3
    :goto_0
    return-void
.end method

.method updateCompositionRectsOnUi(Landroid/view/View;[Landroid/graphics/RectF;Landroid/graphics/RectF;Ljava/lang/CharSequence;)V
    .locals 8

    .line 417
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mCursorAnchorInfoBuilder:Landroid/view/inputmethod/CursorAnchorInfo$Builder;

    if-nez p1, :cond_0

    .line 418
    new-instance p1, Landroid/view/inputmethod/CursorAnchorInfo$Builder;

    invoke-direct {p1}, Landroid/view/inputmethod/CursorAnchorInfo$Builder;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mCursorAnchorInfoBuilder:Landroid/view/inputmethod/CursorAnchorInfo$Builder;

    .line 420
    :cond_0
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mCursorAnchorInfoBuilder:Landroid/view/inputmethod/CursorAnchorInfo$Builder;

    invoke-virtual {p1}, Landroid/view/inputmethod/CursorAnchorInfo$Builder;->reset()V

    .line 422
    new-instance p1, Landroid/graphics/Matrix;

    invoke-direct {p1}, Landroid/graphics/Matrix;-><init>()V

    .line 423
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoSession;->getClientToScreenOffsetMatrix(Landroid/graphics/Matrix;)V

    .line 424
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mCursorAnchorInfoBuilder:Landroid/view/inputmethod/CursorAnchorInfo$Builder;

    invoke-virtual {v0, p1}, Landroid/view/inputmethod/CursorAnchorInfo$Builder;->setMatrix(Landroid/graphics/Matrix;)Landroid/view/inputmethod/CursorAnchorInfo$Builder;

    .line 426
    const/4 p1, 0x0

    move v7, p1

    :goto_0
    array-length v0, p2

    if-ge v7, v0, :cond_1

    .line 427
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mCursorAnchorInfoBuilder:Landroid/view/inputmethod/CursorAnchorInfo$Builder;

    aget-object v1, p2, v7

    iget v2, v1, Landroid/graphics/RectF;->left:F

    aget-object v1, p2, v7

    iget v3, v1, Landroid/graphics/RectF;->top:F

    aget-object v1, p2, v7

    iget v4, v1, Landroid/graphics/RectF;->right:F

    aget-object v1, p2, v7

    iget v5, v1, Landroid/graphics/RectF;->bottom:F

    const/4 v6, 0x1

    move v1, v7

    invoke-virtual/range {v0 .. v6}, Landroid/view/inputmethod/CursorAnchorInfo$Builder;->addCharacterBounds(IFFFFI)Landroid/view/inputmethod/CursorAnchorInfo$Builder;

    .line 426
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 436
    :cond_1
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mCursorAnchorInfoBuilder:Landroid/view/inputmethod/CursorAnchorInfo$Builder;

    invoke-virtual {p2, p1, p4}, Landroid/view/inputmethod/CursorAnchorInfo$Builder;->setComposingText(ILjava/lang/CharSequence;)Landroid/view/inputmethod/CursorAnchorInfo$Builder;

    .line 438
    invoke-virtual {p3}, Landroid/graphics/RectF;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_2

    .line 440
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mCursorAnchorInfoBuilder:Landroid/view/inputmethod/CursorAnchorInfo$Builder;

    iget v1, p3, Landroid/graphics/RectF;->left:F

    iget v2, p3, Landroid/graphics/RectF;->top:F

    iget v3, p3, Landroid/graphics/RectF;->bottom:F

    iget v4, p3, Landroid/graphics/RectF;->bottom:F

    const/4 v5, 0x1

    invoke-virtual/range {v0 .. v5}, Landroid/view/inputmethod/CursorAnchorInfo$Builder;->setInsertionMarkerLocation(FFFFI)Landroid/view/inputmethod/CursorAnchorInfo$Builder;

    .line 448
    :cond_2
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoInputConnection;->mCursorAnchorInfoBuilder:Landroid/view/inputmethod/CursorAnchorInfo$Builder;

    invoke-virtual {p1}, Landroid/view/inputmethod/CursorAnchorInfo$Builder;->build()Landroid/view/inputmethod/CursorAnchorInfo;

    move-result-object p1

    .line 449
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoInputConnection;->getView()Landroid/view/View;

    move-result-object p2

    new-instance p3, Lorg/mozilla/geckoview/GeckoInputConnection$7;

    invoke-direct {p3, p0, p1}, Lorg/mozilla/geckoview/GeckoInputConnection$7;-><init>(Lorg/mozilla/geckoview/GeckoInputConnection;Landroid/view/inputmethod/CursorAnchorInfo;)V

    .line 450
    invoke-virtual {p2, p3}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 457
    return-void
.end method
