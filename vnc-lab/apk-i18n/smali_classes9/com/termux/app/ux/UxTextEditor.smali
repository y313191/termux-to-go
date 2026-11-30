.class public final Lcom/termux/app/ux/UxTextEditor;
.super Ljava/lang/Object;
.source "UxTextEditor.java"


# static fields
.field private static final LARGE_FILE_BYTES:I = 0x200000


# instance fields
.field private final mActivity:Lcom/termux/app/ux/UxShellActivity;

.field private mDirty:Z

.field private mFile:Ljava/io/File;

.field private mOriginal:Ljava/lang/String;

.field private final mParent:Landroid/view/ViewGroup;

.field private mRoot:Landroid/view/View;

.field private mSaveButton:Landroid/widget/TextView;

.field private mStatus:Landroid/widget/TextView;

.field private mText:Landroid/widget/EditText;

.field private mTitle:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Lcom/termux/app/ux/UxShellActivity;Landroid/view/ViewGroup;)V
    .locals 0
    .param p1, "activity"    # Lcom/termux/app/ux/UxShellActivity;
    .param p2, "parent"    # Landroid/view/ViewGroup;

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    iput-object p1, p0, Lcom/termux/app/ux/UxTextEditor;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    .line 53
    iput-object p2, p0, Lcom/termux/app/ux/UxTextEditor;->mParent:Landroid/view/ViewGroup;

    .line 54
    return-void
.end method

.method static synthetic access$002(Lcom/termux/app/ux/UxTextEditor;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/termux/app/ux/UxTextEditor;
    .param p1, "x1"    # Z

    .line 33
    iput-boolean p1, p0, Lcom/termux/app/ux/UxTextEditor;->mDirty:Z

    return p1
.end method

.method static synthetic access$100(Lcom/termux/app/ux/UxTextEditor;)V
    .locals 0
    .param p0, "x0"    # Lcom/termux/app/ux/UxTextEditor;

    .line 33
    invoke-direct {p0}, Lcom/termux/app/ux/UxTextEditor;->updateStatus()V

    return-void
.end method

.method private build()V
    .locals 4

    .line 112
    iget-object v0, p0, Lcom/termux/app/ux/UxTextEditor;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/termux/R$layout;->ux_editor:I

    iget-object v2, p0, Lcom/termux/app/ux/UxTextEditor;->mParent:Landroid/view/ViewGroup;

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/app/ux/UxTextEditor;->mRoot:Landroid/view/View;

    .line 113
    iget-object v0, p0, Lcom/termux/app/ux/UxTextEditor;->mParent:Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/termux/app/ux/UxTextEditor;->mRoot:Landroid/view/View;

    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 115
    iget-object v0, p0, Lcom/termux/app/ux/UxTextEditor;->mRoot:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 117
    iget-object v0, p0, Lcom/termux/app/ux/UxTextEditor;->mRoot:Landroid/view/View;

    sget v1, Lcom/termux/R$id;->ux_editor_text:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/termux/app/ux/UxTextEditor;->mText:Landroid/widget/EditText;

    .line 118
    iget-object v0, p0, Lcom/termux/app/ux/UxTextEditor;->mRoot:Landroid/view/View;

    sget v1, Lcom/termux/R$id;->ux_editor_title:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/termux/app/ux/UxTextEditor;->mTitle:Landroid/widget/TextView;

    .line 119
    iget-object v0, p0, Lcom/termux/app/ux/UxTextEditor;->mRoot:Landroid/view/View;

    sget v1, Lcom/termux/R$id;->ux_editor_status:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/termux/app/ux/UxTextEditor;->mStatus:Landroid/widget/TextView;

    .line 120
    iget-object v0, p0, Lcom/termux/app/ux/UxTextEditor;->mRoot:Landroid/view/View;

    sget v1, Lcom/termux/R$id;->ux_editor_save:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/termux/app/ux/UxTextEditor;->mSaveButton:Landroid/widget/TextView;

    .line 122
    iget-object v0, p0, Lcom/termux/app/ux/UxTextEditor;->mRoot:Landroid/view/View;

    sget v1, Lcom/termux/R$id;->ux_editor_close:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/termux/app/ux/UxTextEditor$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxTextEditor$$ExternalSyntheticLambda0;-><init>(Lcom/termux/app/ux/UxTextEditor;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 123
    iget-object v0, p0, Lcom/termux/app/ux/UxTextEditor;->mSaveButton:Landroid/widget/TextView;

    new-instance v1, Lcom/termux/app/ux/UxTextEditor$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxTextEditor$$ExternalSyntheticLambda1;-><init>(Lcom/termux/app/ux/UxTextEditor;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 125
    iget-object v0, p0, Lcom/termux/app/ux/UxTextEditor;->mText:Landroid/widget/EditText;

    new-instance v1, Lcom/termux/app/ux/UxTextEditor$1;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxTextEditor$1;-><init>(Lcom/termux/app/ux/UxTextEditor;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 133
    return-void
.end method

.method private hide()V
    .locals 3

    .line 174
    iget-object v0, p0, Lcom/termux/app/ux/UxTextEditor;->mRoot:Landroid/view/View;

    if-nez v0, :cond_0

    return-void

    .line 175
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxTextEditor;->mRoot:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 176
    iget-object v0, p0, Lcom/termux/app/ux/UxTextEditor;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxShellActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 177
    .local v0, "imm":Landroid/view/inputmethod/InputMethodManager;
    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/termux/app/ux/UxTextEditor;->mText:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 180
    :cond_1
    iget-object v1, p0, Lcom/termux/app/ux/UxTextEditor;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v1}, Lcom/termux/app/ux/UxShellActivity;->refreshFilesPage()V

    .line 181
    return-void
.end method

.method private openNow(Ljava/io/File;)V
    .locals 8
    .param p1, "file"    # Ljava/io/File;

    .line 84
    const/4 v0, 0x1

    const/4 v1, 0x0

    :try_start_0
    invoke-static {p1}, Lcom/termux/app/ux/UxTextEditor;->readFile(Ljava/io/File;)Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 88
    .local v2, "content":Ljava/lang/String;
    nop

    .line 90
    iput-object p1, p0, Lcom/termux/app/ux/UxTextEditor;->mFile:Ljava/io/File;

    .line 91
    iput-object v2, p0, Lcom/termux/app/ux/UxTextEditor;->mOriginal:Ljava/lang/String;

    .line 92
    iput-boolean v1, p0, Lcom/termux/app/ux/UxTextEditor;->mDirty:Z

    .line 94
    iget-object v3, p0, Lcom/termux/app/ux/UxTextEditor;->mRoot:Landroid/view/View;

    if-nez v3, :cond_0

    invoke-direct {p0}, Lcom/termux/app/ux/UxTextEditor;->build()V

    .line 95
    :cond_0
    iget-object v3, p0, Lcom/termux/app/ux/UxTextEditor;->mTitle:Landroid/widget/TextView;

    iget-object v4, p0, Lcom/termux/app/ux/UxTextEditor;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    sget v5, Lcom/termux/R$string;->ux_file_edit_title:I

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    new-array v7, v0, [Ljava/lang/Object;

    aput-object v6, v7, v1

    invoke-virtual {v4, v5, v7}, Lcom/termux/app/ux/UxShellActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 98
    iget-object v3, p0, Lcom/termux/app/ux/UxTextEditor;->mText:Landroid/widget/EditText;

    invoke-virtual {v3, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 99
    iget-object v3, p0, Lcom/termux/app/ux/UxTextEditor;->mText:Landroid/widget/EditText;

    invoke-virtual {v3, v1}, Landroid/widget/EditText;->setSelection(I)V

    .line 100
    iput-boolean v1, p0, Lcom/termux/app/ux/UxTextEditor;->mDirty:Z

    .line 101
    invoke-direct {p0}, Lcom/termux/app/ux/UxTextEditor;->updateStatus()V

    .line 103
    iget-object v3, p0, Lcom/termux/app/ux/UxTextEditor;->mRoot:Landroid/view/View;

    invoke-virtual {v3, v1}, Landroid/view/View;->setVisibility(I)V

    .line 104
    iget-object v1, p0, Lcom/termux/app/ux/UxTextEditor;->mRoot:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->bringToFront()V

    .line 105
    iget-object v1, p0, Lcom/termux/app/ux/UxTextEditor;->mText:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->requestFocus()Z

    .line 107
    iget-object v1, p0, Lcom/termux/app/ux/UxTextEditor;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    const-string v3, "input_method"

    invoke-virtual {v1, v3}, Lcom/termux/app/ux/UxShellActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/inputmethod/InputMethodManager;

    .line 108
    .local v1, "imm":Landroid/view/inputmethod/InputMethodManager;
    if-eqz v1, :cond_1

    iget-object v3, p0, Lcom/termux/app/ux/UxTextEditor;->mText:Landroid/widget/EditText;

    invoke-virtual {v1, v3, v0}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    .line 109
    :cond_1
    return-void

    .line 85
    .end local v1    # "imm":Landroid/view/inputmethod/InputMethodManager;
    .end local v2    # "content":Ljava/lang/String;
    :catch_0
    move-exception v2

    .line 86
    .local v2, "e":Ljava/lang/Exception;
    iget-object v3, p0, Lcom/termux/app/ux/UxTextEditor;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    iget-object v4, p0, Lcom/termux/app/ux/UxTextEditor;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    sget v5, Lcom/termux/R$string;->ux_file_read_failed:I

    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v6

    new-array v0, v0, [Ljava/lang/Object;

    aput-object v6, v0, v1

    invoke-virtual {v4, v5, v0}, Lcom/termux/app/ux/UxShellActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V

    .line 87
    return-void
.end method

.method static readFile(Ljava/io/File;)Ljava/lang/String;
    .locals 6
    .param p0, "file"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 221
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 222
    .local v0, "sb":Ljava/lang/StringBuilder;
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, v3, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 224
    .local v1, "reader":Ljava/io/BufferedReader;
    const/16 v2, 0x2000

    :try_start_0
    new-array v2, v2, [C

    .line 226
    .local v2, "buffer":[C
    :goto_0
    invoke-virtual {v1, v2}, Ljava/io/BufferedReader;->read([C)I

    move-result v3

    move v4, v3

    .local v4, "read":I
    const/4 v5, 0x0

    if-ltz v3, :cond_0

    invoke-virtual {v0, v2, v5, v4}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 227
    .end local v2    # "buffer":[C
    .end local v4    # "read":I
    :cond_0
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    .line 228
    .end local v1    # "reader":Ljava/io/BufferedReader;
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_1

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v1

    const v2, 0xfeff

    if-ne v1, v2, :cond_1

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->deleteCharAt(I)Ljava/lang/StringBuilder;

    .line 229
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 222
    .restart local v1    # "reader":Ljava/io/BufferedReader;
    :catchall_0
    move-exception v2

    :try_start_1
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v3

    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v2
.end method

.method private updateStatus()V
    .locals 14

    .line 184
    iget-object v0, p0, Lcom/termux/app/ux/UxTextEditor;->mText:Landroid/widget/EditText;

    if-nez v0, :cond_0

    return-void

    .line 185
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxTextEditor;->mText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    .line 186
    .local v0, "text":Landroid/text/Editable;
    if-nez v0, :cond_1

    return-void

    .line 188
    :cond_1
    iget-object v1, p0, Lcom/termux/app/ux/UxTextEditor;->mText:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getSelectionStart()I

    move-result v1

    const/4 v2, 0x0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 192
    .local v1, "caret":I
    const/4 v3, 0x1

    .line 193
    .local v3, "lines":I
    const/4 v4, 0x1

    .line 194
    .local v4, "line":I
    const/4 v5, 0x1

    .line 195
    .local v5, "column":I
    invoke-interface {v0}, Landroid/text/Editable;->length()I

    move-result v6

    invoke-static {v1, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 196
    .local v6, "limit":I
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_0
    const/16 v8, 0xa

    if-ge v7, v6, :cond_3

    .line 197
    invoke-interface {v0, v7}, Landroid/text/Editable;->charAt(I)C

    move-result v9

    if-ne v9, v8, :cond_2

    add-int/lit8 v3, v3, 0x1

    add-int/lit8 v4, v4, 0x1

    const/4 v5, 0x1

    goto :goto_1

    .line 198
    :cond_2
    add-int/lit8 v5, v5, 0x1

    .line 196
    :goto_1
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 201
    .end local v7    # "i":I
    :cond_3
    move v7, v6

    .restart local v7    # "i":I
    :goto_2
    invoke-interface {v0}, Landroid/text/Editable;->length()I

    move-result v9

    if-ge v7, v9, :cond_5

    .line 202
    invoke-interface {v0, v7}, Landroid/text/Editable;->charAt(I)C

    move-result v9

    if-ne v9, v8, :cond_4

    add-int/lit8 v3, v3, 0x1

    .line 201
    :cond_4
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    .line 204
    .end local v7    # "i":I
    :cond_5
    if-nez v1, :cond_6

    const/4 v4, 0x1

    const/4 v5, 0x1

    .line 206
    :cond_6
    iget-boolean v7, p0, Lcom/termux/app/ux/UxTextEditor;->mDirty:Z

    if-eqz v7, :cond_7

    const-string v7, " \u00b7 \u672a\u4fdd\u5b58"

    goto :goto_3

    :cond_7
    const-string v7, ""

    .line 207
    .local v7, "state":Ljava/lang/String;
    :goto_3
    iget-object v8, p0, Lcom/termux/app/ux/UxTextEditor;->mStatus:Landroid/widget/TextView;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v9

    .line 208
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const/4 v13, 0x4

    new-array v13, v13, [Ljava/lang/Object;

    aput-object v10, v13, v2

    const/4 v2, 0x1

    aput-object v11, v13, v2

    const/4 v2, 0x2

    aput-object v12, v13, v2

    const/4 v2, 0x3

    aput-object v7, v13, v2

    .line 207
    const-string v2, "%d \u884c \u00b7 \u7b2c %d \u884c\u7b2c %d \u5217%s"

    invoke-static {v9, v2, v13}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v8, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 209
    iget-object v2, p0, Lcom/termux/app/ux/UxTextEditor;->mSaveButton:Landroid/widget/TextView;

    iget-boolean v8, p0, Lcom/termux/app/ux/UxTextEditor;->mDirty:Z

    if-eqz v8, :cond_8

    const/high16 v8, 0x3f800000    # 1.0f

    goto :goto_4

    :cond_8
    const/high16 v8, 0x3f000000    # 0.5f

    :goto_4
    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setAlpha(F)V

    .line 210
    return-void
.end method

.method static writeFile(Ljava/io/File;Ljava/lang/String;)V
    .locals 3
    .param p0, "file"    # Ljava/io/File;
    .param p1, "content"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 234
    new-instance v0, Ljava/io/OutputStreamWriter;

    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, v1, v2}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)V

    .line 236
    .local v0, "writer":Ljava/io/Writer;
    :try_start_0
    invoke-virtual {v0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 237
    invoke-virtual {v0}, Ljava/io/Writer;->close()V

    .line 238
    .end local v0    # "writer":Ljava/io/Writer;
    return-void

    .line 234
    .restart local v0    # "writer":Ljava/io/Writer;
    :catchall_0
    move-exception v1

    :try_start_1
    invoke-virtual {v0}, Ljava/io/Writer;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v1
.end method


# virtual methods
.method public attemptClose()V
    .locals 3

    .line 156
    invoke-virtual {p0}, Lcom/termux/app/ux/UxTextEditor;->isOpen()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 158
    :cond_0
    iget-boolean v0, p0, Lcom/termux/app/ux/UxTextEditor;->mDirty:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/termux/app/ux/UxTextEditor;->mText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/termux/app/ux/UxTextEditor;->mOriginal:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 159
    new-instance v0, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    iget-object v1, p0, Lcom/termux/app/ux/UxTextEditor;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;-><init>(Landroid/content/Context;)V

    sget v1, Lcom/termux/R$string;->ux_file_discard:I

    .line 160
    invoke-virtual {v0, v1}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setTitle(I)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v0

    sget v1, Lcom/termux/R$string;->ux_file_discard_msg:I

    .line 161
    invoke-virtual {v0, v1}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setMessage(I)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v0

    sget v1, Lcom/termux/R$string;->ux_file_save:I

    new-instance v2, Lcom/termux/app/ux/UxTextEditor$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0}, Lcom/termux/app/ux/UxTextEditor$$ExternalSyntheticLambda2;-><init>(Lcom/termux/app/ux/UxTextEditor;)V

    .line 162
    invoke-virtual {v0, v1, v2}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v0

    sget v1, Lcom/termux/R$string;->ux_file_continue_edit:I

    .line 165
    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setNeutralButton(ILandroid/content/DialogInterface$OnClickListener;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v0

    sget v1, Lcom/termux/R$string;->ux_file_discard_confirm:I

    new-instance v2, Lcom/termux/app/ux/UxTextEditor$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0}, Lcom/termux/app/ux/UxTextEditor$$ExternalSyntheticLambda3;-><init>(Lcom/termux/app/ux/UxTextEditor;)V

    .line 166
    invoke-virtual {v0, v1, v2}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v0

    .line 167
    invoke-virtual {v0}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->show()Landroidx/appcompat/app/AlertDialog;

    .line 168
    return-void

    .line 170
    :cond_1
    invoke-direct {p0}, Lcom/termux/app/ux/UxTextEditor;->hide()V

    .line 171
    return-void
.end method

.method public isOpen()Z
    .locals 1

    .line 58
    iget-object v0, p0, Lcom/termux/app/ux/UxTextEditor;->mRoot:Landroid/view/View;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/UxTextEditor;->mRoot:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method synthetic lambda$attemptClose$3$com-termux-app-ux-UxTextEditor(Landroid/content/DialogInterface;I)V
    .locals 1
    .param p1, "d"    # Landroid/content/DialogInterface;
    .param p2, "w"    # I

    .line 163
    invoke-virtual {p0}, Lcom/termux/app/ux/UxTextEditor;->save()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/termux/app/ux/UxTextEditor;->hide()V

    .line 164
    :cond_0
    return-void
.end method

.method synthetic lambda$attemptClose$4$com-termux-app-ux-UxTextEditor(Landroid/content/DialogInterface;I)V
    .locals 0
    .param p1, "d"    # Landroid/content/DialogInterface;
    .param p2, "w"    # I

    .line 166
    invoke-direct {p0}, Lcom/termux/app/ux/UxTextEditor;->hide()V

    return-void
.end method

.method synthetic lambda$build$1$com-termux-app-ux-UxTextEditor(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 122
    invoke-virtual {p0}, Lcom/termux/app/ux/UxTextEditor;->attemptClose()V

    return-void
.end method

.method synthetic lambda$build$2$com-termux-app-ux-UxTextEditor(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 123
    invoke-virtual {p0}, Lcom/termux/app/ux/UxTextEditor;->save()Z

    return-void
.end method

.method synthetic lambda$open$0$com-termux-app-ux-UxTextEditor(Ljava/io/File;Landroid/content/DialogInterface;I)V
    .locals 0
    .param p1, "file"    # Ljava/io/File;
    .param p2, "d"    # Landroid/content/DialogInterface;
    .param p3, "w"    # I

    .line 73
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxTextEditor;->openNow(Ljava/io/File;)V

    return-void
.end method

.method public open(Ljava/io/File;)V
    .locals 6
    .param p1, "file"    # Ljava/io/File;

    .line 66
    if-nez p1, :cond_0

    return-void

    .line 68
    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/32 v2, 0x200000

    cmp-long v4, v0, v2

    if-lez v4, :cond_1

    .line 69
    new-instance v0, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    iget-object v1, p0, Lcom/termux/app/ux/UxTextEditor;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;-><init>(Landroid/content/Context;)V

    .line 70
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setTitle(Ljava/lang/CharSequence;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/termux/app/ux/UxTextEditor;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    sget v2, Lcom/termux/R$string;->ux_file_too_large:I

    .line 72
    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/termux/app/ux/UxFilesPage;->readableSize(J)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v3, v4, v5

    .line 71
    invoke-virtual {v1, v2, v4}, Lcom/termux/app/ux/UxShellActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setMessage(Ljava/lang/CharSequence;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v0

    sget v1, Lcom/termux/R$string;->ux_file_open:I

    new-instance v2, Lcom/termux/app/ux/UxTextEditor$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0, p1}, Lcom/termux/app/ux/UxTextEditor$$ExternalSyntheticLambda4;-><init>(Lcom/termux/app/ux/UxTextEditor;Ljava/io/File;)V

    .line 73
    invoke-virtual {v0, v1, v2}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v0

    sget v1, Lcom/termux/R$string;->ux_cancel:I

    .line 74
    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;

    move-result-object v0

    .line 75
    invoke-virtual {v0}, Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;->show()Landroidx/appcompat/app/AlertDialog;

    .line 76
    return-void

    .line 78
    :cond_1
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxTextEditor;->openNow(Ljava/io/File;)V

    .line 79
    return-void
.end method

.method public save()Z
    .locals 7

    .line 137
    iget-object v0, p0, Lcom/termux/app/ux/UxTextEditor;->mFile:Ljava/io/File;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/termux/app/ux/UxTextEditor;->mText:Landroid/widget/EditText;

    if-nez v0, :cond_0

    goto :goto_0

    .line 139
    :cond_0
    const/4 v0, 0x1

    :try_start_0
    iget-object v2, p0, Lcom/termux/app/ux/UxTextEditor;->mFile:Ljava/io/File;

    iget-object v3, p0, Lcom/termux/app/ux/UxTextEditor;->mText:Landroid/widget/EditText;

    invoke-virtual {v3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/termux/app/ux/UxTextEditor;->writeFile(Ljava/io/File;Ljava/lang/String;)V

    .line 140
    iget-object v2, p0, Lcom/termux/app/ux/UxTextEditor;->mText:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/termux/app/ux/UxTextEditor;->mOriginal:Ljava/lang/String;

    .line 141
    iput-boolean v1, p0, Lcom/termux/app/ux/UxTextEditor;->mDirty:Z

    .line 142
    invoke-direct {p0}, Lcom/termux/app/ux/UxTextEditor;->updateStatus()V

    .line 143
    iget-object v2, p0, Lcom/termux/app/ux/UxTextEditor;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    iget-object v3, p0, Lcom/termux/app/ux/UxTextEditor;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    sget v4, Lcom/termux/R$string;->ux_file_saved:I

    iget-object v5, p0, Lcom/termux/app/ux/UxTextEditor;->mFile:Ljava/io/File;

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    new-array v6, v0, [Ljava/lang/Object;

    aput-object v5, v6, v1

    invoke-virtual {v3, v4, v6}, Lcom/termux/app/ux/UxShellActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 144
    return v0

    .line 145
    :catch_0
    move-exception v2

    .line 146
    .local v2, "e":Ljava/lang/Exception;
    iget-object v3, p0, Lcom/termux/app/ux/UxTextEditor;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    iget-object v4, p0, Lcom/termux/app/ux/UxTextEditor;->mActivity:Lcom/termux/app/ux/UxShellActivity;

    sget v5, Lcom/termux/R$string;->ux_file_save_failed:I

    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v6

    new-array v0, v0, [Ljava/lang/Object;

    aput-object v6, v0, v1

    invoke-virtual {v4, v5, v0}, Lcom/termux/app/ux/UxShellActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V

    .line 147
    return v1

    .line 137
    .end local v2    # "e":Ljava/lang/Exception;
    :cond_1
    :goto_0
    return v1
.end method
