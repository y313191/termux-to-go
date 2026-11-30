.class public final Lcom/termux/view/TerminalView;
.super Landroid/view/View;
.source "TerminalView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/termux/view/TerminalView$TerminalCursorBlinkerRunnable;
    }
.end annotation


# static fields
.field public static final KEY_EVENT_SOURCE_SOFT_KEYBOARD:I = 0x0

.field public static final KEY_EVENT_SOURCE_VIRTUAL_KEYBOARD:I = -0x1

.field private static final LOG_TAG:Ljava/lang/String; = "TerminalView"

.field public static final TERMINAL_CURSOR_BLINK_RATE_MAX:I = 0x7d0

.field public static final TERMINAL_CURSOR_BLINK_RATE_MIN:I = 0x64

.field private static TERMINAL_VIEW_KEY_LOGGING_ENABLED:Z


# instance fields
.field private final mAccessibilityEnabled:Z

.field private mAutoFillHints:[Ljava/lang/String;

.field private mAutoFillImportance:I

.field private mAutoFillType:I

.field public mClient:Lcom/termux/view/TerminalViewClient;

.field mCombiningAccent:I

.field private mCursorInvisibleIgnoreOnce:Z

.field mDefaultSelectors:[I

.field public mEmulator:Lcom/termux/terminal/TerminalEmulator;

.field final mGestureRecognizer:Lcom/termux/view/GestureAndScaleRecognizer;

.field private mMouseScrollStartX:I

.field private mMouseScrollStartY:I

.field private mMouseStartDownTime:J

.field public mRenderer:Lcom/termux/view/TerminalRenderer;

.field mScaleFactor:F

.field mScrollRemainder:F

.field final mScroller:Landroid/widget/Scroller;

.field private final mShowFloatingToolbar:Ljava/lang/Runnable;

.field public mTermSession:Lcom/termux/terminal/TerminalSession;

.field private mTerminalCursorBlinkerHandler:Landroid/os/Handler;

.field private mTerminalCursorBlinkerRate:I

.field private mTerminalCursorBlinkerRunnable:Lcom/termux/view/TerminalView$TerminalCursorBlinkerRunnable;

.field private mTextSelectionCursorController:Lcom/termux/view/textselection/TextSelectionCursorController;

.field mTopRow:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 49
    const/4 v0, 0x0

    sput-boolean v0, Lcom/termux/view/TerminalView;->TERMINAL_VIEW_KEY_LOGGING_ENABLED:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attributes"    # Landroid/util/AttributeSet;

    .line 137
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 71
    const/4 v0, -0x1

    filled-new-array {v0, v0, v0, v0}, [I

    move-result-object v1

    iput-object v1, p0, Lcom/termux/view/TerminalView;->mDefaultSelectors:[I

    .line 73
    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, p0, Lcom/termux/view/TerminalView;->mScaleFactor:F

    .line 77
    iput v0, p0, Lcom/termux/view/TerminalView;->mMouseScrollStartX:I

    iput v0, p0, Lcom/termux/view/TerminalView;->mMouseScrollStartY:I

    .line 79
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/termux/view/TerminalView;->mMouseStartDownTime:J

    .line 100
    const/4 v0, 0x0

    iput v0, p0, Lcom/termux/view/TerminalView;->mAutoFillType:I

    .line 114
    const/4 v1, 0x2

    iput v1, p0, Lcom/termux/view/TerminalView;->mAutoFillImportance:I

    .line 124
    new-array v0, v0, [Ljava/lang/String;

    iput-object v0, p0, Lcom/termux/view/TerminalView;->mAutoFillHints:[Ljava/lang/String;

    .line 1481
    new-instance v0, Lcom/termux/view/TerminalView$3;

    invoke-direct {v0, p0}, Lcom/termux/view/TerminalView$3;-><init>(Lcom/termux/view/TerminalView;)V

    iput-object v0, p0, Lcom/termux/view/TerminalView;->mShowFloatingToolbar:Ljava/lang/Runnable;

    .line 138
    new-instance v0, Lcom/termux/view/GestureAndScaleRecognizer;

    new-instance v1, Lcom/termux/view/TerminalView$1;

    invoke-direct {v1, p0}, Lcom/termux/view/TerminalView$1;-><init>(Lcom/termux/view/TerminalView;)V

    invoke-direct {v0, p1, v1}, Lcom/termux/view/GestureAndScaleRecognizer;-><init>(Landroid/content/Context;Lcom/termux/view/GestureAndScaleRecognizer$Listener;)V

    iput-object v0, p0, Lcom/termux/view/TerminalView;->mGestureRecognizer:Lcom/termux/view/GestureAndScaleRecognizer;

    .line 259
    new-instance v0, Landroid/widget/Scroller;

    invoke-direct {v0, p1}, Landroid/widget/Scroller;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/termux/view/TerminalView;->mScroller:Landroid/widget/Scroller;

    .line 260
    const-string v0, "accessibility"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/accessibility/AccessibilityManager;

    .line 261
    .local v0, "am":Landroid/view/accessibility/AccessibilityManager;
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z

    move-result v1

    iput-boolean v1, p0, Lcom/termux/view/TerminalView;->mAccessibilityEnabled:Z

    .line 262
    return-void
.end method

.method static synthetic access$000()Z
    .locals 1

    .line 46
    sget-boolean v0, Lcom/termux/view/TerminalView;->TERMINAL_VIEW_KEY_LOGGING_ENABLED:Z

    return v0
.end method

.method static synthetic access$100(Lcom/termux/view/TerminalView;)Landroid/os/Handler;
    .locals 1
    .param p0, "x0"    # Lcom/termux/view/TerminalView;

    .line 46
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mTerminalCursorBlinkerHandler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$200(Lcom/termux/view/TerminalView;)Landroid/view/ActionMode;
    .locals 1
    .param p0, "x0"    # Lcom/termux/view/TerminalView;

    .line 46
    invoke-direct {p0}, Lcom/termux/view/TerminalView;->getTextSelectionActionMode()Landroid/view/ActionMode;

    move-result-object v0

    return-object v0
.end method

.method private decrementYTextSelectionCursors(I)V
    .locals 1
    .param p1, "decrement"    # I

    .line 1448
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mTextSelectionCursorController:Lcom/termux/view/textselection/TextSelectionCursorController;

    if-eqz v0, :cond_0

    .line 1449
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mTextSelectionCursorController:Lcom/termux/view/textselection/TextSelectionCursorController;

    invoke-virtual {v0, p1}, Lcom/termux/view/textselection/TextSelectionCursorController;->decrementYTextSelectionCursors(I)V

    .line 1451
    :cond_0
    return-void
.end method

.method private getText()Ljava/lang/CharSequence;
    .locals 5

    .line 1044
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mEmulator:Lcom/termux/terminal/TerminalEmulator;

    invoke-virtual {v0}, Lcom/termux/terminal/TerminalEmulator;->getScreen()Lcom/termux/terminal/TerminalBuffer;

    move-result-object v0

    iget v1, p0, Lcom/termux/view/TerminalView;->mTopRow:I

    iget-object v2, p0, Lcom/termux/view/TerminalView;->mEmulator:Lcom/termux/terminal/TerminalEmulator;

    iget v2, v2, Lcom/termux/terminal/TerminalEmulator;->mColumns:I

    iget v3, p0, Lcom/termux/view/TerminalView;->mTopRow:I

    iget-object v4, p0, Lcom/termux/view/TerminalView;->mEmulator:Lcom/termux/terminal/TerminalEmulator;

    iget v4, v4, Lcom/termux/terminal/TerminalEmulator;->mRows:I

    add-int/2addr v3, v4

    const/4 v4, 0x0

    invoke-virtual {v0, v4, v1, v2, v3}, Lcom/termux/terminal/TerminalBuffer;->getSelectedText(IIII)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private getTextSelectionActionMode()Landroid/view/ActionMode;
    .locals 1

    .line 1422
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mTextSelectionCursorController:Lcom/termux/view/textselection/TextSelectionCursorController;

    if-eqz v0, :cond_0

    .line 1423
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mTextSelectionCursorController:Lcom/termux/view/textselection/TextSelectionCursorController;

    invoke-virtual {v0}, Lcom/termux/view/textselection/TextSelectionCursorController;->getActionMode()Landroid/view/ActionMode;

    move-result-object v0

    return-object v0

    .line 1425
    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method private hideTextSelectionCursors()Z
    .locals 1

    .line 1386
    invoke-virtual {p0}, Lcom/termux/view/TerminalView;->getTextSelectionCursorController()Lcom/termux/view/textselection/TextSelectionCursorController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/termux/view/textselection/TextSelectionCursorController;->hide()Z

    move-result v0

    return v0
.end method

.method private renderTextSelection()V
    .locals 1

    .line 1390
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mTextSelectionCursorController:Lcom/termux/view/textselection/TextSelectionCursorController;

    if-eqz v0, :cond_0

    .line 1391
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mTextSelectionCursorController:Lcom/termux/view/textselection/TextSelectionCursorController;

    invoke-virtual {v0}, Lcom/termux/view/textselection/TextSelectionCursorController;->render()V

    .line 1392
    :cond_0
    return-void
.end method

.method private declared-synchronized resetAutoFill()V
    .locals 2

    monitor-enter p0

    .line 1123
    const/4 v0, 0x0

    :try_start_0
    iput v0, p0, Lcom/termux/view/TerminalView;->mAutoFillType:I

    .line 1124
    const/4 v1, 0x2

    iput v1, p0, Lcom/termux/view/TerminalView;->mAutoFillImportance:I

    .line 1125
    new-array v0, v0, [Ljava/lang/String;

    iput-object v0, p0, Lcom/termux/view/TerminalView;->mAutoFillHints:[Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1126
    monitor-exit p0

    return-void

    .line 1122
    .end local p0    # "this":Lcom/termux/view/TerminalView;
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method private showFloatingToolbar()V
    .locals 4

    .line 1493
    invoke-direct {p0}, Lcom/termux/view/TerminalView;->getTextSelectionActionMode()Landroid/view/ActionMode;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1494
    invoke-static {}, Landroid/view/ViewConfiguration;->getDoubleTapTimeout()I

    move-result v0

    .line 1495
    .local v0, "delay":I
    iget-object v1, p0, Lcom/termux/view/TerminalView;->mShowFloatingToolbar:Ljava/lang/Runnable;

    int-to-long v2, v0

    invoke-virtual {p0, v1, v2, v3}, Lcom/termux/view/TerminalView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1497
    .end local v0    # "delay":I
    :cond_0
    return-void
.end method

.method private showTextSelectionCursors(Landroid/view/MotionEvent;)V
    .locals 1
    .param p1, "event"    # Landroid/view/MotionEvent;

    .line 1382
    invoke-virtual {p0}, Lcom/termux/view/TerminalView;->getTextSelectionCursorController()Lcom/termux/view/textselection/TextSelectionCursorController;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/termux/view/textselection/TextSelectionCursorController;->show(Landroid/view/MotionEvent;)V

    .line 1383
    return-void
.end method

.method private stopTerminalCursorBlinker()V
    .locals 3

    .line 1320
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mTerminalCursorBlinkerHandler:Landroid/os/Handler;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/termux/view/TerminalView;->mTerminalCursorBlinkerRunnable:Lcom/termux/view/TerminalView$TerminalCursorBlinkerRunnable;

    if-eqz v0, :cond_1

    .line 1321
    sget-boolean v0, Lcom/termux/view/TerminalView;->TERMINAL_VIEW_KEY_LOGGING_ENABLED:Z

    if-eqz v0, :cond_0

    .line 1322
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mClient:Lcom/termux/view/TerminalViewClient;

    const-string v1, "TerminalView"

    const-string v2, "Stopping cursor blinker"

    invoke-interface {v0, v1, v2}, Lcom/termux/view/TerminalViewClient;->logVerbose(Ljava/lang/String;Ljava/lang/String;)V

    .line 1323
    :cond_0
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mTerminalCursorBlinkerHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/termux/view/TerminalView;->mTerminalCursorBlinkerRunnable:Lcom/termux/view/TerminalView$TerminalCursorBlinkerRunnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1325
    :cond_1
    return-void
.end method


# virtual methods
.method public attachSession(Lcom/termux/terminal/TerminalSession;)Z
    .locals 2
    .param p1, "session"    # Lcom/termux/terminal/TerminalSession;

    .line 291
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mTermSession:Lcom/termux/terminal/TerminalSession;

    const/4 v1, 0x0

    if-ne p1, v0, :cond_0

    return v1

    .line 293
    :cond_0
    iput-object p1, p0, Lcom/termux/view/TerminalView;->mTermSession:Lcom/termux/terminal/TerminalSession;

    .line 294
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/termux/view/TerminalView;->mEmulator:Lcom/termux/terminal/TerminalEmulator;

    .line 295
    iput v1, p0, Lcom/termux/view/TerminalView;->mCombiningAccent:I

    .line 298
    invoke-virtual {p0, v1, v1}, Lcom/termux/view/TerminalView;->setTopRow(IZ)V

    .line 300
    invoke-virtual {p0}, Lcom/termux/view/TerminalView;->updateSize()V

    .line 303
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/termux/view/TerminalView;->setVerticalScrollBarEnabled(Z)V

    .line 305
    return v0
.end method

.method public autofill(Landroid/view/autofill/AutofillValue;)V
    .locals 2
    .param p1, "value"    # Landroid/view/autofill/AutofillValue;

    .line 1089
    invoke-virtual {p1}, Landroid/view/autofill/AutofillValue;->isText()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1090
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mTermSession:Lcom/termux/terminal/TerminalSession;

    invoke-virtual {p1}, Landroid/view/autofill/AutofillValue;->getTextValue()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/termux/terminal/TerminalSession;->write(Ljava/lang/String;)V

    .line 1093
    :cond_0
    invoke-direct {p0}, Lcom/termux/view/TerminalView;->resetAutoFill()V

    .line 1094
    return-void
.end method

.method public declared-synchronized cancelRequestAutoFill()V
    .locals 4

    monitor-enter p0

    .line 1187
    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 v1, 0x1a

    if-ge v0, v1, :cond_0

    monitor-exit p0

    return-void

    .line 1188
    :cond_0
    :try_start_1
    iget v0, p0, Lcom/termux/view/TerminalView;->mAutoFillType:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v0, :cond_1

    monitor-exit p0

    return-void

    .line 1191
    :cond_1
    :try_start_2
    invoke-virtual {p0}, Lcom/termux/view/TerminalView;->getAutoFillManagerService()Landroid/view/autofill/AutofillManager;

    move-result-object v0

    .line 1192
    .local v0, "autofillManager":Landroid/view/autofill/AutofillManager;
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/view/autofill/AutofillManager;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1193
    invoke-direct {p0}, Lcom/termux/view/TerminalView;->resetAutoFill()V

    .line 1194
    invoke-virtual {v0}, Landroid/view/autofill/AutofillManager;->cancel()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1198
    .end local v0    # "autofillManager":Landroid/view/autofill/AutofillManager;
    .end local p0    # "this":Lcom/termux/view/TerminalView;
    :cond_2
    goto :goto_0

    .line 1196
    :catch_0
    move-exception v0

    .line 1197
    .local v0, "e":Ljava/lang/Exception;
    :try_start_3
    iget-object v1, p0, Lcom/termux/view/TerminalView;->mClient:Lcom/termux/view/TerminalViewClient;

    const-string v2, "TerminalView"

    const-string v3, "Failed to cancel Autofill request"

    invoke-interface {v1, v2, v3, v0}, Lcom/termux/view/TerminalViewClient;->logStackTraceWithMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Exception;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 1199
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_0
    monitor-exit p0

    return-void

    .line 1186
    :catchall_0
    move-exception v0

    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw v0
.end method

.method protected computeVerticalScrollExtent()I
    .locals 1

    .line 447
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mEmulator:Lcom/termux/terminal/TerminalEmulator;

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mEmulator:Lcom/termux/terminal/TerminalEmulator;

    iget v0, v0, Lcom/termux/terminal/TerminalEmulator;->mRows:I

    :goto_0
    return v0
.end method

.method protected computeVerticalScrollOffset()I
    .locals 2

    .line 452
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mEmulator:Lcom/termux/terminal/TerminalEmulator;

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mEmulator:Lcom/termux/terminal/TerminalEmulator;

    invoke-virtual {v0}, Lcom/termux/terminal/TerminalEmulator;->getScreen()Lcom/termux/terminal/TerminalBuffer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/termux/terminal/TerminalBuffer;->getActiveRows()I

    move-result v0

    iget v1, p0, Lcom/termux/view/TerminalView;->mTopRow:I

    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/termux/view/TerminalView;->mEmulator:Lcom/termux/terminal/TerminalEmulator;

    iget v1, v1, Lcom/termux/terminal/TerminalEmulator;->mRows:I

    sub-int/2addr v0, v1

    :goto_0
    return v0
.end method

.method protected computeVerticalScrollRange()I
    .locals 1

    .line 442
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mEmulator:Lcom/termux/terminal/TerminalEmulator;

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mEmulator:Lcom/termux/terminal/TerminalEmulator;

    invoke-virtual {v0}, Lcom/termux/terminal/TerminalEmulator;->getScreen()Lcom/termux/terminal/TerminalBuffer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/termux/terminal/TerminalBuffer;->getActiveRows()I

    move-result v0

    :goto_0
    return v0
.end method

.method doScroll(Landroid/view/MotionEvent;I)V
    .locals 8
    .param p1, "event"    # Landroid/view/MotionEvent;
    .param p2, "rowsDown"    # I

    .line 576
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-gez p2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 577
    .local v2, "up":Z
    :goto_0
    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result v3

    .line 578
    .local v3, "amount":I
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_1
    if-ge v4, v3, :cond_7

    .line 579
    iget-object v5, p0, Lcom/termux/view/TerminalView;->mEmulator:Lcom/termux/terminal/TerminalEmulator;

    invoke-virtual {v5}, Lcom/termux/terminal/TerminalEmulator;->isMouseTrackingActive()Z

    move-result v5

    if-eqz v5, :cond_2

    .line 580
    if-eqz v2, :cond_1

    const/16 v5, 0x40

    goto :goto_2

    :cond_1
    const/16 v5, 0x41

    :goto_2
    invoke-virtual {p0, p1, v5, v1}, Lcom/termux/view/TerminalView;->sendMouseEventCode(Landroid/view/MotionEvent;IZ)V

    goto :goto_5

    .line 581
    :cond_2
    iget-object v5, p0, Lcom/termux/view/TerminalView;->mEmulator:Lcom/termux/terminal/TerminalEmulator;

    invoke-virtual {v5}, Lcom/termux/terminal/TerminalEmulator;->isAlternateBufferActive()Z

    move-result v5

    if-eqz v5, :cond_4

    .line 584
    if-eqz v2, :cond_3

    const/16 v5, 0x13

    goto :goto_3

    :cond_3
    const/16 v5, 0x14

    :goto_3
    invoke-virtual {p0, v5, v0}, Lcom/termux/view/TerminalView;->handleKeyCode(II)Z

    goto :goto_5

    .line 586
    :cond_4
    iget-object v5, p0, Lcom/termux/view/TerminalView;->mEmulator:Lcom/termux/terminal/TerminalEmulator;

    invoke-virtual {v5}, Lcom/termux/terminal/TerminalEmulator;->getScreen()Lcom/termux/terminal/TerminalBuffer;

    move-result-object v5

    invoke-virtual {v5}, Lcom/termux/terminal/TerminalBuffer;->getActiveTranscriptRows()I

    move-result v5

    neg-int v5, v5

    iget v6, p0, Lcom/termux/view/TerminalView;->mTopRow:I

    if-eqz v2, :cond_5

    const/4 v7, -0x1

    goto :goto_4

    :cond_5
    const/4 v7, 0x1

    :goto_4
    add-int/2addr v6, v7

    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    move-result v5

    invoke-static {v0, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-virtual {p0, v5}, Lcom/termux/view/TerminalView;->setTopRow(I)V

    .line 587
    invoke-virtual {p0}, Lcom/termux/view/TerminalView;->awakenScrollBars()Z

    move-result v5

    if-nez v5, :cond_6

    invoke-virtual {p0}, Lcom/termux/view/TerminalView;->invalidate()V

    .line 578
    :cond_6
    :goto_5
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 590
    .end local v4    # "i":I
    :cond_7
    return-void
.end method

.method public getAutoFillManagerService()Landroid/view/autofill/AutofillManager;
    .locals 5

    .line 1129
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    const/4 v2, 0x0

    if-ge v0, v1, :cond_0

    return-object v2

    .line 1132
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lcom/termux/view/TerminalView;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 1133
    .local v0, "context":Landroid/content/Context;
    if-nez v0, :cond_1

    return-object v2

    .line 1134
    :cond_1
    const-class v1, Landroid/view/autofill/AutofillManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/autofill/AutofillManager;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    .line 1135
    .end local v0    # "context":Landroid/content/Context;
    :catch_0
    move-exception v0

    .line 1136
    .local v0, "e":Ljava/lang/Exception;
    iget-object v1, p0, Lcom/termux/view/TerminalView;->mClient:Lcom/termux/view/TerminalViewClient;

    const-string v3, "TerminalView"

    const-string v4, "Failed to get AutofillManager service"

    invoke-interface {v1, v3, v4, v0}, Lcom/termux/view/TerminalViewClient;->logStackTraceWithMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Exception;)V

    .line 1137
    return-object v2
.end method

.method public getAutofillHints()[Ljava/lang/String;
    .locals 1

    .line 1105
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mAutoFillHints:[Ljava/lang/String;

    return-object v0
.end method

.method public getAutofillType()I
    .locals 1

    .line 1099
    iget v0, p0, Lcom/termux/view/TerminalView;->mAutoFillType:I

    return v0
.end method

.method public getAutofillValue()Landroid/view/autofill/AutofillValue;
    .locals 1

    .line 1111
    const-string v0, ""

    invoke-static {v0}, Landroid/view/autofill/AutofillValue;->forText(Ljava/lang/CharSequence;)Landroid/view/autofill/AutofillValue;

    move-result-object v0

    return-object v0
.end method

.method public getColumnAndRow(Landroid/view/MotionEvent;Z)[I
    .locals 3
    .param p1, "event"    # Landroid/view/MotionEvent;
    .param p2, "relativeToScroll"    # Z

    .line 548
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget-object v1, p0, Lcom/termux/view/TerminalView;->mRenderer:Lcom/termux/view/TerminalRenderer;

    iget v1, v1, Lcom/termux/view/TerminalRenderer;->mFontWidth:F

    div-float/2addr v0, v1

    float-to-int v0, v0

    .line 549
    .local v0, "column":I
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    iget-object v2, p0, Lcom/termux/view/TerminalView;->mRenderer:Lcom/termux/view/TerminalRenderer;

    iget v2, v2, Lcom/termux/view/TerminalRenderer;->mFontLineSpacingAndAscent:I

    int-to-float v2, v2

    sub-float/2addr v1, v2

    iget-object v2, p0, Lcom/termux/view/TerminalView;->mRenderer:Lcom/termux/view/TerminalRenderer;

    iget v2, v2, Lcom/termux/view/TerminalRenderer;->mFontLineSpacing:I

    int-to-float v2, v2

    div-float/2addr v1, v2

    float-to-int v1, v1

    .line 550
    .local v1, "row":I
    if-eqz p2, :cond_0

    .line 551
    iget v2, p0, Lcom/termux/view/TerminalView;->mTopRow:I

    add-int/2addr v1, v2

    .line 553
    :cond_0
    filled-new-array {v0, v1}, [I

    move-result-object v2

    return-object v2
.end method

.method public getCurrentSession()Lcom/termux/terminal/TerminalSession;
    .locals 1

    .line 1040
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mTermSession:Lcom/termux/terminal/TerminalSession;

    return-object v0
.end method

.method public getCursorX(F)I
    .locals 1
    .param p1, "x"    # F

    .line 1048
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mRenderer:Lcom/termux/view/TerminalRenderer;

    iget v0, v0, Lcom/termux/view/TerminalRenderer;->mFontWidth:F

    div-float v0, p1, v0

    float-to-int v0, v0

    return v0
.end method

.method public getCursorY(F)I
    .locals 2
    .param p1, "y"    # F

    .line 1052
    const/high16 v0, 0x42200000    # 40.0f

    sub-float v0, p1, v0

    iget-object v1, p0, Lcom/termux/view/TerminalView;->mRenderer:Lcom/termux/view/TerminalRenderer;

    iget v1, v1, Lcom/termux/view/TerminalRenderer;->mFontLineSpacing:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    iget v1, p0, Lcom/termux/view/TerminalView;->mTopRow:I

    int-to-float v1, v1

    add-float/2addr v0, v1

    float-to-int v0, v0

    return v0
.end method

.method public getImportantForAutofill()I
    .locals 1

    .line 1117
    iget v0, p0, Lcom/termux/view/TerminalView;->mAutoFillImportance:I

    return v0
.end method

.method public getPointX(I)I
    .locals 2
    .param p1, "cx"    # I

    .line 1056
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mEmulator:Lcom/termux/terminal/TerminalEmulator;

    iget v0, v0, Lcom/termux/terminal/TerminalEmulator;->mColumns:I

    if-le p1, v0, :cond_0

    .line 1057
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mEmulator:Lcom/termux/terminal/TerminalEmulator;

    iget p1, v0, Lcom/termux/terminal/TerminalEmulator;->mColumns:I

    .line 1059
    :cond_0
    int-to-float v0, p1

    iget-object v1, p0, Lcom/termux/view/TerminalView;->mRenderer:Lcom/termux/view/TerminalRenderer;

    iget v1, v1, Lcom/termux/view/TerminalRenderer;->mFontWidth:F

    mul-float v0, v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method public getPointY(I)I
    .locals 2
    .param p1, "cy"    # I

    .line 1063
    iget v0, p0, Lcom/termux/view/TerminalView;->mTopRow:I

    sub-int v0, p1, v0

    iget-object v1, p0, Lcom/termux/view/TerminalView;->mRenderer:Lcom/termux/view/TerminalRenderer;

    iget v1, v1, Lcom/termux/view/TerminalRenderer;->mFontLineSpacing:I

    mul-int v0, v0, v1

    int-to-float v0, v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method public getSelectedText()Ljava/lang/String;
    .locals 1

    .line 1404
    invoke-virtual {p0}, Lcom/termux/view/TerminalView;->isSelectingText()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/termux/view/TerminalView;->mTextSelectionCursorController:Lcom/termux/view/textselection/TextSelectionCursorController;

    if-eqz v0, :cond_0

    .line 1405
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mTextSelectionCursorController:Lcom/termux/view/textselection/TextSelectionCursorController;

    invoke-virtual {v0}, Lcom/termux/view/textselection/TextSelectionCursorController;->getSelectedText()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1407
    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getStoredSelectedText()Ljava/lang/String;
    .locals 1

    .line 1413
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mTextSelectionCursorController:Lcom/termux/view/textselection/TextSelectionCursorController;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/termux/view/TerminalView;->mTextSelectionCursorController:Lcom/termux/view/textselection/TextSelectionCursorController;

    invoke-virtual {v0}, Lcom/termux/view/textselection/TextSelectionCursorController;->getStoredSelectedText()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method getTextSelectionCursorController()Lcom/termux/view/textselection/TextSelectionCursorController;
    .locals 2

    .line 1369
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mTextSelectionCursorController:Lcom/termux/view/textselection/TextSelectionCursorController;

    if-nez v0, :cond_0

    .line 1370
    new-instance v0, Lcom/termux/view/textselection/TextSelectionCursorController;

    invoke-direct {v0, p0}, Lcom/termux/view/textselection/TextSelectionCursorController;-><init>(Lcom/termux/view/TerminalView;)V

    iput-object v0, p0, Lcom/termux/view/TerminalView;->mTextSelectionCursorController:Lcom/termux/view/textselection/TextSelectionCursorController;

    .line 1372
    invoke-virtual {p0}, Lcom/termux/view/TerminalView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    .line 1373
    .local v0, "observer":Landroid/view/ViewTreeObserver;
    if-eqz v0, :cond_0

    .line 1374
    iget-object v1, p0, Lcom/termux/view/TerminalView;->mTextSelectionCursorController:Lcom/termux/view/textselection/TextSelectionCursorController;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnTouchModeChangeListener(Landroid/view/ViewTreeObserver$OnTouchModeChangeListener;)V

    .line 1378
    .end local v0    # "observer":Landroid/view/ViewTreeObserver;
    :cond_0
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mTextSelectionCursorController:Lcom/termux/view/textselection/TextSelectionCursorController;

    return-object v0
.end method

.method public getTopRow()I
    .locals 1

    .line 1067
    iget v0, p0, Lcom/termux/view/TerminalView;->mTopRow:I

    return v0
.end method

.method public handleKeyCode(II)Z
    .locals 4
    .param p1, "keyCode"    # I
    .param p2, "keyMod"    # I

    .line 915
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mEmulator:Lcom/termux/terminal/TerminalEmulator;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 916
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mEmulator:Lcom/termux/terminal/TerminalEmulator;

    invoke-virtual {v0, v1}, Lcom/termux/terminal/TerminalEmulator;->setCursorBlinkState(Z)V

    .line 918
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/termux/view/TerminalView;->handleKeyCodeAction(II)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 919
    return v1

    .line 921
    :cond_1
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mTermSession:Lcom/termux/terminal/TerminalSession;

    invoke-virtual {v0}, Lcom/termux/terminal/TerminalSession;->getEmulator()Lcom/termux/terminal/TerminalEmulator;

    move-result-object v0

    .line 922
    .local v0, "term":Lcom/termux/terminal/TerminalEmulator;
    invoke-virtual {v0}, Lcom/termux/terminal/TerminalEmulator;->isCursorKeysApplicationMode()Z

    move-result v2

    invoke-virtual {v0}, Lcom/termux/terminal/TerminalEmulator;->isKeypadApplicationMode()Z

    move-result v3

    invoke-static {p1, p2, v2, v3}, Lcom/termux/terminal/KeyHandler;->getCode(IIZZ)Ljava/lang/String;

    move-result-object v2

    .line 923
    .local v2, "code":Ljava/lang/String;
    if-nez v2, :cond_2

    const/4 v1, 0x0

    return v1

    .line 924
    :cond_2
    iget-object v3, p0, Lcom/termux/view/TerminalView;->mTermSession:Lcom/termux/terminal/TerminalSession;

    invoke-virtual {v3, v2}, Lcom/termux/terminal/TerminalSession;->write(Ljava/lang/String;)V

    .line 925
    return v1
.end method

.method public handleKeyCodeAction(II)Z
    .locals 11
    .param p1, "keyCode"    # I
    .param p2, "keyMod"    # I

    .line 929
    const/high16 v0, 0x20000000

    and-int/2addr v0, p2

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 931
    .local v0, "shiftDown":Z
    :goto_0
    packed-switch p1, :pswitch_data_0

    goto :goto_2

    .line 936
    :pswitch_0
    if-eqz v0, :cond_2

    .line 937
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    .line 938
    .local v3, "time":J
    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-wide v5, v3

    invoke-static/range {v3 .. v10}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object v2

    .line 939
    .local v2, "motionEvent":Landroid/view/MotionEvent;
    const/16 v5, 0x5c

    if-ne p1, v5, :cond_1

    iget-object v5, p0, Lcom/termux/view/TerminalView;->mEmulator:Lcom/termux/terminal/TerminalEmulator;

    iget v5, v5, Lcom/termux/terminal/TerminalEmulator;->mRows:I

    neg-int v5, v5

    goto :goto_1

    :cond_1
    iget-object v5, p0, Lcom/termux/view/TerminalView;->mEmulator:Lcom/termux/terminal/TerminalEmulator;

    iget v5, v5, Lcom/termux/terminal/TerminalEmulator;->mRows:I

    :goto_1
    invoke-virtual {p0, v2, v5}, Lcom/termux/view/TerminalView;->doScroll(Landroid/view/MotionEvent;I)V

    .line 940
    invoke-virtual {v2}, Landroid/view/MotionEvent;->recycle()V

    .line 941
    return v1

    .line 945
    .end local v2    # "motionEvent":Landroid/view/MotionEvent;
    .end local v3    # "time":J
    :cond_2
    :goto_2
    return v2

    nop

    :pswitch_data_0
    .packed-switch 0x5c
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method hideFloatingToolbar()V
    .locals 3

    .line 1501
    invoke-direct {p0}, Lcom/termux/view/TerminalView;->getTextSelectionActionMode()Landroid/view/ActionMode;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1502
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mShowFloatingToolbar:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/termux/view/TerminalView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 1503
    invoke-direct {p0}, Lcom/termux/view/TerminalView;->getTextSelectionActionMode()Landroid/view/ActionMode;

    move-result-object v0

    const-wide/16 v1, -0x1

    invoke-virtual {v0, v1, v2}, Landroid/view/ActionMode;->hide(J)V

    .line 1505
    :cond_0
    return-void
.end method

.method public inputCodePoint(IIZZ)V
    .locals 5
    .param p1, "eventSource"    # I
    .param p2, "codePoint"    # I
    .param p3, "controlDownFromEvent"    # Z
    .param p4, "leftAltDownFromEvent"    # Z

    .line 848
    sget-boolean v0, Lcom/termux/view/TerminalView;->TERMINAL_VIEW_KEY_LOGGING_ENABLED:Z

    if-eqz v0, :cond_0

    .line 849
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mClient:Lcom/termux/view/TerminalViewClient;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "inputCodePoint(eventSource="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", codePoint="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", controlDownFromEvent="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", leftAltDownFromEvent="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "TerminalView"

    invoke-interface {v0, v2, v1}, Lcom/termux/view/TerminalViewClient;->logInfo(Ljava/lang/String;Ljava/lang/String;)V

    .line 853
    :cond_0
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mTermSession:Lcom/termux/terminal/TerminalSession;

    if-nez v0, :cond_1

    return-void

    .line 856
    :cond_1
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mEmulator:Lcom/termux/terminal/TerminalEmulator;

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    .line 857
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mEmulator:Lcom/termux/terminal/TerminalEmulator;

    invoke-virtual {v0, v1}, Lcom/termux/terminal/TerminalEmulator;->setCursorBlinkState(Z)V

    .line 859
    :cond_2
    const/4 v0, 0x0

    if-nez p3, :cond_4

    iget-object v2, p0, Lcom/termux/view/TerminalView;->mClient:Lcom/termux/view/TerminalViewClient;

    invoke-interface {v2}, Lcom/termux/view/TerminalViewClient;->readControlKey()Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_0

    :cond_3
    const/4 v2, 0x0

    goto :goto_1

    :cond_4
    :goto_0
    const/4 v2, 0x1

    .line 860
    .local v2, "controlDown":Z
    :goto_1
    if-nez p4, :cond_5

    iget-object v3, p0, Lcom/termux/view/TerminalView;->mClient:Lcom/termux/view/TerminalViewClient;

    invoke-interface {v3}, Lcom/termux/view/TerminalViewClient;->readAltKey()Z

    move-result v3

    if-eqz v3, :cond_6

    :cond_5
    const/4 v0, 0x1

    .line 862
    .local v0, "altDown":Z
    :cond_6
    iget-object v3, p0, Lcom/termux/view/TerminalView;->mClient:Lcom/termux/view/TerminalViewClient;

    iget-object v4, p0, Lcom/termux/view/TerminalView;->mTermSession:Lcom/termux/terminal/TerminalSession;

    invoke-interface {v3, p2, v2, v4}, Lcom/termux/view/TerminalViewClient;->onCodePoint(IZLcom/termux/terminal/TerminalSession;)Z

    move-result v3

    if-eqz v3, :cond_7

    return-void

    .line 864
    :cond_7
    if-eqz v2, :cond_16

    .line 865
    const/16 v3, 0x61

    if-lt p2, v3, :cond_8

    const/16 v3, 0x7a

    if-gt p2, v3, :cond_8

    .line 866
    add-int/lit8 v3, p2, -0x61

    add-int/lit8 p2, v3, 0x1

    goto/16 :goto_8

    .line 867
    :cond_8
    const/16 v3, 0x41

    if-lt p2, v3, :cond_9

    const/16 v3, 0x5a

    if-gt p2, v3, :cond_9

    .line 868
    add-int/lit8 v3, p2, -0x41

    add-int/lit8 p2, v3, 0x1

    goto :goto_8

    .line 869
    :cond_9
    const/16 v1, 0x20

    if-eq p2, v1, :cond_15

    const/16 v1, 0x32

    if-ne p2, v1, :cond_a

    goto :goto_7

    .line 871
    :cond_a
    const/16 v1, 0x5b

    if-eq p2, v1, :cond_14

    const/16 v1, 0x33

    if-ne p2, v1, :cond_b

    goto :goto_6

    .line 873
    :cond_b
    const/16 v1, 0x5c

    if-eq p2, v1, :cond_13

    const/16 v1, 0x34

    if-ne p2, v1, :cond_c

    goto :goto_5

    .line 875
    :cond_c
    const/16 v1, 0x5d

    if-eq p2, v1, :cond_12

    const/16 v1, 0x35

    if-ne p2, v1, :cond_d

    goto :goto_4

    .line 877
    :cond_d
    const/16 v1, 0x5e

    if-eq p2, v1, :cond_11

    const/16 v1, 0x36

    if-ne p2, v1, :cond_e

    goto :goto_3

    .line 879
    :cond_e
    const/16 v1, 0x5f

    if-eq p2, v1, :cond_10

    const/16 v1, 0x37

    if-eq p2, v1, :cond_10

    const/16 v1, 0x2f

    if-ne p2, v1, :cond_f

    goto :goto_2

    .line 883
    :cond_f
    const/16 v1, 0x38

    if-ne p2, v1, :cond_16

    .line 884
    const/16 p2, 0x7f

    goto :goto_8

    .line 882
    :cond_10
    :goto_2
    const/16 p2, 0x1f

    goto :goto_8

    .line 878
    :cond_11
    :goto_3
    const/16 p2, 0x1e

    goto :goto_8

    .line 876
    :cond_12
    :goto_4
    const/16 p2, 0x1d

    goto :goto_8

    .line 874
    :cond_13
    :goto_5
    const/16 p2, 0x1c

    goto :goto_8

    .line 872
    :cond_14
    :goto_6
    const/16 p2, 0x1b

    goto :goto_8

    .line 870
    :cond_15
    :goto_7
    const/4 p2, 0x0

    .line 888
    :cond_16
    :goto_8
    const/4 v1, -0x1

    if-le p2, v1, :cond_18

    .line 890
    if-lez p1, :cond_17

    .line 894
    sparse-switch p2, :sswitch_data_0

    goto :goto_9

    .line 896
    :sswitch_0
    const/16 p2, 0x7e

    .line 897
    goto :goto_9

    .line 899
    :sswitch_1
    const/16 p2, 0x60

    .line 900
    goto :goto_9

    .line 902
    :sswitch_2
    const/16 p2, 0x5e

    .line 908
    :cond_17
    :goto_9
    iget-object v1, p0, Lcom/termux/view/TerminalView;->mTermSession:Lcom/termux/terminal/TerminalSession;

    invoke-virtual {v1, v0, p2}, Lcom/termux/terminal/TerminalSession;->writeCodePoint(ZI)V

    .line 910
    :cond_18
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x2c6 -> :sswitch_2
        0x2cb -> :sswitch_1
        0x2dc -> :sswitch_0
    .end sparse-switch
.end method

.method public isAutoFillEnabled()Z
    .locals 5

    .line 1142
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    const/4 v2, 0x0

    if-ge v0, v1, :cond_0

    return v2

    .line 1145
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lcom/termux/view/TerminalView;->getAutoFillManagerService()Landroid/view/autofill/AutofillManager;

    move-result-object v0

    .line 1146
    .local v0, "autofillManager":Landroid/view/autofill/AutofillManager;
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/autofill/AutofillManager;->isEnabled()Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v1, :cond_1

    const/4 v2, 0x1

    :cond_1
    return v2

    .line 1147
    .end local v0    # "autofillManager":Landroid/view/autofill/AutofillManager;
    :catch_0
    move-exception v0

    .line 1148
    .local v0, "e":Ljava/lang/Exception;
    iget-object v1, p0, Lcom/termux/view/TerminalView;->mClient:Lcom/termux/view/TerminalViewClient;

    const-string v3, "TerminalView"

    const-string v4, "Failed to check if Autofill is enabled"

    invoke-interface {v1, v3, v4, v0}, Lcom/termux/view/TerminalViewClient;->logStackTraceWithMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Exception;)V

    .line 1149
    return v2
.end method

.method public isOpaque()Z
    .locals 1

    .line 533
    const/4 v0, 0x1

    return v0
.end method

.method public isSelectingText()Z
    .locals 1

    .line 1395
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mTextSelectionCursorController:Lcom/termux/view/textselection/TextSelectionCursorController;

    if-eqz v0, :cond_0

    .line 1396
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mTextSelectionCursorController:Lcom/termux/view/textselection/TextSelectionCursorController;

    invoke-virtual {v0}, Lcom/termux/view/textselection/TextSelectionCursorController;->isActive()Z

    move-result v0

    return v0

    .line 1398
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method protected onAttachedToWindow()V
    .locals 2

    .line 1455
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 1457
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mTextSelectionCursorController:Lcom/termux/view/textselection/TextSelectionCursorController;

    if-eqz v0, :cond_0

    .line 1458
    invoke-virtual {p0}, Lcom/termux/view/TerminalView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    iget-object v1, p0, Lcom/termux/view/TerminalView;->mTextSelectionCursorController:Lcom/termux/view/textselection/TextSelectionCursorController;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnTouchModeChangeListener(Landroid/view/ViewTreeObserver$OnTouchModeChangeListener;)V

    .line 1460
    :cond_0
    return-void
.end method

.method public onCheckIsTextEditor()Z
    .locals 1

    .line 528
    const/4 v0, 0x1

    return v0
.end method

.method public onContextMenuClosed(Landroid/view/Menu;)V
    .locals 0
    .param p1, "menu"    # Landroid/view/Menu;

    .line 507
    invoke-virtual {p0}, Lcom/termux/view/TerminalView;->unsetStoredSelectedText()V

    .line 508
    return-void
.end method

.method public onCreateInputConnection(Landroid/view/inputmethod/EditorInfo;)Landroid/view/inputmethod/InputConnection;
    .locals 2
    .param p1, "outAttrs"    # Landroid/view/inputmethod/EditorInfo;

    .line 314
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mClient:Lcom/termux/view/TerminalViewClient;

    invoke-interface {v0}, Lcom/termux/view/TerminalViewClient;->isTerminalViewSelected()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    .line 315
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mClient:Lcom/termux/view/TerminalViewClient;

    invoke-interface {v0}, Lcom/termux/view/TerminalViewClient;->shouldEnforceCharBasedInput()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 323
    const v0, 0x80090

    iput v0, p1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    goto :goto_0

    .line 332
    :cond_0
    const/4 v0, 0x0

    iput v0, p1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    goto :goto_0

    .line 336
    :cond_1
    iput v1, p1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    .line 341
    :goto_0
    const/high16 v0, 0x2000000

    iput v0, p1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    .line 343
    new-instance v0, Lcom/termux/view/TerminalView$2;

    invoke-direct {v0, p0, p0, v1}, Lcom/termux/view/TerminalView$2;-><init>(Lcom/termux/view/TerminalView;Landroid/view/View;Z)V

    return-object v0
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .line 1464
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 1466
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mTextSelectionCursorController:Lcom/termux/view/textselection/TextSelectionCursorController;

    if-eqz v0, :cond_0

    .line 1469
    invoke-virtual {p0}, Lcom/termux/view/TerminalView;->stopTextSelectionMode()V

    .line 1471
    invoke-virtual {p0}, Lcom/termux/view/TerminalView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    iget-object v1, p0, Lcom/termux/view/TerminalView;->mTextSelectionCursorController:Lcom/termux/view/textselection/TextSelectionCursorController;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->removeOnTouchModeChangeListener(Landroid/view/ViewTreeObserver$OnTouchModeChangeListener;)V

    .line 1472
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mTextSelectionCursorController:Lcom/termux/view/textselection/TextSelectionCursorController;

    invoke-virtual {v0}, Lcom/termux/view/textselection/TextSelectionCursorController;->onDetached()V

    .line 1474
    :cond_0
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 10
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .line 1023
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mEmulator:Lcom/termux/terminal/TerminalEmulator;

    if-nez v0, :cond_0

    .line 1024
    const/high16 v0, -0x1000000

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    move-object v4, p1

    goto :goto_0

    .line 1027
    :cond_0
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mDefaultSelectors:[I

    .line 1028
    .local v0, "sel":[I
    iget-object v1, p0, Lcom/termux/view/TerminalView;->mTextSelectionCursorController:Lcom/termux/view/textselection/TextSelectionCursorController;

    if-eqz v1, :cond_1

    .line 1029
    iget-object v1, p0, Lcom/termux/view/TerminalView;->mTextSelectionCursorController:Lcom/termux/view/textselection/TextSelectionCursorController;

    invoke-virtual {v1, v0}, Lcom/termux/view/textselection/TextSelectionCursorController;->getSelectors([I)V

    .line 1032
    :cond_1
    iget-object v2, p0, Lcom/termux/view/TerminalView;->mRenderer:Lcom/termux/view/TerminalRenderer;

    iget-object v3, p0, Lcom/termux/view/TerminalView;->mEmulator:Lcom/termux/terminal/TerminalEmulator;

    iget v5, p0, Lcom/termux/view/TerminalView;->mTopRow:I

    const/4 v1, 0x0

    aget v6, v0, v1

    const/4 v1, 0x1

    aget v7, v0, v1

    const/4 v1, 0x2

    aget v8, v0, v1

    const/4 v1, 0x3

    aget v9, v0, v1

    move-object v4, p1

    .end local p1    # "canvas":Landroid/graphics/Canvas;
    .local v4, "canvas":Landroid/graphics/Canvas;
    invoke-virtual/range {v2 .. v9}, Lcom/termux/view/TerminalRenderer;->render(Lcom/termux/terminal/TerminalEmulator;Landroid/graphics/Canvas;IIIII)V

    .line 1035
    invoke-direct {p0}, Lcom/termux/view/TerminalView;->renderTextSelection()V

    .line 1037
    .end local v0    # "sel":[I
    :goto_0
    return-void
.end method

.method public onGenericMotionEvent(Landroid/view/MotionEvent;)Z
    .locals 4
    .param p1, "event"    # Landroid/view/MotionEvent;

    .line 595
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mEmulator:Lcom/termux/terminal/TerminalEmulator;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    const/16 v0, 0x2002

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->isFromSource(I)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/16 v2, 0x8

    if-ne v0, v2, :cond_2

    .line 597
    const/16 v0, 0x9

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v0

    const/4 v2, 0x0

    const/4 v3, 0x1

    cmpl-float v0, v0, v2

    if-lez v0, :cond_0

    const/4 v1, 0x1

    .line 598
    .local v1, "up":Z
    :cond_0
    if-eqz v1, :cond_1

    const/4 v0, -0x3

    goto :goto_0

    :cond_1
    const/4 v0, 0x3

    :goto_0
    invoke-virtual {p0, p1, v0}, Lcom/termux/view/TerminalView;->doScroll(Landroid/view/MotionEvent;I)V

    .line 599
    return v3

    .line 601
    .end local v1    # "up":Z
    :cond_2
    return v1
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 19
    .param p1, "keyCode"    # I
    .param p2, "event"    # Landroid/view/KeyEvent;

    .line 771
    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p2

    sget-boolean v3, Lcom/termux/view/TerminalView;->TERMINAL_VIEW_KEY_LOGGING_ENABLED:Z

    const-string v4, "TerminalView"

    if-eqz v3, :cond_0

    .line 772
    iget-object v3, v0, Lcom/termux/view/TerminalView;->mClient:Lcom/termux/view/TerminalViewClient;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "onKeyDown(keyCode="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", isSystem()="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v2}, Landroid/view/KeyEvent;->isSystem()Z

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", event="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ")"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v4, v5}, Lcom/termux/view/TerminalViewClient;->logInfo(Ljava/lang/String;Ljava/lang/String;)V

    .line 773
    :cond_0
    iget-object v3, v0, Lcom/termux/view/TerminalView;->mEmulator:Lcom/termux/terminal/TerminalEmulator;

    const/4 v5, 0x1

    if-nez v3, :cond_1

    return v5

    .line 774
    :cond_1
    invoke-virtual {v0}, Lcom/termux/view/TerminalView;->isSelectingText()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 775
    invoke-virtual {v0}, Lcom/termux/view/TerminalView;->stopTextSelectionMode()V

    .line 778
    :cond_2
    iget-object v3, v0, Lcom/termux/view/TerminalView;->mClient:Lcom/termux/view/TerminalViewClient;

    iget-object v6, v0, Lcom/termux/view/TerminalView;->mTermSession:Lcom/termux/terminal/TerminalSession;

    invoke-interface {v3, v1, v2, v6}, Lcom/termux/view/TerminalViewClient;->onKeyDown(ILandroid/view/KeyEvent;Lcom/termux/terminal/TerminalSession;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 779
    invoke-virtual {v0}, Lcom/termux/view/TerminalView;->invalidate()V

    .line 780
    return v5

    .line 781
    :cond_3
    invoke-virtual {v2}, Landroid/view/KeyEvent;->isSystem()Z

    move-result v3

    if-eqz v3, :cond_5

    iget-object v3, v0, Lcom/termux/view/TerminalView;->mClient:Lcom/termux/view/TerminalViewClient;

    invoke-interface {v3}, Lcom/termux/view/TerminalViewClient;->shouldBackButtonBeMappedToEscape()Z

    move-result v3

    if-eqz v3, :cond_4

    const/4 v3, 0x4

    if-eq v1, v3, :cond_5

    .line 782
    :cond_4
    invoke-super/range {p0 .. p2}, Landroid/view/View;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v3

    return v3

    .line 783
    :cond_5
    invoke-virtual {v2}, Landroid/view/KeyEvent;->getAction()I

    move-result v3

    const/4 v6, 0x2

    if-ne v3, v6, :cond_6

    if-nez v1, :cond_6

    .line 784
    iget-object v3, v0, Lcom/termux/view/TerminalView;->mTermSession:Lcom/termux/terminal/TerminalSession;

    invoke-virtual {v2}, Landroid/view/KeyEvent;->getCharacters()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/termux/terminal/TerminalSession;->write(Ljava/lang/String;)V

    .line 785
    return v5

    .line 786
    :cond_6
    const/16 v3, 0xcc

    if-ne v1, v3, :cond_7

    .line 787
    invoke-super/range {p0 .. p2}, Landroid/view/View;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v3

    return v3

    .line 790
    :cond_7
    invoke-virtual {v2}, Landroid/view/KeyEvent;->getMetaState()I

    move-result v3

    .line 791
    .local v3, "metaState":I
    invoke-virtual {v2}, Landroid/view/KeyEvent;->isCtrlPressed()Z

    move-result v6

    if-nez v6, :cond_9

    iget-object v6, v0, Lcom/termux/view/TerminalView;->mClient:Lcom/termux/view/TerminalViewClient;

    invoke-interface {v6}, Lcom/termux/view/TerminalViewClient;->readControlKey()Z

    move-result v6

    if-eqz v6, :cond_8

    goto :goto_0

    :cond_8
    const/4 v6, 0x0

    goto :goto_1

    :cond_9
    :goto_0
    const/4 v6, 0x1

    .line 792
    .local v6, "controlDown":Z
    :goto_1
    and-int/lit8 v8, v3, 0x10

    if-nez v8, :cond_b

    iget-object v8, v0, Lcom/termux/view/TerminalView;->mClient:Lcom/termux/view/TerminalViewClient;

    invoke-interface {v8}, Lcom/termux/view/TerminalViewClient;->readAltKey()Z

    move-result v8

    if-eqz v8, :cond_a

    goto :goto_2

    :cond_a
    const/4 v8, 0x0

    goto :goto_3

    :cond_b
    :goto_2
    const/4 v8, 0x1

    .line 793
    .local v8, "leftAltDown":Z
    :goto_3
    invoke-virtual {v2}, Landroid/view/KeyEvent;->isShiftPressed()Z

    move-result v9

    if-nez v9, :cond_d

    iget-object v9, v0, Lcom/termux/view/TerminalView;->mClient:Lcom/termux/view/TerminalViewClient;

    invoke-interface {v9}, Lcom/termux/view/TerminalViewClient;->readShiftKey()Z

    move-result v9

    if-eqz v9, :cond_c

    goto :goto_4

    :cond_c
    const/4 v9, 0x0

    goto :goto_5

    :cond_d
    :goto_4
    const/4 v9, 0x1

    .line 794
    .local v9, "shiftDown":Z
    :goto_5
    and-int/lit8 v10, v3, 0x20

    if-eqz v10, :cond_e

    const/4 v10, 0x1

    goto :goto_6

    :cond_e
    const/4 v10, 0x0

    .line 796
    .local v10, "rightAltDownFromEvent":Z
    :goto_6
    const/4 v11, 0x0

    .line 797
    .local v11, "keyMod":I
    if-eqz v6, :cond_f

    const/high16 v12, 0x40000000    # 2.0f

    or-int/2addr v11, v12

    .line 798
    :cond_f
    invoke-virtual {v2}, Landroid/view/KeyEvent;->isAltPressed()Z

    move-result v12

    const/high16 v13, -0x80000000

    if-nez v12, :cond_10

    if-eqz v8, :cond_11

    :cond_10
    or-int/2addr v11, v13

    .line 799
    :cond_11
    if-eqz v9, :cond_12

    const/high16 v12, 0x20000000

    or-int/2addr v11, v12

    .line 800
    :cond_12
    invoke-virtual {v2}, Landroid/view/KeyEvent;->isNumLockOn()Z

    move-result v12

    if-eqz v12, :cond_13

    const/high16 v12, 0x10000000

    or-int/2addr v11, v12

    .line 802
    :cond_13
    invoke-virtual {v2}, Landroid/view/KeyEvent;->isFunctionPressed()Z

    move-result v12

    if-nez v12, :cond_15

    invoke-virtual {v0, v1, v11}, Lcom/termux/view/TerminalView;->handleKeyCode(II)Z

    move-result v12

    if-eqz v12, :cond_15

    .line 803
    sget-boolean v7, Lcom/termux/view/TerminalView;->TERMINAL_VIEW_KEY_LOGGING_ENABLED:Z

    if-eqz v7, :cond_14

    iget-object v7, v0, Lcom/termux/view/TerminalView;->mClient:Lcom/termux/view/TerminalViewClient;

    const-string v12, "handleKeyCode() took key event"

    invoke-interface {v7, v4, v12}, Lcom/termux/view/TerminalViewClient;->logInfo(Ljava/lang/String;Ljava/lang/String;)V

    .line 804
    :cond_14
    return v5

    .line 808
    :cond_15
    const/16 v12, 0x7000

    .line 809
    .local v12, "bitsToClear":I
    if-eqz v10, :cond_16

    goto :goto_7

    .line 813
    :cond_16
    or-int/lit8 v12, v12, 0x12

    .line 815
    :goto_7
    invoke-virtual {v2}, Landroid/view/KeyEvent;->getMetaState()I

    move-result v14

    not-int v15, v12

    and-int/2addr v14, v15

    .line 817
    .local v14, "effectiveMetaState":I
    if-eqz v9, :cond_17

    or-int/lit8 v14, v14, 0x41

    .line 818
    :cond_17
    iget-object v15, v0, Lcom/termux/view/TerminalView;->mClient:Lcom/termux/view/TerminalViewClient;

    invoke-interface {v15}, Lcom/termux/view/TerminalViewClient;->readFnKey()Z

    move-result v15

    if-eqz v15, :cond_18

    or-int/lit8 v14, v14, 0x8

    .line 820
    :cond_18
    invoke-virtual {v2, v14}, Landroid/view/KeyEvent;->getUnicodeChar(I)I

    move-result v15

    .line 821
    .local v15, "result":I
    sget-boolean v16, Lcom/termux/view/TerminalView;->TERMINAL_VIEW_KEY_LOGGING_ENABLED:Z

    if-eqz v16, :cond_19

    .line 822
    const/16 v16, 0x1

    iget-object v5, v0, Lcom/termux/view/TerminalView;->mClient:Lcom/termux/view/TerminalViewClient;

    const/high16 v17, -0x80000000

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v18, 0x0

    const-string v7, "KeyEvent#getUnicodeChar("

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v13, ") returned: "

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v5, v4, v7}, Lcom/termux/view/TerminalViewClient;->logInfo(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_8

    .line 821
    :cond_19
    const/16 v16, 0x1

    const/high16 v17, -0x80000000

    const/16 v18, 0x0

    .line 823
    :goto_8
    if-nez v15, :cond_1a

    .line 824
    return v18

    .line 827
    :cond_1a
    iget v4, v0, Lcom/termux/view/TerminalView;->mCombiningAccent:I

    .line 828
    .local v4, "oldCombiningAccent":I
    and-int v5, v15, v17

    if-eqz v5, :cond_1c

    .line 830
    iget v5, v0, Lcom/termux/view/TerminalView;->mCombiningAccent:I

    if-eqz v5, :cond_1b

    .line 831
    invoke-virtual {v2}, Landroid/view/KeyEvent;->getDeviceId()I

    move-result v5

    iget v7, v0, Lcom/termux/view/TerminalView;->mCombiningAccent:I

    invoke-virtual {v0, v5, v7, v6, v8}, Lcom/termux/view/TerminalView;->inputCodePoint(IIZZ)V

    .line 832
    :cond_1b
    const v5, 0x7fffffff

    and-int/2addr v5, v15

    iput v5, v0, Lcom/termux/view/TerminalView;->mCombiningAccent:I

    goto :goto_9

    .line 834
    :cond_1c
    iget v5, v0, Lcom/termux/view/TerminalView;->mCombiningAccent:I

    if-eqz v5, :cond_1e

    .line 835
    iget v5, v0, Lcom/termux/view/TerminalView;->mCombiningAccent:I

    invoke-static {v5, v15}, Landroid/view/KeyCharacterMap;->getDeadChar(II)I

    move-result v5

    .line 836
    .local v5, "combinedChar":I
    if-lez v5, :cond_1d

    move v7, v5

    move v15, v7

    .line 837
    :cond_1d
    const/4 v7, 0x0

    iput v7, v0, Lcom/termux/view/TerminalView;->mCombiningAccent:I

    .line 839
    .end local v5    # "combinedChar":I
    :cond_1e
    invoke-virtual {v2}, Landroid/view/KeyEvent;->getDeviceId()I

    move-result v5

    invoke-virtual {v0, v5, v15, v6, v8}, Lcom/termux/view/TerminalView;->inputCodePoint(IIZZ)V

    .line 842
    :goto_9
    iget v5, v0, Lcom/termux/view/TerminalView;->mCombiningAccent:I

    if-eq v5, v4, :cond_1f

    invoke-virtual {v0}, Lcom/termux/view/TerminalView;->invalidate()V

    .line 844
    :cond_1f
    return v16
.end method

.method public onKeyPreIme(ILandroid/view/KeyEvent;)Z
    .locals 3
    .param p1, "keyCode"    # I
    .param p2, "event"    # Landroid/view/KeyEvent;

    .line 648
    sget-boolean v0, Lcom/termux/view/TerminalView;->TERMINAL_VIEW_KEY_LOGGING_ENABLED:Z

    if-eqz v0, :cond_0

    .line 649
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mClient:Lcom/termux/view/TerminalViewClient;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onKeyPreIme(keyCode="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", event="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "TerminalView"

    invoke-interface {v0, v2, v1}, Lcom/termux/view/TerminalViewClient;->logInfo(Ljava/lang/String;Ljava/lang/String;)V

    .line 650
    :cond_0
    const/4 v0, 0x4

    if-ne p1, v0, :cond_2

    .line 651
    invoke-virtual {p0}, Lcom/termux/view/TerminalView;->cancelRequestAutoFill()V

    .line 652
    invoke-virtual {p0}, Lcom/termux/view/TerminalView;->isSelectingText()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 653
    invoke-virtual {p0}, Lcom/termux/view/TerminalView;->stopTextSelectionMode()V

    .line 654
    const/4 v0, 0x1

    return v0

    .line 655
    :cond_1
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mClient:Lcom/termux/view/TerminalViewClient;

    invoke-interface {v0}, Lcom/termux/view/TerminalViewClient;->shouldBackButtonBeMappedToEscape()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 657
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    .line 661
    goto :goto_0

    :pswitch_0
    invoke-virtual {p0, p1, p2}, Lcom/termux/view/TerminalView;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result v0

    return v0

    .line 659
    :pswitch_1
    invoke-virtual {p0, p1, p2}, Lcom/termux/view/TerminalView;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v0

    return v0

    .line 664
    :cond_2
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mClient:Lcom/termux/view/TerminalViewClient;

    invoke-interface {v0}, Lcom/termux/view/TerminalViewClient;->shouldUseCtrlSpaceWorkaround()Z

    move-result v0

    if-eqz v0, :cond_3

    const/16 v0, 0x3e

    if-ne p1, v0, :cond_3

    .line 665
    invoke-virtual {p2}, Landroid/view/KeyEvent;->isCtrlPressed()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 668
    invoke-virtual {p0, p1, p2}, Lcom/termux/view/TerminalView;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v0

    return v0

    .line 670
    :cond_3
    :goto_0
    invoke-super {p0, p1, p2}, Landroid/view/View;->onKeyPreIme(ILandroid/view/KeyEvent;)Z

    move-result v0

    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 3
    .param p1, "keyCode"    # I
    .param p2, "event"    # Landroid/view/KeyEvent;

    .line 957
    sget-boolean v0, Lcom/termux/view/TerminalView;->TERMINAL_VIEW_KEY_LOGGING_ENABLED:Z

    if-eqz v0, :cond_0

    .line 958
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mClient:Lcom/termux/view/TerminalViewClient;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onKeyUp(keyCode="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", event="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "TerminalView"

    invoke-interface {v0, v2, v1}, Lcom/termux/view/TerminalViewClient;->logInfo(Ljava/lang/String;Ljava/lang/String;)V

    .line 962
    :cond_0
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mEmulator:Lcom/termux/terminal/TerminalEmulator;

    const/4 v1, 0x1

    if-nez v0, :cond_1

    const/4 v0, 0x4

    if-eq p1, v0, :cond_1

    return v1

    .line 964
    :cond_1
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mClient:Lcom/termux/view/TerminalViewClient;

    invoke-interface {v0, p1, p2}, Lcom/termux/view/TerminalViewClient;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 965
    invoke-virtual {p0}, Lcom/termux/view/TerminalView;->invalidate()V

    .line 966
    return v1

    .line 967
    :cond_2
    invoke-virtual {p2}, Landroid/view/KeyEvent;->isSystem()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 969
    invoke-super {p0, p1, p2}, Landroid/view/View;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result v0

    return v0

    .line 972
    :cond_3
    return v1
.end method

.method public onScreenUpdated()V
    .locals 1

    .line 456
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/termux/view/TerminalView;->onScreenUpdated(Z)V

    .line 457
    return-void
.end method

.method public onScreenUpdated(Z)V
    .locals 3
    .param p1, "skipScrolling"    # Z

    .line 460
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mEmulator:Lcom/termux/terminal/TerminalEmulator;

    if-nez v0, :cond_0

    return-void

    .line 462
    :cond_0
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mEmulator:Lcom/termux/terminal/TerminalEmulator;

    invoke-virtual {v0}, Lcom/termux/terminal/TerminalEmulator;->getScreen()Lcom/termux/terminal/TerminalBuffer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/termux/terminal/TerminalBuffer;->getActiveTranscriptRows()I

    move-result v0

    .line 463
    .local v0, "rowsInHistory":I
    iget v1, p0, Lcom/termux/view/TerminalView;->mTopRow:I

    neg-int v2, v0

    if-ge v1, v2, :cond_1

    neg-int v1, v0

    invoke-virtual {p0, v1}, Lcom/termux/view/TerminalView;->setTopRow(I)V

    .line 465
    :cond_1
    invoke-virtual {p0}, Lcom/termux/view/TerminalView;->isSelectingText()Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, p0, Lcom/termux/view/TerminalView;->mEmulator:Lcom/termux/terminal/TerminalEmulator;

    invoke-virtual {v1}, Lcom/termux/terminal/TerminalEmulator;->isAutoScrollDisabled()Z

    move-result v1

    if-eqz v1, :cond_5

    .line 467
    :cond_2
    iget-object v1, p0, Lcom/termux/view/TerminalView;->mEmulator:Lcom/termux/terminal/TerminalEmulator;

    invoke-virtual {v1}, Lcom/termux/terminal/TerminalEmulator;->getScrollCounter()I

    move-result v1

    .line 468
    .local v1, "rowShift":I
    iget v2, p0, Lcom/termux/view/TerminalView;->mTopRow:I

    neg-int v2, v2

    add-int/2addr v2, v1

    if-le v2, v0, :cond_4

    .line 471
    invoke-virtual {p0}, Lcom/termux/view/TerminalView;->isSelectingText()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 472
    invoke-virtual {p0}, Lcom/termux/view/TerminalView;->stopTextSelectionMode()V

    .line 474
    :cond_3
    iget-object v2, p0, Lcom/termux/view/TerminalView;->mEmulator:Lcom/termux/terminal/TerminalEmulator;

    invoke-virtual {v2}, Lcom/termux/terminal/TerminalEmulator;->isAutoScrollDisabled()Z

    move-result v2

    if-eqz v2, :cond_5

    .line 475
    neg-int v2, v0

    invoke-virtual {p0, v2}, Lcom/termux/view/TerminalView;->setTopRow(I)V

    .line 476
    const/4 p1, 0x1

    goto :goto_0

    .line 479
    :cond_4
    const/4 p1, 0x1

    .line 480
    iget v2, p0, Lcom/termux/view/TerminalView;->mTopRow:I

    sub-int/2addr v2, v1

    invoke-virtual {p0, v2}, Lcom/termux/view/TerminalView;->setTopRow(I)V

    .line 481
    invoke-direct {p0, v1}, Lcom/termux/view/TerminalView;->decrementYTextSelectionCursors(I)V

    .line 485
    .end local v1    # "rowShift":I
    :cond_5
    :goto_0
    if-nez p1, :cond_7

    iget v1, p0, Lcom/termux/view/TerminalView;->mTopRow:I

    if-eqz v1, :cond_7

    .line 487
    iget v1, p0, Lcom/termux/view/TerminalView;->mTopRow:I

    const/4 v2, -0x3

    if-ge v1, v2, :cond_6

    .line 491
    invoke-virtual {p0}, Lcom/termux/view/TerminalView;->awakenScrollBars()Z

    .line 493
    :cond_6
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/termux/view/TerminalView;->setTopRow(I)V

    .line 496
    :cond_7
    iget-object v1, p0, Lcom/termux/view/TerminalView;->mEmulator:Lcom/termux/terminal/TerminalEmulator;

    invoke-virtual {v1}, Lcom/termux/terminal/TerminalEmulator;->clearScrollCounter()V

    .line 498
    invoke-virtual {p0}, Lcom/termux/view/TerminalView;->invalidate()V

    .line 499
    iget-boolean v1, p0, Lcom/termux/view/TerminalView;->mAccessibilityEnabled:Z

    if-eqz v1, :cond_8

    invoke-direct {p0}, Lcom/termux/view/TerminalView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/termux/view/TerminalView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 500
    :cond_8
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0
    .param p1, "w"    # I
    .param p2, "h"    # I
    .param p3, "oldw"    # I
    .param p4, "oldh"    # I

    .line 981
    invoke-virtual {p0}, Lcom/termux/view/TerminalView;->updateSize()V

    .line 982
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 8
    .param p1, "event"    # Landroid/view/MotionEvent;

    .line 608
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mEmulator:Lcom/termux/terminal/TerminalEmulator;

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    .line 609
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    .line 611
    .local v0, "action":I
    invoke-virtual {p0}, Lcom/termux/view/TerminalView;->isSelectingText()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 612
    invoke-virtual {p0, p1}, Lcom/termux/view/TerminalView;->updateFloatingToolbarVisibility(Landroid/view/MotionEvent;)V

    .line 613
    iget-object v2, p0, Lcom/termux/view/TerminalView;->mGestureRecognizer:Lcom/termux/view/GestureAndScaleRecognizer;

    invoke-virtual {v2, p1}, Lcom/termux/view/GestureAndScaleRecognizer;->onTouchEvent(Landroid/view/MotionEvent;)V

    .line 614
    return v1

    .line 615
    :cond_1
    const/16 v2, 0x2002

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->isFromSource(I)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 616
    const/4 v2, 0x2

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->isButtonPressed(I)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 617
    if-nez v0, :cond_2

    invoke-virtual {p0}, Lcom/termux/view/TerminalView;->showContextMenu()Z

    .line 618
    :cond_2
    return v1

    .line 619
    :cond_3
    const/4 v2, 0x4

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->isButtonPressed(I)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_4

    .line 620
    invoke-virtual {p0}, Lcom/termux/view/TerminalView;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v4, "clipboard"

    invoke-virtual {v2, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/ClipboardManager;

    .line 621
    .local v2, "clipboardManager":Landroid/content/ClipboardManager;
    invoke-virtual {v2}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object v4

    .line 622
    .local v4, "clipData":Landroid/content/ClipData;
    if-eqz v4, :cond_6

    .line 623
    invoke-virtual {v4, v3}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v3

    .line 624
    .local v3, "clipItem":Landroid/content/ClipData$Item;
    if-eqz v3, :cond_6

    .line 625
    invoke-virtual {p0}, Lcom/termux/view/TerminalView;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/content/ClipData$Item;->coerceToText(Landroid/content/Context;)Ljava/lang/CharSequence;

    move-result-object v5

    .line 626
    .local v5, "text":Ljava/lang/CharSequence;
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_6

    iget-object v6, p0, Lcom/termux/view/TerminalView;->mEmulator:Lcom/termux/terminal/TerminalEmulator;

    invoke-interface {v5}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/termux/terminal/TerminalEmulator;->paste(Ljava/lang/String;)V

    goto :goto_1

    .line 629
    .end local v2    # "clipboardManager":Landroid/content/ClipboardManager;
    .end local v3    # "clipItem":Landroid/content/ClipData$Item;
    .end local v4    # "clipData":Landroid/content/ClipData;
    .end local v5    # "text":Ljava/lang/CharSequence;
    :cond_4
    iget-object v2, p0, Lcom/termux/view/TerminalView;->mEmulator:Lcom/termux/terminal/TerminalEmulator;

    invoke-virtual {v2}, Lcom/termux/terminal/TerminalEmulator;->isMouseTrackingActive()Z

    move-result v2

    if-eqz v2, :cond_6

    .line 630
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    packed-switch v2, :pswitch_data_0

    goto :goto_2

    .line 636
    :pswitch_0
    const/16 v2, 0x20

    invoke-virtual {p0, p1, v2, v1}, Lcom/termux/view/TerminalView;->sendMouseEventCode(Landroid/view/MotionEvent;IZ)V

    goto :goto_2

    .line 633
    :pswitch_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    if-nez v2, :cond_5

    const/4 v2, 0x1

    goto :goto_0

    :cond_5
    const/4 v2, 0x0

    :goto_0
    invoke-virtual {p0, p1, v3, v2}, Lcom/termux/view/TerminalView;->sendMouseEventCode(Landroid/view/MotionEvent;IZ)V

    .line 634
    goto :goto_2

    .line 629
    :cond_6
    :goto_1
    nop

    .line 642
    :cond_7
    :goto_2
    iget-object v2, p0, Lcom/termux/view/TerminalView;->mGestureRecognizer:Lcom/termux/view/GestureAndScaleRecognizer;

    invoke-virtual {v2, p1}, Lcom/termux/view/GestureAndScaleRecognizer;->onTouchEvent(Landroid/view/MotionEvent;)V

    .line 643
    return v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public declared-synchronized requestAutoFill([Ljava/lang/String;)V
    .locals 4
    .param p1, "autoFillHints"    # [Ljava/lang/String;

    monitor-enter p0

    .line 1166
    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 v1, 0x1a

    if-ge v0, v1, :cond_0

    monitor-exit p0

    return-void

    .line 1167
    :cond_0
    if-eqz p1, :cond_3

    :try_start_1
    array-length v0, p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v1, 0x1

    if-ge v0, v1, :cond_1

    goto :goto_1

    .line 1170
    :cond_1
    :try_start_2
    invoke-virtual {p0}, Lcom/termux/view/TerminalView;->getAutoFillManagerService()Landroid/view/autofill/AutofillManager;

    move-result-object v0

    .line 1171
    .local v0, "autofillManager":Landroid/view/autofill/AutofillManager;
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/view/autofill/AutofillManager;->isEnabled()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 1173
    iput v1, p0, Lcom/termux/view/TerminalView;->mAutoFillType:I

    .line 1176
    iput v1, p0, Lcom/termux/view/TerminalView;->mAutoFillImportance:I

    .line 1178
    iput-object p1, p0, Lcom/termux/view/TerminalView;->mAutoFillHints:[Ljava/lang/String;

    .line 1179
    invoke-virtual {v0, p0}, Landroid/view/autofill/AutofillManager;->requestAutofill(Landroid/view/View;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1183
    .end local v0    # "autofillManager":Landroid/view/autofill/AutofillManager;
    .end local p0    # "this":Lcom/termux/view/TerminalView;
    :cond_2
    goto :goto_0

    .line 1181
    :catch_0
    move-exception v0

    .line 1182
    .local v0, "e":Ljava/lang/Exception;
    :try_start_3
    iget-object v1, p0, Lcom/termux/view/TerminalView;->mClient:Lcom/termux/view/TerminalViewClient;

    const-string v2, "TerminalView"

    const-string v3, "Failed to request Autofill"

    invoke-interface {v1, v2, v3, v0}, Lcom/termux/view/TerminalViewClient;->logStackTraceWithMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Exception;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 1184
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_0
    monitor-exit p0

    return-void

    .line 1167
    :cond_3
    :goto_1
    monitor-exit p0

    return-void

    .line 1165
    .end local p1    # "autoFillHints":[Ljava/lang/String;
    :catchall_0
    move-exception p1

    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw p1
.end method

.method public declared-synchronized requestAutoFillPassword()V
    .locals 2

    monitor-enter p0

    .line 1160
    nop

    .line 1161
    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    const-string v0, "password"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 1162
    .end local p0    # "this":Lcom/termux/view/TerminalView;
    :cond_0
    const/4 v0, 0x0

    .line 1160
    :goto_0
    invoke-virtual {p0, v0}, Lcom/termux/view/TerminalView;->requestAutoFill([Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1163
    monitor-exit p0

    return-void

    .line 1159
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public declared-synchronized requestAutoFillUsername()V
    .locals 2

    monitor-enter p0

    .line 1154
    nop

    .line 1155
    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    const-string v0, "username"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 1156
    .end local p0    # "this":Lcom/termux/view/TerminalView;
    :cond_0
    const/4 v0, 0x0

    .line 1154
    :goto_0
    invoke-virtual {p0, v0}, Lcom/termux/view/TerminalView;->requestAutoFill([Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1157
    monitor-exit p0

    return-void

    .line 1153
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method sendMouseEventCode(Landroid/view/MotionEvent;IZ)V
    .locals 8
    .param p1, "e"    # Landroid/view/MotionEvent;
    .param p2, "button"    # I
    .param p3, "pressed"    # Z

    .line 558
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/termux/view/TerminalView;->getColumnAndRow(Landroid/view/MotionEvent;Z)[I

    move-result-object v1

    .line 559
    .local v1, "columnAndRow":[I
    aget v0, v1, v0

    const/4 v2, 0x1

    add-int/2addr v0, v2

    .line 560
    .local v0, "x":I
    aget v3, v1, v2

    add-int/2addr v3, v2

    .line 561
    .local v3, "y":I
    if-eqz p3, :cond_2

    const/16 v2, 0x41

    if-eq p2, v2, :cond_0

    const/16 v2, 0x40

    if-ne p2, v2, :cond_2

    .line 562
    :cond_0
    iget-wide v4, p0, Lcom/termux/view/TerminalView;->mMouseStartDownTime:J

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getDownTime()J

    move-result-wide v6

    cmp-long v2, v4, v6

    if-nez v2, :cond_1

    .line 563
    iget v0, p0, Lcom/termux/view/TerminalView;->mMouseScrollStartX:I

    .line 564
    iget v3, p0, Lcom/termux/view/TerminalView;->mMouseScrollStartY:I

    goto :goto_0

    .line 566
    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getDownTime()J

    move-result-wide v4

    iput-wide v4, p0, Lcom/termux/view/TerminalView;->mMouseStartDownTime:J

    .line 567
    iput v0, p0, Lcom/termux/view/TerminalView;->mMouseScrollStartX:I

    .line 568
    iput v3, p0, Lcom/termux/view/TerminalView;->mMouseScrollStartY:I

    .line 571
    :cond_2
    :goto_0
    iget-object v2, p0, Lcom/termux/view/TerminalView;->mEmulator:Lcom/termux/terminal/TerminalEmulator;

    invoke-virtual {v2, p2, v0, v3, p3}, Lcom/termux/terminal/TerminalEmulator;->sendMouseEvent(IIIZ)V

    .line 572
    return-void
.end method

.method public setIsTerminalViewKeyLoggingEnabled(Z)V
    .locals 0
    .param p1, "value"    # Z

    .line 280
    sput-boolean p1, Lcom/termux/view/TerminalView;->TERMINAL_VIEW_KEY_LOGGING_ENABLED:Z

    .line 281
    return-void
.end method

.method public declared-synchronized setTerminalCursorBlinkerRate(I)Z
    .locals 4
    .param p1, "blinkRate"    # I

    monitor-enter p0

    .line 1219
    if-eqz p1, :cond_1

    const/16 v0, 0x64

    if-lt p1, v0, :cond_0

    const/16 v0, 0x7d0

    if-le p1, v0, :cond_1

    .line 1220
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mClient:Lcom/termux/view/TerminalViewClient;

    const-string v1, "TerminalView"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "The cursor blink rate must be in between 100-2000: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lcom/termux/view/TerminalViewClient;->logError(Ljava/lang/String;Ljava/lang/String;)V

    .line 1221
    const/4 v0, 0x0

    iput v0, p0, Lcom/termux/view/TerminalView;->mTerminalCursorBlinkerRate:I

    .line 1222
    const/4 v0, 0x0

    .local v0, "result":Z
    goto :goto_0

    .line 1224
    .end local v0    # "result":Z
    .end local p0    # "this":Lcom/termux/view/TerminalView;
    :cond_1
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mClient:Lcom/termux/view/TerminalViewClient;

    const-string v1, "TerminalView"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Setting cursor blinker rate to "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lcom/termux/view/TerminalViewClient;->logVerbose(Ljava/lang/String;Ljava/lang/String;)V

    .line 1225
    iput p1, p0, Lcom/termux/view/TerminalView;->mTerminalCursorBlinkerRate:I

    .line 1226
    const/4 v0, 0x1

    .line 1229
    .restart local v0    # "result":Z
    :goto_0
    iget v1, p0, Lcom/termux/view/TerminalView;->mTerminalCursorBlinkerRate:I

    if-nez v1, :cond_2

    .line 1230
    iget-object v1, p0, Lcom/termux/view/TerminalView;->mClient:Lcom/termux/view/TerminalViewClient;

    const-string v2, "TerminalView"

    const-string v3, "Cursor blinker disabled"

    invoke-interface {v1, v2, v3}, Lcom/termux/view/TerminalViewClient;->logVerbose(Ljava/lang/String;Ljava/lang/String;)V

    .line 1231
    invoke-direct {p0}, Lcom/termux/view/TerminalView;->stopTerminalCursorBlinker()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1234
    :cond_2
    monitor-exit p0

    return v0

    .line 1218
    .end local v0    # "result":Z
    .end local p1    # "blinkRate":I
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized setTerminalCursorBlinkerState(ZZ)V
    .locals 4
    .param p1, "start"    # Z
    .param p2, "startOnlyIfCursorEnabled"    # Z

    monitor-enter p0

    .line 1288
    :try_start_0
    invoke-direct {p0}, Lcom/termux/view/TerminalView;->stopTerminalCursorBlinker()V

    .line 1290
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mEmulator:Lcom/termux/terminal/TerminalEmulator;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    monitor-exit p0

    return-void

    .line 1292
    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mEmulator:Lcom/termux/terminal/TerminalEmulator;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/termux/terminal/TerminalEmulator;->setCursorBlinkingEnabled(Z)V

    .line 1294
    if-eqz p1, :cond_7

    .line 1296
    iget v0, p0, Lcom/termux/view/TerminalView;->mTerminalCursorBlinkerRate:I

    const/16 v1, 0x64

    if-lt v0, v1, :cond_6

    iget v0, p0, Lcom/termux/view/TerminalView;->mTerminalCursorBlinkerRate:I

    const/16 v1, 0x7d0

    if-le v0, v1, :cond_1

    goto :goto_0

    .line 1299
    :cond_1
    if-eqz p2, :cond_3

    iget-object v0, p0, Lcom/termux/view/TerminalView;->mEmulator:Lcom/termux/terminal/TerminalEmulator;

    invoke-virtual {v0}, Lcom/termux/terminal/TerminalEmulator;->isCursorEnabled()Z

    move-result v0

    if-nez v0, :cond_3

    .line 1300
    sget-boolean v0, Lcom/termux/view/TerminalView;->TERMINAL_VIEW_KEY_LOGGING_ENABLED:Z

    if-eqz v0, :cond_2

    .line 1301
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mClient:Lcom/termux/view/TerminalViewClient;

    const-string v1, "TerminalView"

    const-string v2, "Ignoring call to start cursor blinker since cursor is not enabled"

    invoke-interface {v0, v1, v2}, Lcom/termux/view/TerminalViewClient;->logVerbose(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1302
    .end local p0    # "this":Lcom/termux/view/TerminalView;
    :cond_2
    monitor-exit p0

    return-void

    .line 1306
    :cond_3
    :try_start_2
    sget-boolean v0, Lcom/termux/view/TerminalView;->TERMINAL_VIEW_KEY_LOGGING_ENABLED:Z

    if-eqz v0, :cond_4

    .line 1307
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mClient:Lcom/termux/view/TerminalViewClient;

    const-string v1, "TerminalView"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Starting cursor blinker with the blink rate "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/termux/view/TerminalView;->mTerminalCursorBlinkerRate:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lcom/termux/view/TerminalViewClient;->logVerbose(Ljava/lang/String;Ljava/lang/String;)V

    .line 1308
    :cond_4
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mTerminalCursorBlinkerHandler:Landroid/os/Handler;

    if-nez v0, :cond_5

    .line 1309
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/termux/view/TerminalView;->mTerminalCursorBlinkerHandler:Landroid/os/Handler;

    .line 1310
    :cond_5
    new-instance v0, Lcom/termux/view/TerminalView$TerminalCursorBlinkerRunnable;

    iget-object v1, p0, Lcom/termux/view/TerminalView;->mEmulator:Lcom/termux/terminal/TerminalEmulator;

    iget v2, p0, Lcom/termux/view/TerminalView;->mTerminalCursorBlinkerRate:I

    invoke-direct {v0, p0, v1, v2}, Lcom/termux/view/TerminalView$TerminalCursorBlinkerRunnable;-><init>(Lcom/termux/view/TerminalView;Lcom/termux/terminal/TerminalEmulator;I)V

    iput-object v0, p0, Lcom/termux/view/TerminalView;->mTerminalCursorBlinkerRunnable:Lcom/termux/view/TerminalView$TerminalCursorBlinkerRunnable;

    .line 1311
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mEmulator:Lcom/termux/terminal/TerminalEmulator;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/termux/terminal/TerminalEmulator;->setCursorBlinkingEnabled(Z)V

    .line 1312
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mTerminalCursorBlinkerRunnable:Lcom/termux/view/TerminalView$TerminalCursorBlinkerRunnable;

    invoke-virtual {v0}, Lcom/termux/view/TerminalView$TerminalCursorBlinkerRunnable;->run()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    .line 1297
    :cond_6
    :goto_0
    monitor-exit p0

    return-void

    .line 1314
    :cond_7
    :goto_1
    monitor-exit p0

    return-void

    .line 1287
    .end local p1    # "start":Z
    .end local p2    # "startOnlyIfCursorEnabled":Z
    :catchall_0
    move-exception p1

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p1
.end method

.method public setTerminalViewClient(Lcom/termux/view/TerminalViewClient;)V
    .locals 0
    .param p1, "client"    # Lcom/termux/view/TerminalViewClient;

    .line 271
    iput-object p1, p0, Lcom/termux/view/TerminalView;->mClient:Lcom/termux/view/TerminalViewClient;

    .line 272
    return-void
.end method

.method public setTextSize(I)V
    .locals 2
    .param p1, "textSize"    # I

    .line 516
    new-instance v0, Lcom/termux/view/TerminalRenderer;

    iget-object v1, p0, Lcom/termux/view/TerminalView;->mRenderer:Lcom/termux/view/TerminalRenderer;

    if-nez v1, :cond_0

    sget-object v1, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/termux/view/TerminalView;->mRenderer:Lcom/termux/view/TerminalRenderer;

    iget-object v1, v1, Lcom/termux/view/TerminalRenderer;->mTypeface:Landroid/graphics/Typeface;

    :goto_0
    invoke-direct {v0, p1, v1}, Lcom/termux/view/TerminalRenderer;-><init>(ILandroid/graphics/Typeface;)V

    iput-object v0, p0, Lcom/termux/view/TerminalView;->mRenderer:Lcom/termux/view/TerminalRenderer;

    .line 517
    invoke-virtual {p0}, Lcom/termux/view/TerminalView;->updateSize()V

    .line 518
    return-void
.end method

.method public setTopRow(I)V
    .locals 1
    .param p1, "topRow"    # I

    .line 1071
    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/termux/view/TerminalView;->setTopRow(IZ)V

    .line 1072
    return-void
.end method

.method public setTopRow(IZ)V
    .locals 2
    .param p1, "topRow"    # I
    .param p2, "updateEmulator"    # Z

    .line 1075
    iput p1, p0, Lcom/termux/view/TerminalView;->mTopRow:I

    .line 1076
    if-eqz p2, :cond_0

    iget-object v0, p0, Lcom/termux/view/TerminalView;->mEmulator:Lcom/termux/terminal/TerminalEmulator;

    if-eqz v0, :cond_0

    .line 1077
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mEmulator:Lcom/termux/terminal/TerminalEmulator;

    iget v1, p0, Lcom/termux/view/TerminalView;->mTopRow:I

    invoke-virtual {v0, v1}, Lcom/termux/terminal/TerminalEmulator;->setTopRow(I)V

    .line 1079
    :cond_0
    return-void
.end method

.method public setTypeface(Landroid/graphics/Typeface;)V
    .locals 2
    .param p1, "newTypeface"    # Landroid/graphics/Typeface;

    .line 521
    new-instance v0, Lcom/termux/view/TerminalRenderer;

    iget-object v1, p0, Lcom/termux/view/TerminalView;->mRenderer:Lcom/termux/view/TerminalRenderer;

    iget v1, v1, Lcom/termux/view/TerminalRenderer;->mTextSize:I

    invoke-direct {v0, v1, p1}, Lcom/termux/view/TerminalRenderer;-><init>(ILandroid/graphics/Typeface;)V

    iput-object v0, p0, Lcom/termux/view/TerminalView;->mRenderer:Lcom/termux/view/TerminalRenderer;

    .line 522
    invoke-virtual {p0}, Lcom/termux/view/TerminalView;->updateSize()V

    .line 523
    invoke-virtual {p0}, Lcom/termux/view/TerminalView;->invalidate()V

    .line 524
    return-void
.end method

.method public startTextSelectionMode(Landroid/view/MotionEvent;)V
    .locals 2
    .param p1, "event"    # Landroid/view/MotionEvent;

    .line 1430
    invoke-virtual {p0}, Lcom/termux/view/TerminalView;->requestFocus()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1431
    return-void

    .line 1434
    :cond_0
    invoke-direct {p0, p1}, Lcom/termux/view/TerminalView;->showTextSelectionCursors(Landroid/view/MotionEvent;)V

    .line 1435
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mClient:Lcom/termux/view/TerminalViewClient;

    invoke-virtual {p0}, Lcom/termux/view/TerminalView;->isSelectingText()Z

    move-result v1

    invoke-interface {v0, v1}, Lcom/termux/view/TerminalViewClient;->copyModeChanged(Z)V

    .line 1437
    invoke-virtual {p0}, Lcom/termux/view/TerminalView;->invalidate()V

    .line 1438
    return-void
.end method

.method public stopTextSelectionMode()V
    .locals 2

    .line 1441
    invoke-direct {p0}, Lcom/termux/view/TerminalView;->hideTextSelectionCursors()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1442
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mClient:Lcom/termux/view/TerminalViewClient;

    invoke-virtual {p0}, Lcom/termux/view/TerminalView;->isSelectingText()Z

    move-result v1

    invoke-interface {v0, v1}, Lcom/termux/view/TerminalViewClient;->copyModeChanged(Z)V

    .line 1443
    invoke-virtual {p0}, Lcom/termux/view/TerminalView;->invalidate()V

    .line 1445
    :cond_0
    return-void
.end method

.method public unsetStoredSelectedText()V
    .locals 1

    .line 1418
    iget-object v0, p0, Lcom/termux/view/TerminalView;->mTextSelectionCursorController:Lcom/termux/view/textselection/TextSelectionCursorController;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/termux/view/TerminalView;->mTextSelectionCursorController:Lcom/termux/view/textselection/TextSelectionCursorController;

    invoke-virtual {v0}, Lcom/termux/view/textselection/TextSelectionCursorController;->unsetStoredSelectedText()V

    .line 1419
    :cond_0
    return-void
.end method

.method public updateFloatingToolbarVisibility(Landroid/view/MotionEvent;)V
    .locals 2
    .param p1, "event"    # Landroid/view/MotionEvent;

    .line 1508
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_0

    invoke-direct {p0}, Lcom/termux/view/TerminalView;->getTextSelectionActionMode()Landroid/view/ActionMode;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1509
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 1511
    :pswitch_0
    invoke-virtual {p0}, Lcom/termux/view/TerminalView;->hideFloatingToolbar()V

    .line 1512
    goto :goto_0

    .line 1515
    :pswitch_1
    invoke-direct {p0}, Lcom/termux/view/TerminalView;->showFloatingToolbar()V

    .line 1518
    :cond_0
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public updateSize()V
    .locals 8

    .line 986
    invoke-virtual {p0}, Lcom/termux/view/TerminalView;->getWidth()I

    move-result v0

    .line 987
    .local v0, "viewWidth":I
    invoke-virtual {p0}, Lcom/termux/view/TerminalView;->getHeight()I

    move-result v1

    .line 988
    .local v1, "viewHeight":I
    if-eqz v0, :cond_5

    if-eqz v1, :cond_5

    iget-object v2, p0, Lcom/termux/view/TerminalView;->mTermSession:Lcom/termux/terminal/TerminalSession;

    if-nez v2, :cond_0

    goto/16 :goto_0

    .line 991
    :cond_0
    int-to-float v2, v0

    iget-object v3, p0, Lcom/termux/view/TerminalView;->mRenderer:Lcom/termux/view/TerminalRenderer;

    iget v3, v3, Lcom/termux/view/TerminalRenderer;->mFontWidth:F

    div-float/2addr v2, v3

    float-to-int v2, v2

    const/4 v3, 0x4

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 992
    .local v2, "newColumns":I
    iget-object v4, p0, Lcom/termux/view/TerminalView;->mRenderer:Lcom/termux/view/TerminalRenderer;

    iget v4, v4, Lcom/termux/view/TerminalRenderer;->mFontLineSpacingAndAscent:I

    sub-int v4, v1, v4

    iget-object v5, p0, Lcom/termux/view/TerminalView;->mRenderer:Lcom/termux/view/TerminalRenderer;

    iget v5, v5, Lcom/termux/view/TerminalRenderer;->mFontLineSpacing:I

    div-int/2addr v4, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 994
    .local v3, "newRows":I
    iget-object v4, p0, Lcom/termux/view/TerminalView;->mEmulator:Lcom/termux/terminal/TerminalEmulator;

    if-eqz v4, :cond_1

    iget-object v4, p0, Lcom/termux/view/TerminalView;->mEmulator:Lcom/termux/terminal/TerminalEmulator;

    iget v4, v4, Lcom/termux/terminal/TerminalEmulator;->mColumns:I

    if-ne v2, v4, :cond_1

    iget-object v4, p0, Lcom/termux/view/TerminalView;->mEmulator:Lcom/termux/terminal/TerminalEmulator;

    iget v4, v4, Lcom/termux/terminal/TerminalEmulator;->mRows:I

    if-eq v3, v4, :cond_4

    .line 995
    :cond_1
    iget-object v4, p0, Lcom/termux/view/TerminalView;->mTermSession:Lcom/termux/terminal/TerminalSession;

    iget-object v5, p0, Lcom/termux/view/TerminalView;->mRenderer:Lcom/termux/view/TerminalRenderer;

    invoke-virtual {v5}, Lcom/termux/view/TerminalRenderer;->getFontWidth()F

    move-result v5

    float-to-int v5, v5

    iget-object v6, p0, Lcom/termux/view/TerminalView;->mRenderer:Lcom/termux/view/TerminalRenderer;

    invoke-virtual {v6}, Lcom/termux/view/TerminalRenderer;->getFontLineSpacing()I

    move-result v6

    invoke-virtual {v4, v2, v3, v5, v6}, Lcom/termux/terminal/TerminalSession;->updateSize(IIII)V

    .line 996
    iget-object v4, p0, Lcom/termux/view/TerminalView;->mTermSession:Lcom/termux/terminal/TerminalSession;

    invoke-virtual {v4}, Lcom/termux/terminal/TerminalSession;->getEmulator()Lcom/termux/terminal/TerminalEmulator;

    move-result-object v4

    iput-object v4, p0, Lcom/termux/view/TerminalView;->mEmulator:Lcom/termux/terminal/TerminalEmulator;

    .line 997
    iget-object v4, p0, Lcom/termux/view/TerminalView;->mClient:Lcom/termux/view/TerminalViewClient;

    invoke-interface {v4}, Lcom/termux/view/TerminalViewClient;->onEmulatorSet()V

    .line 1000
    iget-object v4, p0, Lcom/termux/view/TerminalView;->mTerminalCursorBlinkerRunnable:Lcom/termux/view/TerminalView$TerminalCursorBlinkerRunnable;

    if-eqz v4, :cond_2

    .line 1001
    iget-object v4, p0, Lcom/termux/view/TerminalView;->mTerminalCursorBlinkerRunnable:Lcom/termux/view/TerminalView$TerminalCursorBlinkerRunnable;

    iget-object v5, p0, Lcom/termux/view/TerminalView;->mEmulator:Lcom/termux/terminal/TerminalEmulator;

    invoke-virtual {v4, v5}, Lcom/termux/view/TerminalView$TerminalCursorBlinkerRunnable;->setEmulator(Lcom/termux/terminal/TerminalEmulator;)V

    .line 1006
    :cond_2
    const/4 v4, 0x0

    .line 1007
    .local v4, "topRow":I
    iget-object v5, p0, Lcom/termux/view/TerminalView;->mEmulator:Lcom/termux/terminal/TerminalEmulator;

    if-eqz v5, :cond_3

    .line 1008
    iget-object v5, p0, Lcom/termux/view/TerminalView;->mEmulator:Lcom/termux/terminal/TerminalEmulator;

    invoke-virtual {v5}, Lcom/termux/terminal/TerminalEmulator;->getScreen()Lcom/termux/terminal/TerminalBuffer;

    move-result-object v5

    invoke-virtual {v5}, Lcom/termux/terminal/TerminalBuffer;->getActiveTranscriptRows()I

    move-result v5

    .line 1009
    .local v5, "rowsInHistory":I
    iget-object v6, p0, Lcom/termux/view/TerminalView;->mEmulator:Lcom/termux/terminal/TerminalEmulator;

    invoke-virtual {v6}, Lcom/termux/terminal/TerminalEmulator;->getTopRow()I

    move-result v6

    .line 1010
    .local v6, "cachedTopRow":I
    neg-int v7, v5

    if-lt v6, v7, :cond_3

    .line 1011
    move v4, v6

    .line 1014
    .end local v5    # "rowsInHistory":I
    .end local v6    # "cachedTopRow":I
    :cond_3
    invoke-virtual {p0, v4}, Lcom/termux/view/TerminalView;->setTopRow(I)V

    .line 1016
    const/4 v5, 0x0

    invoke-virtual {p0, v5, v5}, Lcom/termux/view/TerminalView;->scrollTo(II)V

    .line 1017
    invoke-virtual {p0}, Lcom/termux/view/TerminalView;->invalidate()V

    .line 1019
    .end local v4    # "topRow":I
    :cond_4
    return-void

    .line 988
    .end local v2    # "newColumns":I
    .end local v3    # "newRows":I
    :cond_5
    :goto_0
    return-void
.end method
