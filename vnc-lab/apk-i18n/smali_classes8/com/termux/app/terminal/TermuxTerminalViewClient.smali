.class public Lcom/termux/app/terminal/TermuxTerminalViewClient;
.super Lcom/termux/shared/termux/terminal/TermuxTerminalViewClientBase;
.source "TermuxTerminalViewClient.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "TermuxTerminalViewClient"


# instance fields
.field final mActivity:Lcom/termux/app/TermuxActivity;

.field private mSessionShortcuts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/termux/app/terminal/io/KeyboardShortcut;",
            ">;"
        }
    .end annotation
.end field

.field private mShowSoftKeyboardIgnoreOnce:Z

.field private mShowSoftKeyboardRunnable:Ljava/lang/Runnable;

.field private mShowSoftKeyboardWithDelayOnce:Z

.field private mTerminalCursorBlinkerStateAlreadySet:Z

.field final mTermuxTerminalSessionActivityClient:Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;

.field mVirtualControlKeyDown:Z

.field mVirtualFnKeyDown:Z


# direct methods
.method public constructor <init>(Lcom/termux/app/TermuxActivity;Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;)V
    .locals 0
    .param p1, "activity"    # Lcom/termux/app/TermuxActivity;
    .param p2, "termuxTerminalSessionActivityClient"    # Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;

    .line 76
    invoke-direct {p0}, Lcom/termux/shared/termux/terminal/TermuxTerminalViewClientBase;-><init>()V

    .line 77
    iput-object p1, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    .line 78
    iput-object p2, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mTermuxTerminalSessionActivityClient:Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;

    .line 79
    return-void
.end method

.method static synthetic access$000(Lcom/termux/app/terminal/TermuxTerminalViewClient;)Z
    .locals 1
    .param p0, "x0"    # Lcom/termux/app/terminal/TermuxTerminalViewClient;

    .line 56
    iget-boolean v0, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mShowSoftKeyboardIgnoreOnce:Z

    return v0
.end method

.method static synthetic access$002(Lcom/termux/app/terminal/TermuxTerminalViewClient;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/termux/app/terminal/TermuxTerminalViewClient;
    .param p1, "x1"    # Z

    .line 56
    iput-boolean p1, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mShowSoftKeyboardIgnoreOnce:Z

    return p1
.end method

.method static synthetic access$100(Lcom/termux/app/terminal/TermuxTerminalViewClient;)Ljava/lang/Runnable;
    .locals 1
    .param p0, "x0"    # Lcom/termux/app/terminal/TermuxTerminalViewClient;

    .line 56
    invoke-direct {p0}, Lcom/termux/app/terminal/TermuxTerminalViewClient;->getShowSoftKeyboardRunnable()Ljava/lang/Runnable;

    move-result-object v0

    return-object v0
.end method

.method private getShowSoftKeyboardRunnable()Ljava/lang/Runnable;
    .locals 1

    .line 659
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mShowSoftKeyboardRunnable:Ljava/lang/Runnable;

    if-nez v0, :cond_0

    .line 660
    new-instance v0, Lcom/termux/app/terminal/TermuxTerminalViewClient$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/termux/app/terminal/TermuxTerminalViewClient$$ExternalSyntheticLambda2;-><init>(Lcom/termux/app/terminal/TermuxTerminalViewClient;)V

    iput-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mShowSoftKeyboardRunnable:Ljava/lang/Runnable;

    .line 664
    :cond_0
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mShowSoftKeyboardRunnable:Ljava/lang/Runnable;

    return-object v0
.end method

.method private handleVirtualKeys(ILandroid/view/KeyEvent;Z)Z
    .locals 4
    .param p1, "keyCode"    # I
    .param p2, "event"    # Landroid/view/KeyEvent;
    .param p3, "down"    # Z

    .line 305
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getDevice()Landroid/view/InputDevice;

    move-result-object v0

    .line 306
    .local v0, "inputDevice":Landroid/view/InputDevice;
    iget-object v1, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v1}, Lcom/termux/app/TermuxActivity;->getProperties()Lcom/termux/shared/termux/settings/properties/TermuxAppSharedProperties;

    move-result-object v1

    invoke-virtual {v1}, Lcom/termux/shared/termux/settings/properties/TermuxAppSharedProperties;->areVirtualVolumeKeysDisabled()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 307
    return v2

    .line 308
    :cond_0
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/InputDevice;->getKeyboardType()I

    move-result v1

    const/4 v3, 0x2

    if-ne v1, v3, :cond_1

    .line 310
    return v2

    .line 311
    :cond_1
    const/16 v1, 0x19

    const/4 v3, 0x1

    if-ne p1, v1, :cond_2

    .line 312
    iput-boolean p3, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mVirtualControlKeyDown:Z

    .line 313
    return v3

    .line 314
    :cond_2
    const/16 v1, 0x18

    if-ne p1, v1, :cond_3

    .line 315
    iput-boolean p3, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mVirtualFnKeyDown:Z

    .line 316
    return v3

    .line 318
    :cond_3
    return v2
.end method

.method private reportIssueFromTranscript(Ljava/lang/String;Z)V
    .locals 3
    .param p1, "transcriptText"    # Ljava/lang/String;
    .param p2, "addTermuxDebugInfo"    # Z

    .line 754
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    iget-object v1, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    sget v2, Lcom/termux/R$string;->msg_generating_report:I

    invoke-virtual {v1, v2}, Lcom/termux/app/TermuxActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lcom/termux/shared/logger/Logger;->showToast(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 756
    new-instance v0, Lcom/termux/app/terminal/TermuxTerminalViewClient$2;

    invoke-direct {v0, p0, p1, p2}, Lcom/termux/app/terminal/TermuxTerminalViewClient$2;-><init>(Lcom/termux/app/terminal/TermuxTerminalViewClient;Ljava/lang/String;Z)V

    .line 799
    invoke-virtual {v0}, Lcom/termux/app/terminal/TermuxTerminalViewClient$2;->start()V

    .line 800
    return-void
.end method

.method private setSessionShortcuts()V
    .locals 7

    .line 510
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mSessionShortcuts:Ljava/util/List;

    .line 513
    sget-object v0, Lcom/termux/shared/termux/settings/properties/TermuxPropertyConstants;->MAP_SESSION_SHORTCUTS:Lcom/google/common/collect/ImmutableBiMap;

    invoke-virtual {v0}, Lcom/google/common/collect/ImmutableBiMap;->entrySet()Lcom/google/common/collect/ImmutableSet;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/common/collect/ImmutableSet;->iterator()Lcom/google/common/collect/UnmodifiableIterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 515
    .local v1, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Integer;>;"
    iget-object v2, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v2}, Lcom/termux/app/TermuxActivity;->getProperties()Lcom/termux/shared/termux/settings/properties/TermuxAppSharedProperties;

    move-result-object v2

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const/4 v4, 0x1

    invoke-virtual {v2, v3, v4}, Lcom/termux/shared/termux/settings/properties/TermuxAppSharedProperties;->getInternalPropertyValue(Ljava/lang/String;Z)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    .line 520
    .local v2, "codePoint":Ljava/lang/Integer;
    if-eqz v2, :cond_0

    .line 521
    iget-object v3, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mSessionShortcuts:Ljava/util/List;

    new-instance v4, Lcom/termux/app/terminal/io/KeyboardShortcut;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-direct {v4, v5, v6}, Lcom/termux/app/terminal/io/KeyboardShortcut;-><init>(II)V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 522
    .end local v1    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Integer;>;"
    .end local v2    # "codePoint":Ljava/lang/Integer;
    :cond_0
    goto :goto_0

    .line 523
    :cond_1
    return-void
.end method


# virtual methods
.method public changeFontSize(Z)V
    .locals 2
    .param p1, "increase"    # Z

    .line 530
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->getPreferences()Lcom/termux/shared/termux/settings/preferences/TermuxAppSharedPreferences;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/termux/shared/termux/settings/preferences/TermuxAppSharedPreferences;->changeFontSize(Z)V

    .line 531
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->getTerminalView()Lcom/termux/view/TerminalView;

    move-result-object v0

    iget-object v1, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v1}, Lcom/termux/app/TermuxActivity;->getPreferences()Lcom/termux/shared/termux/settings/preferences/TermuxAppSharedPreferences;

    move-result-object v1

    invoke-virtual {v1}, Lcom/termux/shared/termux/settings/preferences/TermuxAppSharedPreferences;->getFontSize()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/termux/view/TerminalView;->setTextSize(I)V

    .line 532
    return-void
.end method

.method public copyModeChanged(Z)V
    .locals 1
    .param p1, "copyMode"    # Z

    .line 234
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->getDrawer()Landroidx/drawerlayout/widget/DrawerLayout;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroidx/drawerlayout/widget/DrawerLayout;->setDrawerLockMode(I)V

    .line 235
    return-void
.end method

.method public doPaste()V
    .locals 3

    .line 803
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->getCurrentSession()Lcom/termux/terminal/TerminalSession;

    move-result-object v0

    .line 804
    .local v0, "session":Lcom/termux/terminal/TerminalSession;
    if-nez v0, :cond_0

    return-void

    .line 805
    :cond_0
    invoke-virtual {v0}, Lcom/termux/terminal/TerminalSession;->isRunning()Z

    move-result v1

    if-nez v1, :cond_1

    return-void

    .line 807
    :cond_1
    iget-object v1, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lcom/termux/shared/interact/ShareUtils;->getTextStringFromClipboardIfSet(Landroid/content/Context;Z)Ljava/lang/String;

    move-result-object v1

    .line 808
    .local v1, "text":Ljava/lang/String;
    if-eqz v1, :cond_2

    .line 809
    invoke-virtual {v0}, Lcom/termux/terminal/TerminalSession;->getEmulator()Lcom/termux/terminal/TerminalEmulator;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/termux/terminal/TerminalEmulator;->paste(Ljava/lang/String;)V

    .line 810
    :cond_2
    return-void
.end method

.method public getActivity()Lcom/termux/app/TermuxActivity;
    .locals 1

    .line 82
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    return-object v0
.end method

.method public hasQuickCommands()Z
    .locals 1

    .line 360
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->hasQuickCommands()Z

    move-result v0

    return v0
.end method

.method public isTerminalViewSelected()Z
    .locals 1

    .line 226
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->getTerminalToolbarViewPager()Landroidx/viewpager/widget/ViewPager;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->isTerminalViewSelected()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->getTerminalView()Lcom/termux/view/TerminalView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/termux/view/TerminalView;->hasFocus()Z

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

.method synthetic lambda$getShowSoftKeyboardRunnable$0$com-termux-app-terminal-TermuxTerminalViewClient()V
    .locals 2

    .line 661
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    iget-object v1, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v1}, Lcom/termux/app/TermuxActivity;->getTerminalView()Lcom/termux/view/TerminalView;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/termux/shared/view/KeyboardUtils;->showSoftKeyboard(Landroid/content/Context;Landroid/view/View;)V

    .line 662
    return-void
.end method

.method synthetic lambda$reportIssueFromTranscript$4$com-termux-app-terminal-TermuxTerminalViewClient(Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 1
    .param p1, "transcriptText"    # Ljava/lang/String;
    .param p2, "dialog"    # Landroid/content/DialogInterface;
    .param p3, "which"    # I

    .line 748
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/termux/app/terminal/TermuxTerminalViewClient;->reportIssueFromTranscript(Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$reportIssueFromTranscript$5$com-termux-app-terminal-TermuxTerminalViewClient(Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 1
    .param p1, "transcriptText"    # Ljava/lang/String;
    .param p2, "dialog"    # Landroid/content/DialogInterface;
    .param p3, "which"    # I

    .line 749
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/termux/app/terminal/TermuxTerminalViewClient;->reportIssueFromTranscript(Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$showUrlSelection$1$com-termux-app-terminal-TermuxTerminalViewClient([Ljava/lang/CharSequence;Landroid/content/DialogInterface;I)V
    .locals 4
    .param p1, "urls"    # [Ljava/lang/CharSequence;
    .param p2, "di"    # Landroid/content/DialogInterface;
    .param p3, "which"    # I

    .line 721
    aget-object v0, p1, p3

    check-cast v0, Ljava/lang/String;

    .line 722
    .local v0, "url":Ljava/lang/String;
    iget-object v1, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    iget-object v2, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    sget v3, Lcom/termux/R$string;->msg_select_url_copied_to_clipboard:I

    invoke-virtual {v2, v3}, Lcom/termux/app/TermuxActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v0, v2}, Lcom/termux/shared/interact/ShareUtils;->copyTextToClipboard(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 723
    return-void
.end method

.method synthetic lambda$showUrlSelection$2$com-termux-app-terminal-TermuxTerminalViewClient(Landroid/app/AlertDialog;[Ljava/lang/CharSequence;Landroid/widget/AdapterView;Landroid/view/View;IJ)Z
    .locals 2
    .param p1, "dialog"    # Landroid/app/AlertDialog;
    .param p2, "urls"    # [Ljava/lang/CharSequence;
    .param p3, "parent"    # Landroid/widget/AdapterView;
    .param p4, "view"    # Landroid/view/View;
    .param p5, "position"    # I
    .param p6, "id"    # J

    .line 729
    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    .line 730
    aget-object v0, p2, p5

    check-cast v0, Ljava/lang/String;

    .line 731
    .local v0, "url":Ljava/lang/String;
    iget-object v1, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-static {v1, v0}, Lcom/termux/shared/interact/ShareUtils;->openUrl(Landroid/content/Context;Ljava/lang/String;)V

    .line 732
    const/4 v1, 0x1

    return v1
.end method

.method synthetic lambda$showUrlSelection$3$com-termux-app-terminal-TermuxTerminalViewClient(Landroid/app/AlertDialog;[Ljava/lang/CharSequence;Landroid/content/DialogInterface;)V
    .locals 2
    .param p1, "dialog"    # Landroid/app/AlertDialog;
    .param p2, "urls"    # [Ljava/lang/CharSequence;
    .param p3, "di"    # Landroid/content/DialogInterface;

    .line 727
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getListView()Landroid/widget/ListView;

    move-result-object v0

    .line 728
    .local v0, "lv":Landroid/widget/ListView;
    new-instance v1, Lcom/termux/app/terminal/TermuxTerminalViewClient$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1, p2}, Lcom/termux/app/terminal/TermuxTerminalViewClient$$ExternalSyntheticLambda3;-><init>(Lcom/termux/app/terminal/TermuxTerminalViewClient;Landroid/app/AlertDialog;[Ljava/lang/CharSequence;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemLongClickListener(Landroid/widget/AdapterView$OnItemLongClickListener;)V

    .line 734
    return-void
.end method

.method public onCodePoint(IZLcom/termux/terminal/TerminalSession;)Z
    .locals 9
    .param p1, "codePoint"    # I
    .param p2, "ctrlDown"    # Z
    .param p3, "session"    # Lcom/termux/terminal/TerminalSession;

    .line 372
    iget-boolean v0, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mVirtualFnKeyDown:Z

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    .line 373
    const/4 v0, -0x1

    .line 374
    .local v0, "resultingKeyCode":I
    const/4 v3, -0x1

    .line 375
    .local v3, "resultingCodePoint":I
    const/4 v4, 0x0

    .line 376
    .local v4, "altDown":Z
    invoke-static {p1}, Ljava/lang/Character;->toLowerCase(I)I

    move-result v5

    .line 377
    .local v5, "lowerCase":I
    sparse-switch v5, :sswitch_data_0

    goto :goto_0

    .line 380
    :sswitch_0
    const/16 v0, 0x13

    .line 381
    goto :goto_0

    .line 452
    :sswitch_1
    const/4 v3, -0x1

    .line 453
    iget-object v6, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    const-string v7, "audio"

    invoke-virtual {v6, v7}, Lcom/termux/app/TermuxActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/media/AudioManager;

    .line 454
    .local v6, "audio":Landroid/media/AudioManager;
    const/high16 v7, -0x80000000

    invoke-virtual {v6, v1, v7, v2}, Landroid/media/AudioManager;->adjustSuggestedStreamVolume(III)V

    .line 455
    goto :goto_0

    .line 413
    .end local v6    # "audio":Landroid/media/AudioManager;
    :sswitch_2
    const/16 v3, 0x5f

    .line 414
    goto :goto_0

    .line 402
    :sswitch_3
    const/16 v0, 0x3d

    .line 403
    goto :goto_0

    .line 386
    :sswitch_4
    const/16 v0, 0x14

    .line 387
    goto :goto_0

    .line 394
    :sswitch_5
    const/16 v0, 0x5c

    .line 395
    goto :goto_0

    .line 397
    :sswitch_6
    const/16 v0, 0x5d

    .line 398
    goto :goto_0

    .line 416
    :sswitch_7
    const/16 v3, 0x7c

    .line 417
    goto :goto_0

    .line 460
    :sswitch_8
    iget-object v6, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v6}, Lcom/termux/app/TermuxActivity;->toggleTerminalToolbar()V

    .line 461
    iput-boolean v1, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mVirtualFnKeyDown:Z

    goto :goto_0

    .line 405
    :sswitch_9
    const/16 v0, 0x7c

    .line 406
    goto :goto_0

    .line 408
    :sswitch_a
    const/16 v3, 0x7e

    .line 409
    goto :goto_0

    .line 437
    :sswitch_b
    const/16 v3, 0x1b

    .line 438
    goto :goto_0

    .line 389
    :sswitch_c
    const/16 v0, 0x16

    .line 390
    goto :goto_0

    .line 446
    :sswitch_d
    move v3, v5

    .line 447
    const/4 v4, 0x1

    .line 448
    goto :goto_0

    .line 383
    :sswitch_e
    const/16 v0, 0x15

    .line 384
    goto :goto_0

    .line 429
    :sswitch_f
    add-int/lit8 v6, p1, -0x31

    add-int/lit16 v0, v6, 0x83

    .line 430
    goto :goto_0

    .line 432
    :sswitch_10
    const/16 v0, 0x8c

    .line 433
    goto :goto_0

    .line 440
    :sswitch_11
    const/16 v3, 0x1c

    .line 441
    nop

    .line 465
    :goto_0
    const/4 v6, -0x1

    if-eq v0, v6, :cond_0

    .line 466
    invoke-virtual {p3}, Lcom/termux/terminal/TerminalSession;->getEmulator()Lcom/termux/terminal/TerminalEmulator;

    move-result-object v6

    .line 467
    .local v6, "term":Lcom/termux/terminal/TerminalEmulator;
    invoke-virtual {v6}, Lcom/termux/terminal/TerminalEmulator;->isCursorKeysApplicationMode()Z

    move-result v7

    invoke-virtual {v6}, Lcom/termux/terminal/TerminalEmulator;->isKeypadApplicationMode()Z

    move-result v8

    invoke-static {v0, v1, v7, v8}, Lcom/termux/terminal/KeyHandler;->getCode(IIZZ)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Lcom/termux/terminal/TerminalSession;->write(Ljava/lang/String;)V

    .end local v6    # "term":Lcom/termux/terminal/TerminalEmulator;
    goto :goto_1

    .line 468
    :cond_0
    if-eq v3, v6, :cond_1

    .line 469
    invoke-virtual {p3, v4, v3}, Lcom/termux/terminal/TerminalSession;->writeCodePoint(ZI)V

    goto :goto_2

    .line 468
    :cond_1
    :goto_1
    nop

    .line 471
    :goto_2
    return v2

    .line 472
    .end local v0    # "resultingKeyCode":I
    .end local v3    # "resultingCodePoint":I
    .end local v4    # "altDown":Z
    .end local v5    # "lowerCase":I
    :cond_2
    if-eqz p2, :cond_5

    .line 473
    const/16 v0, 0x6a

    if-ne p1, v0, :cond_3

    invoke-virtual {p3}, Lcom/termux/terminal/TerminalSession;->isRunning()Z

    move-result v0

    if-nez v0, :cond_3

    .line 474
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mTermuxTerminalSessionActivityClient:Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;

    invoke-virtual {v0, p3}, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->removeFinishedSession(Lcom/termux/terminal/TerminalSession;)V

    .line 475
    return v2

    .line 478
    :cond_3
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mSessionShortcuts:Ljava/util/List;

    .line 479
    .local v0, "shortcuts":Ljava/util/List;, "Ljava/util/List<Lcom/termux/app/terminal/io/KeyboardShortcut;>;"
    if-eqz v0, :cond_5

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_5

    .line 480
    invoke-static {p1}, Ljava/lang/Character;->toLowerCase(I)I

    move-result v3

    .line 481
    .local v3, "codePointLowerCase":I
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    sub-int/2addr v4, v2

    .local v4, "i":I
    :goto_3
    if-ltz v4, :cond_5

    .line 482
    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/termux/app/terminal/io/KeyboardShortcut;

    .line 483
    .local v5, "shortcut":Lcom/termux/app/terminal/io/KeyboardShortcut;
    iget v6, v5, Lcom/termux/app/terminal/io/KeyboardShortcut;->codePoint:I

    if-ne v3, v6, :cond_4

    .line 484
    iget v6, v5, Lcom/termux/app/terminal/io/KeyboardShortcut;->shortcutAction:I

    packed-switch v6, :pswitch_data_0

    goto :goto_4

    .line 495
    :pswitch_0
    iget-object v1, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mTermuxTerminalSessionActivityClient:Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;

    iget-object v6, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v6}, Lcom/termux/app/TermuxActivity;->getCurrentSession()Lcom/termux/terminal/TerminalSession;

    move-result-object v6

    invoke-virtual {v1, v6}, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->renameSession(Lcom/termux/terminal/TerminalSession;)V

    .line 496
    return v2

    .line 492
    :pswitch_1
    iget-object v6, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mTermuxTerminalSessionActivityClient:Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;

    invoke-virtual {v6, v1}, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->switchToSession(Z)V

    .line 493
    return v2

    .line 489
    :pswitch_2
    iget-object v1, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mTermuxTerminalSessionActivityClient:Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;

    invoke-virtual {v1, v2}, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->switchToSession(Z)V

    .line 490
    return v2

    .line 486
    :pswitch_3
    iget-object v6, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mTermuxTerminalSessionActivityClient:Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;

    const/4 v7, 0x0

    invoke-virtual {v6, v1, v7}, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->addNewSession(ZLjava/lang/String;)V

    .line 487
    return v2

    .line 481
    .end local v5    # "shortcut":Lcom/termux/app/terminal/io/KeyboardShortcut;
    :cond_4
    :goto_4
    add-int/lit8 v4, v4, -0x1

    goto :goto_3

    .line 503
    .end local v0    # "shortcuts":Ljava/util/List;, "Ljava/util/List<Lcom/termux/app/terminal/io/KeyboardShortcut;>;"
    .end local v3    # "codePointLowerCase":I
    .end local v4    # "i":I
    :cond_5
    return v1

    nop

    :sswitch_data_0
    .sparse-switch
        0x2e -> :sswitch_11
        0x30 -> :sswitch_10
        0x31 -> :sswitch_f
        0x32 -> :sswitch_f
        0x33 -> :sswitch_f
        0x34 -> :sswitch_f
        0x35 -> :sswitch_f
        0x36 -> :sswitch_f
        0x37 -> :sswitch_f
        0x38 -> :sswitch_f
        0x39 -> :sswitch_f
        0x61 -> :sswitch_e
        0x62 -> :sswitch_d
        0x64 -> :sswitch_c
        0x65 -> :sswitch_b
        0x66 -> :sswitch_d
        0x68 -> :sswitch_a
        0x69 -> :sswitch_9
        0x6b -> :sswitch_8
        0x6c -> :sswitch_7
        0x6e -> :sswitch_6
        0x70 -> :sswitch_5
        0x71 -> :sswitch_8
        0x73 -> :sswitch_4
        0x74 -> :sswitch_3
        0x75 -> :sswitch_2
        0x76 -> :sswitch_1
        0x77 -> :sswitch_0
        0x78 -> :sswitch_d
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public onCreate()V
    .locals 2

    .line 89
    invoke-virtual {p0}, Lcom/termux/app/terminal/TermuxTerminalViewClient;->onReloadProperties()V

    .line 91
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->getTerminalView()Lcom/termux/view/TerminalView;

    move-result-object v0

    iget-object v1, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v1}, Lcom/termux/app/TermuxActivity;->getPreferences()Lcom/termux/shared/termux/settings/preferences/TermuxAppSharedPreferences;

    move-result-object v1

    invoke-virtual {v1}, Lcom/termux/shared/termux/settings/preferences/TermuxAppSharedPreferences;->getFontSize()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/termux/view/TerminalView;->setTextSize(I)V

    .line 92
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->getTerminalView()Lcom/termux/view/TerminalView;

    move-result-object v0

    iget-object v1, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v1}, Lcom/termux/app/TermuxActivity;->getPreferences()Lcom/termux/shared/termux/settings/preferences/TermuxAppSharedPreferences;

    move-result-object v1

    invoke-virtual {v1}, Lcom/termux/shared/termux/settings/preferences/TermuxAppSharedPreferences;->shouldKeepScreenOn()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/termux/view/TerminalView;->setKeepScreenOn(Z)V

    .line 93
    return-void
.end method

.method public onEmulatorSet()V
    .locals 1

    .line 159
    iget-boolean v0, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mTerminalCursorBlinkerStateAlreadySet:Z

    if-nez v0, :cond_0

    .line 166
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/termux/app/terminal/TermuxTerminalViewClient;->setTerminalCursorBlinkerState(Z)V

    .line 167
    iput-boolean v0, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mTerminalCursorBlinkerStateAlreadySet:Z

    .line 169
    :cond_0
    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;Lcom/termux/terminal/TerminalSession;)Z
    .locals 5
    .param p1, "keyCode"    # I
    .param p2, "e"    # Landroid/view/KeyEvent;
    .param p3, "currentSession"    # Lcom/termux/terminal/TerminalSession;

    .line 242
    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, v0}, Lcom/termux/app/terminal/TermuxTerminalViewClient;->handleVirtualKeys(ILandroid/view/KeyEvent;Z)Z

    move-result v1

    if-eqz v1, :cond_0

    return v0

    .line 244
    :cond_0
    const/16 v1, 0x42

    if-ne p1, v1, :cond_1

    invoke-virtual {p3}, Lcom/termux/terminal/TerminalSession;->isRunning()Z

    move-result v1

    if-nez v1, :cond_1

    .line 245
    iget-object v1, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mTermuxTerminalSessionActivityClient:Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;

    invoke-virtual {v1, p3}, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->removeFinishedSession(Lcom/termux/terminal/TerminalSession;)V

    .line 246
    return v0

    .line 247
    :cond_1
    iget-object v1, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v1}, Lcom/termux/app/TermuxActivity;->getProperties()Lcom/termux/shared/termux/settings/properties/TermuxAppSharedProperties;

    move-result-object v1

    invoke-virtual {v1}, Lcom/termux/shared/termux/settings/properties/TermuxAppSharedProperties;->areHardwareKeyboardShortcutsDisabled()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_12

    .line 248
    invoke-virtual {p2}, Landroid/view/KeyEvent;->isCtrlPressed()Z

    move-result v1

    if-eqz v1, :cond_12

    invoke-virtual {p2}, Landroid/view/KeyEvent;->isAltPressed()Z

    move-result v1

    if-eqz v1, :cond_12

    .line 250
    invoke-virtual {p2, v2}, Landroid/view/KeyEvent;->getUnicodeChar(I)I

    move-result v1

    .line 252
    .local v1, "unicodeChar":I
    const/16 v3, 0x14

    if-eq p1, v3, :cond_10

    const/16 v3, 0x6e

    if-ne v1, v3, :cond_2

    goto/16 :goto_2

    .line 254
    :cond_2
    const/16 v3, 0x13

    if-eq p1, v3, :cond_f

    const/16 v3, 0x70

    if-ne v1, v3, :cond_3

    goto/16 :goto_1

    .line 256
    :cond_3
    const/16 v3, 0x16

    if-ne p1, v3, :cond_4

    .line 257
    iget-object v2, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v2}, Lcom/termux/app/TermuxActivity;->getDrawer()Landroidx/drawerlayout/widget/DrawerLayout;

    move-result-object v2

    const/4 v3, 0x3

    invoke-virtual {v2, v3}, Landroidx/drawerlayout/widget/DrawerLayout;->openDrawer(I)V

    goto/16 :goto_3

    .line 258
    :cond_4
    const/16 v3, 0x15

    if-ne p1, v3, :cond_5

    .line 259
    iget-object v2, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v2}, Lcom/termux/app/TermuxActivity;->getDrawer()Landroidx/drawerlayout/widget/DrawerLayout;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/drawerlayout/widget/DrawerLayout;->closeDrawers()V

    goto/16 :goto_3

    .line 260
    :cond_5
    const/16 v3, 0x6b

    if-ne v1, v3, :cond_6

    .line 261
    invoke-virtual {p0}, Lcom/termux/app/terminal/TermuxTerminalViewClient;->onToggleSoftKeyboardRequest()V

    goto/16 :goto_3

    .line 262
    :cond_6
    const/16 v3, 0x6d

    if-ne v1, v3, :cond_7

    .line 263
    iget-object v2, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v2}, Lcom/termux/app/TermuxActivity;->getTerminalView()Lcom/termux/view/TerminalView;

    move-result-object v2

    invoke-virtual {v2}, Lcom/termux/view/TerminalView;->showContextMenu()Z

    goto :goto_3

    .line 264
    :cond_7
    const/16 v3, 0x72

    if-ne v1, v3, :cond_8

    .line 265
    iget-object v2, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mTermuxTerminalSessionActivityClient:Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;

    invoke-virtual {v2, p3}, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->renameSession(Lcom/termux/terminal/TerminalSession;)V

    goto :goto_3

    .line 266
    :cond_8
    const/16 v3, 0x63

    if-ne v1, v3, :cond_9

    .line 267
    iget-object v3, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mTermuxTerminalSessionActivityClient:Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;

    const/4 v4, 0x0

    invoke-virtual {v3, v2, v4}, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->addNewSession(ZLjava/lang/String;)V

    goto :goto_3

    .line 268
    :cond_9
    const/16 v3, 0x75

    if-ne v1, v3, :cond_a

    .line 269
    invoke-virtual {p0}, Lcom/termux/app/terminal/TermuxTerminalViewClient;->showUrlSelection()V

    goto :goto_3

    .line 270
    :cond_a
    const/16 v3, 0x76

    if-ne v1, v3, :cond_b

    .line 271
    invoke-virtual {p0}, Lcom/termux/app/terminal/TermuxTerminalViewClient;->doPaste()V

    goto :goto_3

    .line 272
    :cond_b
    const/16 v3, 0x2b

    if-eq v1, v3, :cond_e

    invoke-virtual {p2, v0}, Landroid/view/KeyEvent;->getUnicodeChar(I)I

    move-result v4

    if-ne v4, v3, :cond_c

    goto :goto_0

    .line 276
    :cond_c
    const/16 v3, 0x2d

    if-ne v1, v3, :cond_d

    .line 277
    invoke-virtual {p0, v2}, Lcom/termux/app/terminal/TermuxTerminalViewClient;->changeFontSize(Z)V

    goto :goto_3

    .line 278
    :cond_d
    const/16 v2, 0x31

    if-lt v1, v2, :cond_11

    const/16 v2, 0x39

    if-gt v1, v2, :cond_11

    .line 279
    add-int/lit8 v2, v1, -0x31

    .line 280
    .local v2, "index":I
    iget-object v3, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mTermuxTerminalSessionActivityClient:Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;

    invoke-virtual {v3, v2}, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->switchToSession(I)V

    goto :goto_3

    .line 275
    .end local v2    # "index":I
    :cond_e
    :goto_0
    invoke-virtual {p0, v0}, Lcom/termux/app/terminal/TermuxTerminalViewClient;->changeFontSize(Z)V

    goto :goto_3

    .line 255
    :cond_f
    :goto_1
    iget-object v3, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mTermuxTerminalSessionActivityClient:Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;

    invoke-virtual {v3, v2}, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->switchToSession(Z)V

    goto :goto_3

    .line 253
    :cond_10
    :goto_2
    iget-object v2, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mTermuxTerminalSessionActivityClient:Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;

    invoke-virtual {v2, v0}, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->switchToSession(Z)V

    .line 282
    :cond_11
    :goto_3
    return v0

    .line 285
    .end local v1    # "unicodeChar":I
    :cond_12
    return v2
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 1
    .param p1, "keyCode"    # I
    .param p2, "e"    # Landroid/view/KeyEvent;

    .line 295
    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->getTerminalView()Lcom/termux/view/TerminalView;

    move-result-object v0

    iget-object v0, v0, Lcom/termux/view/TerminalView;->mEmulator:Lcom/termux/terminal/TerminalEmulator;

    if-nez v0, :cond_0

    .line 296
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->finishActivityIfNotFinishing()V

    .line 297
    const/4 v0, 0x1

    return v0

    .line 300
    :cond_0
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/termux/app/terminal/TermuxTerminalViewClient;->handleVirtualKeys(ILandroid/view/KeyEvent;Z)Z

    move-result v0

    return v0
.end method

.method public onLongPress(Landroid/view/MotionEvent;)Z
    .locals 1
    .param p1, "event"    # Landroid/view/MotionEvent;

    .line 355
    const/4 v0, 0x0

    return v0
.end method

.method public onReloadActivityStyling()V
    .locals 2

    .line 148
    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/termux/app/terminal/TermuxTerminalViewClient;->setSoftKeyboardState(ZZ)V

    .line 151
    invoke-virtual {p0, v1}, Lcom/termux/app/terminal/TermuxTerminalViewClient;->setTerminalCursorBlinkerState(Z)V

    .line 152
    return-void
.end method

.method public onReloadProperties()V
    .locals 0

    .line 140
    invoke-direct {p0}, Lcom/termux/app/terminal/TermuxTerminalViewClient;->setSessionShortcuts()V

    .line 141
    return-void
.end method

.method public onResume()V
    .locals 2

    .line 114
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->isActivityRecreated()Z

    move-result v0

    const/4 v1, 0x1

    invoke-virtual {p0, v1, v0}, Lcom/termux/app/terminal/TermuxTerminalViewClient;->setSoftKeyboardState(ZZ)V

    .line 116
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mTerminalCursorBlinkerStateAlreadySet:Z

    .line 118
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->getTerminalView()Lcom/termux/view/TerminalView;

    move-result-object v0

    iget-object v0, v0, Lcom/termux/view/TerminalView;->mEmulator:Lcom/termux/terminal/TerminalEmulator;

    if-eqz v0, :cond_0

    .line 123
    invoke-virtual {p0, v1}, Lcom/termux/app/terminal/TermuxTerminalViewClient;->setTerminalCursorBlinkerState(Z)V

    .line 124
    iput-boolean v1, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mTerminalCursorBlinkerStateAlreadySet:Z

    .line 126
    :cond_0
    return-void
.end method

.method public onScale(F)F
    .locals 2
    .param p1, "scale"    # F

    .line 175
    const v0, 0x3f666666    # 0.9f

    cmpg-float v0, p1, v0

    if-ltz v0, :cond_1

    const v0, 0x3f8ccccd    # 1.1f

    cmpl-float v0, p1, v0

    if-lez v0, :cond_0

    goto :goto_0

    .line 180
    :cond_0
    return p1

    .line 176
    :cond_1
    :goto_0
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v1, p1, v0

    if-lez v1, :cond_2

    const/4 v1, 0x1

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    .line 177
    .local v1, "increase":Z
    :goto_1
    invoke-virtual {p0, v1}, Lcom/termux/app/terminal/TermuxTerminalViewClient;->changeFontSize(Z)V

    .line 178
    return v0
.end method

.method public onSingleTapUp(Landroid/view/MotionEvent;)V
    .locals 6
    .param p1, "e"    # Landroid/view/MotionEvent;

    .line 187
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->getCurrentSession()Lcom/termux/terminal/TerminalSession;

    move-result-object v0

    invoke-virtual {v0}, Lcom/termux/terminal/TerminalSession;->getEmulator()Lcom/termux/terminal/TerminalEmulator;

    move-result-object v0

    .line 189
    .local v0, "term":Lcom/termux/terminal/TerminalEmulator;
    iget-object v1, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v1}, Lcom/termux/app/TermuxActivity;->getProperties()Lcom/termux/shared/termux/settings/properties/TermuxAppSharedProperties;

    move-result-object v1

    invoke-virtual {v1}, Lcom/termux/shared/termux/settings/properties/TermuxAppSharedProperties;->shouldOpenTerminalTranscriptURLOnClick()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 190
    iget-object v1, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v1}, Lcom/termux/app/TermuxActivity;->getTerminalView()Lcom/termux/view/TerminalView;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, p1, v2}, Lcom/termux/view/TerminalView;->getColumnAndRow(Landroid/view/MotionEvent;Z)[I

    move-result-object v1

    .line 191
    .local v1, "columnAndRow":[I
    invoke-virtual {v0}, Lcom/termux/terminal/TerminalEmulator;->getScreen()Lcom/termux/terminal/TerminalBuffer;

    move-result-object v3

    const/4 v4, 0x0

    aget v4, v1, v4

    aget v2, v1, v2

    invoke-virtual {v3, v4, v2}, Lcom/termux/terminal/TerminalBuffer;->getWordAtLocation(II)Ljava/lang/String;

    move-result-object v2

    .line 192
    .local v2, "wordAtTap":Ljava/lang/String;
    invoke-static {v2}, Lcom/termux/shared/termux/data/TermuxUrlUtils;->extractUrls(Ljava/lang/String;)Ljava/util/LinkedHashSet;

    move-result-object v3

    .line 194
    .local v3, "urlSet":Ljava/util/LinkedHashSet;, "Ljava/util/LinkedHashSet<Ljava/lang/CharSequence;>;"
    invoke-virtual {v3}, Ljava/util/LinkedHashSet;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_0

    .line 195
    invoke-virtual {v3}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 196
    .local v4, "url":Ljava/lang/String;
    iget-object v5, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-static {v5, v4}, Lcom/termux/shared/interact/ShareUtils;->openUrl(Landroid/content/Context;Ljava/lang/String;)V

    .line 197
    return-void

    .line 201
    .end local v1    # "columnAndRow":[I
    .end local v2    # "wordAtTap":Ljava/lang/String;
    .end local v3    # "urlSet":Ljava/util/LinkedHashSet;, "Ljava/util/LinkedHashSet<Ljava/lang/CharSequence;>;"
    .end local v4    # "url":Ljava/lang/String;
    :cond_0
    invoke-virtual {v0}, Lcom/termux/terminal/TerminalEmulator;->isMouseTrackingActive()Z

    move-result v1

    if-nez v1, :cond_2

    const/16 v1, 0x2002

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->isFromSource(I)Z

    move-result v1

    if-nez v1, :cond_2

    .line 202
    iget-object v1, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-static {v1}, Lcom/termux/shared/view/KeyboardUtils;->areDisableSoftKeyboardFlagsSet(Landroid/app/Activity;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 203
    iget-object v1, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    iget-object v2, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v2}, Lcom/termux/app/TermuxActivity;->getTerminalView()Lcom/termux/view/TerminalView;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/termux/shared/view/KeyboardUtils;->showSoftKeyboard(Landroid/content/Context;Landroid/view/View;)V

    goto :goto_0

    .line 205
    :cond_1
    const-string v1, "TermuxTerminalViewClient"

    const-string v2, "Not showing soft keyboard onSingleTapUp since its disabled"

    invoke-static {v1, v2}, Lcom/termux/shared/logger/Logger;->logVerbose(Ljava/lang/String;Ljava/lang/String;)V

    .line 207
    :cond_2
    :goto_0
    return-void
.end method

.method public onStart()V
    .locals 2

    .line 101
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->getPreferences()Lcom/termux/shared/termux/settings/preferences/TermuxAppSharedPreferences;

    move-result-object v0

    invoke-virtual {v0}, Lcom/termux/shared/termux/settings/preferences/TermuxAppSharedPreferences;->isTerminalViewKeyLoggingEnabled()Z

    move-result v0

    .line 102
    .local v0, "isTerminalViewKeyLoggingEnabled":Z
    iget-object v1, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v1}, Lcom/termux/app/TermuxActivity;->getTerminalView()Lcom/termux/view/TerminalView;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/termux/view/TerminalView;->setIsTerminalViewKeyLoggingEnabled(Z)V

    .line 105
    iget-object v1, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v1}, Lcom/termux/app/TermuxActivity;->getTermuxActivityRootView()Lcom/termux/app/terminal/TermuxActivityRootView;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/termux/app/terminal/TermuxActivityRootView;->setIsRootViewLoggingEnabled(Z)V

    .line 106
    invoke-static {v0}, Lcom/termux/shared/view/ViewUtils;->setIsViewUtilsLoggingEnabled(Z)V

    .line 107
    return-void
.end method

.method public onStop()V
    .locals 1

    .line 133
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/termux/app/terminal/TermuxTerminalViewClient;->setTerminalCursorBlinkerState(Z)V

    .line 134
    return-void
.end method

.method public onToggleSoftKeyboardRequest()V
    .locals 4

    .line 542
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->getProperties()Lcom/termux/shared/termux/settings/properties/TermuxAppSharedProperties;

    move-result-object v0

    invoke-virtual {v0}, Lcom/termux/shared/termux/settings/properties/TermuxAppSharedProperties;->shouldEnableDisableSoftKeyboardOnToggle()Z

    move-result v0

    const-string v1, "TermuxTerminalViewClient"

    if-eqz v0, :cond_2

    .line 544
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-static {v0}, Lcom/termux/shared/view/KeyboardUtils;->areDisableSoftKeyboardFlagsSet(Landroid/app/Activity;)Z

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_0

    .line 545
    const-string v0, "Disabling soft keyboard on toggle"

    invoke-static {v1, v0}, Lcom/termux/shared/logger/Logger;->logVerbose(Ljava/lang/String;Ljava/lang/String;)V

    .line 546
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->getPreferences()Lcom/termux/shared/termux/settings/preferences/TermuxAppSharedPreferences;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/termux/shared/termux/settings/preferences/TermuxAppSharedPreferences;->setSoftKeyboardEnabled(Z)V

    .line 547
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    iget-object v1, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v1}, Lcom/termux/app/TermuxActivity;->getTerminalView()Lcom/termux/view/TerminalView;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/termux/shared/view/KeyboardUtils;->disableSoftKeyboard(Landroid/app/Activity;Landroid/view/View;)V

    goto :goto_0

    .line 553
    :cond_0
    const-string v0, "Enabling soft keyboard on toggle"

    invoke-static {v1, v0}, Lcom/termux/shared/logger/Logger;->logVerbose(Ljava/lang/String;Ljava/lang/String;)V

    .line 554
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->getPreferences()Lcom/termux/shared/termux/settings/preferences/TermuxAppSharedPreferences;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/termux/shared/termux/settings/preferences/TermuxAppSharedPreferences;->setSoftKeyboardEnabled(Z)V

    .line 555
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-static {v0}, Lcom/termux/shared/view/KeyboardUtils;->clearDisableSoftKeyboardFlags(Landroid/app/Activity;)V

    .line 556
    iget-boolean v0, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mShowSoftKeyboardWithDelayOnce:Z

    if-eqz v0, :cond_1

    .line 557
    iput-boolean v2, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mShowSoftKeyboardWithDelayOnce:Z

    .line 558
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->getTerminalView()Lcom/termux/view/TerminalView;

    move-result-object v0

    invoke-direct {p0}, Lcom/termux/app/terminal/TermuxTerminalViewClient;->getShowSoftKeyboardRunnable()Ljava/lang/Runnable;

    move-result-object v1

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Lcom/termux/view/TerminalView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 559
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->getTerminalView()Lcom/termux/view/TerminalView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/termux/view/TerminalView;->requestFocus()Z

    goto :goto_0

    .line 561
    :cond_1
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    iget-object v1, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v1}, Lcom/termux/app/TermuxActivity;->getTerminalView()Lcom/termux/view/TerminalView;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/termux/shared/view/KeyboardUtils;->showSoftKeyboard(Landroid/content/Context;Landroid/view/View;)V

    goto :goto_0

    .line 567
    :cond_2
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->getPreferences()Lcom/termux/shared/termux/settings/preferences/TermuxAppSharedPreferences;

    move-result-object v0

    invoke-virtual {v0}, Lcom/termux/shared/termux/settings/preferences/TermuxAppSharedPreferences;->isSoftKeyboardEnabled()Z

    move-result v0

    if-nez v0, :cond_3

    .line 568
    const-string v0, "Maintaining disabled soft keyboard on toggle"

    invoke-static {v1, v0}, Lcom/termux/shared/logger/Logger;->logVerbose(Ljava/lang/String;Ljava/lang/String;)V

    .line 569
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    iget-object v1, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v1}, Lcom/termux/app/TermuxActivity;->getTerminalView()Lcom/termux/view/TerminalView;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/termux/shared/view/KeyboardUtils;->disableSoftKeyboard(Landroid/app/Activity;Landroid/view/View;)V

    goto :goto_0

    .line 571
    :cond_3
    const-string v0, "Showing/Hiding soft keyboard on toggle"

    invoke-static {v1, v0}, Lcom/termux/shared/logger/Logger;->logVerbose(Ljava/lang/String;Ljava/lang/String;)V

    .line 572
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-static {v0}, Lcom/termux/shared/view/KeyboardUtils;->clearDisableSoftKeyboardFlags(Landroid/app/Activity;)V

    .line 573
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-static {v0}, Lcom/termux/shared/view/KeyboardUtils;->toggleSoftKeyboard(Landroid/content/Context;)V

    .line 576
    :goto_0
    return-void
.end method

.method public readAltKey()Z
    .locals 1

    .line 330
    sget-object v0, Lcom/termux/shared/termux/extrakeys/SpecialButton;->ALT:Lcom/termux/shared/termux/extrakeys/SpecialButton;

    invoke-virtual {p0, v0}, Lcom/termux/app/terminal/TermuxTerminalViewClient;->readExtraKeysSpecialButton(Lcom/termux/shared/termux/extrakeys/SpecialButton;)Z

    move-result v0

    return v0
.end method

.method public readControlKey()Z
    .locals 1

    .line 325
    sget-object v0, Lcom/termux/shared/termux/extrakeys/SpecialButton;->CTRL:Lcom/termux/shared/termux/extrakeys/SpecialButton;

    invoke-virtual {p0, v0}, Lcom/termux/app/terminal/TermuxTerminalViewClient;->readExtraKeysSpecialButton(Lcom/termux/shared/termux/extrakeys/SpecialButton;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mVirtualControlKeyDown:Z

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

.method public readExtraKeysSpecialButton(Lcom/termux/shared/termux/extrakeys/SpecialButton;)Z
    .locals 4
    .param p1, "specialButton"    # Lcom/termux/shared/termux/extrakeys/SpecialButton;

    .line 344
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->getExtraKeysView()Lcom/termux/shared/termux/extrakeys/ExtraKeysView;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 345
    :cond_0
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->getExtraKeysView()Lcom/termux/shared/termux/extrakeys/ExtraKeysView;

    move-result-object v0

    const/4 v2, 0x1

    invoke-virtual {v0, p1, v2}, Lcom/termux/shared/termux/extrakeys/ExtraKeysView;->readSpecialButton(Lcom/termux/shared/termux/extrakeys/SpecialButton;Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 346
    .local v0, "state":Ljava/lang/Boolean;
    if-nez v0, :cond_1

    .line 347
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Failed to read an unregistered "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " special button value from extra keys."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "TermuxTerminalViewClient"

    invoke-static {v3, v2}, Lcom/termux/shared/logger/Logger;->logError(Ljava/lang/String;Ljava/lang/String;)V

    .line 348
    return v1

    .line 350
    :cond_1
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    return v1
.end method

.method public readFnKey()Z
    .locals 1

    .line 340
    sget-object v0, Lcom/termux/shared/termux/extrakeys/SpecialButton;->FN:Lcom/termux/shared/termux/extrakeys/SpecialButton;

    invoke-virtual {p0, v0}, Lcom/termux/app/terminal/TermuxTerminalViewClient;->readExtraKeysSpecialButton(Lcom/termux/shared/termux/extrakeys/SpecialButton;)Z

    move-result v0

    return v0
.end method

.method public readShiftKey()Z
    .locals 1

    .line 335
    sget-object v0, Lcom/termux/shared/termux/extrakeys/SpecialButton;->SHIFT:Lcom/termux/shared/termux/extrakeys/SpecialButton;

    invoke-virtual {p0, v0}, Lcom/termux/app/terminal/TermuxTerminalViewClient;->readExtraKeysSpecialButton(Lcom/termux/shared/termux/extrakeys/SpecialButton;)Z

    move-result v0

    return v0
.end method

.method public reportIssueFromTranscript()V
    .locals 10

    .line 740
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->getCurrentSession()Lcom/termux/terminal/TerminalSession;

    move-result-object v0

    .line 741
    .local v0, "session":Lcom/termux/terminal/TerminalSession;
    if-nez v0, :cond_0

    return-void

    .line 743
    :cond_0
    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lcom/termux/shared/shell/ShellUtils;->getTerminalSessionTranscriptText(Lcom/termux/terminal/TerminalSession;ZZ)Ljava/lang/String;

    move-result-object v1

    .line 744
    .local v1, "transcriptText":Ljava/lang/String;
    if-nez v1, :cond_1

    return-void

    .line 746
    :cond_1
    iget-object v2, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    iget-object v3, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    sget v4, Lcom/termux/R$string;->msg_add_termux_debug_info:I

    .line 747
    invoke-virtual {v3, v4}, Lcom/termux/app/TermuxActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    iget-object v3, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    sget v5, Lcom/termux/shared/R$string;->action_yes:I

    .line 748
    invoke-virtual {v3, v5}, Lcom/termux/app/TermuxActivity;->getString(I)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Lcom/termux/app/terminal/TermuxTerminalViewClient$$ExternalSyntheticLambda4;

    invoke-direct {v6, p0, v1}, Lcom/termux/app/terminal/TermuxTerminalViewClient$$ExternalSyntheticLambda4;-><init>(Lcom/termux/app/terminal/TermuxTerminalViewClient;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    sget v7, Lcom/termux/shared/R$string;->action_no:I

    .line 749
    invoke-virtual {v3, v7}, Lcom/termux/app/TermuxActivity;->getString(I)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Lcom/termux/app/terminal/TermuxTerminalViewClient$$ExternalSyntheticLambda5;

    invoke-direct {v8, p0, v1}, Lcom/termux/app/terminal/TermuxTerminalViewClient$$ExternalSyntheticLambda5;-><init>(Lcom/termux/app/terminal/TermuxTerminalViewClient;Ljava/lang/String;)V

    .line 746
    const-string v3, "Termux Report Issue"

    const/4 v9, 0x0

    invoke-static/range {v2 .. v9}, Lcom/termux/shared/interact/MessageDialogUtils;->showMessage(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnDismissListener;)V

    .line 751
    return-void
.end method

.method public setSoftKeyboardState(ZZ)V
    .locals 5
    .param p1, "isStartup"    # Z
    .param p2, "isReloadTermuxProperties"    # Z

    .line 579
    const/4 v0, 0x0

    .line 589
    .local v0, "noShowKeyboard":Z
    iget-object v1, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    iget-object v2, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    .line 590
    invoke-virtual {v2}, Lcom/termux/app/TermuxActivity;->getPreferences()Lcom/termux/shared/termux/settings/preferences/TermuxAppSharedPreferences;

    move-result-object v2

    invoke-virtual {v2}, Lcom/termux/shared/termux/settings/preferences/TermuxAppSharedPreferences;->isSoftKeyboardEnabled()Z

    move-result v2

    iget-object v3, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    .line 591
    invoke-virtual {v3}, Lcom/termux/app/TermuxActivity;->getPreferences()Lcom/termux/shared/termux/settings/preferences/TermuxAppSharedPreferences;

    move-result-object v3

    invoke-virtual {v3}, Lcom/termux/shared/termux/settings/preferences/TermuxAppSharedPreferences;->isSoftKeyboardEnabledOnlyIfNoHardware()Z

    move-result v3

    .line 589
    invoke-static {v1, v2, v3}, Lcom/termux/shared/view/KeyboardUtils;->shouldSoftKeyboardBeDisabled(Landroid/content/Context;ZZ)Z

    move-result v1

    const/4 v2, 0x1

    const-string v3, "TermuxTerminalViewClient"

    if-eqz v1, :cond_0

    .line 592
    const-string v1, "Maintaining disabled soft keyboard"

    invoke-static {v3, v1}, Lcom/termux/shared/logger/Logger;->logVerbose(Ljava/lang/String;Ljava/lang/String;)V

    .line 593
    iget-object v1, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    iget-object v4, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v4}, Lcom/termux/app/TermuxActivity;->getTerminalView()Lcom/termux/view/TerminalView;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/termux/shared/view/KeyboardUtils;->disableSoftKeyboard(Landroid/app/Activity;Landroid/view/View;)V

    .line 594
    iget-object v1, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v1}, Lcom/termux/app/TermuxActivity;->getTerminalView()Lcom/termux/view/TerminalView;

    move-result-object v1

    invoke-virtual {v1}, Lcom/termux/view/TerminalView;->requestFocus()Z

    .line 595
    const/4 v0, 0x1

    .line 599
    if-eqz p1, :cond_1

    iget-object v1, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v1}, Lcom/termux/app/TermuxActivity;->isOnResumeAfterOnCreate()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 600
    iput-boolean v2, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mShowSoftKeyboardWithDelayOnce:Z

    goto :goto_0

    .line 603
    :cond_0
    iget-object v1, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-static {v1}, Lcom/termux/shared/view/KeyboardUtils;->setSoftInputModeAdjustResize(Landroid/app/Activity;)V

    .line 606
    iget-object v1, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-static {v1}, Lcom/termux/shared/view/KeyboardUtils;->clearDisableSoftKeyboardFlags(Landroid/app/Activity;)V

    .line 609
    if-eqz p1, :cond_1

    iget-object v1, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v1}, Lcom/termux/app/TermuxActivity;->getProperties()Lcom/termux/shared/termux/settings/properties/TermuxAppSharedProperties;

    move-result-object v1

    invoke-virtual {v1}, Lcom/termux/shared/termux/settings/properties/TermuxAppSharedProperties;->shouldSoftKeyboardBeHiddenOnStartup()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 610
    const-string v1, "Hiding soft keyboard on startup"

    invoke-static {v3, v1}, Lcom/termux/shared/logger/Logger;->logVerbose(Ljava/lang/String;Ljava/lang/String;)V

    .line 612
    iget-object v1, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-static {v1}, Lcom/termux/shared/view/KeyboardUtils;->setSoftKeyboardAlwaysHiddenFlags(Landroid/app/Activity;)V

    .line 614
    iget-object v1, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    iget-object v4, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v4}, Lcom/termux/app/TermuxActivity;->getTerminalView()Lcom/termux/view/TerminalView;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/termux/shared/view/KeyboardUtils;->hideSoftKeyboard(Landroid/content/Context;Landroid/view/View;)V

    .line 615
    iget-object v1, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v1}, Lcom/termux/app/TermuxActivity;->getTerminalView()Lcom/termux/view/TerminalView;

    move-result-object v1

    invoke-virtual {v1}, Lcom/termux/view/TerminalView;->requestFocus()Z

    .line 616
    const/4 v0, 0x1

    .line 618
    iput-boolean v2, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mShowSoftKeyboardIgnoreOnce:Z

    .line 622
    :cond_1
    :goto_0
    iget-object v1, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v1}, Lcom/termux/app/TermuxActivity;->getTerminalView()Lcom/termux/view/TerminalView;

    move-result-object v1

    new-instance v2, Lcom/termux/app/terminal/TermuxTerminalViewClient$1;

    invoke-direct {v2, p0}, Lcom/termux/app/terminal/TermuxTerminalViewClient$1;-><init>(Lcom/termux/app/terminal/TermuxTerminalViewClient;)V

    invoke-virtual {v1, v2}, Lcom/termux/view/TerminalView;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 646
    if-nez p2, :cond_2

    if-nez v0, :cond_2

    .line 652
    const-string v1, "Requesting TerminalView focus and showing soft keyboard"

    invoke-static {v3, v1}, Lcom/termux/shared/logger/Logger;->logVerbose(Ljava/lang/String;Ljava/lang/String;)V

    .line 653
    iget-object v1, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v1}, Lcom/termux/app/TermuxActivity;->getTerminalView()Lcom/termux/view/TerminalView;

    move-result-object v1

    invoke-virtual {v1}, Lcom/termux/view/TerminalView;->requestFocus()Z

    .line 654
    iget-object v1, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v1}, Lcom/termux/app/TermuxActivity;->getTerminalView()Lcom/termux/view/TerminalView;

    move-result-object v1

    invoke-direct {p0}, Lcom/termux/app/terminal/TermuxTerminalViewClient;->getShowSoftKeyboardRunnable()Ljava/lang/Runnable;

    move-result-object v2

    const-wide/16 v3, 0x12c

    invoke-virtual {v1, v2, v3, v4}, Lcom/termux/view/TerminalView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 656
    :cond_2
    return-void
.end method

.method public setTerminalCursorBlinkerState(Z)V
    .locals 3
    .param p1, "start"    # Z

    .line 670
    const/4 v0, 0x1

    if-eqz p1, :cond_1

    .line 672
    iget-object v1, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v1}, Lcom/termux/app/TermuxActivity;->getTerminalView()Lcom/termux/view/TerminalView;

    move-result-object v1

    iget-object v2, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v2}, Lcom/termux/app/TermuxActivity;->getProperties()Lcom/termux/shared/termux/settings/properties/TermuxAppSharedProperties;

    move-result-object v2

    invoke-virtual {v2}, Lcom/termux/shared/termux/settings/properties/TermuxAppSharedProperties;->getTerminalCursorBlinkRate()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/termux/view/TerminalView;->setTerminalCursorBlinkerRate(I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 673
    iget-object v1, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v1}, Lcom/termux/app/TermuxActivity;->getTerminalView()Lcom/termux/view/TerminalView;

    move-result-object v1

    invoke-virtual {v1, v0, v0}, Lcom/termux/view/TerminalView;->setTerminalCursorBlinkerState(ZZ)V

    goto :goto_0

    .line 675
    :cond_0
    const-string v0, "TermuxTerminalViewClient"

    const-string v1, "Failed to start cursor blinker"

    invoke-static {v0, v1}, Lcom/termux/shared/logger/Logger;->logError(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 678
    :cond_1
    iget-object v1, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v1}, Lcom/termux/app/TermuxActivity;->getTerminalView()Lcom/termux/view/TerminalView;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v0}, Lcom/termux/view/TerminalView;->setTerminalCursorBlinkerState(ZZ)V

    .line 680
    :goto_0
    return-void
.end method

.method public shareSelectedText()V
    .locals 5

    .line 698
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->getTerminalView()Lcom/termux/view/TerminalView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/termux/view/TerminalView;->getStoredSelectedText()Ljava/lang/String;

    move-result-object v0

    .line 699
    .local v0, "selectedText":Ljava/lang/String;
    invoke-static {v0}, Lcom/termux/shared/data/DataUtils;->isNullOrEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 700
    :cond_0
    iget-object v1, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    iget-object v2, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    sget v3, Lcom/termux/R$string;->title_share_selected_text:I

    invoke-virtual {v2, v3}, Lcom/termux/app/TermuxActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    sget v4, Lcom/termux/R$string;->title_share_selected_text_with:I

    .line 701
    invoke-virtual {v3, v4}, Lcom/termux/app/TermuxActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 700
    invoke-static {v1, v2, v0, v3}, Lcom/termux/shared/interact/ShareUtils;->shareText(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 702
    return-void
.end method

.method public shareSessionTranscript()V
    .locals 6

    .line 685
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->getCurrentSession()Lcom/termux/terminal/TerminalSession;

    move-result-object v0

    .line 686
    .local v0, "session":Lcom/termux/terminal/TerminalSession;
    if-nez v0, :cond_0

    return-void

    .line 688
    :cond_0
    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lcom/termux/shared/shell/ShellUtils;->getTerminalSessionTranscriptText(Lcom/termux/terminal/TerminalSession;ZZ)Ljava/lang/String;

    move-result-object v3

    .line 689
    .local v3, "transcriptText":Ljava/lang/String;
    if-nez v3, :cond_1

    return-void

    .line 692
    :cond_1
    const v4, 0x19000

    invoke-static {v3, v4, v1, v2, v1}, Lcom/termux/shared/data/DataUtils;->getTruncatedCommandOutput(Ljava/lang/String;IZZZ)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 693
    .end local v3    # "transcriptText":Ljava/lang/String;
    .local v1, "transcriptText":Ljava/lang/String;
    iget-object v2, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    iget-object v3, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    sget v4, Lcom/termux/R$string;->title_share_transcript:I

    invoke-virtual {v3, v4}, Lcom/termux/app/TermuxActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    sget v5, Lcom/termux/R$string;->title_share_transcript_with:I

    .line 694
    invoke-virtual {v4, v5}, Lcom/termux/app/TermuxActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 693
    invoke-static {v2, v3, v1, v4}, Lcom/termux/shared/interact/ShareUtils;->shareText(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 695
    return-void
.end method

.method public shouldBackButtonBeMappedToEscape()Z
    .locals 1

    .line 211
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->getProperties()Lcom/termux/shared/termux/settings/properties/TermuxAppSharedProperties;

    move-result-object v0

    invoke-virtual {v0}, Lcom/termux/shared/termux/settings/properties/TermuxAppSharedProperties;->isBackKeyTheEscapeKey()Z

    move-result v0

    return v0
.end method

.method public shouldEnforceCharBasedInput()Z
    .locals 1

    .line 216
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->getProperties()Lcom/termux/shared/termux/settings/properties/TermuxAppSharedProperties;

    move-result-object v0

    invoke-virtual {v0}, Lcom/termux/shared/termux/settings/properties/TermuxAppSharedProperties;->isEnforcingCharBasedInput()Z

    move-result v0

    return v0
.end method

.method public shouldUseCtrlSpaceWorkaround()Z
    .locals 1

    .line 221
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->getProperties()Lcom/termux/shared/termux/settings/properties/TermuxAppSharedProperties;

    move-result-object v0

    invoke-virtual {v0}, Lcom/termux/shared/termux/settings/properties/TermuxAppSharedProperties;->isUsingCtrlSpaceWorkaround()Z

    move-result v0

    return v0
.end method

.method public showQuickCommands()V
    .locals 1

    .line 365
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->showQuickCommands()V

    .line 366
    return-void
.end method

.method public showUrlSelection()V
    .locals 6

    .line 705
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->getCurrentSession()Lcom/termux/terminal/TerminalSession;

    move-result-object v0

    .line 706
    .local v0, "session":Lcom/termux/terminal/TerminalSession;
    if-nez v0, :cond_0

    return-void

    .line 708
    :cond_0
    const/4 v1, 0x1

    invoke-static {v0, v1, v1}, Lcom/termux/shared/shell/ShellUtils;->getTerminalSessionTranscriptText(Lcom/termux/terminal/TerminalSession;ZZ)Ljava/lang/String;

    move-result-object v1

    .line 710
    .local v1, "text":Ljava/lang/String;
    invoke-static {v1}, Lcom/termux/shared/termux/data/TermuxUrlUtils;->extractUrls(Ljava/lang/String;)Ljava/util/LinkedHashSet;

    move-result-object v2

    .line 711
    .local v2, "urlSet":Ljava/util/LinkedHashSet;, "Ljava/util/LinkedHashSet<Ljava/lang/CharSequence;>;"
    invoke-virtual {v2}, Ljava/util/LinkedHashSet;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 712
    new-instance v3, Landroid/app/AlertDialog$Builder;

    iget-object v4, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-direct {v3, v4}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    sget v4, Lcom/termux/R$string;->title_select_url_none_found:I

    invoke-virtual {v3, v4}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    invoke-virtual {v3}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 713
    return-void

    .line 716
    :cond_1
    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/CharSequence;

    invoke-virtual {v2, v3}, Ljava/util/LinkedHashSet;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/CharSequence;

    .line 717
    .local v3, "urls":[Ljava/lang/CharSequence;
    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    invoke-static {v4}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    .line 720
    new-instance v4, Landroid/app/AlertDialog$Builder;

    iget-object v5, p0, Lcom/termux/app/terminal/TermuxTerminalViewClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-direct {v4, v5}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v5, Lcom/termux/app/terminal/TermuxTerminalViewClient$$ExternalSyntheticLambda0;

    invoke-direct {v5, p0, v3}, Lcom/termux/app/terminal/TermuxTerminalViewClient$$ExternalSyntheticLambda0;-><init>(Lcom/termux/app/terminal/TermuxTerminalViewClient;[Ljava/lang/CharSequence;)V

    invoke-virtual {v4, v3, v5}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    sget v5, Lcom/termux/R$string;->title_select_url_dialog:I

    .line 723
    invoke-virtual {v4, v5}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    invoke-virtual {v4}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v4

    .line 726
    .local v4, "dialog":Landroid/app/AlertDialog;
    new-instance v5, Lcom/termux/app/terminal/TermuxTerminalViewClient$$ExternalSyntheticLambda1;

    invoke-direct {v5, p0, v4, v3}, Lcom/termux/app/terminal/TermuxTerminalViewClient$$ExternalSyntheticLambda1;-><init>(Lcom/termux/app/terminal/TermuxTerminalViewClient;Landroid/app/AlertDialog;[Ljava/lang/CharSequence;)V

    invoke-virtual {v4, v5}, Landroid/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 736
    invoke-virtual {v4}, Landroid/app/AlertDialog;->show()V

    .line 737
    return-void
.end method
