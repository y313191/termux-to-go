.class public Lcom/termux/shared/termux/terminal/io/TerminalExtraKeys;
.super Ljava/lang/Object;
.source "TerminalExtraKeys.java"

# interfaces
.implements Lcom/termux/shared/termux/extrakeys/ExtraKeysView$IExtraKeysView;


# instance fields
.field private final mTerminalView:Lcom/termux/view/TerminalView;


# direct methods
.method public constructor <init>(Lcom/termux/view/TerminalView;)V
    .locals 0
    .param p1, "terminalView"    # Lcom/termux/view/TerminalView;

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput-object p1, p0, Lcom/termux/shared/termux/terminal/io/TerminalExtraKeys;->mTerminalView:Lcom/termux/view/TerminalView;

    .line 25
    return-void
.end method


# virtual methods
.method synthetic lambda$onTerminalExtraKeyButtonClick$0$com-termux-shared-termux-terminal-io-TerminalExtraKeys(ZZI)V
    .locals 2
    .param p1, "ctrlDown"    # Z
    .param p2, "altDown"    # Z
    .param p3, "codePoint"    # I

    .line 70
    iget-object v0, p0, Lcom/termux/shared/termux/terminal/io/TerminalExtraKeys;->mTerminalView:Lcom/termux/view/TerminalView;

    const/4 v1, -0x1

    invoke-virtual {v0, v1, p3, p1, p2}, Lcom/termux/view/TerminalView;->inputCodePoint(IIZZ)V

    .line 71
    return-void
.end method

.method public onExtraKeyButtonClick(Landroid/view/View;Lcom/termux/shared/termux/extrakeys/ExtraKeyButton;Lcom/google/android/material/button/MaterialButton;)V
    .locals 20
    .param p1, "view"    # Landroid/view/View;
    .param p2, "buttonInfo"    # Lcom/termux/shared/termux/extrakeys/ExtraKeyButton;
    .param p3, "button"    # Lcom/google/android/material/button/MaterialButton;

    .line 29
    invoke-virtual/range {p2 .. p2}, Lcom/termux/shared/termux/extrakeys/ExtraKeyButton;->isMacro()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 30
    invoke-virtual/range {p2 .. p2}, Lcom/termux/shared/termux/extrakeys/ExtraKeyButton;->getKey()Ljava/lang/String;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 31
    .local v0, "keys":[Ljava/lang/String;
    const/4 v1, 0x0

    .line 32
    .local v1, "ctrlDown":Z
    const/4 v2, 0x0

    .line 33
    .local v2, "altDown":Z
    const/4 v3, 0x0

    .line 34
    .local v3, "shiftDown":Z
    const/4 v4, 0x0

    .line 35
    .local v4, "fnDown":Z
    array-length v5, v0

    const/4 v6, 0x0

    move v10, v1

    move v11, v2

    move v12, v3

    move v13, v4

    .end local v1    # "ctrlDown":Z
    .end local v2    # "altDown":Z
    .end local v3    # "shiftDown":Z
    .end local v4    # "fnDown":Z
    .local v10, "ctrlDown":Z
    .local v11, "altDown":Z
    .local v12, "shiftDown":Z
    .local v13, "fnDown":Z
    :goto_0
    if-ge v6, v5, :cond_4

    aget-object v9, v0, v6

    .line 36
    .local v9, "key":Ljava/lang/String;
    sget-object v1, Lcom/termux/shared/termux/extrakeys/SpecialButton;->CTRL:Lcom/termux/shared/termux/extrakeys/SpecialButton;

    invoke-virtual {v1}, Lcom/termux/shared/termux/extrakeys/SpecialButton;->getKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 37
    const/4 v1, 0x1

    move v10, v1

    .end local v10    # "ctrlDown":Z
    .restart local v1    # "ctrlDown":Z
    goto :goto_1

    .line 38
    .end local v1    # "ctrlDown":Z
    .restart local v10    # "ctrlDown":Z
    :cond_0
    sget-object v1, Lcom/termux/shared/termux/extrakeys/SpecialButton;->ALT:Lcom/termux/shared/termux/extrakeys/SpecialButton;

    invoke-virtual {v1}, Lcom/termux/shared/termux/extrakeys/SpecialButton;->getKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 39
    const/4 v1, 0x1

    move v11, v1

    .end local v11    # "altDown":Z
    .local v1, "altDown":Z
    goto :goto_1

    .line 40
    .end local v1    # "altDown":Z
    .restart local v11    # "altDown":Z
    :cond_1
    sget-object v1, Lcom/termux/shared/termux/extrakeys/SpecialButton;->SHIFT:Lcom/termux/shared/termux/extrakeys/SpecialButton;

    invoke-virtual {v1}, Lcom/termux/shared/termux/extrakeys/SpecialButton;->getKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 41
    const/4 v1, 0x1

    move v12, v1

    .end local v12    # "shiftDown":Z
    .local v1, "shiftDown":Z
    goto :goto_1

    .line 42
    .end local v1    # "shiftDown":Z
    .restart local v12    # "shiftDown":Z
    :cond_2
    sget-object v1, Lcom/termux/shared/termux/extrakeys/SpecialButton;->FN:Lcom/termux/shared/termux/extrakeys/SpecialButton;

    invoke-virtual {v1}, Lcom/termux/shared/termux/extrakeys/SpecialButton;->getKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 43
    const/4 v1, 0x1

    move v13, v1

    .end local v13    # "fnDown":Z
    .local v1, "fnDown":Z
    goto :goto_1

    .line 45
    .end local v1    # "fnDown":Z
    .restart local v13    # "fnDown":Z
    :cond_3
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    invoke-virtual/range {v7 .. v13}, Lcom/termux/shared/termux/terminal/io/TerminalExtraKeys;->onTerminalExtraKeyButtonClick(Landroid/view/View;Ljava/lang/String;ZZZZ)V

    .line 46
    const/4 v1, 0x0

    .end local v10    # "ctrlDown":Z
    .local v1, "ctrlDown":Z
    const/4 v2, 0x0

    .end local v11    # "altDown":Z
    .restart local v2    # "altDown":Z
    const/4 v3, 0x0

    .end local v12    # "shiftDown":Z
    .restart local v3    # "shiftDown":Z
    const/4 v4, 0x0

    move v10, v1

    move v11, v2

    move v12, v3

    move v13, v4

    .line 35
    .end local v1    # "ctrlDown":Z
    .end local v2    # "altDown":Z
    .end local v3    # "shiftDown":Z
    .end local v9    # "key":Ljava/lang/String;
    .restart local v10    # "ctrlDown":Z
    .restart local v11    # "altDown":Z
    .restart local v12    # "shiftDown":Z
    :goto_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 49
    .end local v0    # "keys":[Ljava/lang/String;
    .end local v10    # "ctrlDown":Z
    .end local v11    # "altDown":Z
    .end local v12    # "shiftDown":Z
    .end local v13    # "fnDown":Z
    :cond_4
    goto :goto_2

    .line 50
    :cond_5
    invoke-virtual/range {p2 .. p2}, Lcom/termux/shared/termux/extrakeys/ExtraKeyButton;->getKey()Ljava/lang/String;

    move-result-object v15

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    move-object/from16 v13, p0

    move-object/from16 v14, p1

    invoke-virtual/range {v13 .. v19}, Lcom/termux/shared/termux/terminal/io/TerminalExtraKeys;->onTerminalExtraKeyButtonClick(Landroid/view/View;Ljava/lang/String;ZZZZ)V

    .line 52
    :goto_2
    return-void
.end method

.method protected onTerminalExtraKeyButtonClick(Landroid/view/View;Ljava/lang/String;ZZZZ)V
    .locals 14
    .param p1, "view"    # Landroid/view/View;
    .param p2, "key"    # Ljava/lang/String;
    .param p3, "ctrlDown"    # Z
    .param p4, "altDown"    # Z
    .param p5, "shiftDown"    # Z
    .param p6, "fnDown"    # Z

    .line 55
    move-object/from16 v0, p2

    move/from16 v1, p3

    move/from16 v2, p4

    sget-object v3, Lcom/termux/shared/termux/extrakeys/ExtraKeysConstants;->PRIMARY_KEY_CODES_FOR_STRINGS:Ljava/util/Map;

    invoke-interface {v3, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 56
    sget-object v3, Lcom/termux/shared/termux/extrakeys/ExtraKeysConstants;->PRIMARY_KEY_CODES_FOR_STRINGS:Ljava/util/Map;

    invoke-interface {v3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    .line 57
    .local v3, "keyCode":Ljava/lang/Integer;
    if-nez v3, :cond_0

    return-void

    .line 58
    :cond_0
    const/4 v4, 0x0

    .line 59
    .local v4, "metaState":I
    if-eqz v1, :cond_1

    or-int/lit16 v4, v4, 0x3000

    .line 60
    :cond_1
    if-eqz v2, :cond_2

    or-int/lit8 v4, v4, 0x12

    .line 61
    :cond_2
    if-eqz p5, :cond_3

    or-int/lit8 v4, v4, 0x41

    .line 62
    :cond_3
    if-eqz p6, :cond_4

    or-int/lit8 v4, v4, 0x8

    :cond_4
    move v13, v4

    .line 64
    .end local v4    # "metaState":I
    .local v13, "metaState":I
    new-instance v5, Landroid/view/KeyEvent;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v11

    const/4 v12, 0x0

    const-wide/16 v6, 0x0

    const-wide/16 v8, 0x0

    const/4 v10, 0x1

    invoke-direct/range {v5 .. v13}, Landroid/view/KeyEvent;-><init>(JJIIII)V

    .line 65
    .local v5, "keyEvent":Landroid/view/KeyEvent;
    iget-object v4, p0, Lcom/termux/shared/termux/terminal/io/TerminalExtraKeys;->mTerminalView:Lcom/termux/view/TerminalView;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-virtual {v4, v6, v5}, Lcom/termux/view/TerminalView;->onKeyDown(ILandroid/view/KeyEvent;)Z

    .line 66
    .end local v3    # "keyCode":Ljava/lang/Integer;
    .end local v5    # "keyEvent":Landroid/view/KeyEvent;
    .end local v13    # "metaState":I
    goto :goto_0

    .line 68
    :cond_5
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x18

    if-lt v3, v4, :cond_6

    .line 69
    invoke-static {v0}, Lcom/termux/shared/termux/terminal/io/TerminalExtraKeys$$ExternalSyntheticAPIConversion0;->m(Ljava/lang/String;)Lj$/util/stream/IntStream;

    move-result-object v3

    new-instance v4, Lcom/termux/shared/termux/terminal/io/TerminalExtraKeys$$ExternalSyntheticLambda1;

    invoke-direct {v4, p0, v1, v2}, Lcom/termux/shared/termux/terminal/io/TerminalExtraKeys$$ExternalSyntheticLambda1;-><init>(Lcom/termux/shared/termux/terminal/io/TerminalExtraKeys;ZZ)V

    invoke-interface {v3, v4}, Lj$/util/stream/IntStream;->forEach(Lj$/util/function/IntConsumer;)V

    goto :goto_0

    .line 73
    :cond_6
    iget-object v3, p0, Lcom/termux/shared/termux/terminal/io/TerminalExtraKeys;->mTerminalView:Lcom/termux/view/TerminalView;

    invoke-virtual {v3}, Lcom/termux/view/TerminalView;->getCurrentSession()Lcom/termux/terminal/TerminalSession;

    move-result-object v3

    .line 74
    .local v3, "session":Lcom/termux/terminal/TerminalSession;
    if-eqz v3, :cond_7

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_7

    .line 75
    invoke-virtual {v3, v0}, Lcom/termux/terminal/TerminalSession;->write(Ljava/lang/String;)V

    .line 78
    .end local v3    # "session":Lcom/termux/terminal/TerminalSession;
    :cond_7
    :goto_0
    return-void
.end method

.method public performExtraKeyButtonHapticFeedback(Landroid/view/View;Lcom/termux/shared/termux/extrakeys/ExtraKeyButton;Lcom/google/android/material/button/MaterialButton;)Z
    .locals 1
    .param p1, "view"    # Landroid/view/View;
    .param p2, "buttonInfo"    # Lcom/termux/shared/termux/extrakeys/ExtraKeyButton;
    .param p3, "button"    # Lcom/google/android/material/button/MaterialButton;

    .line 82
    const/4 v0, 0x0

    return v0
.end method
