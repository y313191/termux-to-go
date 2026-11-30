.class public final Lcom/termux/terminal/TerminalEmulator;
.super Ljava/lang/Object;
.source "TerminalEmulator.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/termux/terminal/TerminalEmulator$SavedScreenState;
    }
.end annotation


# static fields
.field private static final DECSET_BIT_APPLICATION_CURSOR_KEYS:I = 0x1

.field private static final DECSET_BIT_APPLICATION_KEYPAD:I = 0x20

.field private static final DECSET_BIT_AUTOWRAP:I = 0x8

.field private static final DECSET_BIT_BRACKETED_PASTE_MODE:I = 0x400

.field private static final DECSET_BIT_CURSOR_ENABLED:I = 0x10

.field private static final DECSET_BIT_LEFTRIGHT_MARGIN_MODE:I = 0x800

.field private static final DECSET_BIT_MOUSE_PROTOCOL_SGR:I = 0x200

.field private static final DECSET_BIT_MOUSE_TRACKING_BUTTON_EVENT:I = 0x80

.field private static final DECSET_BIT_MOUSE_TRACKING_PRESS_RELEASE:I = 0x40

.field private static final DECSET_BIT_ORIGIN_MODE:I = 0x4

.field private static final DECSET_BIT_RECTANGULAR_CHANGEATTRIBUTE:I = 0x1000

.field private static final DECSET_BIT_REVERSE_VIDEO:I = 0x2

.field private static final DECSET_BIT_SEND_FOCUS_EVENTS:I = 0x100

.field public static final DEFAULT_TERMINAL_CURSOR_STYLE:I = 0x0

.field public static final DEFAULT_TERMINAL_TRANSCRIPT_ROWS:I = 0x7d0

.field private static final ESC:I = 0x1

.field private static final ESC_APC:I = 0x14

.field private static final ESC_APC__ESC:I = 0x15

.field private static final ESC_CSI:I = 0x6

.field private static final ESC_CSI_ARGS_ASTERIX:I = 0x10

.field private static final ESC_CSI_ARGS_SPACE:I = 0xf

.field private static final ESC_CSI_BIGGERTHAN:I = 0xc

.field private static final ESC_CSI_DOLLAR:I = 0x8

.field private static final ESC_CSI_DOUBLE_QUOTE:I = 0x11

.field private static final ESC_CSI_EXCLAMATION:I = 0x13

.field private static final ESC_CSI_QUESTIONMARK:I = 0x7

.field private static final ESC_CSI_QUESTIONMARK_ARG_DOLLAR:I = 0xe

.field private static final ESC_CSI_SINGLE_QUOTE:I = 0x12

.field private static final ESC_CSI_UNSUPPORTED_INTERMEDIATE_BYTE:I = 0x17

.field private static final ESC_CSI_UNSUPPORTED_PARAMETER_BYTE:I = 0x16

.field private static final ESC_DCS:I = 0xd

.field private static final ESC_NONE:I = 0x0

.field private static final ESC_OSC:I = 0xa

.field private static final ESC_OSC__ESC:I = 0xb

.field private static final ESC_PERCENT:I = 0x9

.field private static final ESC_POUND:I = 0x2

.field private static final ESC_SELECT_LEFT_PAREN:I = 0x3

.field private static final ESC_SELECT_RIGHT_PAREN:I = 0x4

.field private static final LOG_ESCAPE_SEQUENCES:Z = false

.field private static final LOG_TAG:Ljava/lang/String; = "TerminalEmulator"

.field private static final MAX_ESCAPE_PARAMETERS:I = 0x20

.field public static final MOUSE_LEFT_BUTTON:I = 0x0

.field public static final MOUSE_LEFT_BUTTON_MOVED:I = 0x20

.field public static final MOUSE_WHEELDOWN_BUTTON:I = 0x41

.field public static final MOUSE_WHEELUP_BUTTON:I = 0x40

.field private static final SIXEL_ARGS__INITIAL_CAPACITY:I = 0x100

.field private static final TERMINAL_CONTROL_ARGS__DEFAULT_MAX_LENGTH:I = 0x4000

.field private static final TERMINAL_CONTROL_ARGS__INITIAL_CAPACITY:I = 0x10

.field public static final TERMINAL_CURSOR_STYLES_LIST:[Ljava/lang/Integer;

.field public static final TERMINAL_CURSOR_STYLE_BAR:I = 0x2

.field public static final TERMINAL_CURSOR_STYLE_BLOCK:I = 0x0

.field public static final TERMINAL_CURSOR_STYLE_UNDERLINE:I = 0x1

.field public static final TERMINAL_TRANSCRIPT_ROWS_MAX:I = 0xc350

.field public static final TERMINAL_TRANSCRIPT_ROWS_MIN:I = 0x64

.field public static final UNICODE_REPLACEMENT_CHAR:I = 0xfffd


# instance fields
.field private ESC_DCS__CHECK_IF_SIXEL:Z

.field private ESC_DCS__ESC:Z

.field private ESC_DCS__SIXEL:Z

.field private mAboutToAutoWrap:Z

.field final mAltBuffer:Lcom/termux/terminal/TerminalBuffer;

.field private mArgIndex:I

.field private final mArgs:[I

.field private mArgsSubParamsBitSet:I

.field private mAutoScrollDisabled:Z

.field mBackColor:I

.field private mBottomMargin:I

.field private mCellHeightPixels:I

.field private mCellWidthPixels:I

.field mClient:Lcom/termux/terminal/TerminalSessionClient;

.field public final mColors:Lcom/termux/terminal/TerminalColors;

.field public mColumns:I

.field private mContinueSequence:Z

.field private mCurrentDecSetFlags:I

.field private mCursorBlinkState:Z

.field private mCursorBlinkingEnabled:Z

.field private mCursorCol:I

.field private mCursorRow:I

.field private mCursorStyle:I

.field mEffect:I

.field private mEscapeState:I

.field mForeColor:I

.field private mITermImage:Lcom/termux/terminal/ITermImage;

.field private mIgnoreCrLfForOsc:Z

.field private mInsertMode:Z

.field private mIsFastPathDcs:Z

.field private mIsFastPathOsc:Z

.field private mLastEmittedCodePoint:I

.field private mLeftMargin:I

.field private final mMainBuffer:Lcom/termux/terminal/TerminalBuffer;

.field private mOscType:I

.field private mRightMargin:I

.field public mRows:I

.field private mSavedDecSetFlags:I

.field private final mSavedStateAlt:Lcom/termux/terminal/TerminalEmulator$SavedScreenState;

.field private final mSavedStateMain:Lcom/termux/terminal/TerminalEmulator$SavedScreenState;

.field private mScreen:Lcom/termux/terminal/TerminalBuffer;

.field private mScrollCounter:I

.field private final mSession:Lcom/termux/terminal/TerminalOutput;

.field private mSixelArgsCapacity:Ljava/lang/Integer;

.field private mSixelCommandPartNum:I

.field private mTabStop:[Z

.field private mTerminalControlArgs:Ljava/lang/StringBuilder;

.field private mTerminalControlArgsMaxLength:I

.field private mTitle:Ljava/lang/String;

.field private final mTitleStack:Ljava/util/Stack;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Stack<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mTopMargin:I

.field private mTopRow:I

.field mUnderlineColor:I

.field private mUseLineDrawingG0:Z

.field private mUseLineDrawingG1:Z

.field private mUseLineDrawingUsesG0:Z

.field private mUtf8Index:B

.field private final mUtf8InputBuffer:[B

.field private mUtf8ToFollow:B


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 239
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v6, 0x3

    new-array v6, v6, [Ljava/lang/Integer;

    aput-object v1, v6, v0

    aput-object v3, v6, v2

    aput-object v5, v6, v4

    sput-object v6, Lcom/termux/terminal/TerminalEmulator;->TERMINAL_CURSOR_STYLES_LIST:[Ljava/lang/Integer;

    return-void
.end method

.method public constructor <init>(Lcom/termux/terminal/TerminalOutput;IIIILjava/lang/Integer;Lcom/termux/terminal/TerminalSessionClient;)V
    .locals 4
    .param p1, "session"    # Lcom/termux/terminal/TerminalOutput;
    .param p2, "columns"    # I
    .param p3, "rows"    # I
    .param p4, "cellWidthPixels"    # I
    .param p5, "cellHeightPixels"    # I
    .param p6, "transcriptRows"    # Ljava/lang/Integer;
    .param p7, "client"    # Lcom/termux/terminal/TerminalSessionClient;

    .line 496
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 216
    new-instance v0, Ljava/util/Stack;

    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    iput-object v0, p0, Lcom/termux/terminal/TerminalEmulator;->mTitleStack:Ljava/util/Stack;

    .line 242
    const/4 v0, 0x0

    iput v0, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorStyle:I

    .line 265
    const/16 v1, 0x20

    new-array v1, v1, [I

    iput-object v1, p0, Lcom/termux/terminal/TerminalEmulator;->mArgs:[I

    .line 267
    iput v0, p0, Lcom/termux/terminal/TerminalEmulator;->mArgsSubParamsBitSet:I

    .line 285
    const/16 v1, 0x4000

    iput v1, p0, Lcom/termux/terminal/TerminalEmulator;->mTerminalControlArgsMaxLength:I

    .line 288
    new-instance v1, Ljava/lang/StringBuilder;

    const/16 v2, 0x10

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    iput-object v1, p0, Lcom/termux/terminal/TerminalEmulator;->mTerminalControlArgs:Ljava/lang/StringBuilder;

    .line 297
    const/4 v1, -0x1

    iput v1, p0, Lcom/termux/terminal/TerminalEmulator;->mOscType:I

    .line 305
    iput-boolean v0, p0, Lcom/termux/terminal/TerminalEmulator;->mIsFastPathOsc:Z

    .line 313
    iput-boolean v0, p0, Lcom/termux/terminal/TerminalEmulator;->mIgnoreCrLfForOsc:Z

    .line 322
    iput-boolean v0, p0, Lcom/termux/terminal/TerminalEmulator;->mIsFastPathDcs:Z

    .line 325
    iput-boolean v0, p0, Lcom/termux/terminal/TerminalEmulator;->ESC_DCS__ESC:Z

    .line 329
    iput-boolean v0, p0, Lcom/termux/terminal/TerminalEmulator;->ESC_DCS__SIXEL:Z

    .line 332
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/termux/terminal/TerminalEmulator;->ESC_DCS__CHECK_IF_SIXEL:Z

    .line 365
    new-instance v3, Lcom/termux/terminal/TerminalEmulator$SavedScreenState;

    invoke-direct {v3}, Lcom/termux/terminal/TerminalEmulator$SavedScreenState;-><init>()V

    iput-object v3, p0, Lcom/termux/terminal/TerminalEmulator;->mSavedStateMain:Lcom/termux/terminal/TerminalEmulator$SavedScreenState;

    .line 366
    new-instance v3, Lcom/termux/terminal/TerminalEmulator$SavedScreenState;

    invoke-direct {v3}, Lcom/termux/terminal/TerminalEmulator$SavedScreenState;-><init>()V

    iput-object v3, p0, Lcom/termux/terminal/TerminalEmulator;->mSavedStateAlt:Lcom/termux/terminal/TerminalEmulator$SavedScreenState;

    .line 369
    iput-boolean v2, p0, Lcom/termux/terminal/TerminalEmulator;->mUseLineDrawingUsesG0:Z

    .line 428
    iput v0, p0, Lcom/termux/terminal/TerminalEmulator;->mScrollCounter:I

    .line 437
    const/4 v0, 0x4

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/termux/terminal/TerminalEmulator;->mUtf8InputBuffer:[B

    .line 438
    iput v1, p0, Lcom/termux/terminal/TerminalEmulator;->mLastEmittedCodePoint:I

    .line 440
    new-instance v0, Lcom/termux/terminal/TerminalColors;

    invoke-direct {v0}, Lcom/termux/terminal/TerminalColors;-><init>()V

    iput-object v0, p0, Lcom/termux/terminal/TerminalEmulator;->mColors:Lcom/termux/terminal/TerminalColors;

    .line 497
    iput-object p1, p0, Lcom/termux/terminal/TerminalEmulator;->mSession:Lcom/termux/terminal/TerminalOutput;

    .line 498
    new-instance v0, Lcom/termux/terminal/TerminalBuffer;

    invoke-direct {p0, p6}, Lcom/termux/terminal/TerminalEmulator;->getTerminalTranscriptRows(Ljava/lang/Integer;)I

    move-result v1

    invoke-direct {v0, p7, p2, v1, p3}, Lcom/termux/terminal/TerminalBuffer;-><init>(Lcom/termux/terminal/TerminalSessionClient;III)V

    iput-object v0, p0, Lcom/termux/terminal/TerminalEmulator;->mMainBuffer:Lcom/termux/terminal/TerminalBuffer;

    iput-object v0, p0, Lcom/termux/terminal/TerminalEmulator;->mScreen:Lcom/termux/terminal/TerminalBuffer;

    .line 499
    new-instance v0, Lcom/termux/terminal/TerminalBuffer;

    invoke-direct {v0, p7, p2, p3, p3}, Lcom/termux/terminal/TerminalBuffer;-><init>(Lcom/termux/terminal/TerminalSessionClient;III)V

    iput-object v0, p0, Lcom/termux/terminal/TerminalEmulator;->mAltBuffer:Lcom/termux/terminal/TerminalBuffer;

    .line 500
    iput-object p7, p0, Lcom/termux/terminal/TerminalEmulator;->mClient:Lcom/termux/terminal/TerminalSessionClient;

    .line 501
    iput p3, p0, Lcom/termux/terminal/TerminalEmulator;->mRows:I

    .line 502
    iput p2, p0, Lcom/termux/terminal/TerminalEmulator;->mColumns:I

    .line 503
    iput p4, p0, Lcom/termux/terminal/TerminalEmulator;->mCellWidthPixels:I

    .line 504
    iput p5, p0, Lcom/termux/terminal/TerminalEmulator;->mCellHeightPixels:I

    .line 505
    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mColumns:I

    new-array v0, v0, [Z

    iput-object v0, p0, Lcom/termux/terminal/TerminalEmulator;->mTabStop:[Z

    .line 506
    invoke-virtual {p0}, Lcom/termux/terminal/TerminalEmulator;->reset()V

    .line 507
    return-void
.end method

.method private blockClear(III)V
    .locals 1
    .param p1, "sx"    # I
    .param p2, "sy"    # I
    .param p3, "w"    # I

    .line 3018
    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/termux/terminal/TerminalEmulator;->blockClear(IIII)V

    .line 3019
    return-void
.end method

.method private blockClear(IIII)V
    .locals 8
    .param p1, "sx"    # I
    .param p2, "sy"    # I
    .param p3, "w"    # I
    .param p4, "h"    # I

    .line 3022
    iget-object v0, p0, Lcom/termux/terminal/TerminalEmulator;->mScreen:Lcom/termux/terminal/TerminalBuffer;

    const/16 v5, 0x20

    invoke-direct {p0}, Lcom/termux/terminal/TerminalEmulator;->getStyle()J

    move-result-wide v6

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    .end local p1    # "sx":I
    .end local p2    # "sy":I
    .end local p3    # "w":I
    .end local p4    # "h":I
    .local v1, "sx":I
    .local v2, "sy":I
    .local v3, "w":I
    .local v4, "h":I
    invoke-virtual/range {v0 .. v7}, Lcom/termux/terminal/TerminalBuffer;->blockSet(IIIIIJ)V

    .line 3023
    return-void
.end method

.method private clearTerminalControlArgs()V
    .locals 2

    .line 3177
    const/16 v0, 0x4000

    iput v0, p0, Lcom/termux/terminal/TerminalEmulator;->mTerminalControlArgsMaxLength:I

    .line 3179
    iget-object v0, p0, Lcom/termux/terminal/TerminalEmulator;->mTerminalControlArgs:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->capacity()I

    move-result v0

    const/16 v1, 0x10

    if-gt v0, v1, :cond_0

    .line 3182
    iget-object v0, p0, Lcom/termux/terminal/TerminalEmulator;->mTerminalControlArgs:Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    goto :goto_0

    .line 3191
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    iput-object v0, p0, Lcom/termux/terminal/TerminalEmulator;->mTerminalControlArgs:Ljava/lang/StringBuilder;

    .line 3193
    :goto_0
    return-void
.end method

.method private collectTerminalControlArgs(I)Z
    .locals 10
    .param p1, "b"    # I

    .line 3150
    iget-object v0, p0, Lcom/termux/terminal/TerminalEmulator;->mTerminalControlArgs:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mTerminalControlArgsMaxLength:I

    const-string v2, "...\' with length "

    const/16 v3, 0x64

    const-string v4, ") and args string \'"

    const-string v5, "\' (numeric value="

    const-string v6, "TerminalEmulator"

    const/4 v7, 0x0

    if-ge v0, v1, :cond_1

    .line 3153
    :try_start_0
    iget-object v0, p0, Lcom/termux/terminal/TerminalEmulator;->mTerminalControlArgs:Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->appendCodePoint(I)Ljava/lang/StringBuilder;

    .line 3154
    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mEscapeState:I

    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->continueSequence(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3155
    const/4 v0, 0x1

    return v0

    .line 3156
    :catchall_0
    move-exception v0

    .line 3157
    .local v0, "t":Ljava/lang/Throwable;
    instance-of v1, v0, Ljava/lang/OutOfMemoryError;

    if-eqz v1, :cond_0

    invoke-static {}, Ljava/lang/System;->gc()V

    .line 3158
    :cond_0
    iget-object v1, p0, Lcom/termux/terminal/TerminalEmulator;->mClient:Lcom/termux/terminal/TerminalSessionClient;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Terminal control args collect failed for char \'"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    int-to-char v9, p1

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/termux/terminal/TerminalEmulator;->mTerminalControlArgs:Ljava/lang/StringBuilder;

    iget-object v8, p0, Lcom/termux/terminal/TerminalEmulator;->mTerminalControlArgs:Ljava/lang/StringBuilder;

    .line 3160
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->length()I

    move-result v8

    invoke-static {v3, v8}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-virtual {v5, v7, v3}, Ljava/lang/StringBuilder;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/termux/terminal/TerminalEmulator;->mTerminalControlArgs:Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ": "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 3161
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 3158
    invoke-static {v1, v6, v2}, Lcom/termux/terminal/Logger;->logError(Lcom/termux/terminal/TerminalSessionClient;Ljava/lang/String;Ljava/lang/String;)V

    .line 3162
    .end local v0    # "t":Ljava/lang/Throwable;
    goto :goto_0

    .line 3164
    :cond_1
    iget-object v0, p0, Lcom/termux/terminal/TerminalEmulator;->mClient:Lcom/termux/terminal/TerminalSessionClient;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Terminal control args input will overflow max args length "

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v8, p0, Lcom/termux/terminal/TerminalEmulator;->mTerminalControlArgsMaxLength:I

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v8, " for char \'"

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    int-to-char v8, p1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v4, p0, Lcom/termux/terminal/TerminalEmulator;->mTerminalControlArgs:Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/termux/terminal/TerminalEmulator;->mTerminalControlArgs:Ljava/lang/StringBuilder;

    .line 3167
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    invoke-static {v3, v5}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-virtual {v4, v7, v3}, Ljava/lang/StringBuilder;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/termux/terminal/TerminalEmulator;->mTerminalControlArgs:Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 3164
    invoke-static {v0, v6, v1}, Lcom/termux/terminal/Logger;->logError(Lcom/termux/terminal/TerminalSessionClient;Ljava/lang/String;Ljava/lang/String;)V

    .line 3170
    :goto_0
    invoke-direct {p0}, Lcom/termux/terminal/TerminalEmulator;->clearTerminalControlArgs()V

    .line 3171
    invoke-direct {p0}, Lcom/termux/terminal/TerminalEmulator;->finishSequence()V

    .line 3172
    return v7
.end method

.method private continueSequence(I)V
    .locals 1
    .param p1, "state"    # I

    .line 1993
    iput p1, p0, Lcom/termux/terminal/TerminalEmulator;->mEscapeState:I

    .line 1994
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/termux/terminal/TerminalEmulator;->mContinueSequence:Z

    .line 1995
    return-void
.end method

.method private doApc()V
    .locals 0

    .line 2631
    return-void
.end method

.method private doCsi(I)V
    .locals 10
    .param p1, "b"    # I

    .line 2135
    const/4 v0, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x1

    packed-switch p1, :pswitch_data_0

    .line 2455
    :pswitch_0
    invoke-direct {p0, p1}, Lcom/termux/terminal/TerminalEmulator;->parseArg(I)V

    goto/16 :goto_7

    .line 2449
    :pswitch_1
    invoke-direct {p0}, Lcom/termux/terminal/TerminalEmulator;->restoreCursor()V

    .line 2450
    goto/16 :goto_7

    .line 2404
    :pswitch_2
    invoke-direct {p0, v1}, Lcom/termux/terminal/TerminalEmulator;->getArg0(I)I

    move-result v3

    packed-switch v3, :pswitch_data_1

    .line 2445
    :pswitch_3
    goto/16 :goto_7

    .line 2441
    :pswitch_4
    iget-object v0, p0, Lcom/termux/terminal/TerminalEmulator;->mTitleStack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_8

    iget-object v0, p0, Lcom/termux/terminal/TerminalEmulator;->mTitleStack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->setTitle(Ljava/lang/String;)V

    goto/16 :goto_7

    .line 2434
    :pswitch_5
    iget-object v0, p0, Lcom/termux/terminal/TerminalEmulator;->mTitleStack:Ljava/util/Stack;

    iget-object v2, p0, Lcom/termux/terminal/TerminalEmulator;->mTitle:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2435
    iget-object v0, p0, Lcom/termux/terminal/TerminalEmulator;->mTitleStack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->size()I

    move-result v0

    const/16 v2, 0x14

    if-le v0, v2, :cond_8

    .line 2437
    iget-object v0, p0, Lcom/termux/terminal/TerminalEmulator;->mTitleStack:Ljava/util/Stack;

    invoke-virtual {v0, v1}, Ljava/util/Stack;->remove(I)Ljava/lang/Object;

    goto/16 :goto_7

    .line 2428
    :pswitch_6
    iget-object v0, p0, Lcom/termux/terminal/TerminalEmulator;->mSession:Lcom/termux/terminal/TerminalOutput;

    const-string v1, "\u001b]l\u001b\\"

    invoke-virtual {v0, v1}, Lcom/termux/terminal/TerminalOutput;->write(Ljava/lang/String;)V

    .line 2429
    goto/16 :goto_7

    .line 2425
    :pswitch_7
    iget-object v0, p0, Lcom/termux/terminal/TerminalEmulator;->mSession:Lcom/termux/terminal/TerminalOutput;

    const-string v1, "\u001b]LIconLabel\u001b\\"

    invoke-virtual {v0, v1}, Lcom/termux/terminal/TerminalOutput;->write(Ljava/lang/String;)V

    .line 2426
    goto/16 :goto_7

    .line 2422
    :pswitch_8
    iget-object v3, p0, Lcom/termux/terminal/TerminalEmulator;->mSession:Lcom/termux/terminal/TerminalOutput;

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget v5, p0, Lcom/termux/terminal/TerminalEmulator;->mRows:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget v6, p0, Lcom/termux/terminal/TerminalEmulator;->mColumns:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    new-array v0, v0, [Ljava/lang/Object;

    aput-object v5, v0, v1

    aput-object v6, v0, v2

    const-string v1, "\u001b[9;%d;%dt"

    invoke-static {v4, v1, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Lcom/termux/terminal/TerminalOutput;->write(Ljava/lang/String;)V

    .line 2423
    goto/16 :goto_7

    .line 2418
    :pswitch_9
    iget-object v3, p0, Lcom/termux/terminal/TerminalEmulator;->mSession:Lcom/termux/terminal/TerminalOutput;

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget v5, p0, Lcom/termux/terminal/TerminalEmulator;->mRows:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget v6, p0, Lcom/termux/terminal/TerminalEmulator;->mColumns:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    new-array v0, v0, [Ljava/lang/Object;

    aput-object v5, v0, v1

    aput-object v6, v0, v2

    const-string v1, "\u001b[8;%d;%dt"

    invoke-static {v4, v1, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Lcom/termux/terminal/TerminalOutput;->write(Ljava/lang/String;)V

    .line 2419
    goto/16 :goto_7

    .line 2415
    :pswitch_a
    iget-object v3, p0, Lcom/termux/terminal/TerminalEmulator;->mSession:Lcom/termux/terminal/TerminalOutput;

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget v5, p0, Lcom/termux/terminal/TerminalEmulator;->mCellHeightPixels:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget v6, p0, Lcom/termux/terminal/TerminalEmulator;->mCellWidthPixels:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    new-array v0, v0, [Ljava/lang/Object;

    aput-object v5, v0, v1

    aput-object v6, v0, v2

    const-string v1, "\u001b[6;%d;%dt"

    invoke-static {v4, v1, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Lcom/termux/terminal/TerminalOutput;->write(Ljava/lang/String;)V

    .line 2416
    goto/16 :goto_7

    .line 2412
    :pswitch_b
    iget-object v3, p0, Lcom/termux/terminal/TerminalEmulator;->mSession:Lcom/termux/terminal/TerminalOutput;

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget v5, p0, Lcom/termux/terminal/TerminalEmulator;->mRows:I

    iget v6, p0, Lcom/termux/terminal/TerminalEmulator;->mCellHeightPixels:I

    mul-int v5, v5, v6

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget v6, p0, Lcom/termux/terminal/TerminalEmulator;->mColumns:I

    iget v7, p0, Lcom/termux/terminal/TerminalEmulator;->mCellWidthPixels:I

    mul-int v6, v6, v7

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    new-array v0, v0, [Ljava/lang/Object;

    aput-object v5, v0, v1

    aput-object v6, v0, v2

    const-string v1, "\u001b[4;%d;%dt"

    invoke-static {v4, v1, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Lcom/termux/terminal/TerminalOutput;->write(Ljava/lang/String;)V

    .line 2413
    goto/16 :goto_7

    .line 2409
    :pswitch_c
    iget-object v0, p0, Lcom/termux/terminal/TerminalEmulator;->mSession:Lcom/termux/terminal/TerminalOutput;

    const-string v1, "\u001b[3;0;0t"

    invoke-virtual {v0, v1}, Lcom/termux/terminal/TerminalOutput;->write(Ljava/lang/String;)V

    .line 2410
    goto/16 :goto_7

    .line 2406
    :pswitch_d
    iget-object v0, p0, Lcom/termux/terminal/TerminalEmulator;->mSession:Lcom/termux/terminal/TerminalOutput;

    const-string v1, "\u001b[1t"

    invoke-virtual {v0, v1}, Lcom/termux/terminal/TerminalOutput;->write(Ljava/lang/String;)V

    .line 2407
    goto/16 :goto_7

    .line 2392
    :pswitch_e
    const/16 v3, 0x800

    invoke-direct {p0, v3}, Lcom/termux/terminal/TerminalEmulator;->isDecsetInternalBitSet(I)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 2394
    invoke-direct {p0, v2}, Lcom/termux/terminal/TerminalEmulator;->getArg0(I)I

    move-result v3

    sub-int/2addr v3, v2

    iget v4, p0, Lcom/termux/terminal/TerminalEmulator;->mColumns:I

    sub-int/2addr v4, v0

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Lcom/termux/terminal/TerminalEmulator;->mLeftMargin:I

    .line 2395
    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mLeftMargin:I

    add-int/2addr v0, v2

    iget v2, p0, Lcom/termux/terminal/TerminalEmulator;->mColumns:I

    invoke-direct {p0, v2}, Lcom/termux/terminal/TerminalEmulator;->getArg1(I)I

    move-result v2

    iget v3, p0, Lcom/termux/terminal/TerminalEmulator;->mColumns:I

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/termux/terminal/TerminalEmulator;->mRightMargin:I

    .line 2397
    invoke-direct {p0, v1, v1}, Lcom/termux/terminal/TerminalEmulator;->setCursorPosition(II)V

    goto/16 :goto_7

    .line 2400
    :cond_0
    invoke-direct {p0}, Lcom/termux/terminal/TerminalEmulator;->saveCursor()V

    .line 2402
    goto/16 :goto_7

    .line 2384
    :pswitch_f
    invoke-direct {p0, v2}, Lcom/termux/terminal/TerminalEmulator;->getArg0(I)I

    move-result v3

    sub-int/2addr v3, v2

    iget v2, p0, Lcom/termux/terminal/TerminalEmulator;->mRows:I

    sub-int/2addr v2, v0

    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    iput v2, p0, Lcom/termux/terminal/TerminalEmulator;->mTopMargin:I

    .line 2385
    iget v2, p0, Lcom/termux/terminal/TerminalEmulator;->mTopMargin:I

    add-int/2addr v2, v0

    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mRows:I

    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->getArg1(I)I

    move-result v0

    iget v3, p0, Lcom/termux/terminal/TerminalEmulator;->mRows:I

    invoke-static {v0, v3}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/termux/terminal/TerminalEmulator;->mBottomMargin:I

    .line 2388
    invoke-direct {p0, v1, v1}, Lcom/termux/terminal/TerminalEmulator;->setCursorPosition(II)V

    .line 2390
    goto/16 :goto_7

    .line 2360
    :pswitch_10
    invoke-direct {p0, v1}, Lcom/termux/terminal/TerminalEmulator;->getArg0(I)I

    move-result v3

    packed-switch v3, :pswitch_data_2

    .line 2372
    goto/16 :goto_7

    .line 2369
    :pswitch_11
    iget-object v3, p0, Lcom/termux/terminal/TerminalEmulator;->mSession:Lcom/termux/terminal/TerminalOutput;

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget v5, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorRow:I

    add-int/2addr v5, v2

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget v6, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorCol:I

    add-int/2addr v6, v2

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    new-array v0, v0, [Ljava/lang/Object;

    aput-object v5, v0, v1

    aput-object v6, v0, v2

    const-string v1, "\u001b[%d;%dR"

    invoke-static {v4, v1, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Lcom/termux/terminal/TerminalOutput;->write(Ljava/lang/String;)V

    .line 2370
    goto/16 :goto_7

    .line 2363
    :pswitch_12
    const/4 v0, 0x4

    new-array v0, v0, [B

    fill-array-data v0, :array_0

    .line 2364
    .local v0, "dsr":[B
    iget-object v2, p0, Lcom/termux/terminal/TerminalEmulator;->mSession:Lcom/termux/terminal/TerminalOutput;

    array-length v3, v0

    invoke-virtual {v2, v0, v1, v3}, Lcom/termux/terminal/TerminalOutput;->write([BII)V

    .line 2365
    goto/16 :goto_7

    .line 2356
    .end local v0    # "dsr":[B
    :pswitch_13
    invoke-direct {p0}, Lcom/termux/terminal/TerminalEmulator;->selectGraphicRendition()V

    .line 2357
    goto/16 :goto_7

    .line 2353
    :pswitch_14
    invoke-direct {p0, v1}, Lcom/termux/terminal/TerminalEmulator;->doSetMode(Z)V

    .line 2354
    goto/16 :goto_7

    .line 2350
    :pswitch_15
    invoke-direct {p0, v2}, Lcom/termux/terminal/TerminalEmulator;->doSetMode(Z)V

    .line 2351
    goto/16 :goto_7

    .line 2335
    :pswitch_16
    invoke-direct {p0, v1}, Lcom/termux/terminal/TerminalEmulator;->getArg0(I)I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    .line 2346
    goto/16 :goto_7

    .line 2340
    :sswitch_0
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget v2, p0, Lcom/termux/terminal/TerminalEmulator;->mColumns:I

    if-ge v0, v2, :cond_1

    .line 2341
    iget-object v2, p0, Lcom/termux/terminal/TerminalEmulator;->mTabStop:[Z

    aput-boolean v1, v2, v0

    .line 2340
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 2343
    .end local v0    # "i":I
    :cond_1
    goto/16 :goto_7

    .line 2337
    :sswitch_1
    iget-object v0, p0, Lcom/termux/terminal/TerminalEmulator;->mTabStop:[Z

    iget v2, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorCol:I

    aput-boolean v1, v0, v2

    .line 2338
    goto/16 :goto_7

    .line 2331
    :pswitch_17
    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorCol:I

    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorRow:I

    invoke-direct {p0, v2}, Lcom/termux/terminal/TerminalEmulator;->getArg0(I)I

    move-result v2

    add-int/2addr v1, v2

    invoke-direct {p0, v0, v1}, Lcom/termux/terminal/TerminalEmulator;->setCursorPosition(II)V

    .line 2332
    goto/16 :goto_7

    .line 2328
    :pswitch_18
    invoke-direct {p0, v2}, Lcom/termux/terminal/TerminalEmulator;->getArg0(I)I

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mRows:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    sub-int/2addr v0, v2

    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->setCursorRow(I)V

    .line 2329
    goto/16 :goto_7

    .line 2325
    :pswitch_19
    invoke-direct {p0, v1}, Lcom/termux/terminal/TerminalEmulator;->getArg0(I)I

    move-result v0

    if-nez v0, :cond_8

    iget-object v0, p0, Lcom/termux/terminal/TerminalEmulator;->mSession:Lcom/termux/terminal/TerminalOutput;

    const-string v1, "\u001b[?64;1;2;4;6;9;15;18;21;22c"

    invoke-virtual {v0, v1}, Lcom/termux/terminal/TerminalOutput;->write(Ljava/lang/String;)V

    goto/16 :goto_7

    .line 2317
    :pswitch_1a
    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mLastEmittedCodePoint:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_2

    goto/16 :goto_7

    .line 2318
    :cond_2
    invoke-direct {p0, v2}, Lcom/termux/terminal/TerminalEmulator;->getArg0(I)I

    move-result v0

    .line 2319
    .local v0, "numRepeat":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1
    if-ge v1, v0, :cond_3

    iget v2, p0, Lcom/termux/terminal/TerminalEmulator;->mLastEmittedCodePoint:I

    invoke-direct {p0, v2}, Lcom/termux/terminal/TerminalEmulator;->emitCodePoint(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 2320
    .end local v1    # "i":I
    :cond_3
    goto/16 :goto_7

    .line 2314
    .end local v0    # "numRepeat":I
    :pswitch_1b
    invoke-direct {p0, v2}, Lcom/termux/terminal/TerminalEmulator;->getArg0(I)I

    move-result v0

    sub-int/2addr v0, v2

    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->setCursorColRespectingOriginMode(I)V

    .line 2315
    goto/16 :goto_7

    .line 2292
    :pswitch_1c
    invoke-direct {p0, v2}, Lcom/termux/terminal/TerminalEmulator;->getArg0(I)I

    move-result v0

    .line 2293
    .local v0, "numberOfTabs":I
    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mLeftMargin:I

    .line 2294
    .local v1, "newCol":I
    iget v3, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorCol:I

    sub-int/2addr v3, v2

    .local v3, "i":I
    :goto_2
    if-ltz v3, :cond_5

    .line 2295
    iget-object v2, p0, Lcom/termux/terminal/TerminalEmulator;->mTabStop:[Z

    aget-boolean v2, v2, v3

    if-eqz v2, :cond_4

    .line 2296
    add-int/lit8 v0, v0, -0x1

    if-nez v0, :cond_4

    .line 2297
    iget v2, p0, Lcom/termux/terminal/TerminalEmulator;->mLeftMargin:I

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 2298
    goto :goto_3

    .line 2294
    :cond_4
    add-int/lit8 v3, v3, -0x1

    goto :goto_2

    .line 2301
    .end local v3    # "i":I
    :cond_5
    :goto_3
    iput v1, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorCol:I

    .line 2302
    goto/16 :goto_7

    .line 2288
    .end local v0    # "numberOfTabs":I
    .end local v1    # "newCol":I
    :pswitch_1d
    iput-boolean v1, p0, Lcom/termux/terminal/TerminalEmulator;->mAboutToAutoWrap:Z

    .line 2289
    const/4 v0, 0x1

    iget-object v2, p0, Lcom/termux/terminal/TerminalEmulator;->mScreen:Lcom/termux/terminal/TerminalBuffer;

    iget v3, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorCol:I

    iget v4, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorRow:I

    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->getArg0(I)I

    move-result v0

    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mColumns:I

    iget v5, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorCol:I

    sub-int/2addr v1, v5

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v5

    const/16 v7, 0x20

    invoke-direct {p0}, Lcom/termux/terminal/TerminalEmulator;->getStyle()J

    move-result-wide v8

    const/4 v6, 0x1

    invoke-virtual/range {v2 .. v9}, Lcom/termux/terminal/TerminalBuffer;->blockSet(IIIIIJ)V

    .line 2290
    goto/16 :goto_7

    .line 2272
    :pswitch_1e
    const/4 v0, 0x1

    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mArgIndex:I

    if-nez v1, :cond_6

    .line 2277
    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->getArg0(I)I

    move-result v0

    .line 2278
    .local v0, "linesToScrollArg":I
    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mBottomMargin:I

    iget v2, p0, Lcom/termux/terminal/TerminalEmulator;->mTopMargin:I

    sub-int/2addr v1, v2

    .line 2279
    .local v1, "linesBetweenTopAndBottomMargins":I
    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 2280
    .local v2, "linesToScroll":I
    iget-object v3, p0, Lcom/termux/terminal/TerminalEmulator;->mScreen:Lcom/termux/terminal/TerminalBuffer;

    iget v4, p0, Lcom/termux/terminal/TerminalEmulator;->mLeftMargin:I

    iget v5, p0, Lcom/termux/terminal/TerminalEmulator;->mTopMargin:I

    iget v6, p0, Lcom/termux/terminal/TerminalEmulator;->mRightMargin:I

    iget v7, p0, Lcom/termux/terminal/TerminalEmulator;->mLeftMargin:I

    sub-int/2addr v6, v7

    sub-int v7, v1, v2

    iget v8, p0, Lcom/termux/terminal/TerminalEmulator;->mLeftMargin:I

    iget v9, p0, Lcom/termux/terminal/TerminalEmulator;->mTopMargin:I

    add-int/2addr v9, v2

    invoke-virtual/range {v3 .. v9}, Lcom/termux/terminal/TerminalBuffer;->blockCopy(IIIIII)V

    .line 2281
    iget v3, p0, Lcom/termux/terminal/TerminalEmulator;->mLeftMargin:I

    iget v4, p0, Lcom/termux/terminal/TerminalEmulator;->mTopMargin:I

    iget v5, p0, Lcom/termux/terminal/TerminalEmulator;->mRightMargin:I

    iget v6, p0, Lcom/termux/terminal/TerminalEmulator;->mLeftMargin:I

    sub-int/2addr v5, v6

    invoke-direct {p0, v3, v4, v5, v2}, Lcom/termux/terminal/TerminalEmulator;->blockClear(IIII)V

    .line 2282
    .end local v0    # "linesToScrollArg":I
    .end local v1    # "linesBetweenTopAndBottomMargins":I
    .end local v2    # "linesToScroll":I
    goto/16 :goto_7

    .line 2284
    :cond_6
    invoke-direct {p0, p1}, Lcom/termux/terminal/TerminalEmulator;->unimplementedSequence(I)V

    .line 2286
    goto/16 :goto_7

    .line 2266
    :pswitch_1f
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->getArg0(I)I

    move-result v0

    .line 2267
    .local v0, "linesToScroll":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_4
    if-ge v1, v0, :cond_7

    .line 2268
    invoke-direct {p0}, Lcom/termux/terminal/TerminalEmulator;->scrollDownOneLine()V

    .line 2267
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 2269
    .end local v1    # "i":I
    :cond_7
    goto/16 :goto_7

    .line 2257
    .end local v0    # "linesToScroll":I
    :pswitch_20
    const/4 v0, 0x1

    iput-boolean v1, p0, Lcom/termux/terminal/TerminalEmulator;->mAboutToAutoWrap:Z

    .line 2258
    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mColumns:I

    iget v2, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorCol:I

    sub-int/2addr v1, v2

    .line 2259
    .local v1, "cellsAfterCursor":I
    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->getArg0(I)I

    move-result v0

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 2260
    .local v0, "cellsToDelete":I
    sub-int v5, v1, v0

    .line 2261
    .local v5, "cellsToMove":I
    iget-object v2, p0, Lcom/termux/terminal/TerminalEmulator;->mScreen:Lcom/termux/terminal/TerminalBuffer;

    iget v3, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorCol:I

    add-int/2addr v3, v0

    iget v4, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorRow:I

    iget v7, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorCol:I

    iget v8, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorRow:I

    const/4 v6, 0x1

    invoke-virtual/range {v2 .. v8}, Lcom/termux/terminal/TerminalBuffer;->blockCopy(IIIIII)V

    .line 2262
    iget v2, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorCol:I

    add-int/2addr v2, v5

    iget v3, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorRow:I

    invoke-direct {p0, v2, v3, v0}, Lcom/termux/terminal/TerminalEmulator;->blockClear(III)V

    .line 2264
    .end local v0    # "cellsToDelete":I
    .end local v1    # "cellsAfterCursor":I
    .end local v5    # "cellsToMove":I
    goto/16 :goto_7

    .line 2242
    :pswitch_21
    const/4 v0, 0x1

    iput-boolean v1, p0, Lcom/termux/terminal/TerminalEmulator;->mAboutToAutoWrap:Z

    .line 2243
    iget v2, p0, Lcom/termux/terminal/TerminalEmulator;->mBottomMargin:I

    iget v3, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorRow:I

    sub-int/2addr v2, v3

    .line 2244
    .local v2, "linesAfterCursor":I
    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->getArg0(I)I

    move-result v0

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 2245
    .local v0, "linesToDelete":I
    sub-int v7, v2, v0

    .line 2246
    .local v7, "linesToMove":I
    iget-object v3, p0, Lcom/termux/terminal/TerminalEmulator;->mScreen:Lcom/termux/terminal/TerminalBuffer;

    iget v4, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorRow:I

    add-int v5, v4, v0

    iget v6, p0, Lcom/termux/terminal/TerminalEmulator;->mColumns:I

    const/4 v8, 0x0

    iget v9, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorRow:I

    const/4 v4, 0x0

    invoke-virtual/range {v3 .. v9}, Lcom/termux/terminal/TerminalBuffer;->blockCopy(IIIIII)V

    .line 2247
    iget v3, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorRow:I

    add-int/2addr v3, v7

    iget v4, p0, Lcom/termux/terminal/TerminalEmulator;->mColumns:I

    invoke-direct {p0, v1, v3, v4, v0}, Lcom/termux/terminal/TerminalEmulator;->blockClear(IIII)V

    .line 2249
    .end local v0    # "linesToDelete":I
    .end local v2    # "linesAfterCursor":I
    .end local v7    # "linesToMove":I
    goto/16 :goto_7

    .line 2233
    :pswitch_22
    const/4 v0, 0x1

    iget v2, p0, Lcom/termux/terminal/TerminalEmulator;->mBottomMargin:I

    iget v3, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorRow:I

    sub-int/2addr v2, v3

    .line 2234
    .restart local v2    # "linesAfterCursor":I
    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->getArg0(I)I

    move-result v0

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 2235
    .local v0, "linesToInsert":I
    sub-int v7, v2, v0

    .line 2236
    .restart local v7    # "linesToMove":I
    iget-object v3, p0, Lcom/termux/terminal/TerminalEmulator;->mScreen:Lcom/termux/terminal/TerminalBuffer;

    iget v5, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorRow:I

    iget v6, p0, Lcom/termux/terminal/TerminalEmulator;->mColumns:I

    iget v4, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorRow:I

    add-int v9, v4, v0

    const/4 v4, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v3 .. v9}, Lcom/termux/terminal/TerminalBuffer;->blockCopy(IIIIII)V

    .line 2237
    iget v3, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorRow:I

    iget v4, p0, Lcom/termux/terminal/TerminalEmulator;->mColumns:I

    invoke-direct {p0, v1, v3, v4, v0}, Lcom/termux/terminal/TerminalEmulator;->blockClear(IIII)V

    .line 2239
    .end local v0    # "linesToInsert":I
    .end local v2    # "linesAfterCursor":I
    .end local v7    # "linesToMove":I
    goto/16 :goto_7

    .line 2215
    :pswitch_23
    const/4 v0, 0x1

    invoke-direct {p0, v1}, Lcom/termux/terminal/TerminalEmulator;->getArg0(I)I

    move-result v2

    packed-switch v2, :pswitch_data_3

    .line 2226
    invoke-direct {p0, p1}, Lcom/termux/terminal/TerminalEmulator;->unknownSequence(I)V

    .line 2227
    return-void

    .line 2223
    :pswitch_24
    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorRow:I

    iget v2, p0, Lcom/termux/terminal/TerminalEmulator;->mColumns:I

    invoke-direct {p0, v1, v0, v2}, Lcom/termux/terminal/TerminalEmulator;->blockClear(III)V

    .line 2224
    goto :goto_5

    .line 2220
    :pswitch_25
    iget v2, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorRow:I

    iget v3, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorCol:I

    add-int/2addr v3, v0

    invoke-direct {p0, v1, v2, v3}, Lcom/termux/terminal/TerminalEmulator;->blockClear(III)V

    .line 2221
    goto :goto_5

    .line 2217
    :pswitch_26
    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorCol:I

    iget v2, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorRow:I

    iget v3, p0, Lcom/termux/terminal/TerminalEmulator;->mColumns:I

    iget v4, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorCol:I

    sub-int/2addr v3, v4

    invoke-direct {p0, v0, v2, v3}, Lcom/termux/terminal/TerminalEmulator;->blockClear(III)V

    .line 2218
    nop

    .line 2229
    :goto_5
    iput-boolean v1, p0, Lcom/termux/terminal/TerminalEmulator;->mAboutToAutoWrap:Z

    .line 2230
    goto/16 :goto_7

    .line 2192
    :pswitch_27
    const/4 v0, 0x1

    invoke-direct {p0, v1}, Lcom/termux/terminal/TerminalEmulator;->getArg0(I)I

    move-result v2

    packed-switch v2, :pswitch_data_4

    .line 2209
    invoke-direct {p0, p1}, Lcom/termux/terminal/TerminalEmulator;->unknownSequence(I)V

    .line 2210
    return-void

    .line 2206
    :pswitch_28
    iget-object v0, p0, Lcom/termux/terminal/TerminalEmulator;->mMainBuffer:Lcom/termux/terminal/TerminalBuffer;

    invoke-virtual {v0}, Lcom/termux/terminal/TerminalBuffer;->clearTranscript()V

    .line 2207
    goto :goto_6

    .line 2203
    :pswitch_29
    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mColumns:I

    iget v2, p0, Lcom/termux/terminal/TerminalEmulator;->mRows:I

    invoke-direct {p0, v1, v1, v0, v2}, Lcom/termux/terminal/TerminalEmulator;->blockClear(IIII)V

    .line 2204
    goto :goto_6

    .line 2198
    :pswitch_2a
    iget v2, p0, Lcom/termux/terminal/TerminalEmulator;->mColumns:I

    iget v3, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorRow:I

    invoke-direct {p0, v1, v1, v2, v3}, Lcom/termux/terminal/TerminalEmulator;->blockClear(IIII)V

    .line 2199
    iget v2, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorRow:I

    iget v3, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorCol:I

    add-int/2addr v3, v0

    invoke-direct {p0, v1, v2, v3}, Lcom/termux/terminal/TerminalEmulator;->blockClear(III)V

    .line 2200
    goto :goto_6

    .line 2194
    :pswitch_2b
    iget v2, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorCol:I

    iget v3, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorRow:I

    iget v4, p0, Lcom/termux/terminal/TerminalEmulator;->mColumns:I

    iget v5, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorCol:I

    sub-int/2addr v4, v5

    invoke-direct {p0, v2, v3, v4}, Lcom/termux/terminal/TerminalEmulator;->blockClear(III)V

    .line 2195
    iget v2, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorRow:I

    add-int/2addr v2, v0

    iget v3, p0, Lcom/termux/terminal/TerminalEmulator;->mColumns:I

    iget v4, p0, Lcom/termux/terminal/TerminalEmulator;->mRows:I

    iget v5, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorRow:I

    add-int/2addr v5, v0

    sub-int/2addr v4, v5

    invoke-direct {p0, v1, v2, v3, v4}, Lcom/termux/terminal/TerminalEmulator;->blockClear(IIII)V

    .line 2196
    nop

    .line 2212
    :goto_6
    iput-boolean v1, p0, Lcom/termux/terminal/TerminalEmulator;->mAboutToAutoWrap:Z

    .line 2213
    goto/16 :goto_7

    .line 2188
    :pswitch_2c
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->getArg0(I)I

    move-result v0

    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->nextTabStop(I)I

    move-result v0

    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->setCursorCol(I)V

    .line 2189
    goto/16 :goto_7

    .line 2185
    :pswitch_2d
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->getArg1(I)I

    move-result v1

    sub-int/2addr v1, v0

    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->getArg0(I)I

    move-result v2

    sub-int/2addr v2, v0

    invoke-direct {p0, v1, v2}, Lcom/termux/terminal/TerminalEmulator;->setCursorPosition(II)V

    .line 2186
    goto/16 :goto_7

    .line 2181
    :pswitch_2e
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->getArg0(I)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iget v2, p0, Lcom/termux/terminal/TerminalEmulator;->mColumns:I

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    sub-int/2addr v1, v0

    invoke-direct {p0, v1}, Lcom/termux/terminal/TerminalEmulator;->setCursorCol(I)V

    .line 2182
    goto/16 :goto_7

    .line 2178
    :pswitch_2f
    const/4 v0, 0x1

    iget v2, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorRow:I

    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->getArg0(I)I

    move-result v0

    sub-int/2addr v2, v0

    invoke-direct {p0, v1, v2}, Lcom/termux/terminal/TerminalEmulator;->setCursorPosition(II)V

    .line 2179
    goto/16 :goto_7

    .line 2175
    :pswitch_30
    const/4 v0, 0x1

    iget v2, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorRow:I

    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->getArg0(I)I

    move-result v0

    add-int/2addr v2, v0

    invoke-direct {p0, v1, v2}, Lcom/termux/terminal/TerminalEmulator;->setCursorPosition(II)V

    .line 2176
    goto/16 :goto_7

    .line 2172
    :pswitch_31
    const/4 v0, 0x1

    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mLeftMargin:I

    iget v2, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorCol:I

    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->getArg0(I)I

    move-result v0

    sub-int/2addr v2, v0

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->setCursorCol(I)V

    .line 2173
    goto/16 :goto_7

    .line 2169
    :pswitch_32
    const/4 v0, 0x1

    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mRightMargin:I

    sub-int/2addr v1, v0

    iget v2, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorCol:I

    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->getArg0(I)I

    move-result v0

    add-int/2addr v2, v0

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->setCursorCol(I)V

    .line 2170
    goto/16 :goto_7

    .line 2165
    :pswitch_33
    const/4 v0, 0x1

    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mRows:I

    sub-int/2addr v1, v0

    iget v2, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorRow:I

    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->getArg0(I)I

    move-result v0

    add-int/2addr v2, v0

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->setCursorRow(I)V

    .line 2166
    goto/16 :goto_7

    .line 2162
    :pswitch_34
    const/4 v0, 0x1

    iget v2, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorRow:I

    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->getArg0(I)I

    move-result v0

    sub-int/2addr v2, v0

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->setCursorRow(I)V

    .line 2163
    goto :goto_7

    .line 2153
    :pswitch_35
    const/4 v0, 0x1

    iput-boolean v1, p0, Lcom/termux/terminal/TerminalEmulator;->mAboutToAutoWrap:Z

    .line 2154
    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mColumns:I

    iget v2, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorCol:I

    sub-int/2addr v1, v2

    .line 2155
    .local v1, "columnsAfterCursor":I
    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->getArg0(I)I

    move-result v0

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 2156
    .local v0, "spacesToInsert":I
    sub-int v5, v1, v0

    .line 2157
    .local v5, "charsToMove":I
    iget-object v2, p0, Lcom/termux/terminal/TerminalEmulator;->mScreen:Lcom/termux/terminal/TerminalBuffer;

    iget v3, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorCol:I

    iget v4, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorRow:I

    iget v6, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorCol:I

    add-int v7, v6, v0

    iget v8, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorRow:I

    const/4 v6, 0x1

    invoke-virtual/range {v2 .. v8}, Lcom/termux/terminal/TerminalBuffer;->blockCopy(IIIIII)V

    .line 2158
    iget v2, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorCol:I

    iget v3, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorRow:I

    invoke-direct {p0, v2, v3, v0}, Lcom/termux/terminal/TerminalEmulator;->blockClear(III)V

    .line 2160
    .end local v0    # "spacesToInsert":I
    .end local v1    # "columnsAfterCursor":I
    .end local v5    # "charsToMove":I
    goto :goto_7

    .line 2304
    :pswitch_36
    const/4 v0, 0x7

    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->continueSequence(I)V

    .line 2305
    goto :goto_7

    .line 2307
    :pswitch_37
    const/16 v0, 0xc

    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->continueSequence(I)V

    .line 2308
    goto :goto_7

    .line 2311
    :pswitch_38
    const/16 v0, 0x16

    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->continueSequence(I)V

    .line 2312
    goto :goto_7

    .line 2149
    :pswitch_39
    const/16 v0, 0x10

    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->continueSequence(I)V

    .line 2150
    goto :goto_7

    .line 2143
    :pswitch_3a
    const/16 v0, 0x12

    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->continueSequence(I)V

    .line 2144
    goto :goto_7

    .line 2146
    :pswitch_3b
    const/16 v0, 0x8

    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->continueSequence(I)V

    .line 2147
    goto :goto_7

    .line 2140
    :pswitch_3c
    const/16 v0, 0x11

    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->continueSequence(I)V

    .line 2141
    goto :goto_7

    .line 2137
    :pswitch_3d
    const/16 v0, 0x13

    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->continueSequence(I)V

    .line 2138
    goto :goto_7

    .line 2452
    :pswitch_3e
    const/16 v0, 0xf

    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->continueSequence(I)V

    .line 2453
    nop

    .line 2458
    :cond_8
    :goto_7
    return-void

    :pswitch_data_0
    .packed-switch 0x20
        :pswitch_3e
        :pswitch_3d
        :pswitch_3c
        :pswitch_0
        :pswitch_3b
        :pswitch_0
        :pswitch_0
        :pswitch_3a
        :pswitch_0
        :pswitch_0
        :pswitch_39
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_38
        :pswitch_38
        :pswitch_37
        :pswitch_36
        :pswitch_35
        :pswitch_34
        :pswitch_33
        :pswitch_32
        :pswitch_31
        :pswitch_30
        :pswitch_2f
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
        :pswitch_27
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_0
        :pswitch_0
        :pswitch_20
        :pswitch_0
        :pswitch_0
        :pswitch_1f
        :pswitch_1e
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_1d
        :pswitch_0
        :pswitch_1c
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_1b
        :pswitch_32
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_2d
        :pswitch_16
        :pswitch_15
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_14
        :pswitch_13
        :pswitch_10
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_f
        :pswitch_e
        :pswitch_2
        :pswitch_1
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0xb
        :pswitch_d
        :pswitch_3
        :pswitch_c
        :pswitch_b
        :pswitch_3
        :pswitch_a
        :pswitch_3
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x5
        :pswitch_12
        :pswitch_11
    .end packed-switch

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_1
        0x3 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_3
    .packed-switch 0x0
        :pswitch_26
        :pswitch_25
        :pswitch_24
    .end packed-switch

    :pswitch_data_4
    .packed-switch 0x0
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
    .end packed-switch

    :array_0
    .array-data 1
        0x1bt
        0x5bt
        0x30t
        0x6et
    .end array-data
.end method

.method private doCsiBiggerThan(I)V
    .locals 4
    .param p1, "b"    # I

    .line 1889
    sparse-switch p1, :sswitch_data_0

    .line 1963
    invoke-direct {p0, p1}, Lcom/termux/terminal/TerminalEmulator;->parseArg(I)V

    goto :goto_0

    .line 1960
    :sswitch_0
    iget-object v0, p0, Lcom/termux/terminal/TerminalEmulator;->mClient:Lcom/termux/terminal/TerminalSessionClient;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "(ignored) CSI > MODIFY RESOURCE: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v2, -0x1

    invoke-direct {p0, v2}, Lcom/termux/terminal/TerminalEmulator;->getArg0(I)I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " to "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-direct {p0, v2}, Lcom/termux/terminal/TerminalEmulator;->getArg1(I)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "TerminalEmulator"

    invoke-static {v0, v2, v1}, Lcom/termux/terminal/Logger;->logError(Lcom/termux/terminal/TerminalSessionClient;Ljava/lang/String;Ljava/lang/String;)V

    .line 1961
    goto :goto_0

    .line 1901
    :sswitch_1
    iget-object v0, p0, Lcom/termux/terminal/TerminalEmulator;->mSession:Lcom/termux/terminal/TerminalOutput;

    const-string v1, "\u001b[>41;320;0c"

    invoke-virtual {v0, v1}, Lcom/termux/terminal/TerminalOutput;->write(Ljava/lang/String;)V

    .line 1902
    nop

    .line 1966
    :goto_0
    return-void

    :sswitch_data_0
    .sparse-switch
        0x63 -> :sswitch_1
        0x6d -> :sswitch_0
    .end sparse-switch
.end method

.method private doCsiQuestionMark(I)V
    .locals 13
    .param p1, "b"    # I

    .line 1705
    const/4 v0, -0x1

    const/4 v1, 0x0

    const/4 v2, 0x1

    sparse-switch p1, :sswitch_data_0

    .line 1784
    invoke-direct {p0, p1}, Lcom/termux/terminal/TerminalEmulator;->parseArg(I)V

    goto/16 :goto_b

    .line 1765
    :sswitch_0
    iget v3, p0, Lcom/termux/terminal/TerminalEmulator;->mArgIndex:I

    iget-object v4, p0, Lcom/termux/terminal/TerminalEmulator;->mArgs:[I

    array-length v4, v4

    if-lt v3, v4, :cond_0

    iget-object v3, p0, Lcom/termux/terminal/TerminalEmulator;->mArgs:[I

    array-length v3, v3

    sub-int/2addr v3, v2

    iput v3, p0, Lcom/termux/terminal/TerminalEmulator;->mArgIndex:I

    .line 1766
    :cond_0
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    iget v4, p0, Lcom/termux/terminal/TerminalEmulator;->mArgIndex:I

    if-gt v3, v4, :cond_4

    .line 1767
    iget-object v4, p0, Lcom/termux/terminal/TerminalEmulator;->mArgs:[I

    aget v4, v4, v3

    .line 1768
    .local v4, "externalBit":I
    invoke-static {v4}, Lcom/termux/terminal/TerminalEmulator;->mapDecSetBitToInternalBit(I)I

    move-result v5

    .line 1769
    .local v5, "internalBit":I
    if-ne v5, v0, :cond_1

    .line 1770
    iget-object v6, p0, Lcom/termux/terminal/TerminalEmulator;->mClient:Lcom/termux/terminal/TerminalSessionClient;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Ignoring request to save/recall decset bit="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v8, "TerminalEmulator"

    invoke-static {v6, v8, v7}, Lcom/termux/terminal/Logger;->logWarn(Lcom/termux/terminal/TerminalSessionClient;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    .line 1772
    :cond_1
    const/16 v6, 0x73

    if-ne p1, v6, :cond_2

    .line 1773
    iget v6, p0, Lcom/termux/terminal/TerminalEmulator;->mSavedDecSetFlags:I

    or-int/2addr v6, v5

    iput v6, p0, Lcom/termux/terminal/TerminalEmulator;->mSavedDecSetFlags:I

    goto :goto_2

    .line 1775
    :cond_2
    iget v6, p0, Lcom/termux/terminal/TerminalEmulator;->mSavedDecSetFlags:I

    and-int/2addr v6, v5

    if-eqz v6, :cond_3

    const/4 v6, 0x1

    goto :goto_1

    :cond_3
    const/4 v6, 0x0

    :goto_1
    invoke-virtual {p0, v6, v4}, Lcom/termux/terminal/TerminalEmulator;->doDecSetOrReset(ZI)V

    .line 1766
    .end local v4    # "externalBit":I
    .end local v5    # "internalBit":I
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1779
    .end local v3    # "i":I
    :cond_4
    goto/16 :goto_b

    .line 1753
    :sswitch_1
    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->getArg0(I)I

    move-result v0

    packed-switch v0, :pswitch_data_0

    .line 1759
    invoke-direct {p0}, Lcom/termux/terminal/TerminalEmulator;->finishSequence()V

    .line 1760
    return-void

    .line 1756
    :pswitch_0
    iget-object v0, p0, Lcom/termux/terminal/TerminalEmulator;->mSession:Lcom/termux/terminal/TerminalOutput;

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget v4, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorRow:I

    add-int/2addr v4, v2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget v5, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorCol:I

    add-int/2addr v5, v2

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/Object;

    aput-object v4, v6, v1

    aput-object v5, v6, v2

    const-string v1, "\u001b[?%d;%d;1R"

    invoke-static {v3, v1, v6}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/termux/terminal/TerminalOutput;->write(Ljava/lang/String;)V

    .line 1757
    goto/16 :goto_b

    .line 1748
    :sswitch_2
    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mArgIndex:I

    iget-object v3, p0, Lcom/termux/terminal/TerminalEmulator;->mArgs:[I

    array-length v3, v3

    if-lt v0, v3, :cond_5

    iget-object v0, p0, Lcom/termux/terminal/TerminalEmulator;->mArgs:[I

    array-length v0, v0

    sub-int/2addr v0, v2

    iput v0, p0, Lcom/termux/terminal/TerminalEmulator;->mArgIndex:I

    .line 1749
    :cond_5
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_3
    iget v3, p0, Lcom/termux/terminal/TerminalEmulator;->mArgIndex:I

    if-gt v0, v3, :cond_7

    .line 1750
    const/16 v3, 0x68

    if-ne p1, v3, :cond_6

    const/4 v3, 0x1

    goto :goto_4

    :cond_6
    const/4 v3, 0x0

    :goto_4
    iget-object v4, p0, Lcom/termux/terminal/TerminalEmulator;->mArgs:[I

    aget v4, v4, v0

    invoke-virtual {p0, v3, v4}, Lcom/termux/terminal/TerminalEmulator;->doDecSetOrReset(ZI)V

    .line 1749
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 1751
    .end local v0    # "i":I
    :cond_7
    goto/16 :goto_b

    .line 1708
    :sswitch_3
    iput-boolean v1, p0, Lcom/termux/terminal/TerminalEmulator;->mAboutToAutoWrap:Z

    .line 1709
    const/16 v6, 0x20

    .line 1710
    .local v6, "fillChar":I
    const/4 v0, -0x1

    .line 1711
    .local v0, "startCol":I
    const/4 v3, -0x1

    .line 1712
    .local v3, "startRow":I
    const/4 v4, -0x1

    .line 1713
    .local v4, "endCol":I
    const/4 v5, -0x1

    .line 1714
    .local v5, "endRow":I
    const/16 v7, 0x4b

    if-ne p1, v7, :cond_8

    const/4 v7, 0x1

    goto :goto_5

    :cond_8
    const/4 v7, 0x0

    :goto_5
    move v9, v7

    .line 1715
    .local v9, "justRow":Z
    invoke-direct {p0, v1}, Lcom/termux/terminal/TerminalEmulator;->getArg0(I)I

    move-result v7

    packed-switch v7, :pswitch_data_1

    .line 1735
    invoke-direct {p0, p1}, Lcom/termux/terminal/TerminalEmulator;->unknownSequence(I)V

    move v1, v3

    move v2, v4

    move v10, v5

    goto :goto_8

    .line 1729
    :pswitch_1
    const/4 v0, 0x0

    .line 1730
    if-eqz v9, :cond_9

    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorRow:I

    :cond_9
    move v3, v1

    .line 1731
    iget v4, p0, Lcom/termux/terminal/TerminalEmulator;->mColumns:I

    .line 1732
    if-eqz v9, :cond_a

    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorRow:I

    add-int/2addr v1, v2

    goto :goto_6

    :cond_a
    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mRows:I

    :goto_6
    move v5, v1

    .line 1733
    move v1, v3

    move v2, v4

    move v10, v5

    goto :goto_8

    .line 1723
    :pswitch_2
    const/4 v0, 0x0

    .line 1724
    if-eqz v9, :cond_b

    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorRow:I

    :cond_b
    move v3, v1

    .line 1725
    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorCol:I

    add-int/lit8 v4, v1, 0x1

    .line 1726
    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorRow:I

    add-int/lit8 v5, v1, 0x1

    .line 1727
    move v1, v3

    move v2, v4

    move v10, v5

    goto :goto_8

    .line 1717
    :pswitch_3
    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorCol:I

    .line 1718
    iget v3, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorRow:I

    .line 1719
    iget v4, p0, Lcom/termux/terminal/TerminalEmulator;->mColumns:I

    .line 1720
    if-eqz v9, :cond_c

    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorRow:I

    add-int/2addr v1, v2

    goto :goto_7

    :cond_c
    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mRows:I

    :goto_7
    move v5, v1

    .line 1721
    move v1, v3

    move v2, v4

    move v10, v5

    .line 1738
    .end local v3    # "startRow":I
    .end local v4    # "endCol":I
    .end local v5    # "endRow":I
    .local v1, "startRow":I
    .local v2, "endCol":I
    .local v10, "endRow":I
    :goto_8
    invoke-direct {p0}, Lcom/termux/terminal/TerminalEmulator;->getStyle()J

    move-result-wide v7

    .line 1739
    .local v7, "style":J
    move v3, v1

    move v5, v3

    .local v5, "row":I
    :goto_9
    if-ge v5, v10, :cond_f

    .line 1740
    move v3, v0

    move v4, v3

    .local v4, "col":I
    :goto_a
    if-ge v4, v2, :cond_e

    .line 1741
    iget-object v3, p0, Lcom/termux/terminal/TerminalEmulator;->mScreen:Lcom/termux/terminal/TerminalBuffer;

    invoke-virtual {v3, v5, v4}, Lcom/termux/terminal/TerminalBuffer;->getStyleAt(II)J

    move-result-wide v11

    invoke-static {v11, v12}, Lcom/termux/terminal/TextStyle;->decodeEffect(J)I

    move-result v3

    and-int/lit16 v3, v3, 0x80

    if-nez v3, :cond_d

    .line 1742
    iget-object v3, p0, Lcom/termux/terminal/TerminalEmulator;->mScreen:Lcom/termux/terminal/TerminalBuffer;

    invoke-virtual/range {v3 .. v8}, Lcom/termux/terminal/TerminalBuffer;->setChar(IIIJ)V

    .line 1740
    :cond_d
    add-int/lit8 v4, v4, 0x1

    goto :goto_a

    .line 1739
    .end local v4    # "col":I
    :cond_e
    add-int/lit8 v5, v5, 0x1

    goto :goto_9

    .line 1745
    .end local v5    # "row":I
    :cond_f
    goto :goto_b

    .line 1781
    .end local v0    # "startCol":I
    .end local v1    # "startRow":I
    .end local v2    # "endCol":I
    .end local v6    # "fillChar":I
    .end local v7    # "style":J
    .end local v9    # "justRow":Z
    .end local v10    # "endRow":I
    :sswitch_4
    const/16 v0, 0xe

    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->continueSequence(I)V

    .line 1782
    return-void

    .line 1786
    :goto_b
    return-void

    :sswitch_data_0
    .sparse-switch
        0x24 -> :sswitch_4
        0x4a -> :sswitch_3
        0x4b -> :sswitch_3
        0x68 -> :sswitch_2
        0x6c -> :sswitch_2
        0x6e -> :sswitch_1
        0x72 -> :sswitch_0
        0x73 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x6
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method private doCsiUnsupportedParameterOrIntermediateByte(I)V
    .locals 2
    .param p1, "b"    # I

    .line 1687
    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mEscapeState:I

    const/16 v1, 0x16

    if-ne v0, v1, :cond_0

    const/16 v0, 0x30

    if-lt p1, v0, :cond_0

    const/16 v0, 0x3f

    if-gt p1, v0, :cond_0

    .line 1690
    invoke-direct {p0, v1}, Lcom/termux/terminal/TerminalEmulator;->continueSequence(I)V

    goto :goto_0

    .line 1691
    :cond_0
    const/16 v0, 0x20

    if-lt p1, v0, :cond_1

    const/16 v0, 0x2f

    if-gt p1, v0, :cond_1

    .line 1693
    const/16 v0, 0x17

    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->continueSequence(I)V

    goto :goto_0

    .line 1694
    :cond_1
    const/16 v0, 0x40

    if-lt p1, v0, :cond_2

    const/16 v0, 0x7e

    if-gt p1, v0, :cond_2

    .line 1697
    invoke-direct {p0}, Lcom/termux/terminal/TerminalEmulator;->finishSequence()V

    goto :goto_0

    .line 1699
    :cond_2
    invoke-direct {p0, p1}, Lcom/termux/terminal/TerminalEmulator;->unknownSequence(I)V

    .line 1701
    :goto_0
    return-void
.end method

.method private doDcs(I)V
    .locals 19
    .param p1, "b"    # I

    .line 1145
    move-object/from16 v1, p0

    move/from16 v2, p1

    iget-boolean v0, v1, Lcom/termux/terminal/TerminalEmulator;->ESC_DCS__ESC:Z

    const/16 v3, 0x5c

    const/4 v4, 0x2

    const/4 v6, 0x1

    if-eqz v0, :cond_0

    if-eq v2, v3, :cond_2

    :cond_0
    iget-boolean v0, v1, Lcom/termux/terminal/TerminalEmulator;->ESC_DCS__SIXEL:Z

    if-eqz v0, :cond_12

    const/16 v0, 0x23

    if-eq v2, v0, :cond_1

    const/16 v0, 0x21

    if-eq v2, v0, :cond_1

    const/16 v0, 0x22

    if-ne v2, v0, :cond_12

    :cond_1
    iget-object v0, v1, Lcom/termux/terminal/TerminalEmulator;->mTerminalControlArgs:Ljava/lang/StringBuilder;

    .line 1167
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    iget v7, v1, Lcom/termux/terminal/TerminalEmulator;->mTerminalControlArgsMaxLength:I

    div-int/2addr v7, v4

    if-ge v0, v7, :cond_2

    iget-object v0, v1, Lcom/termux/terminal/TerminalEmulator;->mTerminalControlArgs:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-le v0, v6, :cond_12

    iget v0, v1, Lcom/termux/terminal/TerminalEmulator;->mSixelCommandPartNum:I

    if-ne v0, v6, :cond_12

    .line 1169
    :cond_2
    iget-object v0, v1, Lcom/termux/terminal/TerminalEmulator;->mTerminalControlArgs:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 1173
    .local v7, "dcs":Ljava/lang/String;
    const-string v0, "$q"

    invoke-virtual {v7, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const-string v8, "\'"

    const-string v9, "\u001b\\"

    if-eqz v0, :cond_4

    .line 1174
    const-string v0, "$q\"p"

    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1176
    const-string v0, "64;1\"p"

    .line 1177
    .local v0, "csiString":Ljava/lang/String;
    iget-object v3, v1, Lcom/termux/terminal/TerminalEmulator;->mSession:Lcom/termux/terminal/TerminalOutput;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u001bP1$r"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/termux/terminal/TerminalOutput;->write(Ljava/lang/String;)V

    .line 1178
    .end local v0    # "csiString":Ljava/lang/String;
    goto/16 :goto_d

    .line 1179
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unrecognized DECRQSS string: \'"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/termux/terminal/TerminalEmulator;->finishSequenceAndLogError(Ljava/lang/String;)V

    goto/16 :goto_d

    .line 1181
    :cond_4
    const-string v0, "+q"

    invoke-virtual {v7, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 1219
    invoke-virtual {v7, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const-string v3, ";"

    invoke-virtual {v0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    array-length v10, v3

    const/4 v11, 0x0

    :goto_0
    if-ge v11, v10, :cond_11

    aget-object v12, v3, v11

    .line 1220
    .local v12, "part":Ljava/lang/String;
    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v0

    rem-int/2addr v0, v4

    const-string v13, "TerminalEmulator"

    if-nez v0, :cond_a

    .line 1221
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move-object v14, v0

    .line 1223
    .local v14, "transBuffer":Ljava/lang/StringBuilder;
    const/4 v0, 0x0

    move v15, v0

    .local v15, "i":I
    :goto_1
    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v0

    if-ge v15, v0, :cond_5

    .line 1225
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "0x"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v12, v15}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ""

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    add-int/lit8 v4, v15, 0x1

    invoke-virtual {v12, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->decode(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_1

    const/4 v4, 0x0

    :try_start_1
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v5
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_0

    long-to-int v0, v5

    int-to-char v0, v0

    .line 1229
    .local v0, "c":C
    nop

    .line 1230
    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v17, 0x0

    goto :goto_3

    .line 1226
    .end local v0    # "c":C
    :catch_0
    move-exception v0

    goto :goto_2

    :catch_1
    move-exception v0

    const/4 v4, 0x0

    .line 1227
    .local v0, "e":Ljava/lang/NumberFormatException;
    :goto_2
    iget-object v5, v1, Lcom/termux/terminal/TerminalEmulator;->mClient:Lcom/termux/terminal/TerminalSessionClient;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v17, 0x0

    const-string v4, "Invalid device termcap/terminfo encoded name \""

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "\""

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v13, v4, v0}, Lcom/termux/terminal/Logger;->logStackTraceWithMessage(Lcom/termux/terminal/TerminalSessionClient;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1228
    nop

    .line 1223
    .end local v0    # "e":Ljava/lang/NumberFormatException;
    :goto_3
    add-int/lit8 v15, v15, 0x2

    const/4 v4, 0x2

    const/4 v6, 0x1

    goto :goto_1

    :cond_5
    const/16 v17, 0x0

    .line 1233
    .end local v15    # "i":I
    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1235
    .local v0, "trans":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v4

    const/4 v5, -0x1

    sparse-switch v4, :sswitch_data_0

    :cond_6
    goto :goto_4

    :sswitch_0
    const-string v4, "name"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6

    const/4 v4, 0x3

    goto :goto_5

    :sswitch_1
    const-string v4, "TN"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6

    const/4 v4, 0x2

    goto :goto_5

    :sswitch_2
    const-string v4, "Co"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6

    const/4 v4, 0x0

    goto :goto_5

    :sswitch_3
    const-string v4, "colors"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6

    const/4 v4, 0x1

    goto :goto_5

    :goto_4
    const/4 v4, -0x1

    :goto_5
    packed-switch v4, :pswitch_data_0

    .line 1245
    const/4 v4, 0x1

    invoke-direct {v1, v4}, Lcom/termux/terminal/TerminalEmulator;->isDecsetInternalBitSet(I)Z

    move-result v6

    .line 1246
    const/16 v4, 0x20

    invoke-direct {v1, v4}, Lcom/termux/terminal/TerminalEmulator;->isDecsetInternalBitSet(I)Z

    move-result v4

    .line 1245
    invoke-static {v0, v6, v4}, Lcom/termux/terminal/KeyHandler;->getCodeFromTermcap(Ljava/lang/String;ZZ)Ljava/lang/String;

    move-result-object v4

    .local v4, "responseValue":Ljava/lang/String;
    goto :goto_6

    .line 1242
    .end local v4    # "responseValue":Ljava/lang/String;
    :pswitch_0
    const-string v4, "xterm"

    .line 1243
    .restart local v4    # "responseValue":Ljava/lang/String;
    goto :goto_6

    .line 1238
    .end local v4    # "responseValue":Ljava/lang/String;
    :pswitch_1
    const-string v4, "256"

    .line 1239
    .restart local v4    # "responseValue":Ljava/lang/String;
    nop

    .line 1249
    :goto_6
    if-nez v4, :cond_8

    .line 1250
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v6

    sparse-switch v6, :sswitch_data_1

    :cond_7
    goto :goto_7

    :sswitch_4
    const-string v6, "&8"

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_7

    const/4 v5, 0x1

    goto :goto_7

    :sswitch_5
    const-string v6, "%1"

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_7

    const/4 v5, 0x0

    :goto_7
    packed-switch v5, :pswitch_data_1

    .line 1255
    iget-object v5, v1, Lcom/termux/terminal/TerminalEmulator;->mClient:Lcom/termux/terminal/TerminalSessionClient;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "Unhandled termcap/terminfo name: \'"

    invoke-virtual {v6, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v13, v6}, Lcom/termux/terminal/Logger;->logWarn(Lcom/termux/terminal/TerminalSessionClient;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_8

    .line 1253
    :pswitch_2
    nop

    .line 1258
    :goto_8
    iget-object v5, v1, Lcom/termux/terminal/TerminalEmulator;->mSession:Lcom/termux/terminal/TerminalOutput;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "\u001bP0+r"

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/termux/terminal/TerminalOutput;->write(Ljava/lang/String;)V

    goto :goto_a

    .line 1260
    :cond_8
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 1261
    .local v5, "hexEncoded":Ljava/lang/StringBuilder;
    const/4 v6, 0x0

    .local v6, "j":I
    :goto_9
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v13

    if-ge v6, v13, :cond_9

    .line 1262
    invoke-virtual {v4, v6}, Ljava/lang/String;->charAt(I)C

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    move-object/from16 v18, v0

    const/4 v15, 0x1

    .end local v0    # "trans":Ljava/lang/String;
    .local v18, "trans":Ljava/lang/String;
    new-array v0, v15, [Ljava/lang/Object;

    aput-object v13, v0, v17

    const-string v13, "%02X"

    invoke-static {v13, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1261
    add-int/lit8 v6, v6, 0x1

    move-object/from16 v0, v18

    goto :goto_9

    .end local v18    # "trans":Ljava/lang/String;
    .restart local v0    # "trans":Ljava/lang/String;
    :cond_9
    move-object/from16 v18, v0

    .line 1264
    .end local v0    # "trans":Ljava/lang/String;
    .end local v6    # "j":I
    .restart local v18    # "trans":Ljava/lang/String;
    iget-object v0, v1, Lcom/termux/terminal/TerminalEmulator;->mSession:Lcom/termux/terminal/TerminalOutput;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "\u001bP1+r"

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v13, "="

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Lcom/termux/terminal/TerminalOutput;->write(Ljava/lang/String;)V

    .line 1266
    .end local v4    # "responseValue":Ljava/lang/String;
    .end local v5    # "hexEncoded":Ljava/lang/StringBuilder;
    .end local v14    # "transBuffer":Ljava/lang/StringBuilder;
    .end local v18    # "trans":Ljava/lang/String;
    :goto_a
    goto :goto_b

    .line 1267
    :cond_a
    const/16 v17, 0x0

    iget-object v0, v1, Lcom/termux/terminal/TerminalEmulator;->mClient:Lcom/termux/terminal/TerminalSessionClient;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Invalid device termcap/terminfo name of odd length: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v13, v4}, Lcom/termux/terminal/Logger;->logError(Lcom/termux/terminal/TerminalSessionClient;Ljava/lang/String;Ljava/lang/String;)V

    .line 1219
    .end local v12    # "part":Ljava/lang/String;
    :goto_b
    add-int/lit8 v11, v11, 0x1

    const/4 v4, 0x2

    const/4 v6, 0x1

    goto/16 :goto_0

    .line 1272
    :cond_b
    const/16 v17, 0x0

    iget-boolean v0, v1, Lcom/termux/terminal/TerminalEmulator;->ESC_DCS__SIXEL:Z

    if-eqz v0, :cond_11

    .line 1273
    iget v0, v1, Lcom/termux/terminal/TerminalEmulator;->mSixelCommandPartNum:I

    const/16 v16, 0x1

    add-int/lit8 v0, v0, 0x1

    iput v0, v1, Lcom/termux/terminal/TerminalEmulator;->mSixelCommandPartNum:I

    .line 1275
    invoke-direct {v1, v7}, Lcom/termux/terminal/TerminalEmulator;->processSixelDcs(Ljava/lang/String;)Z

    move-result v0

    .line 1277
    .local v0, "isValidDcs":Z
    if-nez v0, :cond_c

    .line 1278
    invoke-direct {v1}, Lcom/termux/terminal/TerminalEmulator;->clearTerminalControlArgs()V

    .line 1279
    invoke-virtual {v1}, Lcom/termux/terminal/TerminalEmulator;->clearDcsTypeVariables()V

    .line 1280
    invoke-direct {v1}, Lcom/termux/terminal/TerminalEmulator;->finishSequence()V

    .line 1281
    return-void

    .line 1284
    :cond_c
    iget-boolean v4, v1, Lcom/termux/terminal/TerminalEmulator;->ESC_DCS__ESC:Z

    if-eqz v4, :cond_e

    if-ne v2, v3, :cond_e

    .line 1285
    iget-object v3, v1, Lcom/termux/terminal/TerminalEmulator;->mScreen:Lcom/termux/terminal/TerminalBuffer;

    iget v4, v1, Lcom/termux/terminal/TerminalEmulator;->mCursorCol:I

    iget v5, v1, Lcom/termux/terminal/TerminalEmulator;->mCursorRow:I

    iget v6, v1, Lcom/termux/terminal/TerminalEmulator;->mCellWidthPixels:I

    iget v8, v1, Lcom/termux/terminal/TerminalEmulator;->mCellHeightPixels:I

    invoke-virtual {v3, v4, v5, v6, v8}, Lcom/termux/terminal/TerminalBuffer;->sixelEnd(IIII)I

    move-result v3

    .line 1286
    .local v3, "n":I
    :goto_c
    if-lez v3, :cond_d

    .line 1287
    invoke-direct {v1}, Lcom/termux/terminal/TerminalEmulator;->doLinefeed()V

    .line 1286
    add-int/lit8 v3, v3, -0x1

    goto :goto_c

    .line 1291
    .end local v3    # "n":I
    :cond_d
    goto :goto_d

    .line 1292
    :cond_e
    const/4 v4, 0x0

    iput-boolean v4, v1, Lcom/termux/terminal/TerminalEmulator;->ESC_DCS__ESC:Z

    .line 1295
    invoke-direct {v1}, Lcom/termux/terminal/TerminalEmulator;->clearTerminalControlArgs()V

    .line 1300
    iget-object v3, v1, Lcom/termux/terminal/TerminalEmulator;->mSixelArgsCapacity:Ljava/lang/Integer;

    if-eqz v3, :cond_f

    .line 1301
    iget-object v3, v1, Lcom/termux/terminal/TerminalEmulator;->mSixelArgsCapacity:Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-direct {v1, v3}, Lcom/termux/terminal/TerminalEmulator;->ensureTerminalControlArgsCapacity(I)V

    .line 1308
    :cond_f
    invoke-direct/range {p0 .. p1}, Lcom/termux/terminal/TerminalEmulator;->collectTerminalControlArgs(I)Z

    move-result v3

    if-nez v3, :cond_10

    return-void

    .line 1310
    :cond_10
    return-void

    .line 1318
    .end local v0    # "isValidDcs":Z
    :cond_11
    :goto_d
    invoke-direct {v1}, Lcom/termux/terminal/TerminalEmulator;->clearTerminalControlArgs()V

    .line 1319
    invoke-virtual {v1}, Lcom/termux/terminal/TerminalEmulator;->clearDcsTypeVariables()V

    .line 1320
    invoke-direct {v1}, Lcom/termux/terminal/TerminalEmulator;->finishSequence()V

    .line 1321
    .end local v7    # "dcs":Ljava/lang/String;
    goto :goto_e

    .line 1322
    :cond_12
    const/4 v4, 0x0

    iput-boolean v4, v1, Lcom/termux/terminal/TerminalEmulator;->ESC_DCS__ESC:Z

    .line 1324
    invoke-direct/range {p0 .. p1}, Lcom/termux/terminal/TerminalEmulator;->collectTerminalControlArgs(I)Z

    move-result v0

    if-nez v0, :cond_13

    return-void

    .line 1326
    :cond_13
    iget-boolean v0, v1, Lcom/termux/terminal/TerminalEmulator;->ESC_DCS__CHECK_IF_SIXEL:Z

    if-eqz v0, :cond_16

    iget-boolean v0, v1, Lcom/termux/terminal/TerminalEmulator;->ESC_DCS__SIXEL:Z

    if-nez v0, :cond_16

    .line 1330
    const/16 v0, 0x71

    if-ne v2, v0, :cond_14

    .line 1331
    invoke-direct {v1}, Lcom/termux/terminal/TerminalEmulator;->startIfSixelDcs()V

    goto :goto_e

    .line 1332
    :cond_14
    const/16 v0, 0x3b

    if-eq v2, v0, :cond_16

    const/16 v0, 0x30

    if-lt v2, v0, :cond_15

    const/16 v0, 0x39

    if-gt v2, v0, :cond_15

    goto :goto_e

    .line 1335
    :cond_15
    const/4 v4, 0x0

    iput-boolean v4, v1, Lcom/termux/terminal/TerminalEmulator;->ESC_DCS__CHECK_IF_SIXEL:Z

    .line 1339
    :cond_16
    :goto_e
    return-void

    :sswitch_data_0
    .sparse-switch
        -0x50c14290 -> :sswitch_3
        0x88c -> :sswitch_2
        0xa7a -> :sswitch_1
        0x337a8b -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_0
    .end packed-switch

    :sswitch_data_1
    .sparse-switch
        0x4ac -> :sswitch_5
        0x4d2 -> :sswitch_4
    .end sparse-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_2
        :pswitch_2
    .end packed-switch
.end method

.method private doEsc(I)V
    .locals 12
    .param p1, "b"    # I

    .line 2010
    const/16 v0, 0x20

    const/4 v1, 0x4

    const/4 v2, 0x0

    const/4 v3, 0x1

    sparse-switch p1, :sswitch_data_0

    .line 2100
    invoke-direct {p0, p1}, Lcom/termux/terminal/TerminalEmulator;->unknownSequence(I)V

    goto/16 :goto_0

    .line 2045
    :sswitch_0
    invoke-virtual {p0}, Lcom/termux/terminal/TerminalEmulator;->reset()V

    .line 2046
    iget-object v0, p0, Lcom/termux/terminal/TerminalEmulator;->mMainBuffer:Lcom/termux/terminal/TerminalBuffer;

    invoke-virtual {v0}, Lcom/termux/terminal/TerminalBuffer;->clearTranscript()V

    .line 2047
    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mColumns:I

    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mRows:I

    invoke-direct {p0, v2, v2, v0, v1}, Lcom/termux/terminal/TerminalEmulator;->blockClear(IIII)V

    .line 2048
    invoke-direct {p0, v2, v2}, Lcom/termux/terminal/TerminalEmulator;->setCursorPosition(II)V

    .line 2049
    goto/16 :goto_0

    .line 2096
    :sswitch_1
    invoke-direct {p0}, Lcom/termux/terminal/TerminalEmulator;->clearTerminalControlArgs()V

    .line 2097
    const/16 v0, 0x14

    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->continueSequence(I)V

    .line 2098
    goto/16 :goto_0

    .line 2088
    :sswitch_2
    invoke-direct {p0}, Lcom/termux/terminal/TerminalEmulator;->clearTerminalControlArgs()V

    .line 2089
    invoke-virtual {p0}, Lcom/termux/terminal/TerminalEmulator;->clearOscTypeVariables()V

    .line 2090
    const/16 v0, 0xa

    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->continueSequence(I)V

    .line 2091
    goto/16 :goto_0

    .line 2082
    :sswitch_3
    const/4 v0, 0x6

    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->continueSequence(I)V

    .line 2083
    goto/16 :goto_0

    .line 2077
    :sswitch_4
    invoke-direct {p0}, Lcom/termux/terminal/TerminalEmulator;->clearTerminalControlArgs()V

    .line 2078
    invoke-virtual {p0}, Lcom/termux/terminal/TerminalEmulator;->clearDcsTypeVariables()V

    .line 2079
    const/16 v0, 0xd

    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->continueSequence(I)V

    .line 2080
    goto/16 :goto_0

    .line 2066
    :sswitch_5
    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorRow:I

    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mTopMargin:I

    if-gt v0, v1, :cond_0

    .line 2067
    iget-object v4, p0, Lcom/termux/terminal/TerminalEmulator;->mScreen:Lcom/termux/terminal/TerminalBuffer;

    iget v5, p0, Lcom/termux/terminal/TerminalEmulator;->mLeftMargin:I

    iget v6, p0, Lcom/termux/terminal/TerminalEmulator;->mTopMargin:I

    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mRightMargin:I

    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mLeftMargin:I

    sub-int v7, v0, v1

    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mBottomMargin:I

    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mTopMargin:I

    add-int/2addr v1, v3

    sub-int v8, v0, v1

    iget v9, p0, Lcom/termux/terminal/TerminalEmulator;->mLeftMargin:I

    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mTopMargin:I

    add-int/lit8 v10, v0, 0x1

    invoke-virtual/range {v4 .. v10}, Lcom/termux/terminal/TerminalBuffer;->blockCopy(IIIIII)V

    .line 2068
    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mLeftMargin:I

    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mTopMargin:I

    iget v2, p0, Lcom/termux/terminal/TerminalEmulator;->mRightMargin:I

    iget v3, p0, Lcom/termux/terminal/TerminalEmulator;->mLeftMargin:I

    sub-int/2addr v2, v3

    invoke-direct {p0, v0, v1, v2}, Lcom/termux/terminal/TerminalEmulator;->blockClear(III)V

    goto/16 :goto_0

    .line 2070
    :cond_0
    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorRow:I

    sub-int/2addr v0, v3

    iput v0, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorRow:I

    .line 2072
    goto/16 :goto_0

    .line 2061
    :sswitch_6
    iget-object v0, p0, Lcom/termux/terminal/TerminalEmulator;->mTabStop:[Z

    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorCol:I

    aput-boolean v3, v0, v1

    .line 2062
    goto/16 :goto_0

    .line 2058
    :sswitch_7
    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mBottomMargin:I

    sub-int/2addr v0, v3

    invoke-direct {p0, v2, v0}, Lcom/termux/terminal/TerminalEmulator;->setCursorRowCol(II)V

    .line 2059
    goto/16 :goto_0

    .line 2054
    :sswitch_8
    invoke-direct {p0, v1}, Lcom/termux/terminal/TerminalEmulator;->isDecsetInternalBitSet(I)Z

    move-result v0

    if-eqz v0, :cond_1

    iget v2, p0, Lcom/termux/terminal/TerminalEmulator;->mLeftMargin:I

    :cond_1
    invoke-direct {p0, v2}, Lcom/termux/terminal/TerminalEmulator;->setCursorCol(I)V

    .line 2055
    invoke-direct {p0}, Lcom/termux/terminal/TerminalEmulator;->doLinefeed()V

    .line 2056
    goto/16 :goto_0

    .line 2051
    :sswitch_9
    invoke-direct {p0}, Lcom/termux/terminal/TerminalEmulator;->doLinefeed()V

    .line 2052
    goto/16 :goto_0

    .line 2093
    :sswitch_a
    invoke-direct {p0, v0, v2}, Lcom/termux/terminal/TerminalEmulator;->setDecsetinternalBit(IZ)V

    .line 2094
    goto/16 :goto_0

    .line 2085
    :sswitch_b
    invoke-direct {p0, v0, v3}, Lcom/termux/terminal/TerminalEmulator;->setDecsetinternalBit(IZ)V

    .line 2086
    goto/16 :goto_0

    .line 2036
    :sswitch_c
    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorCol:I

    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mRightMargin:I

    sub-int/2addr v1, v3

    if-ge v0, v1, :cond_2

    .line 2037
    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorCol:I

    add-int/2addr v0, v3

    iput v0, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorCol:I

    goto/16 :goto_0

    .line 2039
    :cond_2
    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mBottomMargin:I

    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mTopMargin:I

    sub-int v8, v0, v1

    .line 2040
    .local v8, "rows":I
    iget-object v4, p0, Lcom/termux/terminal/TerminalEmulator;->mScreen:Lcom/termux/terminal/TerminalBuffer;

    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mLeftMargin:I

    add-int/lit8 v5, v0, 0x1

    iget v6, p0, Lcom/termux/terminal/TerminalEmulator;->mTopMargin:I

    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mRightMargin:I

    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mLeftMargin:I

    sub-int/2addr v0, v1

    add-int/lit8 v7, v0, -0x1

    iget v9, p0, Lcom/termux/terminal/TerminalEmulator;->mLeftMargin:I

    iget v10, p0, Lcom/termux/terminal/TerminalEmulator;->mTopMargin:I

    invoke-virtual/range {v4 .. v10}, Lcom/termux/terminal/TerminalBuffer;->blockCopy(IIIIII)V

    .line 2041
    iget-object v4, p0, Lcom/termux/terminal/TerminalEmulator;->mScreen:Lcom/termux/terminal/TerminalBuffer;

    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mRightMargin:I

    add-int/lit8 v5, v0, -0x1

    iget v6, p0, Lcom/termux/terminal/TerminalEmulator;->mTopMargin:I

    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mForeColor:I

    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mBackColor:I

    invoke-static {v0, v1, v2}, Lcom/termux/terminal/TextStyle;->encode(III)J

    move-result-wide v10

    const/4 v7, 0x1

    const/16 v9, 0x20

    invoke-virtual/range {v4 .. v11}, Lcom/termux/terminal/TerminalBuffer;->blockSet(IIIIIJ)V

    .line 2043
    .end local v8    # "rows":I
    goto :goto_0

    .line 2033
    :sswitch_d
    invoke-direct {p0}, Lcom/termux/terminal/TerminalEmulator;->restoreCursor()V

    .line 2034
    goto :goto_0

    .line 2030
    :sswitch_e
    invoke-direct {p0}, Lcom/termux/terminal/TerminalEmulator;->saveCursor()V

    .line 2031
    goto :goto_0

    .line 2021
    :sswitch_f
    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorCol:I

    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mLeftMargin:I

    if-le v0, v1, :cond_3

    .line 2022
    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorCol:I

    sub-int/2addr v0, v3

    iput v0, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorCol:I

    goto :goto_0

    .line 2024
    :cond_3
    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mBottomMargin:I

    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mTopMargin:I

    sub-int v8, v0, v1

    .line 2025
    .restart local v8    # "rows":I
    iget-object v4, p0, Lcom/termux/terminal/TerminalEmulator;->mScreen:Lcom/termux/terminal/TerminalBuffer;

    iget v5, p0, Lcom/termux/terminal/TerminalEmulator;->mLeftMargin:I

    iget v6, p0, Lcom/termux/terminal/TerminalEmulator;->mTopMargin:I

    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mRightMargin:I

    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mLeftMargin:I

    sub-int/2addr v0, v1

    add-int/lit8 v7, v0, -0x1

    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mLeftMargin:I

    add-int/lit8 v9, v0, 0x1

    iget v10, p0, Lcom/termux/terminal/TerminalEmulator;->mTopMargin:I

    invoke-virtual/range {v4 .. v10}, Lcom/termux/terminal/TerminalBuffer;->blockCopy(IIIIII)V

    .line 2026
    iget-object v4, p0, Lcom/termux/terminal/TerminalEmulator;->mScreen:Lcom/termux/terminal/TerminalBuffer;

    iget v5, p0, Lcom/termux/terminal/TerminalEmulator;->mLeftMargin:I

    iget v6, p0, Lcom/termux/terminal/TerminalEmulator;->mTopMargin:I

    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mForeColor:I

    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mBackColor:I

    invoke-static {v0, v1, v2}, Lcom/termux/terminal/TextStyle;->encode(III)J

    move-result-wide v10

    const/4 v7, 0x1

    const/16 v9, 0x20

    invoke-virtual/range {v4 .. v11}, Lcom/termux/terminal/TerminalBuffer;->blockSet(IIIIIJ)V

    .line 2028
    .end local v8    # "rows":I
    goto :goto_0

    .line 2075
    :sswitch_10
    goto :goto_0

    .line 2018
    :sswitch_11
    invoke-direct {p0, v1}, Lcom/termux/terminal/TerminalEmulator;->continueSequence(I)V

    .line 2019
    goto :goto_0

    .line 2015
    :sswitch_12
    const/4 v0, 0x3

    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->continueSequence(I)V

    .line 2016
    goto :goto_0

    .line 2012
    :sswitch_13
    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->continueSequence(I)V

    .line 2013
    nop

    .line 2103
    :goto_0
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x23 -> :sswitch_13
        0x28 -> :sswitch_12
        0x29 -> :sswitch_11
        0x30 -> :sswitch_10
        0x36 -> :sswitch_f
        0x37 -> :sswitch_e
        0x38 -> :sswitch_d
        0x39 -> :sswitch_c
        0x3d -> :sswitch_b
        0x3e -> :sswitch_a
        0x44 -> :sswitch_9
        0x45 -> :sswitch_8
        0x46 -> :sswitch_7
        0x48 -> :sswitch_6
        0x4d -> :sswitch_5
        0x4e -> :sswitch_10
        0x50 -> :sswitch_4
        0x5b -> :sswitch_3
        0x5d -> :sswitch_2
        0x5f -> :sswitch_1
        0x63 -> :sswitch_0
    .end sparse-switch
.end method

.method private doEscPound(I)V
    .locals 8
    .param p1, "b"    # I

    .line 1998
    packed-switch p1, :pswitch_data_0

    .line 2003
    invoke-direct {p0, p1}, Lcom/termux/terminal/TerminalEmulator;->unknownSequence(I)V

    goto :goto_0

    .line 2000
    :pswitch_0
    iget-object v0, p0, Lcom/termux/terminal/TerminalEmulator;->mScreen:Lcom/termux/terminal/TerminalBuffer;

    iget v3, p0, Lcom/termux/terminal/TerminalEmulator;->mColumns:I

    iget v4, p0, Lcom/termux/terminal/TerminalEmulator;->mRows:I

    const/16 v5, 0x45

    invoke-direct {p0}, Lcom/termux/terminal/TerminalEmulator;->getStyle()J

    move-result-wide v6

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual/range {v0 .. v7}, Lcom/termux/terminal/TerminalBuffer;->blockSet(IIIIIJ)V

    .line 2001
    nop

    .line 2006
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x38
        :pswitch_0
    .end packed-switch
.end method

.method private doLinefeed()V
    .locals 5

    .line 1976
    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorRow:I

    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mBottomMargin:I

    const/4 v2, 0x1

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 1977
    .local v0, "belowScrollingRegion":Z
    :goto_0
    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorRow:I

    add-int/2addr v1, v2

    .line 1978
    .local v1, "newCursorRow":I
    if-eqz v0, :cond_1

    .line 1980
    iget v3, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorRow:I

    iget v4, p0, Lcom/termux/terminal/TerminalEmulator;->mRows:I

    sub-int/2addr v4, v2

    if-eq v3, v4, :cond_3

    .line 1981
    invoke-direct {p0, v1}, Lcom/termux/terminal/TerminalEmulator;->setCursorRow(I)V

    goto :goto_1

    .line 1984
    :cond_1
    iget v3, p0, Lcom/termux/terminal/TerminalEmulator;->mBottomMargin:I

    if-ne v1, v3, :cond_2

    .line 1985
    invoke-direct {p0}, Lcom/termux/terminal/TerminalEmulator;->scrollDownOneLine()V

    .line 1986
    iget v3, p0, Lcom/termux/terminal/TerminalEmulator;->mBottomMargin:I

    add-int/lit8 v1, v3, -0x1

    .line 1988
    :cond_2
    invoke-direct {p0, v1}, Lcom/termux/terminal/TerminalEmulator;->setCursorRow(I)V

    .line 1990
    :cond_3
    :goto_1
    return-void
.end method

.method private doOsc(Ljava/lang/String;)V
    .locals 28
    .param p1, "bellOrStringTerminator"    # Ljava/lang/String;

    .line 2753
    move-object/from16 v1, p0

    const-string v2, "/"

    const-string v3, "%04x"

    const/4 v0, -0x1

    .line 2754
    .local v0, "value":I
    const-string v4, ""

    .line 2755
    .local v4, "textParameter":Ljava/lang/String;
    iget-object v5, v1, Lcom/termux/terminal/TerminalEmulator;->mTerminalControlArgs:Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    .line 2758
    .local v5, "argsLength":I
    const/4 v6, 0x0

    move/from16 v27, v6

    move v6, v0

    move/from16 v0, v27

    .local v0, "i":I
    .local v6, "value":I
    :goto_0
    const/16 v7, 0x39

    const/16 v8, 0x539

    const/16 v9, 0x30

    const/16 v10, 0x3b

    const/4 v11, 0x0

    if-ge v0, v5, :cond_3

    .line 2759
    iget-object v12, v1, Lcom/termux/terminal/TerminalEmulator;->mTerminalControlArgs:Ljava/lang/StringBuilder;

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v12

    .line 2760
    .local v12, "b":C
    if-ne v12, v10, :cond_0

    .line 2762
    if-eq v6, v8, :cond_3

    .line 2763
    iget-object v13, v1, Lcom/termux/terminal/TerminalEmulator;->mTerminalControlArgs:Ljava/lang/StringBuilder;

    add-int/lit8 v14, v0, 0x1

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->substring(I)Ljava/lang/String;

    move-result-object v4

    goto :goto_2

    .line 2766
    :cond_0
    if-lt v12, v9, :cond_2

    if-gt v12, v7, :cond_2

    .line 2767
    if-gez v6, :cond_1

    goto :goto_1

    :cond_1
    mul-int/lit8 v11, v6, 0xa

    :goto_1
    add-int/lit8 v7, v12, -0x30

    add-int v6, v11, v7

    .line 2758
    .end local v12    # "b":C
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 2769
    .restart local v12    # "b":C
    :cond_2
    invoke-direct {v1, v12}, Lcom/termux/terminal/TerminalEmulator;->unknownSequence(I)V

    .line 2770
    return-void

    .line 2774
    .end local v0    # "i":I
    .end local v12    # "b":C
    :cond_3
    :goto_2
    const/16 v12, 0xff

    const-string v13, "TerminalEmulator"

    const/4 v14, 0x0

    const/4 v15, 0x1

    sparse-switch v6, :sswitch_data_0

    move/from16 v23, v5

    move-object/from16 v5, p1

    .end local v5    # "argsLength":I
    .local v23, "argsLength":I
    goto/16 :goto_18

    .line 2897
    .end local v23    # "argsLength":I
    .restart local v5    # "argsLength":I
    :sswitch_0
    iget-object v0, v1, Lcom/termux/terminal/TerminalEmulator;->mTerminalControlArgs:Ljava/lang/StringBuilder;

    const/4 v2, 0x5

    const/16 v3, 0x13

    invoke-static {v3, v5}, Ljava/lang/Math;->min(II)I

    move-result v7

    invoke-virtual {v0, v2, v7}, Ljava/lang/StringBuilder;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 2899
    .local v0, "controlCommandPrefix":Ljava/lang/String;
    const-string v2, "File="

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    const-string v9, "FileEnd"

    const-string v10, "FilePart="

    const-string v12, "MultipartFile="

    if-nez v7, :cond_6

    .line 2900
    invoke-virtual {v0, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_6

    .line 2901
    invoke-virtual {v0, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_6

    .line 2902
    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4

    goto :goto_3

    .line 2995
    :cond_4
    const-string v2, "ReportCellSize"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 2996
    iget-object v2, v1, Lcom/termux/terminal/TerminalEmulator;->mSession:Lcom/termux/terminal/TerminalOutput;

    sget-object v3, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    iget v7, v1, Lcom/termux/terminal/TerminalEmulator;->mCellHeightPixels:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    iget v9, v1, Lcom/termux/terminal/TerminalEmulator;->mCellWidthPixels:I

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const/4 v10, 0x2

    new-array v10, v10, [Ljava/lang/Object;

    aput-object v7, v10, v11

    aput-object v9, v10, v15

    const-string v7, "\u001b1337;ReportCellSize=%d;%d\u0007"

    invoke-static {v3, v7, v10}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/termux/terminal/TerminalOutput;->write(Ljava/lang/String;)V

    .line 3000
    :cond_5
    iput-object v14, v1, Lcom/termux/terminal/TerminalEmulator;->mITermImage:Lcom/termux/terminal/ITermImage;

    move/from16 v23, v5

    move-object/from16 v5, p1

    goto/16 :goto_18

    .line 2904
    :cond_6
    :goto_3
    const/4 v7, 0x0

    .line 2905
    .local v7, "iTermImage":Lcom/termux/terminal/ITermImage;
    const/16 v16, 0x0

    .line 2908
    .local v16, "oscArgsCleared":Z
    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_a

    .line 2909
    iget-object v2, v1, Lcom/termux/terminal/TerminalEmulator;->mITermImage:Lcom/termux/terminal/ITermImage;

    if-eqz v2, :cond_7

    .line 2910
    iget-object v2, v1, Lcom/termux/terminal/TerminalEmulator;->mClient:Lcom/termux/terminal/TerminalSessionClient;

    const-string v3, "A new iTerm \'File\' command received while already processing a \'MultipartFile\' command"

    invoke-static {v2, v13, v3}, Lcom/termux/terminal/Logger;->logWarn(Lcom/termux/terminal/TerminalSessionClient;Ljava/lang/String;Ljava/lang/String;)V

    .line 2911
    iput-object v14, v1, Lcom/termux/terminal/TerminalEmulator;->mITermImage:Lcom/termux/terminal/ITermImage;

    .line 2914
    :cond_7
    new-instance v2, Lcom/termux/terminal/ITermImage;

    iget-object v3, v1, Lcom/termux/terminal/TerminalEmulator;->mClient:Lcom/termux/terminal/TerminalSessionClient;

    invoke-direct {v2, v3, v11}, Lcom/termux/terminal/ITermImage;-><init>(Lcom/termux/terminal/TerminalSessionClient;Z)V

    move-object v7, v2

    .line 2915
    iget-object v2, v1, Lcom/termux/terminal/TerminalEmulator;->mTerminalControlArgs:Ljava/lang/StringBuilder;

    const/16 v3, 0xa

    invoke-virtual {v7, v1, v2, v3}, Lcom/termux/terminal/ITermImage;->readArguments(Lcom/termux/terminal/TerminalEmulator;Ljava/lang/StringBuilder;I)I

    move-result v2

    move v9, v2

    .local v9, "index":I
    if-lt v2, v3, :cond_9

    iget-object v2, v1, Lcom/termux/terminal/TerminalEmulator;->mTerminalControlArgs:Ljava/lang/StringBuilder;

    .line 2916
    invoke-virtual {v7, v2, v9}, Lcom/termux/terminal/ITermImage;->readImage(Ljava/lang/StringBuilder;I)Z

    move-result v2

    if-nez v2, :cond_8

    goto :goto_4

    .line 2920
    :cond_8
    invoke-direct {v1}, Lcom/termux/terminal/TerminalEmulator;->clearTerminalControlArgs()V

    .line 2921
    const/16 v16, 0x1

    .line 2922
    invoke-virtual {v7}, Lcom/termux/terminal/ITermImage;->decodeImage()Z

    move-result v2

    if-nez v2, :cond_12

    .line 2923
    const/4 v7, 0x0

    goto/16 :goto_5

    .line 2917
    :cond_9
    :goto_4
    const/4 v7, 0x0

    goto/16 :goto_5

    .line 2928
    .end local v9    # "index":I
    :cond_a
    invoke-virtual {v0, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_d

    .line 2929
    iget-object v2, v1, Lcom/termux/terminal/TerminalEmulator;->mITermImage:Lcom/termux/terminal/ITermImage;

    if-eqz v2, :cond_b

    .line 2930
    iget-object v2, v1, Lcom/termux/terminal/TerminalEmulator;->mClient:Lcom/termux/terminal/TerminalSessionClient;

    const-string v9, "A new iTerm \'MultipartFile\' command received while already processing a \'MultipartFile\' command"

    invoke-static {v2, v13, v9}, Lcom/termux/terminal/Logger;->logWarn(Lcom/termux/terminal/TerminalSessionClient;Ljava/lang/String;Ljava/lang/String;)V

    .line 2931
    iput-object v14, v1, Lcom/termux/terminal/TerminalEmulator;->mITermImage:Lcom/termux/terminal/ITermImage;

    .line 2934
    :cond_b
    new-instance v2, Lcom/termux/terminal/ITermImage;

    iget-object v9, v1, Lcom/termux/terminal/TerminalEmulator;->mClient:Lcom/termux/terminal/TerminalSessionClient;

    invoke-direct {v2, v9, v15}, Lcom/termux/terminal/ITermImage;-><init>(Lcom/termux/terminal/TerminalSessionClient;Z)V

    move-object v7, v2

    .line 2935
    iget-object v2, v1, Lcom/termux/terminal/TerminalEmulator;->mTerminalControlArgs:Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1, v2, v3}, Lcom/termux/terminal/ITermImage;->readArguments(Lcom/termux/terminal/TerminalEmulator;Ljava/lang/StringBuilder;I)I

    move-result v2

    if-ge v2, v3, :cond_c

    .line 2936
    const/4 v7, 0x0

    goto :goto_5

    .line 2938
    :cond_c
    iput-object v7, v1, Lcom/termux/terminal/TerminalEmulator;->mITermImage:Lcom/termux/terminal/ITermImage;

    goto :goto_5

    .line 2942
    :cond_d
    invoke-virtual {v0, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_f

    .line 2943
    iget-object v2, v1, Lcom/termux/terminal/TerminalEmulator;->mITermImage:Lcom/termux/terminal/ITermImage;

    if-nez v2, :cond_e

    .line 2944
    iget-object v2, v1, Lcom/termux/terminal/TerminalEmulator;->mClient:Lcom/termux/terminal/TerminalSessionClient;

    const-string v3, "An iTerm \'FilePart\' command received without a \'MultipartFile\' command preceding it"

    invoke-static {v2, v13, v3}, Lcom/termux/terminal/Logger;->logError(Lcom/termux/terminal/TerminalSessionClient;Ljava/lang/String;Ljava/lang/String;)V

    .line 2945
    return-void

    .line 2948
    :cond_e
    iget-object v2, v1, Lcom/termux/terminal/TerminalEmulator;->mITermImage:Lcom/termux/terminal/ITermImage;

    iget-object v3, v1, Lcom/termux/terminal/TerminalEmulator;->mTerminalControlArgs:Ljava/lang/StringBuilder;

    const/16 v9, 0xe

    invoke-virtual {v2, v3, v9}, Lcom/termux/terminal/ITermImage;->readImage(Ljava/lang/StringBuilder;I)Z

    move-result v2

    if-nez v2, :cond_12

    .line 2949
    iput-object v14, v1, Lcom/termux/terminal/TerminalEmulator;->mITermImage:Lcom/termux/terminal/ITermImage;

    goto :goto_5

    .line 2953
    :cond_f
    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_12

    .line 2954
    iget-object v2, v1, Lcom/termux/terminal/TerminalEmulator;->mITermImage:Lcom/termux/terminal/ITermImage;

    if-nez v2, :cond_10

    .line 2955
    iget-object v2, v1, Lcom/termux/terminal/TerminalEmulator;->mClient:Lcom/termux/terminal/TerminalSessionClient;

    const-string v3, "An iTerm \'FileEnd\' command received without a \'MultipartFile\' command preceding it"

    invoke-static {v2, v13, v3}, Lcom/termux/terminal/Logger;->logError(Lcom/termux/terminal/TerminalSessionClient;Ljava/lang/String;Ljava/lang/String;)V

    .line 2956
    return-void

    .line 2959
    :cond_10
    iget-object v7, v1, Lcom/termux/terminal/TerminalEmulator;->mITermImage:Lcom/termux/terminal/ITermImage;

    .line 2960
    iput-object v14, v1, Lcom/termux/terminal/TerminalEmulator;->mITermImage:Lcom/termux/terminal/ITermImage;

    .line 2961
    nop

    .line 2962
    invoke-virtual {v7}, Lcom/termux/terminal/ITermImage;->setMultiPartImageRead()Z

    move-result v2

    if-eqz v2, :cond_11

    .line 2963
    invoke-virtual {v7}, Lcom/termux/terminal/ITermImage;->decodeImage()Z

    move-result v2

    if-nez v2, :cond_12

    .line 2964
    :cond_11
    const/4 v7, 0x0

    .line 2969
    :cond_12
    :goto_5
    if-nez v16, :cond_13

    .line 2970
    invoke-direct {v1}, Lcom/termux/terminal/TerminalEmulator;->clearTerminalControlArgs()V

    .line 2972
    :cond_13
    if-eqz v7, :cond_17

    invoke-virtual {v7}, Lcom/termux/terminal/ITermImage;->isImageDecoded()Z

    move-result v2

    if-eqz v2, :cond_17

    .line 2974
    invoke-virtual {v7}, Lcom/termux/terminal/ITermImage;->isInline()Z

    move-result v2

    if-eqz v2, :cond_16

    .line 2975
    iget-object v2, v1, Lcom/termux/terminal/TerminalEmulator;->mScreen:Lcom/termux/terminal/TerminalBuffer;

    invoke-virtual {v7}, Lcom/termux/terminal/ITermImage;->getDecodedImage()[B

    move-result-object v18

    iget v3, v1, Lcom/termux/terminal/TerminalEmulator;->mCursorCol:I

    iget v9, v1, Lcom/termux/terminal/TerminalEmulator;->mCursorRow:I

    iget v10, v1, Lcom/termux/terminal/TerminalEmulator;->mCellWidthPixels:I

    iget v12, v1, Lcom/termux/terminal/TerminalEmulator;->mCellHeightPixels:I

    .line 2977
    invoke-virtual {v7}, Lcom/termux/terminal/ITermImage;->getWidth()I

    move-result v23

    invoke-virtual {v7}, Lcom/termux/terminal/ITermImage;->getHeight()I

    move-result v24

    .line 2978
    invoke-virtual {v7}, Lcom/termux/terminal/ITermImage;->shouldPreserveAspectRatio()Z

    move-result v25

    .line 2975
    move-object/from16 v17, v2

    move/from16 v19, v3

    move/from16 v20, v9

    move/from16 v21, v10

    move/from16 v22, v12

    invoke-virtual/range {v17 .. v25}, Lcom/termux/terminal/TerminalBuffer;->addTerminalBitmapForImage([BIIIIIIZ)[I

    move-result-object v2

    .line 2980
    .local v2, "cursorDelta":[I
    aget v3, v2, v15

    iget v9, v1, Lcom/termux/terminal/TerminalEmulator;->mCursorCol:I

    add-int/2addr v3, v9

    .line 2981
    .local v3, "col":I
    iget v9, v1, Lcom/termux/terminal/TerminalEmulator;->mColumns:I

    sub-int/2addr v9, v15

    if-ge v3, v9, :cond_14

    .line 2982
    aget v9, v2, v11

    sub-int/2addr v9, v15

    aput v9, v2, v11

    goto :goto_6

    .line 2984
    :cond_14
    const/4 v3, 0x0

    .line 2986
    :goto_6
    aget v9, v2, v11

    if-lez v9, :cond_15

    .line 2987
    invoke-direct {v1}, Lcom/termux/terminal/TerminalEmulator;->doLinefeed()V

    .line 2986
    aget v9, v2, v11

    sub-int/2addr v9, v15

    aput v9, v2, v11

    goto :goto_6

    .line 2989
    :cond_15
    iput v3, v1, Lcom/termux/terminal/TerminalEmulator;->mCursorCol:I

    .line 2990
    .end local v2    # "cursorDelta":[I
    .end local v3    # "col":I
    move/from16 v23, v5

    move-object/from16 v5, p1

    goto/16 :goto_19

    .line 2974
    :cond_16
    move/from16 v23, v5

    move-object/from16 v5, p1

    goto/16 :goto_19

    .line 2972
    :cond_17
    move/from16 v23, v5

    move-object/from16 v5, p1

    goto/16 :goto_19

    .line 2893
    .end local v0    # "controlCommandPrefix":Ljava/lang/String;
    .end local v7    # "iTermImage":Lcom/termux/terminal/ITermImage;
    .end local v16    # "oscArgsCleared":Z
    :sswitch_1
    move/from16 v23, v5

    move-object/from16 v5, p1

    goto/16 :goto_19

    .line 2889
    :sswitch_2
    iget-object v0, v1, Lcom/termux/terminal/TerminalEmulator;->mColors:Lcom/termux/terminal/TerminalColors;

    add-int/lit8 v2, v6, -0x6e

    add-int/lit16 v2, v2, 0x100

    invoke-virtual {v0, v2}, Lcom/termux/terminal/TerminalColors;->reset(I)V

    .line 2890
    iget-object v0, v1, Lcom/termux/terminal/TerminalEmulator;->mSession:Lcom/termux/terminal/TerminalOutput;

    invoke-virtual {v0}, Lcom/termux/terminal/TerminalOutput;->onColorsChanged()V

    .line 2891
    move/from16 v23, v5

    move-object/from16 v5, p1

    goto/16 :goto_19

    .line 2864
    :sswitch_3
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_18

    .line 2865
    iget-object v0, v1, Lcom/termux/terminal/TerminalEmulator;->mColors:Lcom/termux/terminal/TerminalColors;

    invoke-virtual {v0}, Lcom/termux/terminal/TerminalColors;->reset()V

    .line 2866
    iget-object v0, v1, Lcom/termux/terminal/TerminalEmulator;->mSession:Lcom/termux/terminal/TerminalOutput;

    invoke-virtual {v0}, Lcom/termux/terminal/TerminalOutput;->onColorsChanged()V

    move/from16 v23, v5

    move-object/from16 v5, p1

    goto/16 :goto_19

    .line 2868
    :cond_18
    const/4 v0, 0x0

    .line 2869
    .local v0, "lastIndex":I
    const/4 v2, 0x0

    move v3, v2

    move v2, v0

    .line 2870
    .end local v0    # "lastIndex":I
    .local v2, "lastIndex":I
    .local v3, "charIndex":I
    :goto_7
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v0

    if-ne v3, v0, :cond_19

    const/4 v0, 0x1

    goto :goto_8

    :cond_19
    const/4 v0, 0x0

    :goto_8
    move v7, v0

    .line 2871
    .local v7, "endOfInput":Z
    if-nez v7, :cond_1a

    invoke-virtual {v4, v3}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ne v0, v10, :cond_1c

    .line 2873
    :cond_1a
    :try_start_0
    invoke-virtual {v4, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 2874
    .local v0, "colorToReset":I
    iget-object v9, v1, Lcom/termux/terminal/TerminalEmulator;->mColors:Lcom/termux/terminal/TerminalColors;

    invoke-virtual {v9, v0}, Lcom/termux/terminal/TerminalColors;->reset(I)V

    .line 2875
    iget-object v9, v1, Lcom/termux/terminal/TerminalEmulator;->mSession:Lcom/termux/terminal/TerminalOutput;

    invoke-virtual {v9}, Lcom/termux/terminal/TerminalOutput;->onColorsChanged()V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 2876
    if-eqz v7, :cond_1b

    .line 2885
    .end local v0    # "colorToReset":I
    .end local v2    # "lastIndex":I
    .end local v3    # "charIndex":I
    .end local v7    # "endOfInput":Z
    move/from16 v23, v5

    move-object/from16 v5, p1

    goto/16 :goto_19

    .line 2877
    .restart local v0    # "colorToReset":I
    .restart local v2    # "lastIndex":I
    .restart local v3    # "charIndex":I
    .restart local v7    # "endOfInput":Z
    :cond_1b
    add-int/lit8 v3, v3, 0x1

    .line 2878
    move v0, v3

    .line 2881
    .end local v2    # "lastIndex":I
    .local v0, "lastIndex":I
    move v2, v0

    goto :goto_9

    .line 2879
    .end local v0    # "lastIndex":I
    .restart local v2    # "lastIndex":I
    :catch_0
    move-exception v0

    .line 2869
    .end local v7    # "endOfInput":Z
    :cond_1c
    :goto_9
    add-int/2addr v3, v15

    goto :goto_7

    .line 2851
    .end local v2    # "lastIndex":I
    .end local v3    # "charIndex":I
    :sswitch_4
    const-string v0, ";"

    invoke-virtual {v4, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    add-int/lit8 v2, v0, 0x1

    .line 2853
    .local v2, "startIndex":I
    :try_start_1
    new-instance v0, Ljava/lang/String;

    invoke-virtual {v4, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v11}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v3

    sget-object v7, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, v3, v7}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 2854
    .local v0, "clipboardText":Ljava/lang/String;
    iget-object v3, v1, Lcom/termux/terminal/TerminalEmulator;->mSession:Lcom/termux/terminal/TerminalOutput;

    invoke-virtual {v3, v0}, Lcom/termux/terminal/TerminalOutput;->onCopyTextToClipboard(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 2857
    .end local v0    # "clipboardText":Ljava/lang/String;
    move/from16 v23, v5

    move-object/from16 v5, p1

    goto/16 :goto_19

    .line 2855
    :catch_1
    move-exception v0

    .line 2856
    .local v0, "e":Ljava/lang/Exception;
    iget-object v3, v1, Lcom/termux/terminal/TerminalEmulator;->mClient:Lcom/termux/terminal/TerminalSessionClient;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "OSC Manipulate selection, invalid string \'"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, "\'"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v3, v13, v7}, Lcom/termux/terminal/Logger;->logError(Lcom/termux/terminal/TerminalSessionClient;Ljava/lang/String;Ljava/lang/String;)V

    .line 2858
    .end local v0    # "e":Ljava/lang/Exception;
    move/from16 v23, v5

    move-object/from16 v5, p1

    goto/16 :goto_19

    .line 2821
    .end local v2    # "startIndex":I
    :sswitch_5
    add-int/lit8 v0, v6, -0xa

    add-int/lit16 v0, v0, 0x100

    .line 2822
    .local v0, "specialIndex":I
    const/4 v7, 0x0

    .line 2823
    .local v7, "lastSemiIndex":I
    const/4 v9, 0x0

    move v13, v9

    move v9, v7

    move v7, v0

    .line 2824
    .end local v0    # "specialIndex":I
    .local v7, "specialIndex":I
    .local v9, "lastSemiIndex":I
    .local v13, "charIndex":I
    :goto_a
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v0

    if-ne v13, v0, :cond_1d

    const/4 v0, 0x1

    goto :goto_b

    :cond_1d
    const/4 v0, 0x0

    :goto_b
    move/from16 v16, v0

    .line 2825
    .local v16, "endOfInput":Z
    if-nez v16, :cond_1f

    invoke-virtual {v4, v13}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ne v0, v10, :cond_1e

    goto :goto_c

    :cond_1e
    move-object/from16 v24, v2

    move/from16 v23, v5

    const/16 v17, 0x0

    move-object/from16 v5, p1

    goto/16 :goto_11

    .line 2827
    :cond_1f
    :goto_c
    :try_start_2
    invoke-virtual {v4, v9, v13}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0
    :try_end_2
    .catch Ljava/lang/NumberFormatException; {:try_start_2 .. :try_end_2} :catch_7

    .line 2828
    .local v0, "colorSpec":Ljava/lang/String;
    const/16 v17, 0x0

    :try_start_3
    const-string v11, "?"

    invoke-virtual {v11, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_20

    .line 2830
    iget-object v11, v1, Lcom/termux/terminal/TerminalEmulator;->mColors:Lcom/termux/terminal/TerminalColors;

    iget-object v11, v11, Lcom/termux/terminal/TerminalColors;->mCurrentColors:[I

    aget v11, v11, v7

    .line 2831
    .local v11, "rgb":I
    const/high16 v18, 0xff0000

    and-int v18, v11, v18

    shr-int/lit8 v18, v18, 0x10

    const v19, 0xffff

    mul-int v14, v18, v19

    div-int/2addr v14, v12

    .line 2832
    .local v14, "r":I
    const v18, 0xff00

    and-int v18, v11, v18

    shr-int/lit8 v18, v18, 0x8

    mul-int v8, v18, v19

    div-int/2addr v8, v12

    .line 2833
    .local v8, "g":I
    and-int/lit16 v10, v11, 0xff

    mul-int v10, v10, v19

    div-int/2addr v10, v12

    .line 2834
    .local v10, "b":I
    iget-object v12, v1, Lcom/termux/terminal/TerminalEmulator;->mSession:Lcom/termux/terminal/TerminalOutput;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_3
    .catch Ljava/lang/NumberFormatException; {:try_start_3 .. :try_end_3} :catch_6

    move/from16 v23, v5

    .end local v5    # "argsLength":I
    .restart local v23    # "argsLength":I
    :try_start_4
    const-string v5, "\u001b]"

    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v15, ";rgb:"

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    sget-object v15, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v24
    :try_end_4
    .catch Ljava/lang/NumberFormatException; {:try_start_4 .. :try_end_4} :catch_4

    move/from16 v25, v8

    move/from16 v26, v9

    const/4 v8, 0x1

    .end local v8    # "g":I
    .end local v9    # "lastSemiIndex":I
    .local v25, "g":I
    .local v26, "lastSemiIndex":I
    :try_start_5
    new-array v9, v8, [Ljava/lang/Object;

    aput-object v24, v9, v17

    invoke-static {v15, v3, v9}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    sget-object v8, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static/range {v25 .. v25}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    move-object/from16 v24, v9

    const/4 v15, 0x1

    new-array v9, v15, [Ljava/lang/Object;

    aput-object v24, v9, v17

    invoke-static {v8, v3, v9}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    sget-object v8, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 2835
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9
    :try_end_5
    .catch Ljava/lang/NumberFormatException; {:try_start_5 .. :try_end_5} :catch_3

    move-object/from16 v24, v2

    const/4 v15, 0x1

    :try_start_6
    new-array v2, v15, [Ljava/lang/Object;

    aput-object v9, v2, v17

    invoke-static {v8, v3, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2
    :try_end_6
    .catch Ljava/lang/NumberFormatException; {:try_start_6 .. :try_end_6} :catch_2

    move-object/from16 v5, p1

    :try_start_7
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 2834
    invoke-virtual {v12, v2}, Lcom/termux/terminal/TerminalOutput;->write(Ljava/lang/String;)V

    .line 2836
    .end local v10    # "b":I
    .end local v11    # "rgb":I
    .end local v14    # "r":I
    .end local v25    # "g":I
    goto :goto_d

    .line 2844
    .end local v0    # "colorSpec":Ljava/lang/String;
    :catch_2
    move-exception v0

    move-object/from16 v5, p1

    goto :goto_10

    :catch_3
    move-exception v0

    move-object/from16 v5, p1

    move-object/from16 v24, v2

    goto :goto_10

    .end local v26    # "lastSemiIndex":I
    .restart local v9    # "lastSemiIndex":I
    :catch_4
    move-exception v0

    move-object/from16 v5, p1

    move-object/from16 v24, v2

    move/from16 v26, v9

    .end local v9    # "lastSemiIndex":I
    .restart local v26    # "lastSemiIndex":I
    goto :goto_10

    .line 2837
    .end local v23    # "argsLength":I
    .end local v26    # "lastSemiIndex":I
    .restart local v0    # "colorSpec":Ljava/lang/String;
    .restart local v5    # "argsLength":I
    .restart local v9    # "lastSemiIndex":I
    :cond_20
    move-object/from16 v24, v2

    move/from16 v23, v5

    move/from16 v26, v9

    move-object/from16 v5, p1

    .end local v5    # "argsLength":I
    .end local v9    # "lastSemiIndex":I
    .restart local v23    # "argsLength":I
    .restart local v26    # "lastSemiIndex":I
    iget-object v2, v1, Lcom/termux/terminal/TerminalEmulator;->mColors:Lcom/termux/terminal/TerminalColors;

    invoke-virtual {v2, v7, v0}, Lcom/termux/terminal/TerminalColors;->tryParseColor(ILjava/lang/String;)V

    .line 2838
    iget-object v2, v1, Lcom/termux/terminal/TerminalEmulator;->mSession:Lcom/termux/terminal/TerminalOutput;

    invoke-virtual {v2}, Lcom/termux/terminal/TerminalOutput;->onColorsChanged()V

    .line 2840
    :goto_d
    add-int/lit8 v7, v7, 0x1

    .line 2841
    if-nez v16, :cond_21

    const/16 v2, 0x102

    if-gt v7, v2, :cond_21

    add-int/lit8 v13, v13, 0x1

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v2
    :try_end_7
    .catch Ljava/lang/NumberFormatException; {:try_start_7 .. :try_end_7} :catch_5

    if-lt v13, v2, :cond_22

    :cond_21
    goto :goto_e

    .line 2843
    :cond_22
    move v0, v13

    .line 2846
    .end local v26    # "lastSemiIndex":I
    .local v0, "lastSemiIndex":I
    move v9, v0

    goto :goto_11

    .line 2842
    .local v0, "colorSpec":Ljava/lang/String;
    .restart local v26    # "lastSemiIndex":I
    :goto_e
    nop

    .line 2849
    .end local v0    # "colorSpec":Ljava/lang/String;
    .end local v13    # "charIndex":I
    .end local v16    # "endOfInput":Z
    goto/16 :goto_19

    .line 2844
    .restart local v13    # "charIndex":I
    .restart local v16    # "endOfInput":Z
    :catch_5
    move-exception v0

    goto :goto_10

    .end local v23    # "argsLength":I
    .end local v26    # "lastSemiIndex":I
    .restart local v5    # "argsLength":I
    .restart local v9    # "lastSemiIndex":I
    :catch_6
    move-exception v0

    move-object/from16 v24, v2

    move/from16 v23, v5

    move/from16 v26, v9

    goto :goto_f

    :catch_7
    move-exception v0

    move-object/from16 v24, v2

    move/from16 v23, v5

    move/from16 v26, v9

    const/16 v17, 0x0

    :goto_f
    move-object/from16 v5, p1

    .end local v5    # "argsLength":I
    .end local v9    # "lastSemiIndex":I
    .restart local v23    # "argsLength":I
    .restart local v26    # "lastSemiIndex":I
    :goto_10
    move/from16 v9, v26

    .line 2823
    .end local v16    # "endOfInput":Z
    .end local v26    # "lastSemiIndex":I
    .restart local v9    # "lastSemiIndex":I
    :goto_11
    const/16 v22, 0x1

    add-int/lit8 v13, v13, 0x1

    move/from16 v5, v23

    move-object/from16 v2, v24

    const/16 v8, 0x539

    const/16 v10, 0x3b

    const/4 v11, 0x0

    const/16 v12, 0xff

    const/4 v14, 0x0

    const/4 v15, 0x1

    goto/16 :goto_a

    .line 2788
    .end local v7    # "specialIndex":I
    .end local v9    # "lastSemiIndex":I
    .end local v13    # "charIndex":I
    .end local v23    # "argsLength":I
    .restart local v5    # "argsLength":I
    :sswitch_6
    move/from16 v23, v5

    const/16 v17, 0x0

    const/16 v22, 0x1

    move-object/from16 v5, p1

    .end local v5    # "argsLength":I
    .restart local v23    # "argsLength":I
    const/4 v0, -0x1

    .line 2789
    .local v0, "colorIndex":I
    const/4 v2, -0x1

    .line 2790
    .local v2, "parsingPairStart":I
    const/4 v3, 0x0

    .line 2791
    .local v3, "i":I
    :goto_12
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v8

    if-ne v3, v8, :cond_23

    const/4 v8, 0x1

    goto :goto_13

    :cond_23
    const/4 v8, 0x0

    .line 2792
    .local v8, "endOfInput":Z
    :goto_13
    if-eqz v8, :cond_24

    const/16 v10, 0x3b

    goto :goto_14

    :cond_24
    invoke-virtual {v4, v3}, Ljava/lang/String;->charAt(I)C

    move-result v10

    .line 2793
    .local v10, "b":C
    :goto_14
    const/16 v11, 0x3b

    if-ne v10, v11, :cond_28

    .line 2794
    if-gez v2, :cond_25

    .line 2795
    add-int/lit8 v2, v3, 0x1

    const/16 v12, 0xff

    goto :goto_17

    .line 2797
    :cond_25
    if-ltz v0, :cond_27

    const/16 v12, 0xff

    if-le v0, v12, :cond_26

    goto :goto_15

    .line 2801
    :cond_26
    iget-object v13, v1, Lcom/termux/terminal/TerminalEmulator;->mColors:Lcom/termux/terminal/TerminalColors;

    invoke-virtual {v4, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v0, v14}, Lcom/termux/terminal/TerminalColors;->tryParseColor(ILjava/lang/String;)V

    .line 2802
    iget-object v13, v1, Lcom/termux/terminal/TerminalEmulator;->mSession:Lcom/termux/terminal/TerminalOutput;

    invoke-virtual {v13}, Lcom/termux/terminal/TerminalOutput;->onColorsChanged()V

    .line 2803
    const/4 v0, -0x1

    .line 2804
    const/4 v2, -0x1

    goto :goto_17

    .line 2798
    :cond_27
    :goto_15
    invoke-direct {v1, v10}, Lcom/termux/terminal/TerminalEmulator;->unknownSequence(I)V

    .line 2799
    return-void

    .line 2807
    :cond_28
    const/16 v12, 0xff

    if-ltz v2, :cond_29

    goto :goto_17

    .line 2809
    :cond_29
    if-gez v2, :cond_2c

    if-lt v10, v9, :cond_2c

    if-gt v10, v7, :cond_2c

    .line 2810
    if-gez v0, :cond_2a

    const/4 v13, 0x0

    goto :goto_16

    :cond_2a
    mul-int/lit8 v13, v0, 0xa

    :goto_16
    add-int/lit8 v14, v10, -0x30

    add-int/2addr v13, v14

    move v0, v13

    .line 2815
    :goto_17
    if-eqz v8, :cond_2b

    .line 2817
    .end local v3    # "i":I
    .end local v8    # "endOfInput":Z
    .end local v10    # "b":C
    goto :goto_19

    .line 2790
    .restart local v3    # "i":I
    :cond_2b
    add-int/lit8 v3, v3, 0x1

    goto :goto_12

    .line 2812
    .restart local v8    # "endOfInput":Z
    .restart local v10    # "b":C
    :cond_2c
    invoke-direct {v1, v10}, Lcom/termux/terminal/TerminalEmulator;->unknownSequence(I)V

    .line 2813
    return-void

    .line 2778
    .end local v0    # "colorIndex":I
    .end local v2    # "parsingPairStart":I
    .end local v3    # "i":I
    .end local v8    # "endOfInput":Z
    .end local v10    # "b":C
    .end local v23    # "argsLength":I
    .restart local v5    # "argsLength":I
    :sswitch_7
    move/from16 v23, v5

    move-object/from16 v5, p1

    .end local v5    # "argsLength":I
    .restart local v23    # "argsLength":I
    invoke-direct {v1, v4}, Lcom/termux/terminal/TerminalEmulator;->setTitle(Ljava/lang/String;)V

    .line 2779
    goto :goto_19

    .line 3002
    :goto_18
    invoke-direct {v1, v6}, Lcom/termux/terminal/TerminalEmulator;->unknownParameter(I)V

    .line 3010
    :goto_19
    iget-object v0, v1, Lcom/termux/terminal/TerminalEmulator;->mITermImage:Lcom/termux/terminal/ITermImage;

    if-eqz v0, :cond_2d

    const/16 v2, 0x539

    if-eq v6, v2, :cond_2d

    .line 3011
    const/4 v2, 0x0

    iput-object v2, v1, Lcom/termux/terminal/TerminalEmulator;->mITermImage:Lcom/termux/terminal/ITermImage;

    .line 3014
    :cond_2d
    invoke-direct {v1}, Lcom/termux/terminal/TerminalEmulator;->finishSequence()V

    .line 3015
    return-void

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_7
        0x1 -> :sswitch_7
        0x2 -> :sswitch_7
        0x4 -> :sswitch_6
        0xa -> :sswitch_5
        0xb -> :sswitch_5
        0xc -> :sswitch_5
        0x34 -> :sswitch_4
        0x68 -> :sswitch_3
        0x6e -> :sswitch_2
        0x6f -> :sswitch_2
        0x70 -> :sswitch_2
        0x77 -> :sswitch_1
        0x539 -> :sswitch_0
    .end sparse-switch
.end method

.method private doSetMode(Z)V
    .locals 1
    .param p1, "newValue"    # Z

    .line 3031
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->getArg0(I)I

    move-result v0

    .line 3032
    .local v0, "modeBit":I
    sparse-switch v0, :sswitch_data_0

    .line 3045
    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->unknownParameter(I)V

    goto :goto_0

    .line 3043
    :sswitch_0
    goto :goto_0

    .line 3037
    :sswitch_1
    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->unknownParameter(I)V

    .line 3039
    goto :goto_0

    .line 3034
    :sswitch_2
    iput-boolean p1, p0, Lcom/termux/terminal/TerminalEmulator;->mInsertMode:Z

    .line 3035
    nop

    .line 3048
    :goto_0
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x4 -> :sswitch_2
        0x14 -> :sswitch_1
        0x22 -> :sswitch_0
    .end sparse-switch
.end method

.method private emitCodePoint(I)V
    .locals 19
    .param p1, "codePoint"    # I

    .line 3287
    move-object/from16 v0, p0

    move/from16 v1, p1

    iput v1, v0, Lcom/termux/terminal/TerminalEmulator;->mLastEmittedCodePoint:I

    .line 3288
    iget-boolean v2, v0, Lcom/termux/terminal/TerminalEmulator;->mUseLineDrawingUsesG0:Z

    if-eqz v2, :cond_0

    iget-boolean v2, v0, Lcom/termux/terminal/TerminalEmulator;->mUseLineDrawingG0:Z

    if-eqz v2, :cond_1

    goto :goto_0

    :cond_0
    iget-boolean v2, v0, Lcom/termux/terminal/TerminalEmulator;->mUseLineDrawingG1:Z

    if-eqz v2, :cond_1

    .line 3290
    :goto_0
    sparse-switch v1, :sswitch_data_0

    goto/16 :goto_1

    .line 3388
    :sswitch_0
    const/16 v1, 0xb7

    move v5, v1

    .end local p1    # "codePoint":I
    .local v1, "codePoint":I
    goto/16 :goto_2

    .line 3385
    .end local v1    # "codePoint":I
    .restart local p1    # "codePoint":I
    :sswitch_1
    const/16 v1, 0xa3

    .line 3386
    .end local p1    # "codePoint":I
    .restart local v1    # "codePoint":I
    move v5, v1

    goto/16 :goto_2

    .line 3382
    .end local v1    # "codePoint":I
    .restart local p1    # "codePoint":I
    :sswitch_2
    const/16 v1, 0x2260

    .line 3383
    .end local p1    # "codePoint":I
    .restart local v1    # "codePoint":I
    move v5, v1

    goto/16 :goto_2

    .line 3379
    .end local v1    # "codePoint":I
    .restart local p1    # "codePoint":I
    :sswitch_3
    const/16 v1, 0x3c0

    .line 3380
    .end local p1    # "codePoint":I
    .restart local v1    # "codePoint":I
    move v5, v1

    goto/16 :goto_2

    .line 3376
    .end local v1    # "codePoint":I
    .restart local p1    # "codePoint":I
    :sswitch_4
    const/16 v1, 0x2265

    .line 3377
    .end local p1    # "codePoint":I
    .restart local v1    # "codePoint":I
    move v5, v1

    goto/16 :goto_2

    .line 3373
    .end local v1    # "codePoint":I
    .restart local p1    # "codePoint":I
    :sswitch_5
    const/16 v1, 0x2264

    .line 3374
    .end local p1    # "codePoint":I
    .restart local v1    # "codePoint":I
    move v5, v1

    goto/16 :goto_2

    .line 3370
    .end local v1    # "codePoint":I
    .restart local p1    # "codePoint":I
    :sswitch_6
    const/16 v1, 0x2502

    .line 3371
    .end local p1    # "codePoint":I
    .restart local v1    # "codePoint":I
    move v5, v1

    goto/16 :goto_2

    .line 3367
    .end local v1    # "codePoint":I
    .restart local p1    # "codePoint":I
    :sswitch_7
    const/16 v1, 0x252c

    .line 3368
    .end local p1    # "codePoint":I
    .restart local v1    # "codePoint":I
    move v5, v1

    goto/16 :goto_2

    .line 3364
    .end local v1    # "codePoint":I
    .restart local p1    # "codePoint":I
    :sswitch_8
    const/16 v1, 0x2534

    .line 3365
    .end local p1    # "codePoint":I
    .restart local v1    # "codePoint":I
    move v5, v1

    goto/16 :goto_2

    .line 3361
    .end local v1    # "codePoint":I
    .restart local p1    # "codePoint":I
    :sswitch_9
    const/16 v1, 0x2524

    .line 3362
    .end local p1    # "codePoint":I
    .restart local v1    # "codePoint":I
    move v5, v1

    goto/16 :goto_2

    .line 3358
    .end local v1    # "codePoint":I
    .restart local p1    # "codePoint":I
    :sswitch_a
    const/16 v1, 0x251c

    .line 3359
    .end local p1    # "codePoint":I
    .restart local v1    # "codePoint":I
    move v5, v1

    goto/16 :goto_2

    .line 3355
    .end local v1    # "codePoint":I
    .restart local p1    # "codePoint":I
    :sswitch_b
    const/16 v1, 0x23bd

    .line 3356
    .end local p1    # "codePoint":I
    .restart local v1    # "codePoint":I
    move v5, v1

    goto/16 :goto_2

    .line 3352
    .end local v1    # "codePoint":I
    .restart local p1    # "codePoint":I
    :sswitch_c
    const/16 v1, 0x23bc

    .line 3353
    .end local p1    # "codePoint":I
    .restart local v1    # "codePoint":I
    move v5, v1

    goto/16 :goto_2

    .line 3349
    .end local v1    # "codePoint":I
    .restart local p1    # "codePoint":I
    :sswitch_d
    const/16 v1, 0x2500

    .line 3350
    .end local p1    # "codePoint":I
    .restart local v1    # "codePoint":I
    move v5, v1

    goto/16 :goto_2

    .line 3346
    .end local v1    # "codePoint":I
    .restart local p1    # "codePoint":I
    :sswitch_e
    const/16 v1, 0x23bb

    .line 3347
    .end local p1    # "codePoint":I
    .restart local v1    # "codePoint":I
    move v5, v1

    goto/16 :goto_2

    .line 3343
    .end local v1    # "codePoint":I
    .restart local p1    # "codePoint":I
    :sswitch_f
    const/16 v1, 0x23ba

    .line 3344
    .end local p1    # "codePoint":I
    .restart local v1    # "codePoint":I
    move v5, v1

    goto/16 :goto_2

    .line 3340
    .end local v1    # "codePoint":I
    .restart local p1    # "codePoint":I
    :sswitch_10
    const/16 v1, 0x253c

    .line 3341
    .end local p1    # "codePoint":I
    .restart local v1    # "codePoint":I
    move v5, v1

    goto/16 :goto_2

    .line 3337
    .end local v1    # "codePoint":I
    .restart local p1    # "codePoint":I
    :sswitch_11
    const/16 v1, 0x2514

    .line 3338
    .end local p1    # "codePoint":I
    .restart local v1    # "codePoint":I
    move v5, v1

    goto :goto_2

    .line 3334
    .end local v1    # "codePoint":I
    .restart local p1    # "codePoint":I
    :sswitch_12
    const/16 v1, 0x250c

    .line 3335
    .end local p1    # "codePoint":I
    .restart local v1    # "codePoint":I
    move v5, v1

    goto :goto_2

    .line 3331
    .end local v1    # "codePoint":I
    .restart local p1    # "codePoint":I
    :sswitch_13
    const/16 v1, 0x2510

    .line 3332
    .end local p1    # "codePoint":I
    .restart local v1    # "codePoint":I
    move v5, v1

    goto :goto_2

    .line 3328
    .end local v1    # "codePoint":I
    .restart local p1    # "codePoint":I
    :sswitch_14
    const/16 v1, 0x2518

    .line 3329
    .end local p1    # "codePoint":I
    .restart local v1    # "codePoint":I
    move v5, v1

    goto :goto_2

    .line 3325
    .end local v1    # "codePoint":I
    .restart local p1    # "codePoint":I
    :sswitch_15
    const/16 v1, 0x240b

    .line 3326
    .end local p1    # "codePoint":I
    .restart local v1    # "codePoint":I
    move v5, v1

    goto :goto_2

    .line 3322
    .end local v1    # "codePoint":I
    .restart local p1    # "codePoint":I
    :sswitch_16
    const/16 v1, 0xa

    .line 3323
    .end local p1    # "codePoint":I
    .restart local v1    # "codePoint":I
    move v5, v1

    goto :goto_2

    .line 3319
    .end local v1    # "codePoint":I
    .restart local p1    # "codePoint":I
    :sswitch_17
    const/16 v1, 0xb1

    .line 3320
    .end local p1    # "codePoint":I
    .restart local v1    # "codePoint":I
    move v5, v1

    goto :goto_2

    .line 3316
    .end local v1    # "codePoint":I
    .restart local p1    # "codePoint":I
    :sswitch_18
    const/16 v1, 0xb0

    .line 3317
    .end local p1    # "codePoint":I
    .restart local v1    # "codePoint":I
    move v5, v1

    goto :goto_2

    .line 3313
    .end local v1    # "codePoint":I
    .restart local p1    # "codePoint":I
    :sswitch_19
    const/16 v1, 0x240a

    .line 3314
    .end local p1    # "codePoint":I
    .restart local v1    # "codePoint":I
    move v5, v1

    goto :goto_2

    .line 3310
    .end local v1    # "codePoint":I
    .restart local p1    # "codePoint":I
    :sswitch_1a
    const/16 v1, 0xd

    .line 3311
    .end local p1    # "codePoint":I
    .restart local v1    # "codePoint":I
    move v5, v1

    goto :goto_2

    .line 3307
    .end local v1    # "codePoint":I
    .restart local p1    # "codePoint":I
    :sswitch_1b
    const/16 v1, 0x240c

    .line 3308
    .end local p1    # "codePoint":I
    .restart local v1    # "codePoint":I
    move v5, v1

    goto :goto_2

    .line 3304
    .end local v1    # "codePoint":I
    .restart local p1    # "codePoint":I
    :sswitch_1c
    const/16 v1, 0x2409

    .line 3305
    .end local p1    # "codePoint":I
    .restart local v1    # "codePoint":I
    move v5, v1

    goto :goto_2

    .line 3301
    .end local v1    # "codePoint":I
    .restart local p1    # "codePoint":I
    :sswitch_1d
    const/16 v1, 0x2592

    .line 3302
    .end local p1    # "codePoint":I
    .restart local v1    # "codePoint":I
    move v5, v1

    goto :goto_2

    .line 3295
    .end local v1    # "codePoint":I
    .restart local p1    # "codePoint":I
    :sswitch_1e
    const/16 v1, 0x25c6

    .line 3296
    .end local p1    # "codePoint":I
    .restart local v1    # "codePoint":I
    move v5, v1

    goto :goto_2

    .line 3292
    .end local v1    # "codePoint":I
    .restart local p1    # "codePoint":I
    :sswitch_1f
    const/16 v1, 0x20

    .line 3293
    .end local p1    # "codePoint":I
    .restart local v1    # "codePoint":I
    move v5, v1

    goto :goto_2

    .line 3298
    .end local v1    # "codePoint":I
    .restart local p1    # "codePoint":I
    :sswitch_20
    const/16 v1, 0x2588

    .line 3299
    .end local p1    # "codePoint":I
    .restart local v1    # "codePoint":I
    move v5, v1

    goto :goto_2

    .line 3393
    .end local v1    # "codePoint":I
    .restart local p1    # "codePoint":I
    :cond_1
    :goto_1
    move v5, v1

    .end local p1    # "codePoint":I
    .local v5, "codePoint":I
    :goto_2
    const/16 v1, 0x8

    invoke-direct {v0, v1}, Lcom/termux/terminal/TerminalEmulator;->isDecsetInternalBitSet(I)Z

    move-result v1

    .line 3394
    .local v1, "autoWrap":Z
    invoke-static {v5}, Lcom/termux/terminal/WcWidth;->width(I)I

    move-result v8

    .line 3395
    .local v8, "displayWidth":I
    iget v2, v0, Lcom/termux/terminal/TerminalEmulator;->mCursorCol:I

    iget v3, v0, Lcom/termux/terminal/TerminalEmulator;->mRightMargin:I

    const/4 v9, 0x1

    sub-int/2addr v3, v9

    const/4 v10, 0x0

    if-ne v2, v3, :cond_2

    const/4 v2, 0x1

    goto :goto_3

    :cond_2
    const/4 v2, 0x0

    :goto_3
    move v11, v2

    .line 3397
    .local v11, "cursorInLastColumn":Z
    const/4 v2, 0x2

    if-eqz v1, :cond_6

    .line 3398
    if-eqz v11, :cond_7

    iget-boolean v3, v0, Lcom/termux/terminal/TerminalEmulator;->mAboutToAutoWrap:Z

    if-eqz v3, :cond_3

    if-eq v8, v9, :cond_4

    :cond_3
    if-ne v8, v2, :cond_7

    .line 3399
    :cond_4
    iget-object v2, v0, Lcom/termux/terminal/TerminalEmulator;->mScreen:Lcom/termux/terminal/TerminalBuffer;

    iget v3, v0, Lcom/termux/terminal/TerminalEmulator;->mCursorRow:I

    invoke-virtual {v2, v3}, Lcom/termux/terminal/TerminalBuffer;->setLineWrap(I)V

    .line 3400
    iget v2, v0, Lcom/termux/terminal/TerminalEmulator;->mLeftMargin:I

    iput v2, v0, Lcom/termux/terminal/TerminalEmulator;->mCursorCol:I

    .line 3401
    iget v2, v0, Lcom/termux/terminal/TerminalEmulator;->mCursorRow:I

    add-int/2addr v2, v9

    iget v3, v0, Lcom/termux/terminal/TerminalEmulator;->mBottomMargin:I

    if-ge v2, v3, :cond_5

    .line 3402
    iget v2, v0, Lcom/termux/terminal/TerminalEmulator;->mCursorRow:I

    add-int/2addr v2, v9

    iput v2, v0, Lcom/termux/terminal/TerminalEmulator;->mCursorRow:I

    goto :goto_4

    .line 3404
    :cond_5
    invoke-direct {v0}, Lcom/termux/terminal/TerminalEmulator;->scrollDownOneLine()V

    goto :goto_4

    .line 3407
    :cond_6
    if-eqz v11, :cond_7

    if-ne v8, v2, :cond_7

    .line 3410
    return-void

    .line 3413
    :cond_7
    :goto_4
    iget-boolean v2, v0, Lcom/termux/terminal/TerminalEmulator;->mInsertMode:Z

    if-eqz v2, :cond_9

    if-lez v8, :cond_9

    .line 3415
    iget v2, v0, Lcom/termux/terminal/TerminalEmulator;->mCursorCol:I

    add-int/2addr v2, v8

    .line 3416
    .local v2, "destCol":I
    iget v3, v0, Lcom/termux/terminal/TerminalEmulator;->mRightMargin:I

    if-ge v2, v3, :cond_8

    .line 3417
    iget-object v12, v0, Lcom/termux/terminal/TerminalEmulator;->mScreen:Lcom/termux/terminal/TerminalBuffer;

    iget v13, v0, Lcom/termux/terminal/TerminalEmulator;->mCursorCol:I

    iget v14, v0, Lcom/termux/terminal/TerminalEmulator;->mCursorRow:I

    iget v3, v0, Lcom/termux/terminal/TerminalEmulator;->mRightMargin:I

    sub-int v15, v3, v2

    const/16 v16, 0x1

    iget v3, v0, Lcom/termux/terminal/TerminalEmulator;->mCursorRow:I

    move/from16 v17, v2

    move/from16 v18, v3

    .end local v2    # "destCol":I
    .local v17, "destCol":I
    invoke-virtual/range {v12 .. v18}, Lcom/termux/terminal/TerminalBuffer;->blockCopy(IIIIII)V

    goto :goto_5

    .line 3416
    .end local v17    # "destCol":I
    .restart local v2    # "destCol":I
    :cond_8
    move/from16 v17, v2

    .line 3420
    .end local v2    # "destCol":I
    :cond_9
    :goto_5
    if-gtz v8, :cond_a

    iget v2, v0, Lcom/termux/terminal/TerminalEmulator;->mCursorCol:I

    if-lez v2, :cond_a

    iget-boolean v2, v0, Lcom/termux/terminal/TerminalEmulator;->mAboutToAutoWrap:Z

    if-nez v2, :cond_a

    const/4 v2, 0x1

    goto :goto_6

    :cond_a
    const/4 v2, 0x0

    :goto_6
    move v12, v2

    .line 3421
    .local v12, "offsetDueToCombiningChar":I
    iget v2, v0, Lcom/termux/terminal/TerminalEmulator;->mCursorCol:I

    sub-int/2addr v2, v12

    .line 3427
    .local v2, "column":I
    if-gez v2, :cond_b

    const/4 v2, 0x0

    :cond_b
    move v3, v2

    .line 3428
    .end local v2    # "column":I
    .local v3, "column":I
    iget-object v2, v0, Lcom/termux/terminal/TerminalEmulator;->mScreen:Lcom/termux/terminal/TerminalBuffer;

    iget v4, v0, Lcom/termux/terminal/TerminalEmulator;->mCursorRow:I

    invoke-direct {v0}, Lcom/termux/terminal/TerminalEmulator;->getStyle()J

    move-result-wide v6

    invoke-virtual/range {v2 .. v7}, Lcom/termux/terminal/TerminalBuffer;->setChar(IIIJ)V

    .line 3430
    if-eqz v1, :cond_d

    if-lez v8, :cond_d

    .line 3431
    iget v2, v0, Lcom/termux/terminal/TerminalEmulator;->mCursorCol:I

    iget v4, v0, Lcom/termux/terminal/TerminalEmulator;->mRightMargin:I

    sub-int/2addr v4, v8

    if-ne v2, v4, :cond_c

    const/4 v10, 0x1

    :cond_c
    iput-boolean v10, v0, Lcom/termux/terminal/TerminalEmulator;->mAboutToAutoWrap:Z

    .line 3433
    :cond_d
    iget v2, v0, Lcom/termux/terminal/TerminalEmulator;->mCursorCol:I

    add-int/2addr v2, v8

    iget v4, v0, Lcom/termux/terminal/TerminalEmulator;->mRightMargin:I

    sub-int/2addr v4, v9

    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result v2

    iput v2, v0, Lcom/termux/terminal/TerminalEmulator;->mCursorCol:I

    .line 3434
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x30 -> :sswitch_20
        0x5f -> :sswitch_1f
        0x60 -> :sswitch_1e
        0x61 -> :sswitch_1d
        0x62 -> :sswitch_1c
        0x63 -> :sswitch_1b
        0x64 -> :sswitch_1a
        0x65 -> :sswitch_19
        0x66 -> :sswitch_18
        0x67 -> :sswitch_17
        0x68 -> :sswitch_16
        0x69 -> :sswitch_15
        0x6a -> :sswitch_14
        0x6b -> :sswitch_13
        0x6c -> :sswitch_12
        0x6d -> :sswitch_11
        0x6e -> :sswitch_10
        0x6f -> :sswitch_f
        0x70 -> :sswitch_e
        0x71 -> :sswitch_d
        0x72 -> :sswitch_c
        0x73 -> :sswitch_b
        0x74 -> :sswitch_a
        0x75 -> :sswitch_9
        0x76 -> :sswitch_8
        0x77 -> :sswitch_7
        0x78 -> :sswitch_6
        0x79 -> :sswitch_5
        0x7a -> :sswitch_4
        0x7b -> :sswitch_3
        0x7c -> :sswitch_2
        0x7d -> :sswitch_1
        0x7e -> :sswitch_0
    .end sparse-switch
.end method

.method private ensureTerminalControlArgsCapacity(I)V
    .locals 1
    .param p1, "capacity"    # I

    .line 3214
    iget-object v0, p0, Lcom/termux/terminal/TerminalEmulator;->mTerminalControlArgs:Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->ensureCapacity(I)V

    .line 3215
    return-void
.end method

.method private finishSequence()V
    .locals 1

    .line 3278
    const/4 v0, 0x0

    iput v0, p0, Lcom/termux/terminal/TerminalEmulator;->mEscapeState:I

    .line 3279
    return-void
.end method

.method private finishSequenceAndLogError(Ljava/lang/String;)V
    .locals 0
    .param p1, "error"    # Ljava/lang/String;

    .line 3274
    invoke-direct {p0}, Lcom/termux/terminal/TerminalEmulator;->finishSequence()V

    .line 3275
    return-void
.end method

.method private getArg(IIZ)I
    .locals 1
    .param p1, "index"    # I
    .param p2, "defaultValue"    # I
    .param p3, "treatZeroAsDefault"    # Z

    .line 3137
    iget-object v0, p0, Lcom/termux/terminal/TerminalEmulator;->mArgs:[I

    aget v0, v0, p1

    .line 3138
    .local v0, "result":I
    if-ltz v0, :cond_0

    if-nez v0, :cond_1

    if-eqz p3, :cond_1

    .line 3139
    :cond_0
    move v0, p2

    .line 3141
    :cond_1
    return v0
.end method

.method private getArg0(I)I
    .locals 2
    .param p1, "defaultValue"    # I

    .line 3129
    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/termux/terminal/TerminalEmulator;->getArg(IIZ)I

    move-result v0

    return v0
.end method

.method private getArg1(I)I
    .locals 1
    .param p1, "defaultValue"    # I

    .line 3133
    const/4 v0, 0x1

    invoke-direct {p0, v0, p1, v0}, Lcom/termux/terminal/TerminalEmulator;->getArg(IIZ)I

    move-result v0

    return v0
.end method

.method private getSixelDcsSetupArgs(Ljava/lang/String;I)[I
    .locals 8
    .param p1, "dcs"    # Ljava/lang/String;
    .param p2, "index"    # I

    .line 1374
    const/4 v0, 0x0

    filled-new-array {v0, v0, v0}, [I

    move-result-object v1

    .line 1376
    .local v1, "args":[I
    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x71

    if-ne v2, v3, :cond_0

    return-object v1

    .line 1380
    :cond_0
    const/4 v2, 0x0

    .local v2, "arg":I
    const/4 v4, 0x0

    .line 1381
    .local v4, "incArg":Z
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v5

    if-ge p2, v5, :cond_7

    .line 1382
    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result v5

    .line 1383
    .local v5, "ch":C
    const/16 v6, 0x30

    if-lt v5, v6, :cond_3

    const/16 v7, 0x39

    if-gt v5, v7, :cond_3

    .line 1384
    if-eqz v4, :cond_1

    add-int/lit8 v2, v2, 0x1

    const/4 v4, 0x0

    .line 1385
    :cond_1
    aget v7, v1, v2

    mul-int/lit8 v7, v7, 0xa

    add-int/2addr v7, v5

    sub-int/2addr v7, v6

    aput v7, v1, v2

    .line 1386
    aget v6, v1, v2

    if-gez v6, :cond_2

    .line 1387
    goto :goto_1

    .line 1389
    :cond_2
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 1390
    :cond_3
    const/16 v6, 0x3b

    if-ne v5, v6, :cond_6

    .line 1391
    add-int/lit8 p2, p2, 0x1

    .line 1393
    const/4 v6, 0x2

    if-ne v2, v6, :cond_5

    .line 1394
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v6

    if-ge p2, v6, :cond_7

    .line 1395
    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result v6

    if-ne v6, v3, :cond_4

    .line 1396
    return-object v1

    .line 1399
    :cond_4
    iput-boolean v0, p0, Lcom/termux/terminal/TerminalEmulator;->ESC_DCS__CHECK_IF_SIXEL:Z

    goto :goto_1

    .line 1405
    :cond_5
    const/4 v4, 0x1

    goto :goto_0

    .line 1406
    :cond_6
    if-ne v5, v3, :cond_7

    .line 1409
    return-object v1

    .line 1415
    .end local v5    # "ch":C
    :cond_7
    :goto_1
    const/4 v0, 0x0

    return-object v0
.end method

.method private getStyle()J
    .locals 3

    .line 3026
    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mForeColor:I

    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mBackColor:I

    iget v2, p0, Lcom/termux/terminal/TerminalEmulator;->mEffect:I

    invoke-static {v0, v1, v2}, Lcom/termux/terminal/TextStyle;->encode(III)J

    move-result-wide v0

    return-wide v0
.end method

.method private getTerminalTranscriptRows(Ljava/lang/Integer;)I
    .locals 2
    .param p1, "transcriptRows"    # Ljava/lang/Integer;

    .line 542
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v1, 0x64

    if-lt v0, v1, :cond_1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const v1, 0xc350

    if-le v0, v1, :cond_0

    goto :goto_0

    .line 545
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0

    .line 543
    :cond_1
    :goto_0
    const/16 v0, 0x7d0

    return v0
.end method

.method private isDecsetInternalBitSet(I)Z
    .locals 1
    .param p1, "bit"    # I

    .line 445
    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mCurrentDecSetFlags:I

    and-int/2addr v0, p1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private logError(Ljava/lang/String;)V
    .locals 0
    .param p1, "errorType"    # Ljava/lang/String;

    .line 3270
    return-void
.end method

.method static mapDecSetBitToInternalBit(I)I
    .locals 1
    .param p0, "decsetBit"    # I

    .line 465
    sparse-switch p0, :sswitch_data_0

    .line 491
    const/4 v0, -0x1

    return v0

    .line 489
    :sswitch_0
    const/16 v0, 0x400

    return v0

    .line 487
    :sswitch_1
    const/16 v0, 0x200

    return v0

    .line 485
    :sswitch_2
    const/16 v0, 0x100

    return v0

    .line 483
    :sswitch_3
    const/16 v0, 0x80

    return v0

    .line 481
    :sswitch_4
    const/16 v0, 0x40

    return v0

    .line 479
    :sswitch_5
    const/16 v0, 0x800

    return v0

    .line 477
    :sswitch_6
    const/16 v0, 0x20

    return v0

    .line 475
    :sswitch_7
    const/16 v0, 0x10

    return v0

    .line 473
    :sswitch_8
    const/16 v0, 0x8

    return v0

    .line 471
    :sswitch_9
    const/4 v0, 0x4

    return v0

    .line 469
    :sswitch_a
    const/4 v0, 0x2

    return v0

    .line 467
    :sswitch_b
    const/4 v0, 0x1

    return v0

    :sswitch_data_0
    .sparse-switch
        0x1 -> :sswitch_b
        0x5 -> :sswitch_a
        0x6 -> :sswitch_9
        0x7 -> :sswitch_8
        0x19 -> :sswitch_7
        0x42 -> :sswitch_6
        0x45 -> :sswitch_5
        0x3e8 -> :sswitch_4
        0x3ea -> :sswitch_3
        0x3ec -> :sswitch_2
        0x3ee -> :sswitch_1
        0x7d4 -> :sswitch_0
    .end sparse-switch
.end method

.method private nextTabStop(I)I
    .locals 2
    .param p1, "numTabs"    # I

    .line 1667
    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorCol:I

    add-int/lit8 v0, v0, 0x1

    .local v0, "i":I
    :goto_0
    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mColumns:I

    if-ge v0, v1, :cond_1

    .line 1668
    iget-object v1, p0, Lcom/termux/terminal/TerminalEmulator;->mTabStop:[Z

    aget-boolean v1, v1, v0

    if-eqz v1, :cond_0

    add-int/lit8 p1, p1, -0x1

    if-nez p1, :cond_0

    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mRightMargin:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    return v1

    .line 1667
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1669
    .end local v0    # "i":I
    :cond_1
    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mRightMargin:I

    add-int/lit8 v0, v0, -0x1

    return v0
.end method

.method private parseArg(I)V
    .locals 5
    .param p1, "b"    # I

    .line 3098
    const/16 v0, 0x30

    if-lt p1, v0, :cond_3

    const/16 v0, 0x39

    if-gt p1, v0, :cond_3

    .line 3099
    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mArgIndex:I

    iget-object v1, p0, Lcom/termux/terminal/TerminalEmulator;->mArgs:[I

    array-length v1, v1

    if-ge v0, v1, :cond_2

    .line 3100
    iget-object v0, p0, Lcom/termux/terminal/TerminalEmulator;->mArgs:[I

    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mArgIndex:I

    aget v0, v0, v1

    .line 3101
    .local v0, "oldValue":I
    add-int/lit8 v1, p1, -0x30

    .line 3103
    .local v1, "thisDigit":I
    if-ltz v0, :cond_0

    .line 3104
    mul-int/lit8 v2, v0, 0xa

    add-int/2addr v2, v1

    .local v2, "value":I
    goto :goto_0

    .line 3106
    .end local v2    # "value":I
    :cond_0
    move v2, v1

    .line 3108
    .restart local v2    # "value":I
    :goto_0
    const/16 v3, 0x270f

    if-le v2, v3, :cond_1

    .line 3109
    const/16 v2, 0x270f

    .line 3110
    :cond_1
    iget-object v3, p0, Lcom/termux/terminal/TerminalEmulator;->mArgs:[I

    iget v4, p0, Lcom/termux/terminal/TerminalEmulator;->mArgIndex:I

    aput v2, v3, v4

    .line 3112
    .end local v0    # "oldValue":I
    .end local v1    # "thisDigit":I
    .end local v2    # "value":I
    :cond_2
    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mEscapeState:I

    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->continueSequence(I)V

    goto :goto_3

    .line 3113
    :cond_3
    const/16 v0, 0x3b

    const/16 v1, 0x3a

    if-eq p1, v0, :cond_5

    if-ne p1, v1, :cond_4

    goto :goto_1

    .line 3124
    :cond_4
    invoke-direct {p0, p1}, Lcom/termux/terminal/TerminalEmulator;->unknownSequence(I)V

    goto :goto_3

    .line 3114
    :cond_5
    :goto_1
    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mArgIndex:I

    const/4 v2, 0x1

    add-int/2addr v0, v2

    iget-object v3, p0, Lcom/termux/terminal/TerminalEmulator;->mArgs:[I

    array-length v3, v3

    if-ge v0, v3, :cond_6

    .line 3115
    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mArgIndex:I

    add-int/2addr v0, v2

    iput v0, p0, Lcom/termux/terminal/TerminalEmulator;->mArgIndex:I

    .line 3116
    if-ne p1, v1, :cond_7

    .line 3117
    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mArgsSubParamsBitSet:I

    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mArgIndex:I

    shl-int v1, v2, v1

    or-int/2addr v0, v1

    iput v0, p0, Lcom/termux/terminal/TerminalEmulator;->mArgsSubParamsBitSet:I

    goto :goto_2

    .line 3120
    :cond_6
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Too many parameters when in state: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mEscapeState:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->logError(Ljava/lang/String;)V

    .line 3122
    :cond_7
    :goto_2
    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mEscapeState:I

    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->continueSequence(I)V

    .line 3126
    :goto_3
    return-void
.end method

.method private processByte(B)V
    .locals 10
    .param p1, "byteToProcess"    # B

    .line 694
    iget-byte v0, p0, Lcom/termux/terminal/TerminalEmulator;->mUtf8ToFollow:B

    const v1, 0xfffd

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-lez v0, :cond_9

    .line 695
    and-int/lit16 v0, p1, 0xc0

    const/4 v5, 0x0

    const/16 v6, 0x80

    if-ne v0, v6, :cond_8

    .line 697
    iget-object v0, p0, Lcom/termux/terminal/TerminalEmulator;->mUtf8InputBuffer:[B

    iget-byte v1, p0, Lcom/termux/terminal/TerminalEmulator;->mUtf8Index:B

    add-int/lit8 v7, v1, 0x1

    int-to-byte v7, v7

    iput-byte v7, p0, Lcom/termux/terminal/TerminalEmulator;->mUtf8Index:B

    aput-byte p1, v0, v1

    .line 698
    iget-byte v0, p0, Lcom/termux/terminal/TerminalEmulator;->mUtf8ToFollow:B

    sub-int/2addr v0, v4

    int-to-byte v0, v0

    iput-byte v0, p0, Lcom/termux/terminal/TerminalEmulator;->mUtf8ToFollow:B

    if-nez v0, :cond_d

    .line 699
    iget-byte v0, p0, Lcom/termux/terminal/TerminalEmulator;->mUtf8Index:B

    if-ne v0, v3, :cond_0

    const/16 v0, 0x1f

    goto :goto_0

    :cond_0
    iget-byte v0, p0, Lcom/termux/terminal/TerminalEmulator;->mUtf8Index:B

    if-ne v0, v2, :cond_1

    const/16 v0, 0xf

    goto :goto_0

    :cond_1
    const/4 v0, 0x7

    :goto_0
    int-to-byte v0, v0

    .line 700
    .local v0, "firstByteMask":B
    iget-object v1, p0, Lcom/termux/terminal/TerminalEmulator;->mUtf8InputBuffer:[B

    aget-byte v1, v1, v5

    and-int/2addr v1, v0

    .line 701
    .local v1, "codePoint":I
    const/4 v7, 0x1

    .local v7, "i":I
    :goto_1
    iget-byte v8, p0, Lcom/termux/terminal/TerminalEmulator;->mUtf8Index:B

    if-ge v7, v8, :cond_2

    .line 702
    shl-int/lit8 v8, v1, 0x6

    iget-object v9, p0, Lcom/termux/terminal/TerminalEmulator;->mUtf8InputBuffer:[B

    aget-byte v9, v9, v7

    and-int/lit8 v9, v9, 0x3f

    or-int v1, v8, v9

    .line 701
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 703
    .end local v7    # "i":I
    :cond_2
    const/16 v7, 0x7f

    if-gt v1, v7, :cond_3

    iget-byte v7, p0, Lcom/termux/terminal/TerminalEmulator;->mUtf8Index:B

    if-gt v7, v4, :cond_5

    :cond_3
    const/16 v4, 0x7ff

    if-ge v1, v4, :cond_4

    iget-byte v4, p0, Lcom/termux/terminal/TerminalEmulator;->mUtf8Index:B

    if-gt v4, v3, :cond_5

    :cond_4
    const v3, 0xffff

    if-ge v1, v3, :cond_6

    iget-byte v3, p0, Lcom/termux/terminal/TerminalEmulator;->mUtf8Index:B

    if-le v3, v2, :cond_6

    .line 706
    :cond_5
    const v1, 0xfffd

    .line 709
    :cond_6
    iput-byte v5, p0, Lcom/termux/terminal/TerminalEmulator;->mUtf8ToFollow:B

    iput-byte v5, p0, Lcom/termux/terminal/TerminalEmulator;->mUtf8Index:B

    .line 711
    if-lt v1, v6, :cond_7

    const/16 v2, 0x9f

    if-gt v1, v2, :cond_7

    goto :goto_3

    .line 718
    :cond_7
    invoke-static {v1}, Ljava/lang/Character;->getType(I)I

    move-result v2

    sparse-switch v2, :sswitch_data_0

    goto :goto_2

    .line 721
    :sswitch_0
    const v1, 0xfffd

    .line 723
    :goto_2
    invoke-virtual {p0, v1}, Lcom/termux/terminal/TerminalEmulator;->processCodePoint(I)V

    .line 725
    .end local v0    # "firstByteMask":B
    .end local v1    # "codePoint":I
    :goto_3
    goto :goto_5

    .line 728
    :cond_8
    iput-byte v5, p0, Lcom/termux/terminal/TerminalEmulator;->mUtf8ToFollow:B

    iput-byte v5, p0, Lcom/termux/terminal/TerminalEmulator;->mUtf8Index:B

    .line 729
    invoke-direct {p0, v1}, Lcom/termux/terminal/TerminalEmulator;->emitCodePoint(I)V

    .line 737
    invoke-direct {p0, p1}, Lcom/termux/terminal/TerminalEmulator;->processByte(B)V

    goto :goto_5

    .line 740
    :cond_9
    and-int/lit16 v0, p1, 0x80

    if-nez v0, :cond_a

    .line 741
    invoke-virtual {p0, p1}, Lcom/termux/terminal/TerminalEmulator;->processCodePoint(I)V

    .line 742
    return-void

    .line 743
    :cond_a
    and-int/lit16 v0, p1, 0xe0

    const/16 v5, 0xc0

    if-ne v0, v5, :cond_b

    .line 744
    iput-byte v4, p0, Lcom/termux/terminal/TerminalEmulator;->mUtf8ToFollow:B

    goto :goto_4

    .line 745
    :cond_b
    and-int/lit16 v0, p1, 0xf0

    const/16 v4, 0xe0

    if-ne v0, v4, :cond_c

    .line 746
    iput-byte v3, p0, Lcom/termux/terminal/TerminalEmulator;->mUtf8ToFollow:B

    goto :goto_4

    .line 747
    :cond_c
    and-int/lit16 v0, p1, 0xf8

    const/16 v3, 0xf0

    if-ne v0, v3, :cond_e

    .line 748
    iput-byte v2, p0, Lcom/termux/terminal/TerminalEmulator;->mUtf8ToFollow:B

    .line 754
    :goto_4
    iget-object v0, p0, Lcom/termux/terminal/TerminalEmulator;->mUtf8InputBuffer:[B

    iget-byte v1, p0, Lcom/termux/terminal/TerminalEmulator;->mUtf8Index:B

    add-int/lit8 v2, v1, 0x1

    int-to-byte v2, v2

    iput-byte v2, p0, Lcom/termux/terminal/TerminalEmulator;->mUtf8Index:B

    aput-byte p1, v0, v1

    .line 756
    :cond_d
    :goto_5
    return-void

    .line 751
    :cond_e
    invoke-virtual {p0, v1}, Lcom/termux/terminal/TerminalEmulator;->processCodePoint(I)V

    .line 752
    return-void

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_0
        0x13 -> :sswitch_0
    .end sparse-switch
.end method

.method private processSixelDcs(Ljava/lang/String;)Z
    .locals 23
    .param p1, "dcs"    # Ljava/lang/String;

    .line 1419
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, 0x0

    .line 1422
    .local v2, "index":I
    const/4 v3, 0x1

    .line 1424
    .local v3, "repeat":I
    const/4 v4, 0x1

    .line 1429
    .local v4, "isValidDcs":Z
    :cond_0
    :goto_0
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v2, v5, :cond_2d

    .line 1430
    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v5

    .line 1432
    .local v5, "ch":C
    const/16 v6, 0x3f

    if-lt v5, v6, :cond_1

    const/16 v6, 0x7e

    if-le v5, v6, :cond_2c

    :cond_1
    const/16 v6, 0x24

    if-eq v5, v6, :cond_2c

    const/16 v6, 0x2d

    if-ne v5, v6, :cond_2

    goto/16 :goto_16

    .line 1449
    :cond_2
    const/16 v6, 0x23

    const-string v7, " value overflow at index "

    const-string v8, " must not end with a semicolon \';\' at index "

    const-string v9, " at index "

    const/16 v11, 0x3b

    const/16 v12, 0x39

    const/16 v15, 0x30

    const/16 v16, 0xa

    const-string v10, " of sixel input: "

    const-string v14, "TerminalEmulator"

    if-ne v5, v6, :cond_1a

    .line 1450
    add-int/lit8 v2, v2, 0x1

    .line 1452
    const/4 v6, 0x0

    .line 1453
    .local v6, "color":I
    :goto_1
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v13

    if-ge v2, v13, :cond_4

    .line 1454
    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v5

    .line 1455
    if-lt v5, v15, :cond_4

    if-gt v5, v12, :cond_4

    .line 1456
    mul-int/lit8 v13, v6, 0xa

    add-int/2addr v13, v5

    add-int/lit8 v6, v13, -0x30

    .line 1457
    if-gez v6, :cond_3

    .line 1458
    iget-object v13, v0, Lcom/termux/terminal/TerminalEmulator;->mClient:Lcom/termux/terminal/TerminalSessionClient;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "The sixel color command Pc value overflow at index "

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v13, v14, v12}, Lcom/termux/terminal/Logger;->logError(Lcom/termux/terminal/TerminalSessionClient;Ljava/lang/String;Ljava/lang/String;)V

    .line 1459
    const/4 v4, 0x0

    .line 1460
    goto :goto_2

    .line 1462
    :cond_3
    add-int/lit8 v2, v2, 0x1

    const/16 v12, 0x39

    const/16 v15, 0x30

    goto :goto_1

    .line 1468
    :cond_4
    :goto_2
    const/16 v12, 0xff

    if-le v6, v12, :cond_5

    .line 1469
    iget-object v7, v0, Lcom/termux/terminal/TerminalEmulator;->mClient:Lcom/termux/terminal/TerminalSessionClient;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "The sixel color command Pc value "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " is not between 0-255 at index "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v14, v8}, Lcom/termux/terminal/Logger;->logError(Lcom/termux/terminal/TerminalSessionClient;Ljava/lang/String;Ljava/lang/String;)V

    .line 1470
    const/4 v4, 0x0

    .line 1471
    goto/16 :goto_17

    .line 1474
    :cond_5
    if-nez v4, :cond_6

    .line 1475
    goto/16 :goto_17

    .line 1480
    :cond_6
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v12

    if-eq v2, v12, :cond_19

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v12

    if-eq v12, v11, :cond_7

    move/from16 v21, v4

    goto/16 :goto_d

    .line 1485
    :cond_7
    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v12

    if-ne v12, v11, :cond_18

    .line 1486
    add-int/lit8 v2, v2, 0x1

    .line 1488
    const/4 v12, 0x0

    filled-new-array {v12, v12, v12, v12}, [I

    move-result-object v13

    .line 1489
    .local v13, "args":[I
    const/4 v12, 0x0

    .local v12, "arg":I
    const/4 v15, 0x0

    .line 1490
    .local v15, "incArg":Z
    :goto_3
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v11

    move/from16 v21, v4

    .end local v4    # "isValidDcs":Z
    .local v21, "isValidDcs":Z
    const-string v4, "The sixel non-basic color command "

    if-ge v2, v11, :cond_d

    .line 1491
    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v5

    .line 1492
    const/16 v11, 0x30

    if-lt v5, v11, :cond_a

    const/16 v11, 0x39

    if-gt v5, v11, :cond_a

    .line 1493
    if-eqz v15, :cond_8

    add-int/lit8 v12, v12, 0x1

    const/4 v15, 0x0

    .line 1494
    :cond_8
    aget v11, v13, v12

    mul-int/lit8 v11, v11, 0xa

    add-int/2addr v11, v5

    const/16 v20, 0x30

    add-int/lit8 v11, v11, -0x30

    aput v11, v13, v12

    .line 1495
    aget v11, v13, v12

    if-gez v11, :cond_9

    .line 1496
    const-string v8, ""

    .line 1497
    .local v8, "argName":Ljava/lang/String;
    packed-switch v12, :pswitch_data_0

    goto :goto_4

    :pswitch_0
    const-string v8, "pZ"

    goto :goto_4

    :pswitch_1
    const-string v8, "pY"

    goto :goto_4

    :pswitch_2
    const-string v8, "pX"

    goto :goto_4

    :pswitch_3
    const-string v8, "Pu"

    .line 1498
    :goto_4
    iget-object v11, v0, Lcom/termux/terminal/TerminalEmulator;->mClient:Lcom/termux/terminal/TerminalSessionClient;

    move/from16 v22, v12

    .end local v12    # "arg":I
    .local v22, "arg":I
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v11, v14, v7}, Lcom/termux/terminal/Logger;->logError(Lcom/termux/terminal/TerminalSessionClient;Ljava/lang/String;Ljava/lang/String;)V

    .line 1499
    const/4 v7, 0x0

    .line 1500
    .end local v21    # "isValidDcs":Z
    .local v7, "isValidDcs":Z
    move/from16 v21, v7

    move/from16 v12, v22

    goto :goto_6

    .line 1495
    .end local v7    # "isValidDcs":Z
    .end local v8    # "argName":Ljava/lang/String;
    .end local v22    # "arg":I
    .restart local v12    # "arg":I
    .restart local v21    # "isValidDcs":Z
    :cond_9
    move/from16 v22, v12

    .end local v12    # "arg":I
    .restart local v22    # "arg":I
    move/from16 v22, v5

    goto :goto_5

    .line 1502
    .end local v22    # "arg":I
    .restart local v12    # "arg":I
    :cond_a
    const/16 v11, 0x3b

    if-ne v5, v11, :cond_c

    .line 1503
    const/4 v11, 0x3

    if-ne v12, v11, :cond_b

    .line 1504
    iget-object v7, v0, Lcom/termux/terminal/TerminalEmulator;->mClient:Lcom/termux/terminal/TerminalSessionClient;

    const/16 v18, 0x3

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v22, v5

    .end local v5    # "ch":C
    .local v22, "ch":C
    const-string v5, "The sixel non-basic color command Pz value "

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    aget v11, v13, v18

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v7, v14, v5}, Lcom/termux/terminal/Logger;->logError(Lcom/termux/terminal/TerminalSessionClient;Ljava/lang/String;Ljava/lang/String;)V

    .line 1505
    const/4 v5, 0x0

    .line 1506
    .end local v21    # "isValidDcs":Z
    .local v5, "isValidDcs":Z
    move/from16 v21, v5

    move/from16 v5, v22

    goto :goto_6

    .line 1509
    .end local v22    # "ch":C
    .local v5, "ch":C
    .restart local v21    # "isValidDcs":Z
    :cond_b
    move/from16 v22, v5

    .end local v5    # "ch":C
    .restart local v22    # "ch":C
    const/4 v4, 0x1

    move v15, v4

    .line 1513
    :goto_5
    add-int/lit8 v2, v2, 0x1

    move/from16 v4, v21

    move/from16 v5, v22

    const/16 v11, 0x3b

    goto/16 :goto_3

    .line 1502
    .end local v22    # "ch":C
    .restart local v5    # "ch":C
    :cond_c
    move/from16 v22, v5

    .line 1516
    :cond_d
    :goto_6
    if-nez v21, :cond_e

    .line 1517
    move/from16 v4, v21

    goto/16 :goto_17

    .line 1520
    :cond_e
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_7
    array-length v8, v13

    const-string v11, "The sixel non-basic color command Pu value "

    move/from16 v16, v5

    .end local v5    # "ch":C
    .local v16, "ch":C
    const/4 v5, 0x1

    if-ge v7, v8, :cond_13

    .line 1521
    if-nez v7, :cond_f

    .line 1522
    aget v8, v13, v7

    if-eq v8, v5, :cond_11

    aget v8, v13, v7

    const/4 v5, 0x2

    if-eq v8, v5, :cond_11

    .line 1523
    iget-object v4, v0, Lcom/termux/terminal/TerminalEmulator;->mClient:Lcom/termux/terminal/TerminalSessionClient;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    aget v8, v13, v7

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v8, " is not 1 or 2 at index "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v14, v5}, Lcom/termux/terminal/Logger;->logError(Lcom/termux/terminal/TerminalSessionClient;Ljava/lang/String;Ljava/lang/String;)V

    .line 1524
    const/4 v4, 0x0

    .line 1525
    .end local v21    # "isValidDcs":Z
    .restart local v4    # "isValidDcs":Z
    move-object/from16 v22, v13

    goto/16 :goto_b

    .line 1528
    .end local v4    # "isValidDcs":Z
    .restart local v21    # "isValidDcs":Z
    :cond_f
    const/16 v5, 0x64

    .line 1529
    .local v5, "limit":I
    const/16 v19, 0x0

    aget v8, v13, v19

    move/from16 v20, v5

    const/4 v5, 0x1

    .end local v5    # "limit":I
    .local v20, "limit":I
    if-ne v8, v5, :cond_10

    if-ne v7, v5, :cond_10

    const/16 v5, 0x168

    .end local v20    # "limit":I
    .restart local v5    # "limit":I
    goto :goto_8

    .line 1530
    .end local v5    # "limit":I
    .restart local v20    # "limit":I
    :cond_10
    move/from16 v5, v20

    .end local v20    # "limit":I
    .restart local v5    # "limit":I
    :goto_8
    aget v8, v13, v7

    if-ltz v8, :cond_12

    aget v8, v13, v7

    if-le v8, v5, :cond_11

    goto :goto_9

    .line 1520
    .end local v5    # "limit":I
    :cond_11
    add-int/lit8 v7, v7, 0x1

    move/from16 v5, v16

    goto :goto_7

    .line 1531
    .restart local v5    # "limit":I
    :cond_12
    :goto_9
    const-string v8, ""

    .line 1532
    .restart local v8    # "argName":Ljava/lang/String;
    packed-switch v7, :pswitch_data_1

    goto :goto_a

    :pswitch_4
    const-string v8, "pZ"

    goto :goto_a

    :pswitch_5
    const-string v8, "pY"

    goto :goto_a

    :pswitch_6
    const-string v8, "pX"

    .line 1533
    :goto_a
    move/from16 v20, v7

    .end local v7    # "i":I
    .local v20, "i":I
    iget-object v7, v0, Lcom/termux/terminal/TerminalEmulator;->mClient:Lcom/termux/terminal/TerminalSessionClient;

    move-object/from16 v22, v13

    .end local v13    # "args":[I
    .local v22, "args":[I
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v13, " value "

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    aget v13, v22, v20

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v13, " is not between 0-"

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v7, v14, v4}, Lcom/termux/terminal/Logger;->logError(Lcom/termux/terminal/TerminalSessionClient;Ljava/lang/String;Ljava/lang/String;)V

    .line 1534
    const/4 v4, 0x0

    .line 1535
    .end local v21    # "isValidDcs":Z
    .restart local v4    # "isValidDcs":Z
    goto :goto_b

    .line 1520
    .end local v4    # "isValidDcs":Z
    .end local v5    # "limit":I
    .end local v8    # "argName":Ljava/lang/String;
    .end local v20    # "i":I
    .end local v22    # "args":[I
    .restart local v7    # "i":I
    .restart local v13    # "args":[I
    .restart local v21    # "isValidDcs":Z
    :cond_13
    move/from16 v20, v7

    move-object/from16 v22, v13

    .end local v7    # "i":I
    .end local v13    # "args":[I
    .restart local v20    # "i":I
    .restart local v22    # "args":[I
    move/from16 v4, v21

    .line 1540
    .end local v20    # "i":I
    .end local v21    # "isValidDcs":Z
    .restart local v4    # "isValidDcs":Z
    :goto_b
    if-eqz v4, :cond_16

    const/4 v5, 0x3

    if-ne v12, v5, :cond_16

    .line 1541
    const/16 v19, 0x0

    aget v7, v22, v19

    const/4 v8, 0x2

    if-ne v7, v8, :cond_14

    .line 1542
    iget-object v7, v0, Lcom/termux/terminal/TerminalEmulator;->mScreen:Lcom/termux/terminal/TerminalBuffer;

    const/4 v9, 0x1

    aget v9, v22, v9

    aget v8, v22, v8

    aget v5, v22, v5

    invoke-virtual {v7, v6, v9, v8, v5}, Lcom/termux/terminal/TerminalBuffer;->sixelSetRGBColor(IIII)V

    goto :goto_c

    .line 1543
    :cond_14
    const/4 v9, 0x1

    aget v5, v22, v19

    if-ne v5, v9, :cond_15

    .line 1544
    iget-object v5, v0, Lcom/termux/terminal/TerminalEmulator;->mClient:Lcom/termux/terminal/TerminalSessionClient;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    aget v8, v22, v19

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " is not supported at index "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v5, v14, v7}, Lcom/termux/terminal/Logger;->logError(Lcom/termux/terminal/TerminalSessionClient;Ljava/lang/String;Ljava/lang/String;)V

    .line 1545
    iget-object v5, v0, Lcom/termux/terminal/TerminalEmulator;->mScreen:Lcom/termux/terminal/TerminalBuffer;

    invoke-virtual {v5}, Lcom/termux/terminal/TerminalBuffer;->sixelIgnore()V

    .line 1546
    goto/16 :goto_17

    .line 1554
    .end local v12    # "arg":I
    .end local v15    # "incArg":Z
    .end local v22    # "args":[I
    :cond_15
    :goto_c
    goto/16 :goto_0

    .line 1549
    .restart local v12    # "arg":I
    .restart local v15    # "incArg":Z
    .restart local v22    # "args":[I
    :cond_16
    if-eqz v4, :cond_17

    .line 1550
    iget-object v5, v0, Lcom/termux/terminal/TerminalEmulator;->mClient:Lcom/termux/terminal/TerminalSessionClient;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "The sixel non-basic color command expected 4 arguments at index "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v5, v14, v7}, Lcom/termux/terminal/Logger;->logError(Lcom/termux/terminal/TerminalSessionClient;Ljava/lang/String;Ljava/lang/String;)V

    .line 1551
    :cond_17
    const/4 v4, 0x0

    .line 1552
    goto/16 :goto_17

    .line 1485
    .end local v12    # "arg":I
    .end local v15    # "incArg":Z
    .end local v16    # "ch":C
    .end local v22    # "args":[I
    .local v5, "ch":C
    :cond_18
    move/from16 v21, v4

    .end local v4    # "isValidDcs":Z
    .restart local v21    # "isValidDcs":Z
    goto :goto_e

    .line 1480
    .end local v21    # "isValidDcs":Z
    .restart local v4    # "isValidDcs":Z
    :cond_19
    move/from16 v21, v4

    .line 1481
    .end local v4    # "isValidDcs":Z
    .restart local v21    # "isValidDcs":Z
    :goto_d
    iget-object v4, v0, Lcom/termux/terminal/TerminalEmulator;->mScreen:Lcom/termux/terminal/TerminalBuffer;

    invoke-virtual {v4, v6}, Lcom/termux/terminal/TerminalBuffer;->sixelSetColor(I)V

    .line 1429
    .end local v5    # "ch":C
    .end local v6    # "color":I
    :goto_e
    move/from16 v4, v21

    goto/16 :goto_0

    .line 1558
    .end local v21    # "isValidDcs":Z
    .restart local v4    # "isValidDcs":Z
    .restart local v5    # "ch":C
    :cond_1a
    const/16 v6, 0x21

    if-ne v5, v6, :cond_1e

    .line 1559
    add-int/lit8 v2, v2, 0x1

    .line 1561
    const/4 v3, 0x0

    .line 1562
    :goto_f
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v6

    if-ge v2, v6, :cond_1c

    .line 1563
    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v5

    .line 1564
    const/16 v11, 0x30

    if-lt v5, v11, :cond_1c

    const/16 v6, 0x39

    if-gt v5, v6, :cond_1c

    .line 1565
    mul-int/lit8 v6, v3, 0xa

    add-int/2addr v6, v5

    add-int/lit8 v3, v6, -0x30

    .line 1566
    if-gez v3, :cond_1b

    .line 1567
    iget-object v6, v0, Lcom/termux/terminal/TerminalEmulator;->mClient:Lcom/termux/terminal/TerminalSessionClient;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "The sixel repeat command Pn value overflow at index "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v14, v7}, Lcom/termux/terminal/Logger;->logError(Lcom/termux/terminal/TerminalSessionClient;Ljava/lang/String;Ljava/lang/String;)V

    .line 1568
    const/4 v4, 0x0

    .line 1569
    goto :goto_10

    .line 1571
    :cond_1b
    add-int/lit8 v2, v2, 0x1

    goto :goto_f

    .line 1577
    :cond_1c
    :goto_10
    const/16 v6, 0x2000

    if-le v3, v6, :cond_1d

    .line 1578
    iget-object v7, v0, Lcom/termux/terminal/TerminalEmulator;->mClient:Lcom/termux/terminal/TerminalSessionClient;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "The sixel repeat command Pn value "

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v11, " is greater than max repeat value "

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v7, v14, v6}, Lcom/termux/terminal/Logger;->logError(Lcom/termux/terminal/TerminalSessionClient;Ljava/lang/String;Ljava/lang/String;)V

    .line 1580
    iget-object v6, v0, Lcom/termux/terminal/TerminalEmulator;->mScreen:Lcom/termux/terminal/TerminalBuffer;

    invoke-virtual {v6}, Lcom/termux/terminal/TerminalBuffer;->sixelIgnore()V

    .line 1581
    goto/16 :goto_17

    .line 1584
    :cond_1d
    if-nez v4, :cond_0

    .line 1585
    goto/16 :goto_17

    .line 1590
    :cond_1e
    const/16 v6, 0x22

    if-ne v5, v6, :cond_29

    .line 1591
    add-int/lit8 v2, v2, 0x1

    .line 1593
    const/4 v12, 0x0

    filled-new-array {v12, v12, v12, v12}, [I

    move-result-object v6

    .line 1594
    .local v6, "args":[I
    const/4 v9, 0x0

    .local v9, "arg":I
    const/4 v11, 0x0

    .line 1595
    .local v11, "incArg":Z
    :goto_11
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v12

    if-ge v2, v12, :cond_24

    .line 1596
    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v5

    .line 1597
    const/16 v12, 0x30

    if-lt v5, v12, :cond_21

    const/16 v12, 0x39

    if-gt v5, v12, :cond_22

    .line 1598
    if-eqz v11, :cond_1f

    add-int/lit8 v9, v9, 0x1

    const/4 v11, 0x0

    .line 1599
    :cond_1f
    aget v13, v6, v9

    mul-int/lit8 v13, v13, 0xa

    add-int/2addr v13, v5

    const/16 v20, 0x30

    add-int/lit8 v13, v13, -0x30

    aput v13, v6, v9

    .line 1600
    aget v13, v6, v9

    if-gez v13, :cond_20

    .line 1601
    const-string v8, ""

    .line 1602
    .restart local v8    # "argName":Ljava/lang/String;
    packed-switch v9, :pswitch_data_2

    goto :goto_12

    :pswitch_7
    const-string v8, "pV"

    goto :goto_12

    :pswitch_8
    const-string v8, "pH"

    goto :goto_12

    :pswitch_9
    const-string v8, "Pad"

    goto :goto_12

    :pswitch_a
    const-string v8, "Pan"

    .line 1603
    :goto_12
    iget-object v12, v0, Lcom/termux/terminal/TerminalEmulator;->mClient:Lcom/termux/terminal/TerminalSessionClient;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "The sixel raster command "

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v12, v14, v7}, Lcom/termux/terminal/Logger;->logError(Lcom/termux/terminal/TerminalSessionClient;Ljava/lang/String;Ljava/lang/String;)V

    .line 1604
    const/4 v4, 0x0

    .line 1605
    goto :goto_14

    .line 1600
    .end local v8    # "argName":Ljava/lang/String;
    :cond_20
    const/16 v13, 0x3b

    goto :goto_13

    .line 1597
    :cond_21
    const/16 v12, 0x39

    :cond_22
    const/16 v20, 0x30

    .line 1607
    const/16 v13, 0x3b

    if-ne v5, v13, :cond_24

    .line 1608
    const/4 v15, 0x3

    if-ne v9, v15, :cond_23

    .line 1609
    iget-object v7, v0, Lcom/termux/terminal/TerminalEmulator;->mClient:Lcom/termux/terminal/TerminalSessionClient;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "The sixel raster command Pv value "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    aget v13, v6, v15

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v14, v8}, Lcom/termux/terminal/Logger;->logError(Lcom/termux/terminal/TerminalSessionClient;Ljava/lang/String;Ljava/lang/String;)V

    .line 1610
    const/4 v4, 0x0

    .line 1611
    goto :goto_14

    .line 1613
    :cond_23
    const/4 v11, 0x1

    .line 1617
    :goto_13
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_11

    .line 1620
    :cond_24
    :goto_14
    if-eqz v4, :cond_27

    const/4 v15, 0x3

    if-ne v9, v15, :cond_27

    .line 1628
    const/16 v17, 0x2

    aget v7, v6, v17

    .line 1629
    .local v7, "sixelWidth":I
    aget v8, v6, v15

    .line 1630
    .local v8, "sixelHeight":I
    if-lez v7, :cond_26

    if-lez v8, :cond_26

    .line 1632
    mul-int v10, v7, v8

    int-to-double v12, v10

    const-wide v14, 0x3ff051eb851eb852L    # 1.02

    mul-double v12, v12, v14

    double-to-int v10, v12

    .line 1636
    .local v10, "sixelArgsExpectedLength":I
    iget v12, v0, Lcom/termux/terminal/TerminalEmulator;->mTerminalControlArgsMaxLength:I

    int-to-double v12, v12

    const-wide/high16 v16, 0x4000000000000000L    # 2.0

    div-double v12, v12, v16

    move-wide/from16 v16, v14

    int-to-double v14, v7

    add-double/2addr v12, v14

    mul-double v12, v12, v16

    double-to-int v12, v12

    .line 1637
    .local v12, "sixelArgsPartsExpectedLength":I
    invoke-static {v12, v10}, Ljava/lang/Math;->min(II)I

    move-result v13

    .line 1638
    .local v13, "sixelArgsExpectedCapacity":I
    const/16 v14, 0x100

    if-le v13, v14, :cond_25

    .line 1639
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    iput-object v14, v0, Lcom/termux/terminal/TerminalEmulator;->mSixelArgsCapacity:Ljava/lang/Integer;

    .line 1642
    :cond_25
    iget-object v14, v0, Lcom/termux/terminal/TerminalEmulator;->mScreen:Lcom/termux/terminal/TerminalBuffer;

    invoke-virtual {v14, v7, v8}, Lcom/termux/terminal/TerminalBuffer;->sixelResize(II)Z

    .line 1644
    .end local v7    # "sixelWidth":I
    .end local v8    # "sixelHeight":I
    .end local v10    # "sixelArgsExpectedLength":I
    .end local v12    # "sixelArgsPartsExpectedLength":I
    .end local v13    # "sixelArgsExpectedCapacity":I
    :cond_26
    nop

    .line 1650
    .end local v6    # "args":[I
    .end local v9    # "arg":I
    .end local v11    # "incArg":Z
    goto/16 :goto_0

    .line 1645
    .restart local v6    # "args":[I
    .restart local v9    # "arg":I
    .restart local v11    # "incArg":Z
    :cond_27
    if-eqz v4, :cond_28

    .line 1646
    iget-object v7, v0, Lcom/termux/terminal/TerminalEmulator;->mClient:Lcom/termux/terminal/TerminalSessionClient;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "The sixel raster command expected 4 arguments at index "

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v14, v8}, Lcom/termux/terminal/Logger;->logError(Lcom/termux/terminal/TerminalSessionClient;Ljava/lang/String;Ljava/lang/String;)V

    .line 1647
    :cond_28
    const/4 v4, 0x0

    .line 1648
    goto :goto_17

    .line 1651
    .end local v6    # "args":[I
    .end local v9    # "arg":I
    .end local v11    # "incArg":Z
    :cond_29
    const/16 v6, 0x20

    if-eq v5, v6, :cond_2b

    const/16 v6, 0x9

    if-eq v5, v6, :cond_2b

    const/16 v6, 0xa

    if-eq v5, v6, :cond_2b

    const/16 v6, 0xc

    if-eq v5, v6, :cond_2b

    const/16 v6, 0xd

    if-ne v5, v6, :cond_2a

    goto :goto_15

    .line 1655
    :cond_2a
    iget-object v6, v0, Lcom/termux/terminal/TerminalEmulator;->mClient:Lcom/termux/terminal/TerminalSessionClient;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Invalid character \'"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "\' ("

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    int-to-byte v8, v5

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ") at index "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v14, v7}, Lcom/termux/terminal/Logger;->logError(Lcom/termux/terminal/TerminalSessionClient;Ljava/lang/String;Ljava/lang/String;)V

    .line 1656
    const/4 v4, 0x0

    .line 1657
    goto :goto_17

    .line 1652
    :cond_2b
    :goto_15
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    .line 1443
    :cond_2c
    :goto_16
    iget-object v6, v0, Lcom/termux/terminal/TerminalEmulator;->mScreen:Lcom/termux/terminal/TerminalBuffer;

    invoke-virtual {v6, v5, v3}, Lcom/termux/terminal/TerminalBuffer;->sixelReadData(II)Z

    .line 1444
    add-int/lit8 v2, v2, 0x1

    .line 1445
    const/4 v3, 0x1

    goto/16 :goto_0

    .line 1661
    .end local v5    # "ch":C
    :cond_2d
    :goto_17
    return v4

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x0
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
    .end packed-switch
.end method

.method private receiveApc(I)V
    .locals 1
    .param p1, "b"    # I

    .line 2595
    packed-switch p1, :pswitch_data_0

    .line 2600
    invoke-direct {p0, p1}, Lcom/termux/terminal/TerminalEmulator;->collectTerminalControlArgs(I)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 2597
    :pswitch_0
    const/16 v0, 0x15

    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->continueSequence(I)V

    .line 2598
    nop

    .line 2602
    :cond_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1b
        :pswitch_0
    .end packed-switch
.end method

.method private receiveApcEsc(I)V
    .locals 1
    .param p1, "b"    # I

    .line 2608
    packed-switch p1, :pswitch_data_0

    .line 2616
    const/16 v0, 0x1b

    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->collectTerminalControlArgs(I)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 2612
    :pswitch_0
    goto :goto_0

    .line 2617
    :cond_0
    invoke-direct {p0, p1}, Lcom/termux/terminal/TerminalEmulator;->collectTerminalControlArgs(I)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 2618
    :cond_1
    const/16 v0, 0x14

    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->continueSequence(I)V

    .line 2621
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x5c
        :pswitch_0
    .end packed-switch
.end method

.method private receiveOsc(I)V
    .locals 2
    .param p1, "b"    # I

    .line 2640
    sparse-switch p1, :sswitch_data_0

    .line 2649
    invoke-direct {p0, p1}, Lcom/termux/terminal/TerminalEmulator;->collectTerminalControlArgs(I)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 2646
    :sswitch_0
    const/16 v0, 0xb

    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->continueSequence(I)V

    .line 2647
    goto :goto_0

    .line 2642
    :sswitch_1
    const-string v0, "\u0007"

    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->doOsc(Ljava/lang/String;)V

    .line 2643
    invoke-virtual {p0}, Lcom/termux/terminal/TerminalEmulator;->clearOscTypeVariables()V

    .line 2644
    goto :goto_0

    .line 2650
    :cond_0
    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mOscType:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_1

    .line 2651
    invoke-virtual {p0}, Lcom/termux/terminal/TerminalEmulator;->setOscTypeVariables()V

    .line 2655
    :cond_1
    :goto_0
    return-void

    :sswitch_data_0
    .sparse-switch
        0x7 -> :sswitch_1
        0x1b -> :sswitch_0
    .end sparse-switch
.end method

.method private receiveOscEsc(I)V
    .locals 1
    .param p1, "b"    # I

    .line 2661
    packed-switch p1, :pswitch_data_0

    .line 2669
    const/16 v0, 0x1b

    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->collectTerminalControlArgs(I)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 2663
    :pswitch_0
    const-string v0, "\u001b\\"

    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->doOsc(Ljava/lang/String;)V

    .line 2664
    invoke-virtual {p0}, Lcom/termux/terminal/TerminalEmulator;->clearOscTypeVariables()V

    .line 2665
    goto :goto_0

    .line 2670
    :cond_0
    invoke-direct {p0, p1}, Lcom/termux/terminal/TerminalEmulator;->collectTerminalControlArgs(I)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 2671
    :cond_1
    const/16 v0, 0xa

    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->continueSequence(I)V

    .line 2674
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x5c
        :pswitch_0
    .end packed-switch
.end method

.method private resizeScreen()V
    .locals 9

    .line 605
    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorCol:I

    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorRow:I

    filled-new-array {v0, v1}, [I

    move-result-object v0

    move-object v5, v0

    .line 606
    .local v5, "cursor":[I
    iget-object v0, p0, Lcom/termux/terminal/TerminalEmulator;->mScreen:Lcom/termux/terminal/TerminalBuffer;

    iget-object v1, p0, Lcom/termux/terminal/TerminalEmulator;->mAltBuffer:Lcom/termux/terminal/TerminalBuffer;

    if-ne v0, v1, :cond_0

    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mRows:I

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/termux/terminal/TerminalEmulator;->mMainBuffer:Lcom/termux/terminal/TerminalBuffer;

    iget v0, v0, Lcom/termux/terminal/TerminalBuffer;->mTotalRows:I

    :goto_0
    move v4, v0

    .line 607
    .local v4, "newTotalRows":I
    iget-object v1, p0, Lcom/termux/terminal/TerminalEmulator;->mScreen:Lcom/termux/terminal/TerminalBuffer;

    iget v2, p0, Lcom/termux/terminal/TerminalEmulator;->mColumns:I

    iget v3, p0, Lcom/termux/terminal/TerminalEmulator;->mRows:I

    invoke-direct {p0}, Lcom/termux/terminal/TerminalEmulator;->getStyle()J

    move-result-wide v6

    invoke-virtual {p0}, Lcom/termux/terminal/TerminalEmulator;->isAlternateBufferActive()Z

    move-result v8

    invoke-virtual/range {v1 .. v8}, Lcom/termux/terminal/TerminalBuffer;->resize(III[IJZ)V

    .line 608
    const/4 v0, 0x0

    aget v0, v5, v0

    iput v0, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorCol:I

    .line 609
    const/4 v0, 0x1

    aget v0, v5, v0

    iput v0, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorRow:I

    .line 610
    return-void
.end method

.method private restoreCursor()V
    .locals 4

    .line 2121
    iget-object v0, p0, Lcom/termux/terminal/TerminalEmulator;->mScreen:Lcom/termux/terminal/TerminalBuffer;

    iget-object v1, p0, Lcom/termux/terminal/TerminalEmulator;->mMainBuffer:Lcom/termux/terminal/TerminalBuffer;

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/termux/terminal/TerminalEmulator;->mSavedStateMain:Lcom/termux/terminal/TerminalEmulator$SavedScreenState;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/termux/terminal/TerminalEmulator;->mSavedStateAlt:Lcom/termux/terminal/TerminalEmulator$SavedScreenState;

    .line 2122
    .local v0, "state":Lcom/termux/terminal/TerminalEmulator$SavedScreenState;
    :goto_0
    iget v1, v0, Lcom/termux/terminal/TerminalEmulator$SavedScreenState;->mSavedCursorRow:I

    iget v2, v0, Lcom/termux/terminal/TerminalEmulator$SavedScreenState;->mSavedCursorCol:I

    invoke-direct {p0, v1, v2}, Lcom/termux/terminal/TerminalEmulator;->setCursorRowCol(II)V

    .line 2123
    iget v1, v0, Lcom/termux/terminal/TerminalEmulator$SavedScreenState;->mSavedEffect:I

    iput v1, p0, Lcom/termux/terminal/TerminalEmulator;->mEffect:I

    .line 2124
    iget v1, v0, Lcom/termux/terminal/TerminalEmulator$SavedScreenState;->mSavedForeColor:I

    iput v1, p0, Lcom/termux/terminal/TerminalEmulator;->mForeColor:I

    .line 2125
    iget v1, v0, Lcom/termux/terminal/TerminalEmulator$SavedScreenState;->mSavedBackColor:I

    iput v1, p0, Lcom/termux/terminal/TerminalEmulator;->mBackColor:I

    .line 2126
    const/16 v1, 0xc

    .line 2127
    .local v1, "mask":I
    iget v2, p0, Lcom/termux/terminal/TerminalEmulator;->mCurrentDecSetFlags:I

    not-int v3, v1

    and-int/2addr v2, v3

    iget v3, v0, Lcom/termux/terminal/TerminalEmulator$SavedScreenState;->mSavedDecFlags:I

    and-int/2addr v3, v1

    or-int/2addr v2, v3

    iput v2, p0, Lcom/termux/terminal/TerminalEmulator;->mCurrentDecSetFlags:I

    .line 2128
    iget-boolean v2, v0, Lcom/termux/terminal/TerminalEmulator$SavedScreenState;->mUseLineDrawingG0:Z

    iput-boolean v2, p0, Lcom/termux/terminal/TerminalEmulator;->mUseLineDrawingG0:Z

    .line 2129
    iget-boolean v2, v0, Lcom/termux/terminal/TerminalEmulator$SavedScreenState;->mUseLineDrawingG1:Z

    iput-boolean v2, p0, Lcom/termux/terminal/TerminalEmulator;->mUseLineDrawingG1:Z

    .line 2130
    iget-boolean v2, v0, Lcom/termux/terminal/TerminalEmulator$SavedScreenState;->mUseLineDrawingUsesG0:Z

    iput-boolean v2, p0, Lcom/termux/terminal/TerminalEmulator;->mUseLineDrawingUsesG0:Z

    .line 2131
    return-void
.end method

.method private saveCursor()V
    .locals 2

    .line 2107
    iget-object v0, p0, Lcom/termux/terminal/TerminalEmulator;->mScreen:Lcom/termux/terminal/TerminalBuffer;

    iget-object v1, p0, Lcom/termux/terminal/TerminalEmulator;->mMainBuffer:Lcom/termux/terminal/TerminalBuffer;

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/termux/terminal/TerminalEmulator;->mSavedStateMain:Lcom/termux/terminal/TerminalEmulator$SavedScreenState;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/termux/terminal/TerminalEmulator;->mSavedStateAlt:Lcom/termux/terminal/TerminalEmulator$SavedScreenState;

    .line 2108
    .local v0, "state":Lcom/termux/terminal/TerminalEmulator$SavedScreenState;
    :goto_0
    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorRow:I

    iput v1, v0, Lcom/termux/terminal/TerminalEmulator$SavedScreenState;->mSavedCursorRow:I

    .line 2109
    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorCol:I

    iput v1, v0, Lcom/termux/terminal/TerminalEmulator$SavedScreenState;->mSavedCursorCol:I

    .line 2110
    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mEffect:I

    iput v1, v0, Lcom/termux/terminal/TerminalEmulator$SavedScreenState;->mSavedEffect:I

    .line 2111
    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mForeColor:I

    iput v1, v0, Lcom/termux/terminal/TerminalEmulator$SavedScreenState;->mSavedForeColor:I

    .line 2112
    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mBackColor:I

    iput v1, v0, Lcom/termux/terminal/TerminalEmulator$SavedScreenState;->mSavedBackColor:I

    .line 2113
    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mCurrentDecSetFlags:I

    iput v1, v0, Lcom/termux/terminal/TerminalEmulator$SavedScreenState;->mSavedDecFlags:I

    .line 2114
    iget-boolean v1, p0, Lcom/termux/terminal/TerminalEmulator;->mUseLineDrawingG0:Z

    iput-boolean v1, v0, Lcom/termux/terminal/TerminalEmulator$SavedScreenState;->mUseLineDrawingG0:Z

    .line 2115
    iget-boolean v1, p0, Lcom/termux/terminal/TerminalEmulator;->mUseLineDrawingG1:Z

    iput-boolean v1, v0, Lcom/termux/terminal/TerminalEmulator$SavedScreenState;->mUseLineDrawingG1:Z

    .line 2116
    iget-boolean v1, p0, Lcom/termux/terminal/TerminalEmulator;->mUseLineDrawingUsesG0:Z

    iput-boolean v1, v0, Lcom/termux/terminal/TerminalEmulator$SavedScreenState;->mUseLineDrawingUsesG0:Z

    .line 2117
    return-void
.end method

.method private scrollDownOneLine()V
    .locals 17

    .line 3066
    move-object/from16 v0, p0

    iget v1, v0, Lcom/termux/terminal/TerminalEmulator;->mScrollCounter:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v0, Lcom/termux/terminal/TerminalEmulator;->mScrollCounter:I

    .line 3067
    invoke-direct {v0}, Lcom/termux/terminal/TerminalEmulator;->getStyle()J

    move-result-wide v8

    .line 3068
    .local v8, "currentStyle":J
    iget v1, v0, Lcom/termux/terminal/TerminalEmulator;->mLeftMargin:I

    if-nez v1, :cond_1

    iget v1, v0, Lcom/termux/terminal/TerminalEmulator;->mRightMargin:I

    iget v2, v0, Lcom/termux/terminal/TerminalEmulator;->mColumns:I

    if-eq v1, v2, :cond_0

    goto :goto_0

    .line 3074
    :cond_0
    iget-object v1, v0, Lcom/termux/terminal/TerminalEmulator;->mScreen:Lcom/termux/terminal/TerminalBuffer;

    iget v2, v0, Lcom/termux/terminal/TerminalEmulator;->mTopMargin:I

    iget v3, v0, Lcom/termux/terminal/TerminalEmulator;->mBottomMargin:I

    invoke-virtual {v1, v2, v3, v8, v9}, Lcom/termux/terminal/TerminalBuffer;->scrollDownOneLine(IIJ)V

    goto :goto_1

    .line 3070
    :cond_1
    :goto_0
    iget-object v10, v0, Lcom/termux/terminal/TerminalEmulator;->mScreen:Lcom/termux/terminal/TerminalBuffer;

    iget v11, v0, Lcom/termux/terminal/TerminalEmulator;->mLeftMargin:I

    iget v1, v0, Lcom/termux/terminal/TerminalEmulator;->mTopMargin:I

    add-int/lit8 v12, v1, 0x1

    iget v1, v0, Lcom/termux/terminal/TerminalEmulator;->mRightMargin:I

    iget v2, v0, Lcom/termux/terminal/TerminalEmulator;->mLeftMargin:I

    sub-int v13, v1, v2

    iget v1, v0, Lcom/termux/terminal/TerminalEmulator;->mBottomMargin:I

    iget v2, v0, Lcom/termux/terminal/TerminalEmulator;->mTopMargin:I

    sub-int/2addr v1, v2

    add-int/lit8 v14, v1, -0x1

    iget v15, v0, Lcom/termux/terminal/TerminalEmulator;->mLeftMargin:I

    iget v1, v0, Lcom/termux/terminal/TerminalEmulator;->mTopMargin:I

    move/from16 v16, v1

    invoke-virtual/range {v10 .. v16}, Lcom/termux/terminal/TerminalBuffer;->blockCopy(IIIIII)V

    .line 3072
    iget-object v2, v0, Lcom/termux/terminal/TerminalEmulator;->mScreen:Lcom/termux/terminal/TerminalBuffer;

    iget v3, v0, Lcom/termux/terminal/TerminalEmulator;->mLeftMargin:I

    iget v1, v0, Lcom/termux/terminal/TerminalEmulator;->mBottomMargin:I

    add-int/lit8 v4, v1, -0x1

    iget v1, v0, Lcom/termux/terminal/TerminalEmulator;->mRightMargin:I

    iget v5, v0, Lcom/termux/terminal/TerminalEmulator;->mLeftMargin:I

    sub-int v5, v1, v5

    const/4 v6, 0x1

    const/16 v7, 0x20

    invoke-virtual/range {v2 .. v9}, Lcom/termux/terminal/TerminalBuffer;->blockSet(IIIIIJ)V

    .line 3076
    :goto_1
    return-void
.end method

.method private selectGraphicRendition()V
    .locals 10

    .line 2462
    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mArgIndex:I

    iget-object v1, p0, Lcom/termux/terminal/TerminalEmulator;->mArgs:[I

    array-length v1, v1

    const/4 v2, 0x1

    if-lt v0, v1, :cond_0

    iget-object v0, p0, Lcom/termux/terminal/TerminalEmulator;->mArgs:[I

    array-length v0, v0

    sub-int/2addr v0, v2

    iput v0, p0, Lcom/termux/terminal/TerminalEmulator;->mArgIndex:I

    .line 2463
    :cond_0
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mArgIndex:I

    if-gt v0, v1, :cond_28

    .line 2465
    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mArgsSubParamsBitSet:I

    shl-int v3, v2, v0

    and-int/2addr v1, v3

    if-eqz v1, :cond_1

    .line 2466
    goto/16 :goto_6

    .line 2469
    :cond_1
    const/4 v1, 0x0

    invoke-direct {p0, v0, v1, v1}, Lcom/termux/terminal/TerminalEmulator;->getArg(IIZ)I

    move-result v3

    .line 2470
    .local v3, "code":I
    if-gez v3, :cond_3

    .line 2471
    iget v4, p0, Lcom/termux/terminal/TerminalEmulator;->mArgIndex:I

    if-lez v4, :cond_2

    .line 2472
    goto/16 :goto_6

    .line 2474
    :cond_2
    const/4 v3, 0x0

    .line 2477
    :cond_3
    const/16 v4, 0x101

    const/16 v5, 0x100

    if-nez v3, :cond_4

    .line 2478
    iput v5, p0, Lcom/termux/terminal/TerminalEmulator;->mForeColor:I

    .line 2479
    iput v4, p0, Lcom/termux/terminal/TerminalEmulator;->mBackColor:I

    .line 2480
    iput v1, p0, Lcom/termux/terminal/TerminalEmulator;->mEffect:I

    goto/16 :goto_6

    .line 2481
    :cond_4
    if-ne v3, v2, :cond_5

    .line 2482
    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mEffect:I

    or-int/2addr v1, v2

    iput v1, p0, Lcom/termux/terminal/TerminalEmulator;->mEffect:I

    goto/16 :goto_6

    .line 2483
    :cond_5
    const/4 v6, 0x2

    if-ne v3, v6, :cond_6

    .line 2484
    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mEffect:I

    or-int/2addr v1, v5

    iput v1, p0, Lcom/termux/terminal/TerminalEmulator;->mEffect:I

    goto/16 :goto_6

    .line 2485
    :cond_6
    const/4 v7, 0x3

    if-ne v3, v7, :cond_7

    .line 2486
    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mEffect:I

    or-int/2addr v1, v6

    iput v1, p0, Lcom/termux/terminal/TerminalEmulator;->mEffect:I

    goto/16 :goto_6

    .line 2487
    :cond_7
    const/4 v7, 0x4

    if-ne v3, v7, :cond_a

    .line 2488
    add-int/lit8 v1, v0, 0x1

    iget v4, p0, Lcom/termux/terminal/TerminalEmulator;->mArgIndex:I

    if-gt v1, v4, :cond_9

    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mArgsSubParamsBitSet:I

    add-int/lit8 v4, v0, 0x1

    shl-int v4, v2, v4

    and-int/2addr v1, v4

    if-eqz v1, :cond_9

    .line 2490
    add-int/lit8 v0, v0, 0x1

    .line 2491
    iget-object v1, p0, Lcom/termux/terminal/TerminalEmulator;->mArgs:[I

    aget v1, v1, v0

    if-nez v1, :cond_8

    .line 2493
    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mEffect:I

    and-int/lit8 v1, v1, -0x5

    iput v1, p0, Lcom/termux/terminal/TerminalEmulator;->mEffect:I

    goto/16 :goto_6

    .line 2496
    :cond_8
    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mEffect:I

    or-int/2addr v1, v7

    iput v1, p0, Lcom/termux/terminal/TerminalEmulator;->mEffect:I

    goto/16 :goto_6

    .line 2499
    :cond_9
    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mEffect:I

    or-int/2addr v1, v7

    iput v1, p0, Lcom/termux/terminal/TerminalEmulator;->mEffect:I

    goto/16 :goto_6

    .line 2501
    :cond_a
    const/4 v7, 0x5

    const/16 v8, 0x8

    if-ne v3, v7, :cond_b

    .line 2502
    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mEffect:I

    or-int/2addr v1, v8

    iput v1, p0, Lcom/termux/terminal/TerminalEmulator;->mEffect:I

    goto/16 :goto_6

    .line 2503
    :cond_b
    const/4 v9, 0x7

    if-ne v3, v9, :cond_c

    .line 2504
    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mEffect:I

    or-int/lit8 v1, v1, 0x10

    iput v1, p0, Lcom/termux/terminal/TerminalEmulator;->mEffect:I

    goto/16 :goto_6

    .line 2505
    :cond_c
    if-ne v3, v8, :cond_d

    .line 2506
    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mEffect:I

    or-int/lit8 v1, v1, 0x20

    iput v1, p0, Lcom/termux/terminal/TerminalEmulator;->mEffect:I

    goto/16 :goto_6

    .line 2507
    :cond_d
    const/16 v9, 0x9

    if-ne v3, v9, :cond_e

    .line 2508
    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mEffect:I

    or-int/lit8 v1, v1, 0x40

    iput v1, p0, Lcom/termux/terminal/TerminalEmulator;->mEffect:I

    goto/16 :goto_6

    .line 2509
    :cond_e
    const/16 v9, 0xa

    if-ne v3, v9, :cond_f

    goto/16 :goto_6

    .line 2511
    :cond_f
    const/16 v9, 0xb

    if-ne v3, v9, :cond_10

    goto/16 :goto_6

    .line 2513
    :cond_10
    const/16 v9, 0x16

    if-ne v3, v9, :cond_11

    .line 2514
    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mEffect:I

    and-int/lit16 v1, v1, -0x102

    iput v1, p0, Lcom/termux/terminal/TerminalEmulator;->mEffect:I

    goto/16 :goto_6

    .line 2515
    :cond_11
    const/16 v9, 0x17

    if-ne v3, v9, :cond_12

    .line 2516
    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mEffect:I

    and-int/lit8 v1, v1, -0x3

    iput v1, p0, Lcom/termux/terminal/TerminalEmulator;->mEffect:I

    goto/16 :goto_6

    .line 2517
    :cond_12
    const/16 v9, 0x18

    if-ne v3, v9, :cond_13

    .line 2518
    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mEffect:I

    and-int/lit8 v1, v1, -0x5

    iput v1, p0, Lcom/termux/terminal/TerminalEmulator;->mEffect:I

    goto/16 :goto_6

    .line 2519
    :cond_13
    const/16 v9, 0x19

    if-ne v3, v9, :cond_14

    .line 2520
    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mEffect:I

    and-int/lit8 v1, v1, -0x9

    iput v1, p0, Lcom/termux/terminal/TerminalEmulator;->mEffect:I

    goto/16 :goto_6

    .line 2521
    :cond_14
    const/16 v9, 0x1b

    if-ne v3, v9, :cond_15

    .line 2522
    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mEffect:I

    and-int/lit8 v1, v1, -0x11

    iput v1, p0, Lcom/termux/terminal/TerminalEmulator;->mEffect:I

    goto/16 :goto_6

    .line 2523
    :cond_15
    const/16 v9, 0x1c

    if-ne v3, v9, :cond_16

    .line 2524
    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mEffect:I

    and-int/lit8 v1, v1, -0x21

    iput v1, p0, Lcom/termux/terminal/TerminalEmulator;->mEffect:I

    goto/16 :goto_6

    .line 2525
    :cond_16
    const/16 v9, 0x1d

    if-ne v3, v9, :cond_17

    .line 2526
    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mEffect:I

    and-int/lit8 v1, v1, -0x41

    iput v1, p0, Lcom/termux/terminal/TerminalEmulator;->mEffect:I

    goto/16 :goto_6

    .line 2527
    :cond_17
    const/16 v9, 0x1e

    if-lt v3, v9, :cond_18

    const/16 v9, 0x25

    if-gt v3, v9, :cond_18

    .line 2528
    add-int/lit8 v1, v3, -0x1e

    iput v1, p0, Lcom/termux/terminal/TerminalEmulator;->mForeColor:I

    goto/16 :goto_6

    .line 2529
    :cond_18
    const/16 v9, 0x26

    if-eq v3, v9, :cond_1f

    const/16 v9, 0x30

    if-eq v3, v9, :cond_1f

    const/16 v9, 0x3a

    if-ne v3, v9, :cond_19

    goto :goto_1

    .line 2570
    :cond_19
    const/16 v1, 0x27

    if-ne v3, v1, :cond_1a

    .line 2571
    iput v5, p0, Lcom/termux/terminal/TerminalEmulator;->mForeColor:I

    goto/16 :goto_6

    .line 2572
    :cond_1a
    const/16 v1, 0x28

    if-lt v3, v1, :cond_1b

    const/16 v1, 0x2f

    if-gt v3, v1, :cond_1b

    .line 2573
    add-int/lit8 v1, v3, -0x28

    iput v1, p0, Lcom/termux/terminal/TerminalEmulator;->mBackColor:I

    goto/16 :goto_6

    .line 2574
    :cond_1b
    const/16 v1, 0x31

    if-ne v3, v1, :cond_1c

    .line 2575
    iput v4, p0, Lcom/termux/terminal/TerminalEmulator;->mBackColor:I

    goto/16 :goto_6

    .line 2576
    :cond_1c
    const/16 v1, 0x3b

    if-ne v3, v1, :cond_1d

    .line 2577
    iput v5, p0, Lcom/termux/terminal/TerminalEmulator;->mUnderlineColor:I

    goto/16 :goto_6

    .line 2578
    :cond_1d
    const/16 v1, 0x5a

    if-lt v3, v1, :cond_1e

    const/16 v1, 0x61

    if-gt v3, v1, :cond_1e

    .line 2579
    add-int/lit8 v1, v3, -0x5a

    add-int/2addr v1, v8

    iput v1, p0, Lcom/termux/terminal/TerminalEmulator;->mForeColor:I

    goto/16 :goto_6

    .line 2580
    :cond_1e
    const/16 v1, 0x64

    if-lt v3, v1, :cond_27

    const/16 v1, 0x6b

    if-gt v3, v1, :cond_27

    .line 2581
    add-int/lit8 v1, v3, -0x64

    add-int/2addr v1, v8

    iput v1, p0, Lcom/termux/terminal/TerminalEmulator;->mBackColor:I

    goto/16 :goto_6

    .line 2533
    :cond_1f
    :goto_1
    add-int/lit8 v4, v0, 0x2

    iget v5, p0, Lcom/termux/terminal/TerminalEmulator;->mArgIndex:I

    if-le v4, v5, :cond_20

    goto/16 :goto_6

    .line 2534
    :cond_20
    iget-object v4, p0, Lcom/termux/terminal/TerminalEmulator;->mArgs:[I

    add-int/lit8 v5, v0, 0x1

    aget v4, v4, v5

    .line 2535
    .local v4, "firstArg":I
    if-ne v4, v6, :cond_24

    .line 2536
    add-int/lit8 v5, v0, 0x4

    iget v6, p0, Lcom/termux/terminal/TerminalEmulator;->mArgIndex:I

    if-le v5, v6, :cond_21

    .line 2537
    iget-object v1, p0, Lcom/termux/terminal/TerminalEmulator;->mClient:Lcom/termux/terminal/TerminalSessionClient;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Too few CSI"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ";2 RGB arguments"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "TerminalEmulator"

    invoke-static {v1, v6, v5}, Lcom/termux/terminal/Logger;->logWarn(Lcom/termux/terminal/TerminalSessionClient;Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_5

    .line 2539
    :cond_21
    add-int/lit8 v5, v0, 0x2

    invoke-direct {p0, v5, v1, v1}, Lcom/termux/terminal/TerminalEmulator;->getArg(IIZ)I

    move-result v5

    .line 2540
    .local v5, "red":I
    add-int/lit8 v6, v0, 0x3

    invoke-direct {p0, v6, v1, v1}, Lcom/termux/terminal/TerminalEmulator;->getArg(IIZ)I

    move-result v6

    .line 2541
    .local v6, "green":I
    add-int/lit8 v7, v0, 0x4

    invoke-direct {p0, v7, v1, v1}, Lcom/termux/terminal/TerminalEmulator;->getArg(IIZ)I

    move-result v1

    .line 2543
    .local v1, "blue":I
    if-ltz v5, :cond_23

    if-ltz v6, :cond_23

    if-ltz v1, :cond_23

    const/16 v7, 0xff

    if-gt v5, v7, :cond_23

    if-gt v6, v7, :cond_23

    if-le v1, v7, :cond_22

    goto :goto_2

    .line 2546
    :cond_22
    shl-int/lit8 v7, v5, 0x10

    const/high16 v8, -0x1000000

    or-int/2addr v7, v8

    shl-int/lit8 v8, v6, 0x8

    or-int/2addr v7, v8

    or-int/2addr v7, v1

    .line 2547
    .local v7, "argbColor":I
    sparse-switch v3, :sswitch_data_0

    goto :goto_3

    .line 2550
    :sswitch_0
    iput v7, p0, Lcom/termux/terminal/TerminalEmulator;->mUnderlineColor:I

    goto :goto_3

    .line 2549
    :sswitch_1
    iput v7, p0, Lcom/termux/terminal/TerminalEmulator;->mBackColor:I

    goto :goto_3

    .line 2548
    :sswitch_2
    iput v7, p0, Lcom/termux/terminal/TerminalEmulator;->mForeColor:I

    goto :goto_3

    .line 2544
    .end local v7    # "argbColor":I
    :cond_23
    :goto_2
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Invalid RGB: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ","

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {p0, v7}, Lcom/termux/terminal/TerminalEmulator;->finishSequenceAndLogError(Ljava/lang/String;)V

    .line 2553
    :goto_3
    nop

    .end local v1    # "blue":I
    .end local v5    # "red":I
    .end local v6    # "green":I
    add-int/lit8 v0, v0, 0x4

    .line 2554
    goto :goto_5

    .line 2555
    :cond_24
    if-ne v4, v7, :cond_26

    .line 2556
    add-int/lit8 v5, v0, 0x2

    invoke-direct {p0, v5, v1, v1}, Lcom/termux/terminal/TerminalEmulator;->getArg(IIZ)I

    move-result v1

    .line 2557
    .local v1, "color":I
    add-int/lit8 v0, v0, 0x2

    .line 2558
    if-ltz v1, :cond_25

    const/16 v5, 0x103

    if-ge v1, v5, :cond_25

    .line 2559
    sparse-switch v3, :sswitch_data_1

    goto :goto_4

    .line 2562
    :sswitch_3
    iput v1, p0, Lcom/termux/terminal/TerminalEmulator;->mUnderlineColor:I

    goto :goto_4

    .line 2561
    :sswitch_4
    iput v1, p0, Lcom/termux/terminal/TerminalEmulator;->mBackColor:I

    goto :goto_4

    .line 2560
    :sswitch_5
    iput v1, p0, Lcom/termux/terminal/TerminalEmulator;->mForeColor:I

    .line 2567
    .end local v1    # "color":I
    :cond_25
    :goto_4
    goto :goto_5

    .line 2568
    :cond_26
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Invalid ISO-8613-3 SGR first argument: "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/termux/terminal/TerminalEmulator;->finishSequenceAndLogError(Ljava/lang/String;)V

    .line 2570
    .end local v4    # "firstArg":I
    :goto_5
    nop

    .line 2463
    .end local v3    # "code":I
    :cond_27
    :goto_6
    add-int/2addr v0, v2

    goto/16 :goto_0

    .line 2587
    .end local v0    # "i":I
    :cond_28
    return-void

    :sswitch_data_0
    .sparse-switch
        0x26 -> :sswitch_2
        0x30 -> :sswitch_1
        0x3a -> :sswitch_0
    .end sparse-switch

    :sswitch_data_1
    .sparse-switch
        0x26 -> :sswitch_5
        0x30 -> :sswitch_4
        0x3a -> :sswitch_3
    .end sparse-switch
.end method

.method private setCursorCol(I)V
    .locals 1
    .param p1, "col"    # I

    .line 3442
    iput p1, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorCol:I

    .line 3443
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/terminal/TerminalEmulator;->mAboutToAutoWrap:Z

    .line 3444
    return-void
.end method

.method private setCursorColRespectingOriginMode(I)V
    .locals 1
    .param p1, "col"    # I

    .line 3448
    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorRow:I

    invoke-direct {p0, p1, v0}, Lcom/termux/terminal/TerminalEmulator;->setCursorPosition(II)V

    .line 3449
    return-void
.end method

.method private setCursorPosition(II)V
    .locals 8
    .param p1, "x"    # I
    .param p2, "y"    # I

    .line 3055
    const/4 v0, 0x4

    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->isDecsetInternalBitSet(I)Z

    move-result v0

    .line 3056
    .local v0, "originMode":Z
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget v2, p0, Lcom/termux/terminal/TerminalEmulator;->mTopMargin:I

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 3057
    .local v2, "effectiveTopMargin":I
    :goto_0
    if-eqz v0, :cond_1

    iget v3, p0, Lcom/termux/terminal/TerminalEmulator;->mBottomMargin:I

    goto :goto_1

    :cond_1
    iget v3, p0, Lcom/termux/terminal/TerminalEmulator;->mRows:I

    .line 3058
    .local v3, "effectiveBottomMargin":I
    :goto_1
    if-eqz v0, :cond_2

    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mLeftMargin:I

    .line 3059
    .local v1, "effectiveLeftMargin":I
    :cond_2
    if-eqz v0, :cond_3

    iget v4, p0, Lcom/termux/terminal/TerminalEmulator;->mRightMargin:I

    goto :goto_2

    :cond_3
    iget v4, p0, Lcom/termux/terminal/TerminalEmulator;->mColumns:I

    .line 3060
    .local v4, "effectiveRightMargin":I
    :goto_2
    add-int v5, v2, p2

    add-int/lit8 v6, v3, -0x1

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-static {v2, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 3061
    .local v5, "newRow":I
    add-int v6, v1, p1

    add-int/lit8 v7, v4, -0x1

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    invoke-static {v1, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 3062
    .local v6, "newCol":I
    invoke-direct {p0, v5, v6}, Lcom/termux/terminal/TerminalEmulator;->setCursorRowCol(II)V

    .line 3063
    return-void
.end method

.method private setCursorRow(I)V
    .locals 1
    .param p1, "row"    # I

    .line 3437
    iput p1, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorRow:I

    .line 3438
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/terminal/TerminalEmulator;->mAboutToAutoWrap:Z

    .line 3439
    return-void
.end method

.method private setCursorRowCol(II)V
    .locals 2
    .param p1, "row"    # I
    .param p2, "col"    # I

    .line 3453
    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mRows:I

    add-int/lit8 v0, v0, -0x1

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorRow:I

    .line 3454
    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mColumns:I

    add-int/lit8 v0, v0, -0x1

    invoke-static {p2, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorCol:I

    .line 3455
    iput-boolean v1, p0, Lcom/termux/terminal/TerminalEmulator;->mAboutToAutoWrap:Z

    .line 3456
    return-void
.end method

.method private setDecsetinternalBit(IZ)V
    .locals 3
    .param p1, "internalBit"    # I
    .param p2, "set"    # Z

    .line 449
    if-eqz p2, :cond_1

    .line 451
    const/4 v0, 0x0

    const/16 v1, 0x80

    const/16 v2, 0x40

    if-ne p1, v2, :cond_0

    .line 452
    invoke-direct {p0, v1, v0}, Lcom/termux/terminal/TerminalEmulator;->setDecsetinternalBit(IZ)V

    goto :goto_0

    .line 453
    :cond_0
    if-ne p1, v1, :cond_1

    .line 454
    invoke-direct {p0, v2, v0}, Lcom/termux/terminal/TerminalEmulator;->setDecsetinternalBit(IZ)V

    .line 457
    :cond_1
    :goto_0
    if-eqz p2, :cond_2

    .line 458
    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mCurrentDecSetFlags:I

    or-int/2addr v0, p1

    iput v0, p0, Lcom/termux/terminal/TerminalEmulator;->mCurrentDecSetFlags:I

    goto :goto_1

    .line 460
    :cond_2
    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mCurrentDecSetFlags:I

    not-int v1, p1

    and-int/2addr v0, v1

    iput v0, p0, Lcom/termux/terminal/TerminalEmulator;->mCurrentDecSetFlags:I

    .line 462
    :goto_1
    return-void
.end method

.method private setDefaultTabStops()V
    .locals 3

    .line 678
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mColumns:I

    if-ge v0, v1, :cond_1

    .line 679
    iget-object v1, p0, Lcom/termux/terminal/TerminalEmulator;->mTabStop:[Z

    and-int/lit8 v2, v0, 0x7

    if-nez v2, :cond_0

    if-eqz v0, :cond_0

    const/4 v2, 0x1

    goto :goto_1

    :cond_0
    const/4 v2, 0x0

    :goto_1
    aput-boolean v2, v1, v0

    .line 678
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 680
    .end local v0    # "i":I
    :cond_1
    return-void
.end method

.method private setTerminalControlArgsMaxLength(I)V
    .locals 0
    .param p1, "length"    # I

    .line 3223
    if-lez p1, :cond_0

    .line 3224
    iput p1, p0, Lcom/termux/terminal/TerminalEmulator;->mTerminalControlArgsMaxLength:I

    .line 3226
    :cond_0
    return-void
.end method

.method private setTitle(Ljava/lang/String;)V
    .locals 2
    .param p1, "newTitle"    # Ljava/lang/String;

    .line 3533
    iget-object v0, p0, Lcom/termux/terminal/TerminalEmulator;->mTitle:Ljava/lang/String;

    .line 3534
    .local v0, "oldTitle":Ljava/lang/String;
    iput-object p1, p0, Lcom/termux/terminal/TerminalEmulator;->mTitle:Ljava/lang/String;

    .line 3535
    invoke-static {v0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 3536
    iget-object v1, p0, Lcom/termux/terminal/TerminalEmulator;->mSession:Lcom/termux/terminal/TerminalOutput;

    invoke-virtual {v1, v0, p1}, Lcom/termux/terminal/TerminalOutput;->titleChanged(Ljava/lang/String;Ljava/lang/String;)V

    .line 3538
    :cond_0
    return-void
.end method

.method private startEscapeSequence()V
    .locals 3

    .line 1969
    const/4 v0, 0x1

    iput v0, p0, Lcom/termux/terminal/TerminalEmulator;->mEscapeState:I

    .line 1970
    const/4 v0, 0x0

    iput v0, p0, Lcom/termux/terminal/TerminalEmulator;->mArgIndex:I

    .line 1971
    iget-object v1, p0, Lcom/termux/terminal/TerminalEmulator;->mArgs:[I

    const/4 v2, -0x1

    invoke-static {v1, v2}, Ljava/util/Arrays;->fill([II)V

    .line 1972
    iput v0, p0, Lcom/termux/terminal/TerminalEmulator;->mArgsSubParamsBitSet:I

    .line 1973
    return-void
.end method

.method private startIfSixelDcs()V
    .locals 3

    .line 1355
    iget-object v0, p0, Lcom/termux/terminal/TerminalEmulator;->mTerminalControlArgs:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/termux/terminal/TerminalEmulator;->getSixelDcsSetupArgs(Ljava/lang/String;I)[I

    move-result-object v0

    .line 1356
    .local v0, "sixelDcsSetupArgs":[I
    if-eqz v0, :cond_0

    .line 1357
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/termux/terminal/TerminalEmulator;->mIsFastPathDcs:Z

    .line 1358
    iput-boolean v2, p0, Lcom/termux/terminal/TerminalEmulator;->ESC_DCS__SIXEL:Z

    .line 1359
    iput-boolean v1, p0, Lcom/termux/terminal/TerminalEmulator;->ESC_DCS__CHECK_IF_SIXEL:Z

    .line 1360
    iput v2, p0, Lcom/termux/terminal/TerminalEmulator;->mSixelCommandPartNum:I

    .line 1365
    const/16 v1, 0x100

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iput-object v1, p0, Lcom/termux/terminal/TerminalEmulator;->mSixelArgsCapacity:Ljava/lang/Integer;

    .line 1368
    iget-object v1, p0, Lcom/termux/terminal/TerminalEmulator;->mScreen:Lcom/termux/terminal/TerminalBuffer;

    const/16 v2, 0x64

    invoke-virtual {v1, v2, v2}, Lcom/termux/terminal/TerminalBuffer;->sixelStart(II)V

    .line 1369
    invoke-direct {p0}, Lcom/termux/terminal/TerminalEmulator;->clearTerminalControlArgs()V

    .line 1371
    :cond_0
    return-void
.end method

.method private unimplementedSequence(I)V
    .locals 4
    .param p1, "b"    # I

    .line 3233
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unimplemented sequence char \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    int-to-char v1, p1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\' (U+"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "%04x"

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->logError(Ljava/lang/String;)V

    .line 3234
    invoke-direct {p0}, Lcom/termux/terminal/TerminalEmulator;->finishSequence()V

    .line 3235
    return-void
.end method

.method private unknownParameter(I)V
    .locals 2
    .param p1, "parameter"    # I

    .line 3243
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unknown parameter: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->logError(Ljava/lang/String;)V

    .line 3244
    invoke-direct {p0}, Lcom/termux/terminal/TerminalEmulator;->finishSequence()V

    .line 3245
    return-void
.end method

.method private unknownSequence(I)V
    .locals 2
    .param p1, "b"    # I

    .line 3238
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unknown sequence char \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    int-to-char v1, p1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\' (numeric value="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->logError(Ljava/lang/String;)V

    .line 3239
    invoke-direct {p0}, Lcom/termux/terminal/TerminalEmulator;->finishSequence()V

    .line 3240
    return-void
.end method


# virtual methods
.method public append([BI)V
    .locals 2
    .param p1, "buffer"    # [B
    .param p2, "length"    # I

    .line 689
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-ge v0, p2, :cond_0

    .line 690
    aget-byte v1, p1, v0

    invoke-direct {p0, v1}, Lcom/termux/terminal/TerminalEmulator;->processByte(B)V

    .line 689
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 691
    .end local v0    # "i":I
    :cond_0
    return-void
.end method

.method public clearApcTypeVariables()V
    .locals 0

    .line 2626
    return-void
.end method

.method public clearDcsTypeVariables()V
    .locals 2

    .line 1342
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/terminal/TerminalEmulator;->ESC_DCS__ESC:Z

    .line 1343
    iput-boolean v0, p0, Lcom/termux/terminal/TerminalEmulator;->mIsFastPathDcs:Z

    .line 1345
    iput-boolean v0, p0, Lcom/termux/terminal/TerminalEmulator;->ESC_DCS__SIXEL:Z

    .line 1346
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/termux/terminal/TerminalEmulator;->ESC_DCS__CHECK_IF_SIXEL:Z

    .line 1347
    iput v0, p0, Lcom/termux/terminal/TerminalEmulator;->mSixelCommandPartNum:I

    .line 1348
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/termux/terminal/TerminalEmulator;->mSixelArgsCapacity:Ljava/lang/Integer;

    .line 1349
    iget-object v0, p0, Lcom/termux/terminal/TerminalEmulator;->mScreen:Lcom/termux/terminal/TerminalBuffer;

    invoke-virtual {v0}, Lcom/termux/terminal/TerminalBuffer;->sixelClear()V

    .line 1350
    return-void
.end method

.method public clearOscTypeVariables()V
    .locals 1

    .line 2740
    const/4 v0, -0x1

    iput v0, p0, Lcom/termux/terminal/TerminalEmulator;->mOscType:I

    .line 2741
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/terminal/TerminalEmulator;->mIsFastPathOsc:Z

    .line 2742
    iput-boolean v0, p0, Lcom/termux/terminal/TerminalEmulator;->mIgnoreCrLfForOsc:Z

    .line 2743
    return-void
.end method

.method public clearScrollCounter()V
    .locals 1

    .line 3463
    const/4 v0, 0x0

    iput v0, p0, Lcom/termux/terminal/TerminalEmulator;->mScrollCounter:I

    .line 3464
    return-void
.end method

.method public doDecSetOrReset(ZI)V
    .locals 11
    .param p1, "setting"    # Z
    .param p2, "externalBit"    # I

    .line 1789
    invoke-static {p2}, Lcom/termux/terminal/TerminalEmulator;->mapDecSetBitToInternalBit(I)I

    move-result v0

    .line 1790
    .local v0, "internalBit":I
    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 1791
    invoke-direct {p0, v0, p1}, Lcom/termux/terminal/TerminalEmulator;->setDecsetinternalBit(IZ)V

    .line 1793
    :cond_0
    const/4 v1, 0x0

    sparse-switch p2, :sswitch_data_0

    .line 1883
    invoke-direct {p0, p2}, Lcom/termux/terminal/TerminalEmulator;->unknownParameter(I)V

    goto/16 :goto_1

    .line 1881
    :sswitch_0
    goto/16 :goto_1

    .line 1846
    :sswitch_1
    if-eqz p1, :cond_1

    .line 1847
    invoke-direct {p0}, Lcom/termux/terminal/TerminalEmulator;->saveCursor()V

    goto/16 :goto_1

    .line 1849
    :cond_1
    invoke-direct {p0}, Lcom/termux/terminal/TerminalEmulator;->restoreCursor()V

    .line 1850
    goto/16 :goto_1

    .line 1844
    :sswitch_2
    goto/16 :goto_1

    .line 1830
    :sswitch_3
    if-nez p1, :cond_9

    .line 1831
    iput v1, p0, Lcom/termux/terminal/TerminalEmulator;->mLeftMargin:I

    .line 1832
    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mColumns:I

    iput v1, p0, Lcom/termux/terminal/TerminalEmulator;->mRightMargin:I

    goto/16 :goto_1

    .line 1856
    :sswitch_4
    if-eqz p1, :cond_2

    iget-object v2, p0, Lcom/termux/terminal/TerminalEmulator;->mAltBuffer:Lcom/termux/terminal/TerminalBuffer;

    goto :goto_0

    :cond_2
    iget-object v2, p0, Lcom/termux/terminal/TerminalEmulator;->mMainBuffer:Lcom/termux/terminal/TerminalBuffer;

    :goto_0
    move-object v3, v2

    .line 1857
    .local v3, "newScreen":Lcom/termux/terminal/TerminalBuffer;
    iget-object v2, p0, Lcom/termux/terminal/TerminalEmulator;->mScreen:Lcom/termux/terminal/TerminalBuffer;

    if-eq v3, v2, :cond_9

    .line 1858
    iget v2, v3, Lcom/termux/terminal/TerminalBuffer;->mColumns:I

    iget v4, p0, Lcom/termux/terminal/TerminalEmulator;->mColumns:I

    if-ne v2, v4, :cond_3

    iget v2, v3, Lcom/termux/terminal/TerminalBuffer;->mScreenRows:I

    iget v4, p0, Lcom/termux/terminal/TerminalEmulator;->mRows:I

    if-eq v2, v4, :cond_4

    :cond_3
    const/4 v1, 0x1

    .line 1859
    .local v1, "resized":Z
    :cond_4
    if-eqz p1, :cond_5

    invoke-direct {p0}, Lcom/termux/terminal/TerminalEmulator;->saveCursor()V

    .line 1860
    :cond_5
    iput-object v3, p0, Lcom/termux/terminal/TerminalEmulator;->mScreen:Lcom/termux/terminal/TerminalBuffer;

    .line 1861
    if-nez p1, :cond_6

    .line 1862
    iget-object v2, p0, Lcom/termux/terminal/TerminalEmulator;->mSavedStateMain:Lcom/termux/terminal/TerminalEmulator$SavedScreenState;

    iget v2, v2, Lcom/termux/terminal/TerminalEmulator$SavedScreenState;->mSavedCursorCol:I

    .line 1863
    .local v2, "col":I
    iget-object v4, p0, Lcom/termux/terminal/TerminalEmulator;->mSavedStateMain:Lcom/termux/terminal/TerminalEmulator$SavedScreenState;

    iget v4, v4, Lcom/termux/terminal/TerminalEmulator$SavedScreenState;->mSavedCursorRow:I

    .line 1864
    .local v4, "row":I
    invoke-direct {p0}, Lcom/termux/terminal/TerminalEmulator;->restoreCursor()V

    .line 1865
    if-eqz v1, :cond_6

    .line 1867
    iput v2, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorCol:I

    .line 1868
    iput v4, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorRow:I

    .line 1872
    .end local v2    # "col":I
    .end local v4    # "row":I
    :cond_6
    if-eqz v1, :cond_7

    invoke-direct {p0}, Lcom/termux/terminal/TerminalEmulator;->resizeScreen()V

    .line 1874
    :cond_7
    iget-object v2, p0, Lcom/termux/terminal/TerminalEmulator;->mAltBuffer:Lcom/termux/terminal/TerminalBuffer;

    if-ne v3, v2, :cond_8

    .line 1875
    iget v6, p0, Lcom/termux/terminal/TerminalEmulator;->mColumns:I

    iget v7, p0, Lcom/termux/terminal/TerminalEmulator;->mRows:I

    const/16 v8, 0x20

    invoke-direct {p0}, Lcom/termux/terminal/TerminalEmulator;->getStyle()J

    move-result-wide v9

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual/range {v3 .. v10}, Lcom/termux/terminal/TerminalBuffer;->blockSet(IIIIIJ)V

    .line 1876
    .end local v1    # "resized":Z
    :cond_8
    goto :goto_1

    .line 1828
    .end local v3    # "newScreen":Lcom/termux/terminal/TerminalBuffer;
    :sswitch_5
    goto :goto_1

    .line 1822
    :sswitch_6
    iget-object v1, p0, Lcom/termux/terminal/TerminalEmulator;->mClient:Lcom/termux/terminal/TerminalSessionClient;

    if-eqz v1, :cond_9

    .line 1823
    iget-object v1, p0, Lcom/termux/terminal/TerminalEmulator;->mClient:Lcom/termux/terminal/TerminalSessionClient;

    invoke-interface {v1, p1}, Lcom/termux/terminal/TerminalSessionClient;->onTerminalCursorStateChange(Z)V

    goto :goto_1

    .line 1815
    :sswitch_7
    if-eqz p1, :cond_9

    invoke-direct {p0, v1, v1}, Lcom/termux/terminal/TerminalEmulator;->setCursorPosition(II)V

    goto :goto_1

    .line 1813
    :sswitch_8
    goto :goto_1

    .line 1811
    :sswitch_9
    goto :goto_1

    .line 1801
    :sswitch_a
    iput v1, p0, Lcom/termux/terminal/TerminalEmulator;->mTopMargin:I

    iput v1, p0, Lcom/termux/terminal/TerminalEmulator;->mLeftMargin:I

    .line 1802
    iget v2, p0, Lcom/termux/terminal/TerminalEmulator;->mRows:I

    iput v2, p0, Lcom/termux/terminal/TerminalEmulator;->mBottomMargin:I

    .line 1803
    iget v2, p0, Lcom/termux/terminal/TerminalEmulator;->mColumns:I

    iput v2, p0, Lcom/termux/terminal/TerminalEmulator;->mRightMargin:I

    .line 1805
    const/16 v2, 0x800

    invoke-direct {p0, v2, v1}, Lcom/termux/terminal/TerminalEmulator;->setDecsetinternalBit(IZ)V

    .line 1807
    iget v2, p0, Lcom/termux/terminal/TerminalEmulator;->mColumns:I

    iget v3, p0, Lcom/termux/terminal/TerminalEmulator;->mRows:I

    invoke-direct {p0, v1, v1, v2, v3}, Lcom/termux/terminal/TerminalEmulator;->blockClear(IIII)V

    .line 1808
    invoke-direct {p0, v1, v1}, Lcom/termux/terminal/TerminalEmulator;->setCursorRowCol(II)V

    .line 1809
    goto :goto_1

    .line 1795
    :sswitch_b
    nop

    .line 1886
    :cond_9
    :goto_1
    return-void

    :sswitch_data_0
    .sparse-switch
        0x1 -> :sswitch_b
        0x3 -> :sswitch_a
        0x4 -> :sswitch_9
        0x5 -> :sswitch_8
        0x6 -> :sswitch_7
        0x7 -> :sswitch_6
        0x8 -> :sswitch_6
        0x9 -> :sswitch_6
        0xc -> :sswitch_6
        0x19 -> :sswitch_6
        0x28 -> :sswitch_5
        0x2d -> :sswitch_5
        0x2f -> :sswitch_4
        0x42 -> :sswitch_5
        0x45 -> :sswitch_3
        0x3e8 -> :sswitch_2
        0x3e9 -> :sswitch_2
        0x3ea -> :sswitch_2
        0x3eb -> :sswitch_2
        0x3ec -> :sswitch_2
        0x3ed -> :sswitch_2
        0x3ee -> :sswitch_2
        0x3f7 -> :sswitch_2
        0x40a -> :sswitch_2
        0x417 -> :sswitch_4
        0x418 -> :sswitch_1
        0x419 -> :sswitch_4
        0x7d4 -> :sswitch_0
    .end sparse-switch
.end method

.method public getCellHeightPixels()I
    .locals 1

    .line 534
    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mCellHeightPixels:I

    return v0
.end method

.method public getCellWidthPixels()I
    .locals 1

    .line 530
    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mCellWidthPixels:I

    return v0
.end method

.method public getColumns()I
    .locals 1

    .line 526
    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mColumns:I

    return v0
.end method

.method public getCursorCol()I
    .locals 1

    .line 617
    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorCol:I

    return v0
.end method

.method public getCursorRow()I
    .locals 1

    .line 613
    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorRow:I

    return v0
.end method

.method public getCursorStyle()I
    .locals 1

    .line 622
    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorStyle:I

    return v0
.end method

.method public getRows()I
    .locals 1

    .line 522
    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mRows:I

    return v0
.end method

.method public getScreen()Lcom/termux/terminal/TerminalBuffer;
    .locals 1

    .line 518
    iget-object v0, p0, Lcom/termux/terminal/TerminalEmulator;->mScreen:Lcom/termux/terminal/TerminalBuffer;

    return-object v0
.end method

.method public getScrollCounter()I
    .locals 1

    .line 3459
    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mScrollCounter:I

    return v0
.end method

.method public getSelectedText(IIII)Ljava/lang/String;
    .locals 1
    .param p1, "x1"    # I
    .param p2, "y1"    # I
    .param p3, "x2"    # I
    .param p4, "y2"    # I

    .line 3523
    iget-object v0, p0, Lcom/termux/terminal/TerminalEmulator;->mScreen:Lcom/termux/terminal/TerminalBuffer;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/termux/terminal/TerminalBuffer;->getSelectedText(IIII)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 3528
    iget-object v0, p0, Lcom/termux/terminal/TerminalEmulator;->mTitle:Ljava/lang/String;

    return-object v0
.end method

.method public getTopRow()I
    .locals 1

    .line 3477
    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mTopRow:I

    return v0
.end method

.method public isAlternateBufferActive()Z
    .locals 2

    .line 538
    iget-object v0, p0, Lcom/termux/terminal/TerminalEmulator;->mScreen:Lcom/termux/terminal/TerminalBuffer;

    iget-object v1, p0, Lcom/termux/terminal/TerminalEmulator;->mAltBuffer:Lcom/termux/terminal/TerminalBuffer;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isAutoScrollDisabled()Z
    .locals 1

    .line 3467
    iget-boolean v0, p0, Lcom/termux/terminal/TerminalEmulator;->mAutoScrollDisabled:Z

    return v0
.end method

.method public isCursorEnabled()Z
    .locals 1

    .line 645
    const/16 v0, 0x10

    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->isDecsetInternalBitSet(I)Z

    move-result v0

    return v0
.end method

.method public isCursorKeysApplicationMode()Z
    .locals 1

    .line 669
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->isDecsetInternalBitSet(I)Z

    move-result v0

    return v0
.end method

.method public isKeypadApplicationMode()Z
    .locals 1

    .line 665
    const/16 v0, 0x20

    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->isDecsetInternalBitSet(I)Z

    move-result v0

    return v0
.end method

.method public isMouseTrackingActive()Z
    .locals 1

    .line 674
    const/16 v0, 0x40

    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->isDecsetInternalBitSet(I)Z

    move-result v0

    if-nez v0, :cond_1

    const/16 v0, 0x80

    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->isDecsetInternalBitSet(I)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public isReverseVideo()Z
    .locals 1

    .line 639
    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->isDecsetInternalBitSet(I)Z

    move-result v0

    return v0
.end method

.method public paste(Ljava/lang/String;)V
    .locals 3
    .param p1, "text"    # Ljava/lang/String;

    .line 3543
    const-string v0, "(\u001b|[\u0080-\u009f])"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 3545
    const-string v0, "\r?\n"

    const-string v1, "\r"

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 3548
    const/16 v0, 0x400

    invoke-direct {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->isDecsetInternalBitSet(I)Z

    move-result v0

    .line 3549
    .local v0, "bracketed":Z
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/termux/terminal/TerminalEmulator;->mSession:Lcom/termux/terminal/TerminalOutput;

    const-string v2, "\u001b[200~"

    invoke-virtual {v1, v2}, Lcom/termux/terminal/TerminalOutput;->write(Ljava/lang/String;)V

    .line 3550
    :cond_0
    iget-object v1, p0, Lcom/termux/terminal/TerminalEmulator;->mSession:Lcom/termux/terminal/TerminalOutput;

    invoke-virtual {v1, p1}, Lcom/termux/terminal/TerminalOutput;->write(Ljava/lang/String;)V

    .line 3551
    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/termux/terminal/TerminalEmulator;->mSession:Lcom/termux/terminal/TerminalOutput;

    const-string v2, "\u001b[201~"

    invoke-virtual {v1, v2}, Lcom/termux/terminal/TerminalOutput;->write(Ljava/lang/String;)V

    .line 3552
    :cond_1
    return-void
.end method

.method public processCodePoint(I)V
    .locals 34
    .param p1, "b"    # I

    .line 759
    move-object/from16 v0, p0

    move/from16 v1, p1

    iget-object v2, v0, Lcom/termux/terminal/TerminalEmulator;->mScreen:Lcom/termux/terminal/TerminalBuffer;

    const v3, 0x493e0

    invoke-virtual {v2, v3}, Lcom/termux/terminal/TerminalBuffer;->doTerminalBitmapsGC(I)V

    .line 761
    iget v2, v0, Lcom/termux/terminal/TerminalEmulator;->mEscapeState:I

    const/4 v3, 0x0

    const/16 v4, 0xa

    if-ne v2, v4, :cond_1

    iget-boolean v2, v0, Lcom/termux/terminal/TerminalEmulator;->mIsFastPathOsc:Z

    if-eqz v2, :cond_1

    .line 762
    iput-boolean v3, v0, Lcom/termux/terminal/TerminalEmulator;->mContinueSequence:Z

    .line 763
    invoke-direct/range {p0 .. p1}, Lcom/termux/terminal/TerminalEmulator;->receiveOsc(I)V

    .line 764
    iget-boolean v2, v0, Lcom/termux/terminal/TerminalEmulator;->mContinueSequence:Z

    if-nez v2, :cond_0

    iput v3, v0, Lcom/termux/terminal/TerminalEmulator;->mEscapeState:I

    .line 765
    :cond_0
    return-void

    .line 768
    :cond_1
    iget v2, v0, Lcom/termux/terminal/TerminalEmulator;->mEscapeState:I

    const/16 v5, 0xd

    const/4 v6, 0x1

    if-ne v2, v5, :cond_4

    iget-boolean v2, v0, Lcom/termux/terminal/TerminalEmulator;->mIsFastPathDcs:Z

    if-eqz v2, :cond_4

    .line 769
    const/16 v2, 0x1b

    if-ne v1, v2, :cond_2

    .line 770
    iput-boolean v6, v0, Lcom/termux/terminal/TerminalEmulator;->ESC_DCS__ESC:Z

    .line 771
    return-void

    .line 773
    :cond_2
    iput-boolean v3, v0, Lcom/termux/terminal/TerminalEmulator;->mContinueSequence:Z

    .line 774
    invoke-direct/range {p0 .. p1}, Lcom/termux/terminal/TerminalEmulator;->doDcs(I)V

    .line 775
    iget-boolean v2, v0, Lcom/termux/terminal/TerminalEmulator;->mContinueSequence:Z

    if-nez v2, :cond_3

    iput v3, v0, Lcom/termux/terminal/TerminalEmulator;->mEscapeState:I

    .line 776
    :cond_3
    return-void

    .line 780
    :cond_4
    iget v2, v0, Lcom/termux/terminal/TerminalEmulator;->mEscapeState:I

    const/16 v7, 0x14

    if-ne v2, v7, :cond_6

    .line 781
    iput-boolean v3, v0, Lcom/termux/terminal/TerminalEmulator;->mContinueSequence:Z

    .line 782
    invoke-direct/range {p0 .. p1}, Lcom/termux/terminal/TerminalEmulator;->receiveApc(I)V

    .line 783
    iget-boolean v2, v0, Lcom/termux/terminal/TerminalEmulator;->mContinueSequence:Z

    if-nez v2, :cond_5

    iput v3, v0, Lcom/termux/terminal/TerminalEmulator;->mEscapeState:I

    .line 784
    :cond_5
    return-void

    .line 785
    :cond_6
    iget v2, v0, Lcom/termux/terminal/TerminalEmulator;->mEscapeState:I

    const/16 v7, 0x15

    if-ne v2, v7, :cond_8

    .line 786
    iput-boolean v3, v0, Lcom/termux/terminal/TerminalEmulator;->mContinueSequence:Z

    .line 787
    invoke-direct/range {p0 .. p1}, Lcom/termux/terminal/TerminalEmulator;->receiveApcEsc(I)V

    .line 788
    iget-boolean v2, v0, Lcom/termux/terminal/TerminalEmulator;->mContinueSequence:Z

    if-nez v2, :cond_7

    iput v3, v0, Lcom/termux/terminal/TerminalEmulator;->mEscapeState:I

    .line 789
    :cond_7
    return-void

    .line 792
    :cond_8
    const/16 v2, 0xb

    sparse-switch v1, :sswitch_data_0

    .line 867
    iput-boolean v3, v0, Lcom/termux/terminal/TerminalEmulator;->mContinueSequence:Z

    .line 868
    iget v2, v0, Lcom/termux/terminal/TerminalEmulator;->mEscapeState:I

    const/4 v4, -0x1

    const/16 v5, 0x1000

    const/16 v7, 0x7e

    const/16 v8, 0x78

    const/16 v9, 0x70

    const/16 v10, 0x30

    const/16 v11, 0x20

    const/4 v12, 0x2

    packed-switch v2, :pswitch_data_0

    .line 1131
    :pswitch_0
    invoke-direct/range {p0 .. p1}, Lcom/termux/terminal/TerminalEmulator;->unknownSequence(I)V

    goto/16 :goto_1a

    .line 856
    :sswitch_0
    iget v2, v0, Lcom/termux/terminal/TerminalEmulator;->mEscapeState:I

    if-ne v2, v5, :cond_9

    .line 858
    iput-boolean v6, v0, Lcom/termux/terminal/TerminalEmulator;->ESC_DCS__ESC:Z

    .line 859
    return-void

    .line 860
    :cond_9
    iget v2, v0, Lcom/termux/terminal/TerminalEmulator;->mEscapeState:I

    if-eq v2, v4, :cond_a

    .line 861
    invoke-direct {v0}, Lcom/termux/terminal/TerminalEmulator;->startEscapeSequence()V

    goto/16 :goto_1b

    .line 863
    :cond_a
    invoke-direct/range {p0 .. p1}, Lcom/termux/terminal/TerminalEmulator;->receiveOsc(I)V

    .line 865
    goto/16 :goto_1b

    .line 848
    :sswitch_1
    iget v2, v0, Lcom/termux/terminal/TerminalEmulator;->mEscapeState:I

    if-eqz v2, :cond_3a

    .line 850
    iput v3, v0, Lcom/termux/terminal/TerminalEmulator;->mEscapeState:I

    .line 851
    const/16 v2, 0x7f

    invoke-direct {v0, v2}, Lcom/termux/terminal/TerminalEmulator;->emitCodePoint(I)V

    goto/16 :goto_1b

    .line 844
    :sswitch_2
    iput-boolean v6, v0, Lcom/termux/terminal/TerminalEmulator;->mUseLineDrawingUsesG0:Z

    .line 845
    goto/16 :goto_1b

    .line 841
    :sswitch_3
    iput-boolean v3, v0, Lcom/termux/terminal/TerminalEmulator;->mUseLineDrawingUsesG0:Z

    .line 842
    goto/16 :goto_1b

    .line 834
    :sswitch_4
    iget v3, v0, Lcom/termux/terminal/TerminalEmulator;->mEscapeState:I

    if-eq v3, v5, :cond_3a

    iget v3, v0, Lcom/termux/terminal/TerminalEmulator;->mEscapeState:I

    if-eq v3, v4, :cond_b

    iget v3, v0, Lcom/termux/terminal/TerminalEmulator;->mEscapeState:I

    if-ne v3, v2, :cond_c

    :cond_b
    iget-boolean v2, v0, Lcom/termux/terminal/TerminalEmulator;->mIgnoreCrLfForOsc:Z

    if-nez v2, :cond_3a

    .line 837
    :cond_c
    iget v2, v0, Lcom/termux/terminal/TerminalEmulator;->mLeftMargin:I

    invoke-direct {v0, v2}, Lcom/termux/terminal/TerminalEmulator;->setCursorCol(I)V

    goto/16 :goto_1b

    .line 827
    :sswitch_5
    iget v3, v0, Lcom/termux/terminal/TerminalEmulator;->mEscapeState:I

    if-eq v3, v5, :cond_3a

    iget v3, v0, Lcom/termux/terminal/TerminalEmulator;->mEscapeState:I

    if-eq v3, v4, :cond_d

    iget v3, v0, Lcom/termux/terminal/TerminalEmulator;->mEscapeState:I

    if-ne v3, v2, :cond_e

    :cond_d
    iget-boolean v2, v0, Lcom/termux/terminal/TerminalEmulator;->mIgnoreCrLfForOsc:Z

    if-nez v2, :cond_3a

    .line 830
    :cond_e
    invoke-direct {v0}, Lcom/termux/terminal/TerminalEmulator;->doLinefeed()V

    goto/16 :goto_1b

    .line 821
    :sswitch_6
    invoke-direct {v0, v6}, Lcom/termux/terminal/TerminalEmulator;->nextTabStop(I)I

    move-result v2

    iput v2, v0, Lcom/termux/terminal/TerminalEmulator;->mCursorCol:I

    .line 822
    goto/16 :goto_1b

    .line 802
    :sswitch_7
    iget v2, v0, Lcom/termux/terminal/TerminalEmulator;->mLeftMargin:I

    iget v3, v0, Lcom/termux/terminal/TerminalEmulator;->mCursorCol:I

    if-ne v2, v3, :cond_10

    .line 804
    iget v2, v0, Lcom/termux/terminal/TerminalEmulator;->mCursorRow:I

    sub-int/2addr v2, v6

    .line 805
    .local v2, "previousRow":I
    if-ltz v2, :cond_f

    iget-object v3, v0, Lcom/termux/terminal/TerminalEmulator;->mScreen:Lcom/termux/terminal/TerminalBuffer;

    invoke-virtual {v3, v2}, Lcom/termux/terminal/TerminalBuffer;->getLineWrap(I)Z

    move-result v3

    if-eqz v3, :cond_f

    .line 806
    iget-object v3, v0, Lcom/termux/terminal/TerminalEmulator;->mScreen:Lcom/termux/terminal/TerminalBuffer;

    invoke-virtual {v3, v2}, Lcom/termux/terminal/TerminalBuffer;->clearLineWrap(I)V

    .line 807
    iget v3, v0, Lcom/termux/terminal/TerminalEmulator;->mRightMargin:I

    sub-int/2addr v3, v6

    invoke-direct {v0, v2, v3}, Lcom/termux/terminal/TerminalEmulator;->setCursorRowCol(II)V

    .line 809
    .end local v2    # "previousRow":I
    :cond_f
    goto/16 :goto_1b

    .line 810
    :cond_10
    iget v2, v0, Lcom/termux/terminal/TerminalEmulator;->mCursorCol:I

    sub-int/2addr v2, v6

    invoke-direct {v0, v2}, Lcom/termux/terminal/TerminalEmulator;->setCursorCol(I)V

    .line 812
    goto/16 :goto_1b

    .line 796
    :sswitch_8
    iget v2, v0, Lcom/termux/terminal/TerminalEmulator;->mEscapeState:I

    if-ne v2, v4, :cond_11

    .line 797
    invoke-direct/range {p0 .. p1}, Lcom/termux/terminal/TerminalEmulator;->receiveOsc(I)V

    goto/16 :goto_1b

    .line 799
    :cond_11
    iget-object v2, v0, Lcom/termux/terminal/TerminalEmulator;->mSession:Lcom/termux/terminal/TerminalOutput;

    invoke-virtual {v2}, Lcom/termux/terminal/TerminalOutput;->onBell()V

    .line 800
    goto/16 :goto_1b

    .line 794
    :sswitch_9
    goto/16 :goto_1b

    .line 889
    :pswitch_1
    invoke-direct/range {p0 .. p1}, Lcom/termux/terminal/TerminalEmulator;->doCsiUnsupportedParameterOrIntermediateByte(I)V

    .line 890
    goto/16 :goto_1a

    .line 892
    :pswitch_2
    if-ne v1, v9, :cond_12

    .line 893
    invoke-virtual {v0}, Lcom/termux/terminal/TerminalEmulator;->reset()V

    goto/16 :goto_1a

    .line 895
    :cond_12
    invoke-direct/range {p0 .. p1}, Lcom/termux/terminal/TerminalEmulator;->unknownSequence(I)V

    .line 897
    goto/16 :goto_1a

    .line 1045
    :pswitch_3
    const/16 v2, 0x7d

    if-ne v1, v2, :cond_13

    .line 1046
    iget v2, v0, Lcom/termux/terminal/TerminalEmulator;->mRightMargin:I

    iget v4, v0, Lcom/termux/terminal/TerminalEmulator;->mCursorCol:I

    sub-int/2addr v2, v4

    .line 1047
    .local v2, "columnsAfterCursor":I
    invoke-direct {v0, v6}, Lcom/termux/terminal/TerminalEmulator;->getArg0(I)I

    move-result v4

    invoke-static {v4, v2}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 1048
    .local v4, "columnsToInsert":I
    sub-int v8, v2, v4

    .line 1049
    .local v8, "columnsToMove":I
    iget-object v5, v0, Lcom/termux/terminal/TerminalEmulator;->mScreen:Lcom/termux/terminal/TerminalBuffer;

    iget v6, v0, Lcom/termux/terminal/TerminalEmulator;->mCursorCol:I

    iget v9, v0, Lcom/termux/terminal/TerminalEmulator;->mRows:I

    iget v7, v0, Lcom/termux/terminal/TerminalEmulator;->mCursorCol:I

    add-int v10, v7, v4

    const/4 v11, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v5 .. v11}, Lcom/termux/terminal/TerminalBuffer;->blockCopy(IIIIII)V

    .line 1050
    iget v5, v0, Lcom/termux/terminal/TerminalEmulator;->mCursorCol:I

    iget v6, v0, Lcom/termux/terminal/TerminalEmulator;->mRows:I

    invoke-direct {v0, v5, v3, v4, v6}, Lcom/termux/terminal/TerminalEmulator;->blockClear(IIII)V

    .line 1051
    .end local v2    # "columnsAfterCursor":I
    .end local v4    # "columnsToInsert":I
    .end local v8    # "columnsToMove":I
    goto/16 :goto_1a

    :cond_13
    if-ne v1, v7, :cond_14

    .line 1052
    iget v2, v0, Lcom/termux/terminal/TerminalEmulator;->mRightMargin:I

    iget v4, v0, Lcom/termux/terminal/TerminalEmulator;->mCursorCol:I

    sub-int/2addr v2, v4

    .line 1053
    .restart local v2    # "columnsAfterCursor":I
    invoke-direct {v0, v6}, Lcom/termux/terminal/TerminalEmulator;->getArg0(I)I

    move-result v4

    invoke-static {v4, v2}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 1054
    .local v4, "columnsToDelete":I
    sub-int v8, v2, v4

    .line 1055
    .restart local v8    # "columnsToMove":I
    iget-object v5, v0, Lcom/termux/terminal/TerminalEmulator;->mScreen:Lcom/termux/terminal/TerminalBuffer;

    iget v6, v0, Lcom/termux/terminal/TerminalEmulator;->mCursorCol:I

    add-int/2addr v6, v4

    iget v9, v0, Lcom/termux/terminal/TerminalEmulator;->mRows:I

    iget v10, v0, Lcom/termux/terminal/TerminalEmulator;->mCursorCol:I

    const/4 v11, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v5 .. v11}, Lcom/termux/terminal/TerminalBuffer;->blockCopy(IIIIII)V

    .line 1056
    .end local v2    # "columnsAfterCursor":I
    .end local v4    # "columnsToDelete":I
    .end local v8    # "columnsToMove":I
    goto/16 :goto_1a

    .line 1057
    :cond_14
    invoke-direct/range {p0 .. p1}, Lcom/termux/terminal/TerminalEmulator;->unknownSequence(I)V

    .line 1059
    goto/16 :goto_1a

    .line 1028
    :pswitch_4
    const/16 v2, 0x71

    if-ne v1, v2, :cond_18

    .line 1030
    invoke-direct {v0, v3}, Lcom/termux/terminal/TerminalEmulator;->getArg0(I)I

    move-result v2

    .line 1031
    .local v2, "arg":I
    if-eqz v2, :cond_17

    if-ne v2, v12, :cond_15

    goto :goto_0

    .line 1034
    :cond_15
    if-ne v2, v6, :cond_16

    .line 1036
    iget v4, v0, Lcom/termux/terminal/TerminalEmulator;->mEffect:I

    or-int/lit16 v4, v4, 0x80

    iput v4, v0, Lcom/termux/terminal/TerminalEmulator;->mEffect:I

    goto :goto_1

    .line 1038
    :cond_16
    invoke-direct/range {p0 .. p1}, Lcom/termux/terminal/TerminalEmulator;->unknownSequence(I)V

    goto :goto_1

    .line 1033
    :cond_17
    :goto_0
    iget v4, v0, Lcom/termux/terminal/TerminalEmulator;->mEffect:I

    and-int/lit16 v4, v4, -0x81

    iput v4, v0, Lcom/termux/terminal/TerminalEmulator;->mEffect:I

    .line 1040
    .end local v2    # "arg":I
    :goto_1
    goto/16 :goto_1a

    .line 1041
    :cond_18
    invoke-direct/range {p0 .. p1}, Lcom/termux/terminal/TerminalEmulator;->unknownSequence(I)V

    .line 1043
    goto/16 :goto_1a

    .line 1122
    :pswitch_5
    invoke-direct {v0, v3}, Lcom/termux/terminal/TerminalEmulator;->getArg0(I)I

    move-result v2

    .line 1123
    .local v2, "attributeChangeExtent":I
    if-ne v1, v8, :cond_1a

    if-ltz v2, :cond_1a

    if-gt v2, v12, :cond_1a

    .line 1125
    if-ne v2, v12, :cond_19

    goto :goto_2

    :cond_19
    const/4 v6, 0x0

    :goto_2
    invoke-direct {v0, v5, v6}, Lcom/termux/terminal/TerminalEmulator;->setDecsetinternalBit(IZ)V

    goto/16 :goto_1a

    .line 1127
    :cond_1a
    invoke-direct/range {p0 .. p1}, Lcom/termux/terminal/TerminalEmulator;->unknownSequence(I)V

    .line 1129
    goto/16 :goto_1a

    .line 1094
    .end local v2    # "attributeChangeExtent":I
    :pswitch_6
    invoke-direct {v0, v3}, Lcom/termux/terminal/TerminalEmulator;->getArg0(I)I

    move-result v2

    .line 1095
    .local v2, "arg":I
    packed-switch v1, :pswitch_data_1

    .line 1118
    :pswitch_7
    invoke-direct/range {p0 .. p1}, Lcom/termux/terminal/TerminalEmulator;->unknownSequence(I)V

    .line 1120
    goto/16 :goto_1a

    .line 1116
    :pswitch_8
    goto/16 :goto_1a

    .line 1097
    :pswitch_9
    packed-switch v2, :pswitch_data_2

    goto :goto_3

    .line 1109
    :pswitch_a
    iput v12, v0, Lcom/termux/terminal/TerminalEmulator;->mCursorStyle:I

    goto :goto_3

    .line 1105
    :pswitch_b
    iput v6, v0, Lcom/termux/terminal/TerminalEmulator;->mCursorStyle:I

    .line 1106
    goto :goto_3

    .line 1101
    :pswitch_c
    iput v3, v0, Lcom/termux/terminal/TerminalEmulator;->mCursorStyle:I

    .line 1102
    nop

    .line 1112
    :goto_3
    goto/16 :goto_1a

    .line 1072
    .end local v2    # "arg":I
    :pswitch_d
    if-ne v1, v9, :cond_20

    .line 1074
    invoke-direct {v0, v3}, Lcom/termux/terminal/TerminalEmulator;->getArg0(I)I

    move-result v2

    .line 1076
    .local v2, "mode":I
    const/16 v5, 0x2f

    if-eq v2, v5, :cond_1e

    const/16 v5, 0x417

    if-eq v2, v5, :cond_1e

    const/16 v5, 0x419

    if-ne v2, v5, :cond_1b

    goto :goto_5

    .line 1080
    :cond_1b
    invoke-static {v2}, Lcom/termux/terminal/TerminalEmulator;->mapDecSetBitToInternalBit(I)I

    move-result v5

    .line 1081
    .local v5, "internalBit":I
    if-eq v5, v4, :cond_1d

    .line 1082
    invoke-direct {v0, v5}, Lcom/termux/terminal/TerminalEmulator;->isDecsetInternalBitSet(I)Z

    move-result v4

    if-eqz v4, :cond_1c

    const/4 v4, 0x1

    goto :goto_4

    :cond_1c
    const/4 v4, 0x2

    .local v4, "value":I
    :goto_4
    goto :goto_6

    .line 1084
    .end local v4    # "value":I
    :cond_1d
    iget-object v4, v0, Lcom/termux/terminal/TerminalEmulator;->mClient:Lcom/termux/terminal/TerminalSessionClient;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Got DECRQM for unrecognized private DEC mode="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v8, "TerminalEmulator"

    invoke-static {v4, v8, v7}, Lcom/termux/terminal/Logger;->logError(Lcom/termux/terminal/TerminalSessionClient;Ljava/lang/String;Ljava/lang/String;)V

    .line 1085
    const/4 v4, 0x0

    .restart local v4    # "value":I
    goto :goto_6

    .line 1078
    .end local v4    # "value":I
    .end local v5    # "internalBit":I
    :cond_1e
    :goto_5
    iget-object v4, v0, Lcom/termux/terminal/TerminalEmulator;->mScreen:Lcom/termux/terminal/TerminalBuffer;

    iget-object v5, v0, Lcom/termux/terminal/TerminalEmulator;->mAltBuffer:Lcom/termux/terminal/TerminalBuffer;

    if-ne v4, v5, :cond_1f

    const/4 v4, 0x1

    goto :goto_6

    :cond_1f
    const/4 v4, 0x2

    .line 1088
    .restart local v4    # "value":I
    :goto_6
    iget-object v5, v0, Lcom/termux/terminal/TerminalEmulator;->mSession:Lcom/termux/terminal/TerminalOutput;

    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    new-array v10, v12, [Ljava/lang/Object;

    aput-object v8, v10, v3

    aput-object v9, v10, v6

    const-string v6, "\u001b[?%d;%d$y"

    invoke-static {v7, v6, v10}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/termux/terminal/TerminalOutput;->write(Ljava/lang/String;)V

    .line 1089
    .end local v2    # "mode":I
    .end local v4    # "value":I
    goto/16 :goto_1a

    .line 1090
    :cond_20
    invoke-direct/range {p0 .. p1}, Lcom/termux/terminal/TerminalEmulator;->unknownSequence(I)V

    .line 1092
    goto/16 :goto_1a

    .line 1069
    :pswitch_e
    invoke-direct/range {p0 .. p1}, Lcom/termux/terminal/TerminalEmulator;->doDcs(I)V

    .line 1070
    goto/16 :goto_1a

    .line 902
    :pswitch_f
    invoke-direct/range {p0 .. p1}, Lcom/termux/terminal/TerminalEmulator;->doCsiBiggerThan(I)V

    .line 903
    goto/16 :goto_1a

    .line 1066
    :pswitch_10
    invoke-direct/range {p0 .. p1}, Lcom/termux/terminal/TerminalEmulator;->receiveOscEsc(I)V

    .line 1067
    goto/16 :goto_1a

    .line 1063
    :pswitch_11
    invoke-direct/range {p0 .. p1}, Lcom/termux/terminal/TerminalEmulator;->receiveOsc(I)V

    .line 1064
    goto/16 :goto_1a

    .line 1061
    :pswitch_12
    goto/16 :goto_1a

    .line 905
    :pswitch_13
    const/4 v2, 0x4

    invoke-direct {v0, v2}, Lcom/termux/terminal/TerminalEmulator;->isDecsetInternalBitSet(I)Z

    move-result v9

    .line 906
    .local v9, "originMode":Z
    if-eqz v9, :cond_21

    iget v10, v0, Lcom/termux/terminal/TerminalEmulator;->mTopMargin:I

    goto :goto_7

    :cond_21
    const/4 v10, 0x0

    .line 907
    .local v10, "effectiveTopMargin":I
    :goto_7
    if-eqz v9, :cond_22

    iget v13, v0, Lcom/termux/terminal/TerminalEmulator;->mBottomMargin:I

    goto :goto_8

    :cond_22
    iget v13, v0, Lcom/termux/terminal/TerminalEmulator;->mRows:I

    .line 908
    .local v13, "effectiveBottomMargin":I
    :goto_8
    if-eqz v9, :cond_23

    iget v14, v0, Lcom/termux/terminal/TerminalEmulator;->mLeftMargin:I

    goto :goto_9

    :cond_23
    const/4 v14, 0x0

    :goto_9
    move/from16 v20, v14

    .line 909
    .local v20, "effectiveLeftMargin":I
    if-eqz v9, :cond_24

    iget v14, v0, Lcom/termux/terminal/TerminalEmulator;->mRightMargin:I

    goto :goto_a

    :cond_24
    iget v14, v0, Lcom/termux/terminal/TerminalEmulator;->mColumns:I

    :goto_a
    move/from16 v21, v14

    move/from16 v14, v21

    .line 910
    .local v14, "effectiveRightMargin":I
    const/4 v15, 0x3

    packed-switch v1, :pswitch_data_3

    .line 1024
    :pswitch_14
    move/from16 v21, v14

    .end local v14    # "effectiveRightMargin":I
    .local v21, "effectiveRightMargin":I
    invoke-direct/range {p0 .. p1}, Lcom/termux/terminal/TerminalEmulator;->unknownSequence(I)V

    .line 1026
    goto/16 :goto_1a

    .line 940
    .end local v21    # "effectiveRightMargin":I
    .restart local v14    # "effectiveRightMargin":I
    :pswitch_15
    if-eq v1, v8, :cond_25

    const/4 v2, 0x1

    goto :goto_b

    :cond_25
    const/4 v2, 0x0

    .line 941
    .local v2, "erase":Z
    :goto_b
    const/16 v5, 0x7b

    if-ne v1, v5, :cond_26

    const/4 v5, 0x1

    goto :goto_c

    :cond_26
    const/4 v5, 0x0

    .line 943
    .local v5, "selective":Z
    :goto_c
    if-eqz v2, :cond_27

    if-eqz v5, :cond_27

    const/4 v8, 0x1

    goto :goto_d

    :cond_27
    const/4 v8, 0x0

    .line 944
    .local v8, "keepVisualAttributes":Z
    :goto_d
    const/4 v12, 0x0

    .line 945
    .local v12, "argIndex":I
    if-eqz v2, :cond_28

    const/16 v4, 0x20

    goto :goto_e

    :cond_28
    add-int/lit8 v15, v12, 0x1

    .end local v12    # "argIndex":I
    .local v15, "argIndex":I
    invoke-direct {v0, v12, v4, v6}, Lcom/termux/terminal/TerminalEmulator;->getArg(IIZ)I

    move-result v4

    move v12, v15

    .line 948
    .end local v15    # "argIndex":I
    .local v4, "fillChar":I
    .restart local v12    # "argIndex":I
    :goto_e
    if-lt v4, v11, :cond_29

    if-le v4, v7, :cond_2a

    :cond_29
    const/16 v7, 0xa0

    if-lt v4, v7, :cond_30

    const/16 v7, 0xff

    if-gt v4, v7, :cond_30

    .line 951
    :cond_2a
    add-int/lit8 v7, v12, 0x1

    .end local v12    # "argIndex":I
    .local v7, "argIndex":I
    invoke-direct {v0, v12, v6, v6}, Lcom/termux/terminal/TerminalEmulator;->getArg(IIZ)I

    move-result v11

    add-int/2addr v11, v10

    add-int/lit8 v12, v13, 0x1

    invoke-static {v11, v12}, Ljava/lang/Math;->min(II)I

    move-result v11

    .line 952
    .local v11, "top":I
    add-int/lit8 v12, v7, 0x1

    .end local v7    # "argIndex":I
    .restart local v12    # "argIndex":I
    invoke-direct {v0, v7, v6, v6}, Lcom/termux/terminal/TerminalEmulator;->getArg(IIZ)I

    move-result v7

    add-int v7, v7, v20

    add-int/lit8 v15, v14, 0x1

    invoke-static {v7, v15}, Ljava/lang/Math;->min(II)I

    move-result v7

    .line 953
    .local v7, "left":I
    add-int/lit8 v15, v12, 0x1

    .end local v12    # "argIndex":I
    .restart local v15    # "argIndex":I
    iget v3, v0, Lcom/termux/terminal/TerminalEmulator;->mRows:I

    invoke-direct {v0, v12, v3, v6}, Lcom/termux/terminal/TerminalEmulator;->getArg(IIZ)I

    move-result v3

    add-int/2addr v3, v10

    invoke-static {v3, v13}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 954
    .local v3, "bottom":I
    iget v12, v0, Lcom/termux/terminal/TerminalEmulator;->mColumns:I

    invoke-direct {v0, v15, v12, v6}, Lcom/termux/terminal/TerminalEmulator;->getArg(IIZ)I

    move-result v6

    add-int v6, v6, v20

    invoke-static {v6, v14}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 955
    .local v6, "right":I
    invoke-direct {v0}, Lcom/termux/terminal/TerminalEmulator;->getStyle()J

    move-result-wide v16

    .line 956
    .local v16, "style":J
    add-int/lit8 v12, v11, -0x1

    .local v12, "row":I
    :goto_f
    if-ge v12, v3, :cond_2f

    .line 957
    add-int/lit8 v18, v7, -0x1

    move/from16 v19, v2

    move/from16 v2, v18

    .local v2, "col":I
    .local v19, "erase":Z
    :goto_10
    if-ge v2, v6, :cond_2e

    .line 958
    if-eqz v5, :cond_2c

    move/from16 v18, v3

    .end local v3    # "bottom":I
    .local v18, "bottom":I
    iget-object v3, v0, Lcom/termux/terminal/TerminalEmulator;->mScreen:Lcom/termux/terminal/TerminalBuffer;

    invoke-virtual {v3, v12, v2}, Lcom/termux/terminal/TerminalBuffer;->getStyleAt(II)J

    move-result-wide v21

    invoke-static/range {v21 .. v22}, Lcom/termux/terminal/TextStyle;->decodeEffect(J)I

    move-result v3

    and-int/lit16 v3, v3, 0x80

    if-nez v3, :cond_2b

    goto :goto_11

    :cond_2b
    move/from16 v22, v2

    move/from16 v24, v4

    move/from16 v23, v12

    goto :goto_13

    .end local v18    # "bottom":I
    .restart local v3    # "bottom":I
    :cond_2c
    move/from16 v18, v3

    .line 959
    .end local v3    # "bottom":I
    .restart local v18    # "bottom":I
    :goto_11
    iget-object v3, v0, Lcom/termux/terminal/TerminalEmulator;->mScreen:Lcom/termux/terminal/TerminalBuffer;

    if-eqz v8, :cond_2d

    move-object/from16 v21, v3

    iget-object v3, v0, Lcom/termux/terminal/TerminalEmulator;->mScreen:Lcom/termux/terminal/TerminalBuffer;

    invoke-virtual {v3, v12, v2}, Lcom/termux/terminal/TerminalBuffer;->getStyleAt(II)J

    move-result-wide v22

    move-wide/from16 v25, v22

    goto :goto_12

    :cond_2d
    move-object/from16 v21, v3

    move-wide/from16 v25, v16

    :goto_12
    move/from16 v22, v2

    move/from16 v24, v4

    move/from16 v23, v12

    .end local v2    # "col":I
    .end local v4    # "fillChar":I
    .end local v12    # "row":I
    .local v22, "col":I
    .local v23, "row":I
    .local v24, "fillChar":I
    invoke-virtual/range {v21 .. v26}, Lcom/termux/terminal/TerminalBuffer;->setChar(IIIJ)V

    .line 957
    :goto_13
    add-int/lit8 v2, v22, 0x1

    move/from16 v3, v18

    move/from16 v12, v23

    move/from16 v4, v24

    .end local v22    # "col":I
    .restart local v2    # "col":I
    goto :goto_10

    .end local v18    # "bottom":I
    .end local v23    # "row":I
    .end local v24    # "fillChar":I
    .restart local v3    # "bottom":I
    .restart local v4    # "fillChar":I
    .restart local v12    # "row":I
    :cond_2e
    move/from16 v22, v2

    move/from16 v18, v3

    move/from16 v24, v4

    move/from16 v23, v12

    .line 956
    .end local v2    # "col":I
    .end local v3    # "bottom":I
    .end local v4    # "fillChar":I
    .end local v12    # "row":I
    .restart local v18    # "bottom":I
    .restart local v23    # "row":I
    .restart local v24    # "fillChar":I
    add-int/lit8 v12, v23, 0x1

    move/from16 v2, v19

    .end local v23    # "row":I
    .restart local v12    # "row":I
    goto :goto_f

    .end local v18    # "bottom":I
    .end local v19    # "erase":Z
    .end local v24    # "fillChar":I
    .local v2, "erase":Z
    .restart local v3    # "bottom":I
    .restart local v4    # "fillChar":I
    :cond_2f
    move/from16 v19, v2

    move/from16 v18, v3

    move/from16 v24, v4

    move/from16 v23, v12

    .line 960
    .end local v2    # "erase":Z
    .end local v3    # "bottom":I
    .end local v4    # "fillChar":I
    .end local v6    # "right":I
    .end local v7    # "left":I
    .end local v11    # "top":I
    .end local v12    # "row":I
    .end local v16    # "style":J
    .restart local v19    # "erase":Z
    .restart local v24    # "fillChar":I
    goto/16 :goto_1a

    .line 948
    .end local v15    # "argIndex":I
    .end local v19    # "erase":Z
    .end local v24    # "fillChar":I
    .restart local v2    # "erase":Z
    .restart local v4    # "fillChar":I
    .local v12, "argIndex":I
    :cond_30
    move/from16 v19, v2

    move/from16 v24, v4

    .end local v2    # "erase":Z
    .end local v4    # "fillChar":I
    .restart local v19    # "erase":Z
    .restart local v24    # "fillChar":I
    goto/16 :goto_1a

    .line 921
    .end local v5    # "selective":Z
    .end local v8    # "keepVisualAttributes":Z
    .end local v12    # "argIndex":I
    .end local v19    # "erase":Z
    .end local v24    # "fillChar":I
    :pswitch_16
    const/4 v2, 0x0

    invoke-direct {v0, v2, v6, v6}, Lcom/termux/terminal/TerminalEmulator;->getArg(IIZ)I

    move-result v3

    sub-int/2addr v3, v6

    add-int/2addr v3, v10

    iget v2, v0, Lcom/termux/terminal/TerminalEmulator;->mRows:I

    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 922
    .local v2, "topSource":I
    invoke-direct {v0, v6, v6, v6}, Lcom/termux/terminal/TerminalEmulator;->getArg(IIZ)I

    move-result v3

    sub-int/2addr v3, v6

    add-int v3, v3, v20

    iget v4, v0, Lcom/termux/terminal/TerminalEmulator;->mColumns:I

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 924
    .local v3, "leftSource":I
    iget v4, v0, Lcom/termux/terminal/TerminalEmulator;->mRows:I

    invoke-direct {v0, v12, v4, v6}, Lcom/termux/terminal/TerminalEmulator;->getArg(IIZ)I

    move-result v4

    add-int/2addr v4, v10

    invoke-static {v4, v2}, Ljava/lang/Math;->max(II)I

    move-result v4

    iget v5, v0, Lcom/termux/terminal/TerminalEmulator;->mRows:I

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 925
    .local v4, "bottomSource":I
    iget v5, v0, Lcom/termux/terminal/TerminalEmulator;->mColumns:I

    invoke-direct {v0, v15, v5, v6}, Lcom/termux/terminal/TerminalEmulator;->getArg(IIZ)I

    move-result v5

    add-int v5, v5, v20

    invoke-static {v5, v3}, Ljava/lang/Math;->max(II)I

    move-result v5

    iget v7, v0, Lcom/termux/terminal/TerminalEmulator;->mColumns:I

    invoke-static {v5, v7}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 927
    .local v5, "rightSource":I
    const/4 v7, 0x5

    invoke-direct {v0, v7, v6, v6}, Lcom/termux/terminal/TerminalEmulator;->getArg(IIZ)I

    move-result v7

    sub-int/2addr v7, v6

    add-int/2addr v7, v10

    iget v8, v0, Lcom/termux/terminal/TerminalEmulator;->mRows:I

    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v33

    .line 928
    .local v33, "destionationTop":I
    const/4 v7, 0x6

    invoke-direct {v0, v7, v6, v6}, Lcom/termux/terminal/TerminalEmulator;->getArg(IIZ)I

    move-result v7

    sub-int/2addr v7, v6

    add-int v7, v7, v20

    iget v6, v0, Lcom/termux/terminal/TerminalEmulator;->mColumns:I

    invoke-static {v7, v6}, Ljava/lang/Math;->min(II)I

    move-result v32

    .line 930
    .local v32, "destinationLeft":I
    iget v6, v0, Lcom/termux/terminal/TerminalEmulator;->mRows:I

    sub-int v6, v6, v33

    sub-int v7, v4, v2

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v31

    .line 931
    .local v31, "heightToCopy":I
    iget v6, v0, Lcom/termux/terminal/TerminalEmulator;->mColumns:I

    sub-int v6, v6, v32

    sub-int v7, v5, v3

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v30

    .line 932
    .local v30, "widthToCopy":I
    iget-object v6, v0, Lcom/termux/terminal/TerminalEmulator;->mScreen:Lcom/termux/terminal/TerminalBuffer;

    move/from16 v29, v2

    move/from16 v28, v3

    move-object/from16 v27, v6

    .end local v2    # "topSource":I
    .end local v3    # "leftSource":I
    .local v28, "leftSource":I
    .local v29, "topSource":I
    invoke-virtual/range {v27 .. v33}, Lcom/termux/terminal/TerminalBuffer;->blockCopy(IIIIII)V

    .line 933
    goto/16 :goto_1a

    .line 966
    .end local v4    # "bottomSource":I
    .end local v5    # "rightSource":I
    .end local v28    # "leftSource":I
    .end local v29    # "topSource":I
    .end local v30    # "widthToCopy":I
    .end local v31    # "heightToCopy":I
    .end local v32    # "destinationLeft":I
    .end local v33    # "destionationTop":I
    :pswitch_17
    const/16 v3, 0x74

    if-ne v1, v3, :cond_31

    const/16 v18, 0x1

    goto :goto_14

    :cond_31
    const/16 v18, 0x0

    .line 968
    .local v18, "reverse":Z
    :goto_14
    const/4 v3, 0x0

    invoke-direct {v0, v3, v6, v6}, Lcom/termux/terminal/TerminalEmulator;->getArg(IIZ)I

    move-result v4

    sub-int/2addr v4, v6

    invoke-static {v4, v13}, Ljava/lang/Math;->min(II)I

    move-result v3

    add-int v22, v3, v10

    .line 969
    .local v22, "top":I
    invoke-direct {v0, v6, v6, v6}, Lcom/termux/terminal/TerminalEmulator;->getArg(IIZ)I

    move-result v3

    sub-int/2addr v3, v6

    invoke-static {v3, v14}, Ljava/lang/Math;->min(II)I

    move-result v3

    add-int v23, v3, v20

    .line 970
    .local v23, "left":I
    iget v3, v0, Lcom/termux/terminal/TerminalEmulator;->mRows:I

    invoke-direct {v0, v12, v3, v6}, Lcom/termux/terminal/TerminalEmulator;->getArg(IIZ)I

    move-result v3

    add-int/2addr v3, v6

    add-int/lit8 v4, v13, -0x1

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    add-int v24, v3, v10

    .line 971
    .local v24, "bottom":I
    iget v3, v0, Lcom/termux/terminal/TerminalEmulator;->mColumns:I

    invoke-direct {v0, v15, v3, v6}, Lcom/termux/terminal/TerminalEmulator;->getArg(IIZ)I

    move-result v3

    add-int/2addr v3, v6

    add-int/lit8 v4, v14, -0x1

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    add-int v25, v3, v20

    .line 972
    .local v25, "right":I
    iget v3, v0, Lcom/termux/terminal/TerminalEmulator;->mArgIndex:I

    if-lt v3, v2, :cond_36

    .line 973
    iget v2, v0, Lcom/termux/terminal/TerminalEmulator;->mArgIndex:I

    iget-object v3, v0, Lcom/termux/terminal/TerminalEmulator;->mArgs:[I

    array-length v3, v3

    if-lt v2, v3, :cond_32

    iget-object v2, v0, Lcom/termux/terminal/TerminalEmulator;->mArgs:[I

    array-length v2, v2

    sub-int/2addr v2, v6

    iput v2, v0, Lcom/termux/terminal/TerminalEmulator;->mArgIndex:I

    .line 974
    :cond_32
    const/4 v2, 0x4

    .local v2, "i":I
    :goto_15
    iget v3, v0, Lcom/termux/terminal/TerminalEmulator;->mArgIndex:I

    if-gt v2, v3, :cond_35

    .line 975
    const/4 v3, 0x0

    .line 976
    .local v3, "bits":I
    const/4 v4, 0x1

    .line 977
    .local v4, "setOrClear":Z
    const/4 v6, 0x0

    invoke-direct {v0, v2, v6, v6}, Lcom/termux/terminal/TerminalEmulator;->getArg(IIZ)I

    move-result v7

    sparse-switch v7, :sswitch_data_1

    move/from16 v16, v3

    move/from16 v17, v4

    goto :goto_16

    .line 1008
    :sswitch_a
    const/16 v3, 0x10

    .line 1009
    const/4 v4, 0x0

    move/from16 v16, v3

    move/from16 v17, v4

    goto :goto_16

    .line 1004
    :sswitch_b
    const/16 v3, 0x8

    .line 1005
    const/4 v4, 0x0

    .line 1006
    move/from16 v16, v3

    move/from16 v17, v4

    goto :goto_16

    .line 1000
    :sswitch_c
    const/4 v3, 0x4

    .line 1001
    const/4 v4, 0x0

    .line 1002
    move/from16 v16, v3

    move/from16 v17, v4

    goto :goto_16

    .line 996
    :sswitch_d
    const/4 v3, 0x1

    .line 997
    const/4 v4, 0x0

    .line 998
    move/from16 v16, v3

    move/from16 v17, v4

    goto :goto_16

    .line 993
    :sswitch_e
    const/16 v3, 0x10

    .line 994
    move/from16 v16, v3

    move/from16 v17, v4

    goto :goto_16

    .line 990
    :sswitch_f
    const/16 v3, 0x8

    .line 991
    move/from16 v16, v3

    move/from16 v17, v4

    goto :goto_16

    .line 987
    :sswitch_10
    const/4 v3, 0x4

    .line 988
    move/from16 v16, v3

    move/from16 v17, v4

    goto :goto_16

    .line 984
    :sswitch_11
    const/4 v3, 0x1

    .line 985
    move/from16 v16, v3

    move/from16 v17, v4

    goto :goto_16

    .line 979
    :sswitch_12
    const/16 v3, 0x1d

    .line 981
    if-nez v18, :cond_33

    const/4 v4, 0x0

    :cond_33
    move/from16 v16, v3

    move/from16 v17, v4

    .line 1012
    .end local v3    # "bits":I
    .end local v4    # "setOrClear":Z
    .local v16, "bits":I
    .local v17, "setOrClear":Z
    :goto_16
    if-eqz v18, :cond_34

    if-nez v17, :cond_34

    move/from16 v21, v14

    goto :goto_17

    .line 1015
    :cond_34
    iget-object v15, v0, Lcom/termux/terminal/TerminalEmulator;->mScreen:Lcom/termux/terminal/TerminalBuffer;

    invoke-direct {v0, v5}, Lcom/termux/terminal/TerminalEmulator;->isDecsetInternalBitSet(I)Z

    move-result v19

    move/from16 v21, v14

    .end local v14    # "effectiveRightMargin":I
    .restart local v21    # "effectiveRightMargin":I
    invoke-virtual/range {v15 .. v25}, Lcom/termux/terminal/TerminalBuffer;->setOrClearEffect(IZZZIIIIII)V

    .line 974
    .end local v16    # "bits":I
    .end local v17    # "setOrClear":Z
    :goto_17
    add-int/lit8 v2, v2, 0x1

    move/from16 v14, v21

    goto :goto_15

    .end local v21    # "effectiveRightMargin":I
    .restart local v14    # "effectiveRightMargin":I
    :cond_35
    move/from16 v21, v14

    .end local v2    # "i":I
    .end local v14    # "effectiveRightMargin":I
    .restart local v21    # "effectiveRightMargin":I
    goto :goto_1a

    .line 972
    .end local v21    # "effectiveRightMargin":I
    .restart local v14    # "effectiveRightMargin":I
    :cond_36
    move/from16 v21, v14

    .end local v14    # "effectiveRightMargin":I
    .restart local v21    # "effectiveRightMargin":I
    goto :goto_1a

    .line 899
    .end local v9    # "originMode":Z
    .end local v10    # "effectiveTopMargin":I
    .end local v13    # "effectiveBottomMargin":I
    .end local v18    # "reverse":Z
    .end local v20    # "effectiveLeftMargin":I
    .end local v21    # "effectiveRightMargin":I
    .end local v22    # "top":I
    .end local v23    # "left":I
    .end local v24    # "bottom":I
    .end local v25    # "right":I
    :pswitch_18
    invoke-direct/range {p0 .. p1}, Lcom/termux/terminal/TerminalEmulator;->doCsiQuestionMark(I)V

    .line 900
    goto :goto_1a

    .line 885
    :pswitch_19
    invoke-direct/range {p0 .. p1}, Lcom/termux/terminal/TerminalEmulator;->doCsi(I)V

    .line 886
    goto :goto_1a

    .line 882
    :pswitch_1a
    if-ne v1, v10, :cond_37

    goto :goto_18

    :cond_37
    const/4 v6, 0x0

    :goto_18
    iput-boolean v6, v0, Lcom/termux/terminal/TerminalEmulator;->mUseLineDrawingG1:Z

    .line 883
    goto :goto_1a

    .line 879
    :pswitch_1b
    if-ne v1, v10, :cond_38

    goto :goto_19

    :cond_38
    const/4 v6, 0x0

    :goto_19
    iput-boolean v6, v0, Lcom/termux/terminal/TerminalEmulator;->mUseLineDrawingG0:Z

    .line 880
    goto :goto_1a

    .line 876
    :pswitch_1c
    invoke-direct/range {p0 .. p1}, Lcom/termux/terminal/TerminalEmulator;->doEscPound(I)V

    .line 877
    goto :goto_1a

    .line 873
    :pswitch_1d
    invoke-direct/range {p0 .. p1}, Lcom/termux/terminal/TerminalEmulator;->doEsc(I)V

    .line 874
    goto :goto_1a

    .line 870
    :pswitch_1e
    if-lt v1, v11, :cond_39

    invoke-direct/range {p0 .. p1}, Lcom/termux/terminal/TerminalEmulator;->emitCodePoint(I)V

    .line 1134
    :cond_39
    :goto_1a
    iget-boolean v2, v0, Lcom/termux/terminal/TerminalEmulator;->mContinueSequence:Z

    if-nez v2, :cond_3a

    const/4 v2, 0x0

    iput v2, v0, Lcom/termux/terminal/TerminalEmulator;->mEscapeState:I

    .line 1137
    :cond_3a
    :goto_1b
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_9
        0x7 -> :sswitch_8
        0x8 -> :sswitch_7
        0x9 -> :sswitch_6
        0xa -> :sswitch_5
        0xb -> :sswitch_5
        0xc -> :sswitch_5
        0xd -> :sswitch_4
        0xe -> :sswitch_3
        0xf -> :sswitch_2
        0x18 -> :sswitch_1
        0x1a -> :sswitch_1
        0x1b -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_0
        :pswitch_19
        :pswitch_18
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_0
        :pswitch_0
        :pswitch_1
        :pswitch_1
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x71
        :pswitch_9
        :pswitch_7
        :pswitch_7
        :pswitch_8
        :pswitch_8
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x0
        :pswitch_c
        :pswitch_c
        :pswitch_c
        :pswitch_b
        :pswitch_b
        :pswitch_a
        :pswitch_a
    .end packed-switch

    :pswitch_data_3
    .packed-switch 0x72
        :pswitch_17
        :pswitch_14
        :pswitch_17
        :pswitch_14
        :pswitch_16
        :pswitch_14
        :pswitch_15
        :pswitch_14
        :pswitch_15
        :pswitch_15
    .end packed-switch

    :sswitch_data_1
    .sparse-switch
        0x0 -> :sswitch_12
        0x1 -> :sswitch_11
        0x4 -> :sswitch_10
        0x5 -> :sswitch_f
        0x7 -> :sswitch_e
        0x16 -> :sswitch_d
        0x18 -> :sswitch_c
        0x19 -> :sswitch_b
        0x1b -> :sswitch_a
    .end sparse-switch
.end method

.method public reset()V
    .locals 6

    .line 3487
    invoke-virtual {p0}, Lcom/termux/terminal/TerminalEmulator;->setCursorStyle()V

    .line 3488
    const/4 v0, 0x0

    iput v0, p0, Lcom/termux/terminal/TerminalEmulator;->mArgIndex:I

    .line 3489
    iput-boolean v0, p0, Lcom/termux/terminal/TerminalEmulator;->mContinueSequence:Z

    .line 3490
    iput v0, p0, Lcom/termux/terminal/TerminalEmulator;->mEscapeState:I

    .line 3491
    iput-boolean v0, p0, Lcom/termux/terminal/TerminalEmulator;->mInsertMode:Z

    .line 3492
    iput v0, p0, Lcom/termux/terminal/TerminalEmulator;->mLeftMargin:I

    iput v0, p0, Lcom/termux/terminal/TerminalEmulator;->mTopMargin:I

    .line 3493
    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mRows:I

    iput v1, p0, Lcom/termux/terminal/TerminalEmulator;->mBottomMargin:I

    .line 3494
    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mColumns:I

    iput v1, p0, Lcom/termux/terminal/TerminalEmulator;->mRightMargin:I

    .line 3495
    iput-boolean v0, p0, Lcom/termux/terminal/TerminalEmulator;->mAboutToAutoWrap:Z

    .line 3496
    iget-object v1, p0, Lcom/termux/terminal/TerminalEmulator;->mSavedStateMain:Lcom/termux/terminal/TerminalEmulator$SavedScreenState;

    iget-object v2, p0, Lcom/termux/terminal/TerminalEmulator;->mSavedStateAlt:Lcom/termux/terminal/TerminalEmulator$SavedScreenState;

    const/16 v3, 0x100

    iput v3, v2, Lcom/termux/terminal/TerminalEmulator$SavedScreenState;->mSavedForeColor:I

    iput v3, v1, Lcom/termux/terminal/TerminalEmulator$SavedScreenState;->mSavedForeColor:I

    iput v3, p0, Lcom/termux/terminal/TerminalEmulator;->mForeColor:I

    .line 3497
    iget-object v1, p0, Lcom/termux/terminal/TerminalEmulator;->mSavedStateMain:Lcom/termux/terminal/TerminalEmulator$SavedScreenState;

    iget-object v2, p0, Lcom/termux/terminal/TerminalEmulator;->mSavedStateAlt:Lcom/termux/terminal/TerminalEmulator$SavedScreenState;

    const/16 v3, 0x101

    iput v3, v2, Lcom/termux/terminal/TerminalEmulator$SavedScreenState;->mSavedBackColor:I

    iput v3, v1, Lcom/termux/terminal/TerminalEmulator$SavedScreenState;->mSavedBackColor:I

    iput v3, p0, Lcom/termux/terminal/TerminalEmulator;->mBackColor:I

    .line 3498
    invoke-direct {p0}, Lcom/termux/terminal/TerminalEmulator;->setDefaultTabStops()V

    .line 3500
    iput-boolean v0, p0, Lcom/termux/terminal/TerminalEmulator;->mUseLineDrawingG1:Z

    iput-boolean v0, p0, Lcom/termux/terminal/TerminalEmulator;->mUseLineDrawingG0:Z

    .line 3501
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/termux/terminal/TerminalEmulator;->mUseLineDrawingUsesG0:Z

    .line 3503
    iget-object v2, p0, Lcom/termux/terminal/TerminalEmulator;->mSavedStateMain:Lcom/termux/terminal/TerminalEmulator$SavedScreenState;

    iget-object v3, p0, Lcom/termux/terminal/TerminalEmulator;->mSavedStateMain:Lcom/termux/terminal/TerminalEmulator$SavedScreenState;

    iget-object v4, p0, Lcom/termux/terminal/TerminalEmulator;->mSavedStateMain:Lcom/termux/terminal/TerminalEmulator$SavedScreenState;

    iget-object v5, p0, Lcom/termux/terminal/TerminalEmulator;->mSavedStateMain:Lcom/termux/terminal/TerminalEmulator$SavedScreenState;

    iput v0, v5, Lcom/termux/terminal/TerminalEmulator$SavedScreenState;->mSavedDecFlags:I

    iput v0, v4, Lcom/termux/terminal/TerminalEmulator$SavedScreenState;->mSavedEffect:I

    iput v0, v3, Lcom/termux/terminal/TerminalEmulator$SavedScreenState;->mSavedCursorCol:I

    iput v0, v2, Lcom/termux/terminal/TerminalEmulator$SavedScreenState;->mSavedCursorRow:I

    .line 3504
    iget-object v2, p0, Lcom/termux/terminal/TerminalEmulator;->mSavedStateAlt:Lcom/termux/terminal/TerminalEmulator$SavedScreenState;

    iget-object v3, p0, Lcom/termux/terminal/TerminalEmulator;->mSavedStateAlt:Lcom/termux/terminal/TerminalEmulator$SavedScreenState;

    iget-object v4, p0, Lcom/termux/terminal/TerminalEmulator;->mSavedStateAlt:Lcom/termux/terminal/TerminalEmulator$SavedScreenState;

    iget-object v5, p0, Lcom/termux/terminal/TerminalEmulator;->mSavedStateAlt:Lcom/termux/terminal/TerminalEmulator$SavedScreenState;

    iput v0, v5, Lcom/termux/terminal/TerminalEmulator$SavedScreenState;->mSavedDecFlags:I

    iput v0, v4, Lcom/termux/terminal/TerminalEmulator$SavedScreenState;->mSavedEffect:I

    iput v0, v3, Lcom/termux/terminal/TerminalEmulator$SavedScreenState;->mSavedCursorCol:I

    iput v0, v2, Lcom/termux/terminal/TerminalEmulator$SavedScreenState;->mSavedCursorRow:I

    .line 3505
    iput v0, p0, Lcom/termux/terminal/TerminalEmulator;->mCurrentDecSetFlags:I

    .line 3507
    const/16 v2, 0x8

    invoke-direct {p0, v2, v1}, Lcom/termux/terminal/TerminalEmulator;->setDecsetinternalBit(IZ)V

    .line 3508
    const/16 v2, 0x10

    invoke-direct {p0, v2, v1}, Lcom/termux/terminal/TerminalEmulator;->setDecsetinternalBit(IZ)V

    .line 3509
    iget-object v1, p0, Lcom/termux/terminal/TerminalEmulator;->mSavedStateMain:Lcom/termux/terminal/TerminalEmulator$SavedScreenState;

    iget-object v2, p0, Lcom/termux/terminal/TerminalEmulator;->mSavedStateAlt:Lcom/termux/terminal/TerminalEmulator$SavedScreenState;

    iget v3, p0, Lcom/termux/terminal/TerminalEmulator;->mCurrentDecSetFlags:I

    iput v3, v2, Lcom/termux/terminal/TerminalEmulator$SavedScreenState;->mSavedDecFlags:I

    iput v3, v1, Lcom/termux/terminal/TerminalEmulator$SavedScreenState;->mSavedDecFlags:I

    iput v3, p0, Lcom/termux/terminal/TerminalEmulator;->mSavedDecSetFlags:I

    .line 3512
    iput-byte v0, p0, Lcom/termux/terminal/TerminalEmulator;->mUtf8ToFollow:B

    iput-byte v0, p0, Lcom/termux/terminal/TerminalEmulator;->mUtf8Index:B

    .line 3514
    iget-object v0, p0, Lcom/termux/terminal/TerminalEmulator;->mColors:Lcom/termux/terminal/TerminalColors;

    invoke-virtual {v0}, Lcom/termux/terminal/TerminalColors;->reset()V

    .line 3515
    iget-object v0, p0, Lcom/termux/terminal/TerminalEmulator;->mSession:Lcom/termux/terminal/TerminalOutput;

    invoke-virtual {v0}, Lcom/termux/terminal/TerminalOutput;->onColorsChanged()V

    .line 3517
    invoke-direct {p0}, Lcom/termux/terminal/TerminalEmulator;->clearTerminalControlArgs()V

    .line 3518
    invoke-virtual {p0}, Lcom/termux/terminal/TerminalEmulator;->clearOscTypeVariables()V

    .line 3519
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/termux/terminal/TerminalEmulator;->mITermImage:Lcom/termux/terminal/ITermImage;

    .line 3520
    return-void
.end method

.method public resize(IIII)V
    .locals 5
    .param p1, "columns"    # I
    .param p2, "rows"    # I
    .param p3, "cellWidthPixels"    # I
    .param p4, "cellHeightPixels"    # I

    .line 575
    iput p3, p0, Lcom/termux/terminal/TerminalEmulator;->mCellWidthPixels:I

    .line 576
    iput p4, p0, Lcom/termux/terminal/TerminalEmulator;->mCellHeightPixels:I

    .line 578
    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mRows:I

    if-ne v0, p2, :cond_0

    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mColumns:I

    if-ne v0, p1, :cond_0

    .line 579
    return-void

    .line 580
    :cond_0
    const/4 v0, 0x2

    if-lt p1, v0, :cond_3

    if-lt p2, v0, :cond_3

    .line 584
    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mRows:I

    const/4 v1, 0x0

    if-eq v0, p2, :cond_1

    .line 585
    iput p2, p0, Lcom/termux/terminal/TerminalEmulator;->mRows:I

    .line 586
    iput v1, p0, Lcom/termux/terminal/TerminalEmulator;->mTopMargin:I

    .line 587
    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mRows:I

    iput v0, p0, Lcom/termux/terminal/TerminalEmulator;->mBottomMargin:I

    .line 589
    :cond_1
    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mColumns:I

    if-eq v0, p1, :cond_2

    .line 590
    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mColumns:I

    .line 591
    .local v0, "oldColumns":I
    iput p1, p0, Lcom/termux/terminal/TerminalEmulator;->mColumns:I

    .line 592
    iget-object v2, p0, Lcom/termux/terminal/TerminalEmulator;->mTabStop:[Z

    .line 593
    .local v2, "oldTabStop":[Z
    iget v3, p0, Lcom/termux/terminal/TerminalEmulator;->mColumns:I

    new-array v3, v3, [Z

    iput-object v3, p0, Lcom/termux/terminal/TerminalEmulator;->mTabStop:[Z

    .line 594
    invoke-direct {p0}, Lcom/termux/terminal/TerminalEmulator;->setDefaultTabStops()V

    .line 595
    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 596
    .local v3, "toTransfer":I
    iget-object v4, p0, Lcom/termux/terminal/TerminalEmulator;->mTabStop:[Z

    invoke-static {v2, v1, v4, v1, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 597
    iput v1, p0, Lcom/termux/terminal/TerminalEmulator;->mLeftMargin:I

    .line 598
    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mColumns:I

    iput v1, p0, Lcom/termux/terminal/TerminalEmulator;->mRightMargin:I

    .line 601
    .end local v0    # "oldColumns":I
    .end local v2    # "oldTabStop":[Z
    .end local v3    # "toTransfer":I
    :cond_2
    invoke-direct {p0}, Lcom/termux/terminal/TerminalEmulator;->resizeScreen()V

    .line 602
    return-void

    .line 581
    :cond_3
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "rows="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", columns="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public sendMouseEvent(IIIZ)V
    .locals 11
    .param p1, "mouseButton"    # I
    .param p2, "column"    # I
    .param p3, "row"    # I
    .param p4, "pressed"    # Z

    .line 554
    const/4 v0, 0x1

    if-ge p2, v0, :cond_0

    const/4 p2, 0x1

    .line 555
    :cond_0
    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mColumns:I

    if-le p2, v1, :cond_1

    iget p2, p0, Lcom/termux/terminal/TerminalEmulator;->mColumns:I

    .line 556
    :cond_1
    if-ge p3, v0, :cond_2

    const/4 p3, 0x1

    .line 557
    :cond_2
    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mRows:I

    if-le p3, v1, :cond_3

    iget p3, p0, Lcom/termux/terminal/TerminalEmulator;->mRows:I

    .line 559
    :cond_3
    const/16 v1, 0x20

    if-ne p1, v1, :cond_4

    const/16 v1, 0x80

    invoke-direct {p0, v1}, Lcom/termux/terminal/TerminalEmulator;->isDecsetInternalBitSet(I)Z

    move-result v1

    if-nez v1, :cond_4

    goto/16 :goto_4

    .line 561
    :cond_4
    const/16 v1, 0x200

    invoke-direct {p0, v1}, Lcom/termux/terminal/TerminalEmulator;->isDecsetInternalBitSet(I)Z

    move-result v1

    const/4 v2, 0x2

    const/16 v3, 0x4d

    const/4 v4, 0x3

    const/4 v5, 0x0

    if-eqz v1, :cond_6

    .line 562
    iget-object v1, p0, Lcom/termux/terminal/TerminalEmulator;->mSession:Lcom/termux/terminal/TerminalOutput;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u001b[<%d;%d;%d"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    if-eqz p4, :cond_5

    goto :goto_0

    :cond_5
    const/16 v3, 0x6d

    :goto_0
    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v6, v4, v5

    aput-object v7, v4, v0

    aput-object v8, v4, v2

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/termux/terminal/TerminalOutput;->write(Ljava/lang/String;)V

    goto :goto_4

    .line 564
    :cond_6
    if-eqz p4, :cond_7

    move v1, p1

    goto :goto_1

    :cond_7
    const/4 v1, 0x3

    :goto_1
    move p1, v1

    .line 566
    const/16 v1, 0xdf

    if-gt p2, v1, :cond_9

    if-le p3, v1, :cond_8

    goto :goto_2

    :cond_8
    const/4 v1, 0x0

    goto :goto_3

    :cond_9
    :goto_2
    const/4 v1, 0x1

    .line 567
    .local v1, "out_of_bounds":Z
    :goto_3
    if-nez v1, :cond_a

    .line 568
    add-int/lit8 v6, p1, 0x20

    int-to-byte v6, v6

    add-int/lit8 v7, p2, 0x20

    int-to-byte v7, v7

    add-int/lit8 v8, p3, 0x20

    int-to-byte v8, v8

    const/4 v9, 0x6

    new-array v9, v9, [B

    const/16 v10, 0x1b

    aput-byte v10, v9, v5

    const/16 v10, 0x5b

    aput-byte v10, v9, v0

    aput-byte v3, v9, v2

    aput-byte v6, v9, v4

    const/4 v0, 0x4

    aput-byte v7, v9, v0

    const/4 v0, 0x5

    aput-byte v8, v9, v0

    .line 569
    .local v9, "data":[B
    iget-object v0, p0, Lcom/termux/terminal/TerminalEmulator;->mSession:Lcom/termux/terminal/TerminalOutput;

    array-length v2, v9

    invoke-virtual {v0, v9, v5, v2}, Lcom/termux/terminal/TerminalOutput;->write([BII)V

    .line 572
    .end local v1    # "out_of_bounds":Z
    .end local v9    # "data":[B
    :cond_a
    :goto_4
    return-void
.end method

.method public setCursorBlinkState(Z)V
    .locals 0
    .param p1, "cursorBlinkState"    # Z

    .line 659
    iput-boolean p1, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorBlinkState:Z

    .line 660
    return-void
.end method

.method public setCursorBlinkingEnabled(Z)V
    .locals 0
    .param p1, "cursorBlinkingEnabled"    # Z

    .line 655
    iput-boolean p1, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorBlinkingEnabled:Z

    .line 656
    return-void
.end method

.method public setCursorStyle()V
    .locals 2

    .line 627
    const/4 v0, 0x0

    .line 629
    .local v0, "cursorStyle":Ljava/lang/Integer;
    iget-object v1, p0, Lcom/termux/terminal/TerminalEmulator;->mClient:Lcom/termux/terminal/TerminalSessionClient;

    if-eqz v1, :cond_0

    .line 630
    iget-object v1, p0, Lcom/termux/terminal/TerminalEmulator;->mClient:Lcom/termux/terminal/TerminalSessionClient;

    invoke-interface {v1}, Lcom/termux/terminal/TerminalSessionClient;->getTerminalCursorStyle()Ljava/lang/Integer;

    move-result-object v0

    .line 632
    :cond_0
    if-eqz v0, :cond_2

    sget-object v1, Lcom/termux/terminal/TerminalEmulator;->TERMINAL_CURSOR_STYLES_LIST:[Ljava/lang/Integer;

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    .line 635
    :cond_1
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorStyle:I

    goto :goto_1

    .line 633
    :cond_2
    :goto_0
    const/4 v1, 0x0

    iput v1, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorStyle:I

    .line 636
    :goto_1
    return-void
.end method

.method setOscTypeVariables()V
    .locals 6

    .line 2680
    iget v0, p0, Lcom/termux/terminal/TerminalEmulator;->mOscType:I

    if-ltz v0, :cond_0

    return-void

    .line 2681
    :cond_0
    iget-object v0, p0, Lcom/termux/terminal/TerminalEmulator;->mTerminalControlArgs:Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-gez v0, :cond_1

    return-void

    .line 2683
    :cond_1
    const/4 v0, -0x1

    .line 2684
    .local v0, "value":I
    iget-object v1, p0, Lcom/termux/terminal/TerminalEmulator;->mTerminalControlArgs:Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    .line 2687
    .local v1, "argsLength":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-ge v2, v1, :cond_5

    .line 2688
    iget-object v3, p0, Lcom/termux/terminal/TerminalEmulator;->mTerminalControlArgs:Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v3

    .line 2689
    .local v3, "b":C
    const/16 v4, 0x3b

    if-ne v3, v4, :cond_2

    .line 2690
    iput v0, p0, Lcom/termux/terminal/TerminalEmulator;->mOscType:I

    .line 2691
    goto :goto_2

    .line 2692
    :cond_2
    const/16 v4, 0x30

    if-lt v3, v4, :cond_4

    const/16 v4, 0x39

    if-gt v3, v4, :cond_4

    .line 2693
    if-gez v0, :cond_3

    const/4 v4, 0x0

    goto :goto_1

    :cond_3
    mul-int/lit8 v4, v0, 0xa

    :goto_1
    add-int/lit8 v5, v3, -0x30

    add-int v0, v4, v5

    .line 2687
    .end local v3    # "b":C
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 2695
    .restart local v3    # "b":C
    :cond_4
    const/4 v4, -0x2

    iput v4, p0, Lcom/termux/terminal/TerminalEmulator;->mOscType:I

    .line 2696
    return-void

    .line 2700
    .end local v2    # "i":I
    .end local v3    # "b":C
    :cond_5
    :goto_2
    iget v2, p0, Lcom/termux/terminal/TerminalEmulator;->mOscType:I

    if-ltz v2, :cond_7

    .line 2701
    const/4 v2, 0x0

    .line 2702
    .local v2, "terminalControlArgsCapacity":Ljava/lang/Integer;
    const/4 v3, 0x0

    .line 2703
    .local v3, "terminalControlArgsMaxLength":Ljava/lang/Integer;
    iget v4, p0, Lcom/termux/terminal/TerminalEmulator;->mOscType:I

    sparse-switch v4, :sswitch_data_0

    goto :goto_3

    .line 2713
    :sswitch_0
    const/4 v4, 0x1

    iput-boolean v4, p0, Lcom/termux/terminal/TerminalEmulator;->mIsFastPathOsc:Z

    .line 2714
    iput-boolean v4, p0, Lcom/termux/terminal/TerminalEmulator;->mIgnoreCrLfForOsc:Z

    .line 2720
    const/16 v4, 0x100

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 2721
    sget v4, Lcom/termux/terminal/TerminalBitmap;->MAX_BITMAP_SIZE:I

    add-int/lit16 v4, v4, 0x96

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    goto :goto_3

    .line 2709
    :sswitch_1
    const v4, 0x1900a

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 2711
    nop

    .line 2726
    :goto_3
    if-eqz v2, :cond_6

    .line 2727
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-direct {p0, v4}, Lcom/termux/terminal/TerminalEmulator;->ensureTerminalControlArgsCapacity(I)V

    .line 2730
    :cond_6
    if-eqz v3, :cond_7

    .line 2731
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-direct {p0, v4}, Lcom/termux/terminal/TerminalEmulator;->setTerminalControlArgsMaxLength(I)V

    .line 2734
    .end local v2    # "terminalControlArgsCapacity":Ljava/lang/Integer;
    .end local v3    # "terminalControlArgsMaxLength":Ljava/lang/Integer;
    :cond_7
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x34 -> :sswitch_1
        0x539 -> :sswitch_0
    .end sparse-switch
.end method

.method public setTopRow(I)V
    .locals 0
    .param p1, "topRow"    # I

    .line 3481
    iput p1, p0, Lcom/termux/terminal/TerminalEmulator;->mTopRow:I

    .line 3482
    return-void
.end method

.method public shouldCursorBeVisible()Z
    .locals 1

    .line 648
    invoke-virtual {p0}, Lcom/termux/terminal/TerminalEmulator;->isCursorEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 649
    const/4 v0, 0x0

    return v0

    .line 651
    :cond_0
    iget-boolean v0, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorBlinkingEnabled:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/termux/terminal/TerminalEmulator;->mCursorBlinkState:Z

    goto :goto_0

    :cond_1
    const/4 v0, 0x1

    :goto_0
    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 3565
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "TerminalEmulator[size="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/termux/terminal/TerminalEmulator;->mScreen:Lcom/termux/terminal/TerminalBuffer;

    iget v1, v1, Lcom/termux/terminal/TerminalBuffer;->mColumns:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/termux/terminal/TerminalEmulator;->mScreen:Lcom/termux/terminal/TerminalBuffer;

    iget v1, v1, Lcom/termux/terminal/TerminalBuffer;->mScreenRows:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", margins={"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mTopMargin:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/termux/terminal/TerminalEmulator;->mRightMargin:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/termux/terminal/TerminalEmulator;->mBottomMargin:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/termux/terminal/TerminalEmulator;->mLeftMargin:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "}]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public toggleAutoScrollDisabled()V
    .locals 1

    .line 3471
    iget-boolean v0, p0, Lcom/termux/terminal/TerminalEmulator;->mAutoScrollDisabled:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/termux/terminal/TerminalEmulator;->mAutoScrollDisabled:Z

    .line 3472
    return-void
.end method

.method public updateTerminalSessionClient(Lcom/termux/terminal/TerminalSessionClient;)V
    .locals 1
    .param p1, "client"    # Lcom/termux/terminal/TerminalSessionClient;

    .line 510
    iput-object p1, p0, Lcom/termux/terminal/TerminalEmulator;->mClient:Lcom/termux/terminal/TerminalSessionClient;

    .line 511
    invoke-virtual {p0}, Lcom/termux/terminal/TerminalEmulator;->setCursorStyle()V

    .line 512
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/termux/terminal/TerminalEmulator;->setCursorBlinkState(Z)V

    .line 513
    return-void
.end method
